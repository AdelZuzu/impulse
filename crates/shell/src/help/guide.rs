//! The runner's side of the app: what holds, the way to the page, the texts.

use gpui_kit::{App, Entity, SharedString, Window};
use tweak_ui::tour::{Fact, Guide, Route, Says};

use super::tours::{self, MAIN, MODS, NO_MODS, NO_REMOTE};
use crate::{
    library::Library,
    trainer::Trainers,
    ui::{key, text::t},
};

pub(super) struct Bridge<Main> {
    pub library: Entity<Library>,
    pub trainers: Entity<Trainers>,
    pub remote: bool,
    /// Closes what lies over the page: `Page`'s to know.
    pub main: Main,
}

impl<Main> Bridge<Main> {
    fn mods(&self, cx: &App) -> bool {
        let game = self.library.read(cx).opened();
        game.and_then(|game| self.trainers.read(cx).sheet(&game.id)).is_some_and(|sheet| !sheet.cheats.is_empty())
    }
}

impl<Main: Fn(&mut Window, &mut App) + 'static> Guide for Bridge<Main> {
    fn holds(&self, fact: Fact, cx: &App) -> bool {
        match fact {
            MODS => self.mods(cx),
            NO_MODS => !self.mods(cx),
            NO_REMOTE => !self.remote,
            _ => false,
        }
    }

    fn go(&self, route: Route, window: &mut Window, cx: &mut App) {
        if route == MAIN {
            (self.main)(window, cx);
        }
    }

    fn says(&self, says: Says, cx: &App) -> SharedString {
        let key = match says {
            Says::Title(tour) => tours::title(tour),
            Says::Step(tour, step) => tours::step(tour, step),
            Says::Next => Some(key::TOUR_NEXT),
            Says::Done => Some(key::TOUR_DONE),
            Says::Back => Some(key::TOUR_BACK),
            Says::Skip => Some(key::TOUR_SKIP),
            Says::Exit => Some(key::TOUR_EXIT),
            Says::Missing => Some(key::TOUR_MISSING),
        };
        key.map(|key| t(cx, key)).unwrap_or_default()
    }
}
