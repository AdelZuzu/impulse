//! What the sidebar lists and the map shows: the filters, the search and the open group.

use std::rc::Rc;

use client::map::state::{Group, Layers, Link, Saved, Tally, UserPin, View, pack_of};
use gpui_kit::Context;
use model::Map;
use rustc_hash::FxHashSet;

use super::{Board, BoardEvent};
use crate::{Load, map::group};

/// A place a list shows: the map's pin by index, or the user's by id.
#[derive(Clone, PartialEq)]
pub enum Place {
    Map(usize),
    Mine(Rc<str>),
}

/// An open group: its category and place in it, and its id, which outlives a copy of the map or of the state.
pub(super) struct Scope {
    at: (usize, usize),
    id: Link,
}

impl Board {
    pub fn set_query(&mut self, query: String, cx: &mut Context<Self>) {
        self.query = query;
        self.index();
        self.match_marks();
        cx.emit(BoardEvent::Filtered);
        cx.notify();
    }

    pub fn searching(&self) -> bool {
        !self.query.is_empty()
    }

    /// The open group's category and place in it.
    pub fn scope(&self) -> Option<(usize, usize)> {
        self.scope.as_ref().map(|scope| scope.at)
    }

    /// The open group's tally, else the map's.
    pub fn tally(&self) -> Tally {
        self.scope().map_or_else(|| self.layers.total(), |at| self.layers.group(at).tally)
    }

    pub fn scoped_group(&self) -> Option<&Group> {
        self.scope().map(|at| self.layers.group(at))
    }

    /// Opens a group's list, `None` the tree; the search starts over.
    pub fn set_scope(&mut self, at: Option<(usize, usize)>, cx: &mut Context<Self>) {
        self.scope = at.map(|at| Scope { at, id: self.layers.group(at).id.clone() });
        self.set_query(String::new(), cx);
    }

    /// The open group by its id, in fresher layers.
    pub(super) fn rescope(&mut self) {
        self.scope = self.scope.take().and_then(|Scope { id, .. }| self.layers.at(&id).map(|at| Scope { at, id }));
    }

    // Most maps are never searched: the lowercased copy of every description waits for the first query.
    pub(super) fn index(&mut self) {
        let Load::Ready(map) = &self.map else { return };
        if self.query.is_empty() || !self.haystacks.is_empty() {
            return;
        }
        self.haystacks = map
            .pins
            .iter()
            .map(|pin| {
                format!("{}\n{}\n{}\n{}", pin.name, group(map, pin).name, map.categories[pin.group.0].name, pin.description).to_lowercase()
            })
            .collect();
    }

    /// Whether pin `index` is in the sidebar's list: the filters, the search and the open group, whether its group
    /// shows or not; never a hidden pin.
    pub fn listed(&self, map: &Map, index: usize) -> bool {
        let pin = &map.pins[index];
        self.passes(map, index)
            && self.scope().is_none_or(|scope| pin.group == scope)
            && (self.query.is_empty() || self.haystacks[index].contains(&self.query))
    }

    /// Whether pin `index` shows on the map: what the sidebar lists, of the shown groups unless a search runs.
    pub fn shows(&self, map: &Map, index: usize) -> bool {
        self.listed(map, index) && (self.searching() || !self.saved.view().hides(&self.layers.group(map.pins[index].group).id))
    }

    /// What tells which of the user's pins are listed and shown.
    pub fn marks(&self, map: &Map) -> Marks {
        Marks {
            saved: self.saved.clone(),
            layers: self.layers.clone(),
            scope: self.scope(),
            matched: self.searching().then(|| self.matched.clone()),
            teleports: self.teleports(map),
        }
    }

    /// The search's finds among the user's pins: by name, group, category and description, as the map's.
    pub(super) fn match_marks(&mut self) {
        let query = &self.query;
        let finds = |pin: &&UserPin| {
            let Some((category, group)) = self.layers.group_of(pin) else { return false };
            let category = &self.layers.categories[category];
            let words = [pin.name.as_str(), &category.groups[group].name, &category.name, &pin.description];
            words.iter().any(|words| words.to_lowercase().contains(query.as_str()))
        };
        let matched =
            if query.is_empty() { FxHashSet::default() } else { self.saved.pins().filter(finds).map(|pin| pin.id.clone()).collect() };
        self.matched = Rc::new(matched);
    }

    /// How many places show: the map's and the user's in groups.
    pub fn shown_places(&self, map: &Map) -> usize {
        let marks = self.marks(map);
        let mine = self.saved.pins().filter(|pin| self.layers.group_of(pin).is_some() && marks.shows(pin)).count();
        (0..map.pins.len()).filter(|&index| self.shows(map, index)).count() + mine
    }

    /// The filters: never a hidden pin; TELEPORTABLE ONLY counts where the trainer teleports.
    fn passes(&self, map: &Map, index: usize) -> bool {
        let pin = &map.pins[index];
        let found = self.saved.found(&pin.id);
        !self.layers.hides(index) && !filtered(self.saved.view(), found, pin.position.is_some(), self.teleports(map))
    }

    /// Whether a place is found by its name (a map pin's haystack's first line), not its group or description.
    pub fn named(&self, place: &Place) -> bool {
        match place {
            Place::Map(index) => self.haystacks[*index].lines().next().is_some_and(|name| name.contains(&self.query)),
            Place::Mine(id) => self.saved.pin(id).is_some_and(|pin| pin.name.to_lowercase().contains(&self.query)),
        }
    }
}

/// What UNFOUND ONLY, FOUND ONLY and TELEPORTABLE ONLY (where the trainer `teleports`) leave out.
fn filtered(view: &View, found: bool, placed: bool, teleports: bool) -> bool {
    view.filters.unfound_only && found || view.filters.found_only && !found || view.filters.teleport_only && teleports && !placed
}

/// What tells which of the user's pins are listed and shown, as the map's are: a frame holds one while it paints.
#[derive(Clone)]
pub struct Marks {
    pub saved: Rc<Saved>,
    pub layers: Rc<Layers>,
    scope: Option<(usize, usize)>,
    // While a search runs, the pins it finds.
    matched: Option<Rc<FxHashSet<Rc<str>>>>,
    teleports: bool,
}

impl Marks {
    /// In the sidebar's list as the map's are (`Board::listed`): one in a group, by the filters, the search and the open
    /// group, whether its group shows or not.
    pub fn listed(&self, pin: &UserPin) -> bool {
        let Some(at) = self.layers.group_of(pin) else { return false };
        let found = self.saved.found_mine(pin);
        !filtered(self.saved.view(), found, pin.position.is_some(), self.teleports)
            && self.scope.is_none_or(|scope| scope == at)
            && self.matched.as_ref().is_none_or(|matched| matched.contains(&pin.id))
    }

    /// On the map: one of My map's of no group while MY PINS shows, a pack's while its pack is on; one in a group as
    /// the map's (`Board::shows`).
    pub fn shows(&self, pin: &UserPin) -> bool {
        match self.layers.group_of(pin) {
            None => pack_of(&pin.id).is_some() || self.saved.view().pins_shown(),
            Some(at) => self.listed(pin) && (self.matched.is_some() || !self.saved.view().hides(&self.layers.group(at).id)),
        }
    }

    /// As drawn, bottom to top: the oldest first, the open one last, which shows whatever hides the rest.
    pub fn order<'a>(&'a self, open: Option<&'a str>) -> impl DoubleEndedIterator<Item = &'a UserPin> {
        let saved = &self.saved;
        saved.pins().filter(move |pin| Some(&*pin.id) != open && self.shows(pin)).chain(open.and_then(|id| saved.pin(id)))
    }
}
