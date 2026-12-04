//! The map's categories and groups with the user's own and the packs' among them, counted: what the tree, the lists and
//! the stage show. The map's keep their indexes, My map's come after them, then the packs'; made again on every change
//! of the state.

use std::rc::Rc;

use model::Map;
use rustc_hash::FxHashMap as HashMap;

use super::{IconRef, Link, Saved, Tally, UserPin, pack_of};

#[derive(Default)]
pub struct Layers {
    pub categories: Vec<Category>,
    /// Every group by its link.
    at: HashMap<Link, (usize, usize)>,
    /// The user's pins that wear an icon of their own, by id.
    faces: HashMap<Rc<str>, Face>,
    /// Each pack's pins as counted, by pack id.
    pub packs: HashMap<Rc<str>, Tally>,
    /// The map's pins hidden, by the user or a pack (`Saved::hides`), by index.
    hidden: Vec<bool>,
}

/// What a group or a pin wears: a built-in group's icon by the group's place, or one of My icons by its file's name.
#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub enum Face {
    Map((usize, usize)),
    Mine(Rc<str>),
}

pub struct Category {
    /// A map's category without an id holds no group of the user's.
    pub id: Link,
    pub name: String,
    pub color: u32,
    pub groups: Vec<Group>,
}

pub struct Group {
    pub id: Link,
    pub name: String,
    pub color: u32,
    pub tally: Tally,
    /// Holds a pin of My map's.
    pub mine: bool,
    /// `None`: the default mark.
    pub face: Option<Face>,
}

impl Category {
    /// My map's, or the map's with an id: one without has nothing a group of the user's could keep pointing at; a
    /// pack's is the pack's.
    pub fn takes_groups(&self) -> bool {
        self.id.pack().is_none() && self.id != Link::Map(String::new())
    }
}

impl Layers {
    pub fn new(map: &Map, saved: &Saved) -> Self {
        let group =
            |id: Link, name: &str, color, face| Group { id, name: name.to_owned(), color, tally: Tally::default(), mine: false, face };
        let categories: Vec<Category> = map
            .categories
            .iter()
            .enumerate()
            .map(|(index, category)| Category {
                id: Link::Map(category.id.clone()),
                name: category.name.clone(),
                color: category.color,
                groups: (category.groups.iter().enumerate())
                    .map(|(slot, each)| {
                        let face = each.icon.as_ref().map(|_| Face::Map((index, slot)));
                        group(Link::Map(each.id.clone()), &each.name, category.color, face)
                    })
                    .collect(),
            })
            .chain(saved.categories().map(|category| Category {
                id: Link::Own(category.id.to_string()),
                name: category.name.clone(),
                color: category.color,
                groups: Vec::new(),
            }))
            .collect();
        let at = categories
            .iter()
            .enumerate()
            .flat_map(|(index, category)| category.groups.iter().enumerate().map(move |(slot, group)| (group.id.clone(), (index, slot))))
            .collect();
        let hidden = map.pins.iter().map(|pin| saved.hides(&pin.id)).collect();
        let mut layers = Self { categories, at, faces: HashMap::default(), packs: HashMap::default(), hidden };
        // A pack's group keys only its own pack's categories.
        let homes: HashMap<Link, usize> = (layers.categories.iter().enumerate())
            .filter(|(_, category)| category.id != Link::Map(String::new()))
            .map(|(index, category)| (category.id.clone(), index))
            .collect();
        // One whose category is gone waits, its pins among the ungrouped, for a copy of the map that has it again.
        for own in saved.groups() {
            let Some(&home) = homes.get(&own.category) else { continue };
            let color = own.color.unwrap_or(layers.categories[home].color);
            let face = own.icon.as_ref().and_then(|icon| layers.resolve(icon, saved));
            let id = Link::Own(own.id.to_string());
            layers.at.insert(id.clone(), (home, layers.categories[home].groups.len()));
            layers.categories[home].groups.push(group(id, &own.name, color, face));
        }
        layers.faces = saved.pins().filter_map(|pin| Some((pin.id.clone(), layers.resolve(pin.icon.as_ref()?, saved)?))).collect();
        layers.count(map, saved);
        layers
    }

    /// What `icon` shows; `None`: a group or an icon gone, or a group with no icon.
    pub fn resolve(&self, icon: &IconRef, saved: &Saved) -> Option<Face> {
        match icon {
            IconRef::Group(id) => self.at(&Link::Map(id.clone())).and_then(|at| self.group(at).face.clone()),
            IconRef::Own(id) => saved.icons().find(|icon| icon.id == *id).map(|icon| Face::Mine(icon.media.clone())),
        }
    }

    /// A place counts once: a copy in a group there, in place of its original, shown again or not; a copy of no group
    /// (or of one gone) through its original, hidden too; any other hidden pin of the map not at all. Of copies of one
    /// pin, the one drawn on top counts.
    fn count(&mut self, map: &Map, saved: &Saved) {
        self.packs = saved.packs_on().map(|pack| (pack.about.id.as_str().into(), Tally::default())).collect();
        // Each original's copy on top: whether it is in a group.
        let mut first: HashMap<&str, bool> = HashMap::default();
        for pin in saved.pins().rev() {
            let (at, found) = (self.group_of(pin), usize::from(saved.found_mine(pin)));
            if let Some(tally) = pack_of(&pin.id).and_then(|pack| self.packs.get_mut(pack)) {
                (tally.total, tally.found) = (tally.total + 1, tally.found + found);
            }
            let on_top = pin.stands_for().is_none_or(|original| {
                let on_top = !first.contains_key(original);
                if on_top {
                    first.insert(original, at.is_some());
                }
                on_top
            });
            let Some((category, slot)) = at.filter(|_| on_top) else { continue };
            let group = &mut self.categories[category].groups[slot];
            (group.tally.total, group.tally.found) = (group.tally.total + 1, group.tally.found + found);
            group.mine |= pack_of(&pin.id).is_none();
        }
        for (index, pin) in map.pins.iter().enumerate() {
            if first.get(pin.id.as_str()).map_or(!self.hidden[index], |&grouped| !grouped) {
                let tally = &mut self.categories[pin.group.0].groups[pin.group.1].tally;
                (tally.total, tally.found) = (tally.total + 1, tally.found + usize::from(saved.found(&pin.id)));
            }
        }
    }

    pub fn group(&self, (category, slot): (usize, usize)) -> &Group {
        &self.categories[category].groups[slot]
    }

    /// Every group, the map's and the user's.
    pub fn groups(&self) -> impl Iterator<Item = &Group> {
        self.categories.iter().flat_map(|category| &category.groups)
    }

    /// Group `id`'s category and place in it.
    pub fn at(&self, id: &Link) -> Option<(usize, usize)> {
        self.at.get(id).copied()
    }

    /// The group a pin of the user's is in; `None`: of no group, or of one gone.
    pub fn group_of(&self, pin: &UserPin) -> Option<(usize, usize)> {
        self.at(pin.group.as_ref()?)
    }

    /// Whether the map's pin `index` is hidden, by the user or a pack.
    pub fn hides(&self, index: usize) -> bool {
        self.hidden[index]
    }

    /// A pin of the user's wears its own icon, else its group's.
    pub fn face_of(&self, pin: &UserPin) -> Option<&Face> {
        self.faces.get(&*pin.id).or_else(|| self.group(self.group_of(pin)?).face.as_ref())
    }

    /// A pin of the user's in a group takes its color.
    pub fn color_of(&self, pin: &UserPin) -> u32 {
        self.group_of(pin).map_or(pin.color, |at| self.group(at).color)
    }

    /// The whole map's tally.
    pub fn total(&self) -> Tally {
        self.groups().map(|group| &group.tally).sum()
    }
}
