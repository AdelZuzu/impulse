//! What the sidebar lists and the map shows: the filters, the search and the open group.

use gpui_kit::Context;
use model::{Group, Map, Pin};

use super::{Board, BoardEvent};
use crate::{Load, map::group};

/// An open group: its category and place in it, and its id, which outlives a copy of the map.
pub(super) struct Scope {
    at: (usize, usize),
    id: String,
}

impl Board {
    pub fn set_query(&mut self, query: String, cx: &mut Context<Self>) {
        self.query = query;
        self.index();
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

    pub fn scoped_group(&self) -> Option<&Group> {
        let Load::Ready(map) = &self.map else { return None };
        self.scope().map(|(category, group)| &map.categories[category].groups[group])
    }

    /// Opens a group's list, `None` the tree; the search starts over.
    pub fn set_scope(&mut self, at: Option<(usize, usize)>, cx: &mut Context<Self>) {
        let Load::Ready(map) = &self.map else { return };
        self.scope = at.map(|at| Scope { at, id: map.categories[at.0].groups[at.1].id.clone() });
        self.set_query(String::new(), cx);
    }

    /// The open group in a fresher copy, by its id: its place may change.
    pub(super) fn rescope(&mut self, map: &Map) {
        self.scope = self.scope.take().and_then(|Scope { id, .. }| group_at(map, &id).map(|at| Scope { at, id }));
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
        self.passes(map, pin)
            && self.scope().is_none_or(|scope| pin.group == scope)
            && (self.query.is_empty() || self.haystacks[index].contains(&self.query))
    }

    /// Whether pin `index` shows on the map: what the sidebar lists, of the shown groups unless a search runs.
    pub fn shows(&self, map: &Map, index: usize) -> bool {
        self.listed(map, index) && (self.searching() || !self.saved.view().hidden_groups.contains(&group(map, &map.pins[index]).id))
    }

    /// The filters: never a hidden pin; TELEPORTABLE ONLY counts where the trainer teleports.
    fn passes(&self, map: &Map, pin: &Pin) -> bool {
        let (view, found) = (self.saved.view(), self.saved.found(&pin.id));
        let unplaced = view.teleport_only && self.teleports(map) && pin.position.is_none();
        !(self.saved.hidden(&pin.id) || view.unfound_only && found || view.found_only && !found || unplaced)
    }

    /// Whether pin `index` is found by its name (its haystack's first line), not its group or description.
    pub fn named(&self, index: usize) -> bool {
        self.haystacks[index].lines().next().is_some_and(|name| name.contains(&self.query))
    }
}

/// Group `id`'s category and place in it.
fn group_at(map: &Map, id: &str) -> Option<(usize, usize)> {
    map.categories
        .iter()
        .enumerate()
        .find_map(|(at, category)| category.groups.iter().position(|group| group.id == id).map(|group| (at, group)))
}
