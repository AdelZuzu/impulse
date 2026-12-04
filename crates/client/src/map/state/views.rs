//! `views.json`: the user's views of a map, kept filters on this device only; never merged, so no stamps.

use model::Map;
use serde::{Deserialize, Serialize};

use super::{Builtin, Filters, Layers, Look, Saved};
use crate::storage;

#[derive(Clone, Default, Serialize, Deserialize)]
#[serde(default)]
pub(super) struct Views {
    views: Vec<SavedView>,
}

#[derive(Clone, Serialize, Deserialize)]
pub struct SavedView {
    pub id: String,
    pub name: String,
    #[serde(flatten)]
    pub filters: Filters,
    /// The layers too, when the user kept them.
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub look: Option<Look>,
}

/// What the filters are.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Current {
    /// The user's view applied last, at its place in `views`; `changed` since.
    Own {
        at: usize,
        changed: bool,
    },
    Builtin(Builtin),
    Custom,
}

impl Saved {
    pub fn views(&self) -> &[SavedView] {
        &self.views.views
    }

    pub fn current(&self, map: &Map, layers: &Layers, teleports: bool) -> Current {
        let view = self.view();
        match self.active() {
            Some(at) => {
                let saved = &self.views()[at];
                let changed = saved.filters != view.filters || saved.look.is_some_and(|look| look != view.look);
                Current::Own { at, changed }
            }
            None => view.builtin(map, layers, teleports).map_or(Current::Custom, Current::Builtin),
        }
    }

    /// The user's view on, changed or not.
    pub fn active_view(&self) -> Option<&SavedView> {
        self.active().map(|at| &self.views()[at])
    }

    fn active(&self) -> Option<usize> {
        let id = self.view().active.as_ref()?;
        self.views().iter().position(|saved| saved.id == *id)
    }

    pub fn apply_view(&mut self, at: usize) {
        let Some(SavedView { id, filters, look, .. }) = self.views().get(at).cloned() else { return };
        let view = self.view.get_mut();
        view.set_filters(filters);
        if let Some(look) = look {
            view.look = look;
        }
        view.active = Some(id);
    }

    /// The active view as it was kept.
    pub fn reset_view(&mut self) {
        if let Some(at) = self.active() {
            self.apply_view(at);
        }
    }

    /// The filters as a new view, with the layers if `look`; it becomes the active one.
    pub fn save_view(&mut self, name: String, look: bool) {
        let view = self.view();
        let id = storage::random_hex::<8>();
        let saved = SavedView { id: id.clone(), name, filters: view.filters.clone(), look: look.then_some(view.look) };
        self.views.get_mut().views.push(saved);
        self.view.get_mut().active = Some(id);
    }

    /// The active view keeps the filters, and the layers if it kept them.
    pub fn update_view(&mut self) {
        let Some(at) = self.active() else { return };
        let (filters, look) = (self.view().filters.clone(), self.view().look);
        let saved = &mut self.views.get_mut().views[at];
        saved.filters = filters;
        saved.look = saved.look.map(|_| look);
    }

    pub fn rename_view(&mut self, id: &str, name: String) {
        if let Some(view) = self.views.get_mut().views.iter_mut().find(|view| view.id == id) {
            view.name = name;
        }
    }

    /// Deletes the active view; the filters stay.
    pub fn delete_view(&mut self) {
        if let Some(at) = self.active() {
            self.views.get_mut().views.remove(at);
            self.view.get_mut().active = None;
        }
    }
}
