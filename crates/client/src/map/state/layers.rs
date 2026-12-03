//! The map's categories and groups with the user's own among them, counted: what the tree, the lists and the stage
//! show. The map's keep their indexes, the user's come after them; made again on every change of the state.

use std::rc::Rc;

use model::Map;
use rustc_hash::{FxHashMap as HashMap, FxHashSet as HashSet};

use super::{IconRef, Link, Saved, Tally, UserPin};

#[derive(Default)]
pub struct Layers {
    pub categories: Vec<Category>,
    /// Every group by its link.
    at: HashMap<Link, (usize, usize)>,
    /// The user's pins that wear an icon of their own, by id.
    faces: HashMap<Rc<str>, Face>,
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
    /// Holds a pin of the user's.
    pub mine: bool,
    /// `None`: the default mark.
    pub face: Option<Face>,
}

impl Category {
    /// The user's, or the map's with an id: one without has nothing a group of the user's could keep pointing at.
    pub fn takes_groups(&self) -> bool {
        self.id != Link::Map(String::new())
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
        let mut layers = Self { categories, at, faces: HashMap::default() };
        let homes: HashMap<Link, usize> = (layers.categories.iter().enumerate())
            .filter(|(_, category)| category.takes_groups())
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
    /// (or of one gone) through its original, hidden too; any other hidden pin of the map not at all.
    fn count(&mut self, map: &Map, saved: &Saved) {
        let (mut grouped, mut loose) = (HashSet::default(), HashSet::default());
        for pin in saved.pins() {
            if let Some(original) = pin.stands_for() {
                if self.group_of(pin).is_some() { &mut grouped } else { &mut loose }.insert(original);
            }
        }
        let counted = |id: &str| !grouped.contains(id) && (!saved.hidden(id) || loose.contains(id));
        for pin in map.pins.iter().filter(|pin| counted(&pin.id)) {
            let tally = &mut self.categories[pin.group.0].groups[pin.group.1].tally;
            tally.total += 1;
            tally.found += usize::from(saved.found(&pin.id));
        }
        for pin in saved.pins() {
            if let Some((category, slot)) = self.group_of(pin) {
                let group = &mut self.categories[category].groups[slot];
                group.tally.total += 1;
                group.tally.found += usize::from(saved.found_mine(pin));
                group.mine = true;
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
