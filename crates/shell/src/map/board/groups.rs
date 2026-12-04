//! The user's groups and categories as a pin's card makes them, and the group a new pin goes to. A change lands on the
//! pin it was asked for (`Target`), or nowhere once the board no longer holds it.

use client::map::state::{IconRef, Link, PinEdit};
use gpui_kit::Context;

use super::{Board, BoardEvent, Target};

/// Where a group of the user's goes: a category that takes one, or a new category of this name and color.
pub enum Home {
    In(Link),
    New(String, u32),
}

impl Board {
    /// Puts the pin in `group` (`None`: MY PINS); a new pin goes there next.
    pub fn regroup(&mut self, target: &Target, group: Option<Link>, cx: &mut Context<Self>) {
        if !self.holds(target) || group.as_ref().is_some_and(|group| group.pack().is_some()) {
            return;
        }
        let saved = self.saved_mut();
        saved.edit_pin(&target.id(), PinEdit::Group(group.clone()));
        saved.view_mut().last_group = group;
        self.recount();
        self.save();
        cx.emit(BoardEvent::Filtered);
        cx.notify();
    }

    /// A group of the user's named `name` in `home`, of `color` (`None`: its category's) and `icon`, with the pin in it.
    pub fn add_group(
        &mut self,
        target: &Target,
        name: String,
        home: Home,
        color: Option<u32>,
        icon: Option<IconRef>,
        cx: &mut Context<Self>,
    ) {
        if !self.holds(target) {
            return;
        }
        let saved = self.saved_mut();
        let (category, color) = match home {
            Home::In(category) => (category, color),
            // The new category has the color; its group follows it.
            Home::New(name, color) => (Link::Own(saved.add_category(name, color).to_string()), None),
        };
        let id = saved.add_group(name, category, color, icon);
        self.regroup(target, Some(Link::Own(id.to_string())), cx);
    }

    /// The open group's, else the one a pin last went to while it is there.
    pub(super) fn new_pin_group(&self) -> Option<Link> {
        let open = self.scope().map(|at| self.layers.group(at).id.clone()).filter(|group| group.pack().is_none());
        open.or_else(|| self.saved.view().last_group.clone().filter(|group| self.layers.at(group).is_some()))
    }
}
