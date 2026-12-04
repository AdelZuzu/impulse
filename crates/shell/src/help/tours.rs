//! The tours and the answers, as data: steps over the views' anchors and the texts the search reads.

use i18n::Key;
use tweak_ui::tour::{Fact, Look, Route, Side, Step, Tour};

use crate::ui::{anchor, key};

/// The page with nothing over it: where HELP's tours start.
pub const MAIN: Route = Route("main");
/// The big map, its menu closed and its sidebar shown: the user is there already.
pub const MAP: Route = Route("map");
/// The open game shows its mods, the first with its caps.
pub const MODS: Fact = Fact("mods");
pub const NO_MODS: Fact = Fact("no-mods");
/// A build without the remote panel.
pub const NO_REMOTE: Fact = Fact("no-remote");
/// The map's `⋯` has no PIN HERE: the trainer does not place the player on it.
pub const NO_PIN_HERE: Fact = Fact("no-pin-here");

pub static ONBOARDING: Tour = Tour {
    id: "onboarding",
    start: MAIN,
    look: Look::NONE,
    steps: &[
        Step::show("search", anchor::SEARCH),
        Step::show("add", anchor::ADD).side(Side::Top),
        // Early: a tour skipped later still showed where Discord and support are.
        Step::show("links", anchor::LINKS).side(Side::Top),
        Step::show("log", anchor::LOG).side(Side::Top),
        Step::show("hotkey", anchor::CAP).skip_if(NO_MODS),
        Step::show("hotkeys", anchor::HOTKEYS).side(Side::Top).skip_if(MODS),
        Step::show("settings", anchor::SETTINGS),
        Step::show("remote", anchor::REMOTE).skip_if(NO_REMOTE),
        Step::show("help", anchor::HELP),
    ],
};

/// The map's, from its first showing and its `⋯`; it ends inside `⋯`, whose rows people miss.
pub static MAP_TOUR: Tour = Tour {
    id: "map",
    start: MAP,
    look: Look::NONE,
    steps: &[
        Step::show("view", anchor::MAP_VIEW).side(Side::Right),
        Step::show("menus", anchor::MAP_TREE).side(Side::Right),
        Step::show("layers", anchor::MAP_LAYERS).side(Side::Left),
        Step::press("more", anchor::MAP_MORE).side(Side::Left).next(),
        Step::show("pin-here", anchor::MAP_PIN_HERE).side(Side::Left).skip_if(NO_PIN_HERE),
        Step::show("packs", anchor::MAP_DATA).side(Side::Left),
        Step::show("again", anchor::MAP_TOUR).side(Side::Left),
    ],
};

/// A tour's title, the words HELP's search finds it by (none: HELP does not list it), a text per step.
pub struct Guided {
    pub tour: &'static Tour,
    pub title: Key,
    pub keywords: Option<Key>,
    pub steps: &'static [(&'static str, Key)],
}

pub static TOURS: [Guided; 2] = [
    Guided {
        tour: &ONBOARDING,
        title: key::TOUR_ONBOARDING,
        keywords: Some(key::TOUR_ONBOARDING_KEYWORDS),
        steps: &[
            ("search", key::TOUR_ONBOARDING_SEARCH),
            ("add", key::TOUR_ONBOARDING_ADD),
            ("links", key::TOUR_ONBOARDING_LINKS),
            ("log", key::TOUR_ONBOARDING_LOG),
            ("hotkey", key::TOUR_ONBOARDING_HOTKEY),
            ("hotkeys", key::TOUR_ONBOARDING_HOTKEYS),
            ("settings", key::TOUR_ONBOARDING_SETTINGS),
            ("remote", key::TOUR_ONBOARDING_REMOTE),
            ("help", key::TOUR_ONBOARDING_HELP),
        ],
    },
    Guided {
        tour: &MAP_TOUR,
        title: key::TOUR_MAP,
        keywords: None,
        steps: &[
            ("view", key::TOUR_MAP_VIEW),
            ("menus", key::TOUR_MAP_MENUS),
            ("layers", key::TOUR_MAP_LAYERS),
            ("more", key::TOUR_MAP_MORE),
            ("pin-here", key::TOUR_MAP_PIN_HERE),
            ("packs", key::TOUR_MAP_PACKS),
            ("again", key::TOUR_MAP_AGAIN),
        ],
    },
];

pub struct Answer {
    pub title: Key,
    pub body: Key,
    pub keywords: Key,
}

pub static ANSWERS: [Answer; 3] = [
    Answer { title: key::ANSWER_MISSING_GAME, body: key::ANSWER_MISSING_GAME_BODY, keywords: key::ANSWER_MISSING_GAME_KEYWORDS },
    Answer { title: key::ANSWER_HOTKEYS, body: key::ANSWER_HOTKEYS_BODY, keywords: key::ANSWER_HOTKEYS_KEYWORDS },
    Answer { title: key::ANSWER_OVERLAY, body: key::ANSWER_OVERLAY_BODY, keywords: key::ANSWER_OVERLAY_KEYWORDS },
];

fn guided(tour: &str) -> Option<&'static Guided> {
    TOURS.iter().find(|guided| guided.tour.id == tour)
}

pub fn title(tour: &str) -> Option<Key> {
    guided(tour).map(|guided| guided.title)
}

pub fn step(tour: &str, step: &str) -> Option<Key> {
    guided(tour)?.steps.iter().find(|(id, _)| *id == step).map(|&(_, text)| text)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_step_has_its_text_and_every_text_a_step() {
        for guided in &TOURS {
            let ids: Vec<_> = guided.tour.steps.iter().map(|step| step.id).collect();
            assert_eq!(ids, guided.steps.iter().map(|&(id, _)| id).collect::<Vec<_>>(), "{}", guided.tour.id);
        }
    }
}
