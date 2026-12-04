//! The user's own categories, groups and icons, in `presets/mine.json` beside the pins.

use std::rc::Rc;

use serde::{Deserialize, Serialize};

use super::{PinEdit, Saved, UserPin, flip, stamp};
use crate::storage;

/// From the user's layer: a record of the built-in map of that id, or one of the layer's own.
#[derive(Clone, Debug, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum Link {
    Map(String),
    Own(String),
}

#[derive(Clone, Serialize, Deserialize)]
pub struct OwnCategory {
    pub id: Rc<str>,
    pub name: String,
    pub color: u32,
    #[serde(default)]
    pub updated: u64,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub deleted: bool,
}

/// What a group or a pin of the user's wears: a built-in group's icon by the group's id, or one of My icons.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum IconRef {
    Group(String),
    Own(Rc<str>),
}

/// An icon the user uploaded: a picture kept by `map::media`.
#[derive(Clone, Serialize, Deserialize)]
pub struct OwnIcon {
    pub id: Rc<str>,
    pub media: Rc<str>,
    #[serde(default)]
    pub updated: u64,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub deleted: bool,
}

/// A group of the user's, in a built-in category (one with an id) or one of the user's.
#[derive(Clone, Serialize, Deserialize)]
pub struct OwnGroup {
    pub id: Rc<str>,
    pub category: Link,
    pub name: String,
    /// `None`: its category's.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub color: Option<u32>,
    /// `None`: the default mark.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub icon: Option<IconRef>,
    #[serde(default)]
    pub updated: u64,
    #[serde(default, skip_serializing_if = "std::ops::Not::not")]
    pub deleted: bool,
}

impl Saved {
    /// The kept `media` as one of My icons: the same file is one icon.
    pub fn add_icon(&mut self, media: &str) -> IconRef {
        if let Some(icon) = self.my_icons().find(|icon| *icon.media == *media) {
            return IconRef::Own(icon.id.clone());
        }
        let id: Rc<str> = storage::random_hex::<16>().into();
        self.mine.get_mut().icons.push(OwnIcon { id: id.clone(), media: media.into(), updated: stamp(0), deleted: false });
        IconRef::Own(id)
    }

    pub fn add_category(&mut self, name: String, color: u32) -> Rc<str> {
        let id: Rc<str> = storage::random_hex::<16>().into();
        let category = OwnCategory { id: id.clone(), name, color, updated: stamp(0), deleted: false };
        self.mine.get_mut().categories.push(category);
        id
    }

    /// `color`: `None`, its category's.
    pub fn add_group(&mut self, name: String, category: Link, color: Option<u32>, icon: Option<IconRef>) -> Rc<str> {
        let id: Rc<str> = storage::random_hex::<16>().into();
        let group = OwnGroup { id: id.clone(), category, name, color, icon, updated: stamp(0), deleted: false };
        self.mine.get_mut().groups.push(group);
        id
    }

    /// My map's group `id` as the editor left it; `color` `None`, its category's.
    pub fn edit_group(&mut self, id: &str, name: String, category: Link, color: Option<u32>, icon: Option<IconRef>) {
        if let Some(group) = self.mine.get_mut().groups.iter_mut().find(|group| *group.id == *id && !group.deleted) {
            (group.name, group.category, group.color, group.icon) = (name, category, color, icon);
            group.updated = stamp(group.updated);
        }
    }

    /// Deletes My map's group `id`; its pins stay, of no group.
    pub fn delete_group(&mut self, id: &str) {
        let link = Some(Link::Own(id.to_owned()));
        let pins: Vec<Rc<str>> = self.my_pins().filter(|pin| pin.group == link).map(|pin| pin.id.clone()).collect();
        for pin in pins {
            self.edit_pin(&pin, PinEdit::Group(None));
        }
        if let Some(group) = self.mine.get_mut().groups.iter_mut().find(|group| *group.id == *id && !group.deleted) {
            (group.deleted, group.updated) = (true, stamp(group.updated));
        }
    }

    pub fn edit_category(&mut self, id: &str, name: String, color: u32) {
        if let Some(category) = self.mine.get_mut().categories.iter_mut().find(|category| *category.id == *id && !category.deleted) {
            (category.name, category.color, category.updated) = (name, color, stamp(category.updated));
        }
    }

    /// Deletes My map's category `id` with its groups; their pins stay, of no group.
    pub fn delete_category(&mut self, id: &str) {
        let home = Link::Own(id.to_owned());
        let groups: Vec<Rc<str>> =
            self.mine.groups.iter().filter(|group| !group.deleted && group.category == home).map(|group| group.id.clone()).collect();
        for group in groups {
            self.delete_group(&group);
        }
        if let Some(category) = self.mine.get_mut().categories.iter_mut().find(|category| *category.id == *id && !category.deleted) {
            (category.deleted, category.updated) = (true, stamp(category.updated));
        }
    }

    /// A copy's is its original's.
    pub fn found_mine(&self, pin: &UserPin) -> bool {
        match pin.stands_for() {
            Some(original) => self.found(original),
            None => self.progress.mine.get(&*pin.id).is_some_and(|flag| flag.on),
        }
    }

    /// Marks the user's pin `id` found or not; one already so keeps its stamp. Whether it changed.
    pub fn set_found_mine(&mut self, id: &str, on: bool) -> bool {
        let changes = self.pin(id).is_some_and(|pin| self.found_mine(pin) != on);
        if changes {
            self.toggle_found_mine(id);
        }
        changes
    }

    pub fn toggle_found_mine(&mut self, id: &str) {
        let Some(pin) = self.pin(id) else { return };
        match pin.stands_for().map(str::to_owned) {
            Some(original) => self.toggle_found(&original),
            None => flip(&mut self.progress.get_mut().mine, id),
        }
    }
}
