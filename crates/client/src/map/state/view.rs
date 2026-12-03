//! `view.json`: what this device shows of a map (filters, layers, the camera).

use model::{Map, Region, TileSet};
use rustc_hash::FxHashSet as HashSet;
use serde::{Deserialize, Serialize};

use super::{Layers, Link, MINE};

#[derive(Clone, Serialize, Deserialize)]
#[serde(default)]
pub struct View {
    /// The map's group ids.
    #[serde(rename = "hidden")]
    pub(super) hidden_groups: HashSet<String>,
    /// The user's group ids; apart from the map's, whose ids could be any.
    pub(super) hidden_mine: HashSet<String>,
    /// Region ids.
    #[serde(rename = "hidden_region_ids")]
    pub hidden_regions: HashSet<String>,
    /// Region titles older builds saved under this key, until a copy of the map names them (`resolve`).
    #[serde(rename = "hidden_regions")]
    pub hidden_labels: HashSet<String>,
    /// Presets of the user's pins not shown, by id.
    pub hidden_presets: HashSet<String>,
    /// At most one of these two.
    pub unfound_only: bool,
    pub found_only: bool,
    pub teleport_only: bool,
    pub labels: bool,
    pub regions: bool,
    pub clusters: bool,
    /// The minimap groups close pins too, while `clusters`.
    pub mini_clusters: bool,
    /// How far above or below the player near pins are.
    pub rises: bool,
    /// Center and span.
    #[serde(rename = "view")]
    pub camera: Option<(f64, f64, f64)>,
    /// The chosen tile set's id; `None` or one the map no longer has: its first.
    pub tile_set: Option<String>,
    /// The group a pin was last put in: a new one goes there unless a group's list is open.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub last_group: Option<Link>,
}

/// A view every map has: its filters only, never kept as one.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Builtin {
    Everything,
    Unfound,
    Found,
    Nothing,
}

impl Builtin {
    pub const ALL: [Self; 4] = [Self::Everything, Self::Unfound, Self::Found, Self::Nothing];
}

impl Default for View {
    fn default() -> Self {
        Self {
            hidden_groups: HashSet::default(),
            hidden_mine: HashSet::default(),
            hidden_regions: HashSet::default(),
            hidden_labels: HashSet::default(),
            hidden_presets: HashSet::default(),
            unfound_only: false,
            found_only: false,
            teleport_only: false,
            labels: true,
            regions: true,
            clusters: true,
            mini_clusters: false,
            rises: true,
            camera: None,
            tile_set: None,
            last_group: None,
        }
    }
}

impl View {
    /// A map seen for the first time hides what its source hides by default.
    pub(super) fn first(map: &Map) -> Self {
        let hidden = map.categories.iter().filter(|category| !category.shown);
        Self {
            hidden_groups: hidden.flat_map(|category| category.groups.iter().map(|group| group.id.clone())).collect(),
            ..Self::default()
        }
    }

    /// Uses the first tile set if there is no saved choice or it no longer exists.
    pub fn tile_set_of<'a>(&self, map: &'a Map) -> (usize, &'a TileSet) {
        map.tile_set(self.tile_set.as_deref())
    }

    /// Whether the group `id` is hidden.
    pub fn hides(&self, id: &Link) -> bool {
        match id {
            Link::Map(id) => self.hidden_groups.contains(id),
            Link::Own(id) => self.hidden_mine.contains(id),
        }
    }

    pub fn hide(&mut self, id: &Link, hide: bool) {
        let (set, id) = match id {
            Link::Map(id) => (&mut self.hidden_groups, id),
            Link::Own(id) => (&mut self.hidden_mine, id),
        };
        if hide {
            set.insert(id.clone());
        } else {
            set.remove(id);
        }
    }

    /// A title an older build saved hides the regions of that name; one no region has yet waits for another copy. So does
    /// a hidden id no region has but a title (0.7 named a region without an id by its title), which then leaves.
    pub fn resolve(&mut self, regions: &[Region]) {
        let hidden = &mut self.hidden_regions;
        let named = |title: &str| regions.iter().filter(|region| region.name == title).map(|region| region.id.clone()).collect::<Vec<_>>();
        let titles: Vec<String> =
            hidden.iter().filter(|id| !regions.iter().any(|region| region.id == **id) && !named(id).is_empty()).cloned().collect();
        for title in titles {
            hidden.remove(&title);
            hidden.extend(named(&title));
        }
        self.hidden_labels.retain(|label| {
            let ids = named(label);
            let found = !ids.is_empty();
            hidden.extend(ids);
            !found
        });
    }

    /// Sets the filters `view` stands for: groups, regions, `unfound_only`, `found_only`, `teleport_only`; layers and the
    /// user's pins stay.
    pub fn apply(&mut self, view: Builtin, layers: &Layers) {
        (self.hidden_groups, self.hidden_mine) = Default::default();
        if view == Builtin::Nothing {
            layers.groups().for_each(|group| self.hide(&group.id, true));
        }
        // Titles an older build hid would hide their regions again in a later copy.
        (self.hidden_regions, self.hidden_labels) = Default::default();
        (self.unfound_only, self.found_only, self.teleport_only) = (view == Builtin::Unfound, view == Builtin::Found, false);
    }

    /// The built-in view the filters are, if any; TELEPORTABLE ONLY counts only where the player `teleports`.
    pub fn builtin(&self, map: &Map, layers: &Layers, teleports: bool) -> Option<Builtin> {
        let regions = map.regions.iter().any(|region| self.hidden_regions.contains(&region.id));
        if regions || self.teleport_only && teleports {
            return None;
        }
        let (hidden, all) = layers.groups().fold((0, 0), |(hidden, all), group| (hidden + usize::from(self.hides(&group.id)), all + 1));
        match (hidden, self.unfound_only, self.found_only) {
            (0, false, false) => Some(Builtin::Everything),
            (0, true, false) => Some(Builtin::Unfound),
            (0, false, true) => Some(Builtin::Found),
            (hidden, false, false) if hidden == all => Some(Builtin::Nothing),
            _ => None,
        }
    }

    pub fn pins_shown(&self) -> bool {
        !self.hidden_presets.contains(MINE)
    }

    pub fn toggle_pins(&mut self) {
        if !self.hidden_presets.remove(MINE) {
            self.hidden_presets.insert(MINE.to_owned());
        }
    }
}
