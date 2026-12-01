//! What a tour points at, a const per target: a view wraps its element in `tweak_ui::widgets::anchor` and knows no tour.

use tweak_ui::widgets::Anchor;

pub const SEARCH: Anchor = Anchor::new("search");
/// The sidebar's ADD GAME.
pub const ADD: Anchor = Anchor::new("add");
pub const LOG: Anchor = Anchor::new("log");
/// The first cheat's hotkey caps.
pub const CAP: Anchor = Anchor::new("cap");
/// The hotkeys' state in the status bar.
pub const HOTKEYS: Anchor = Anchor::new("hotkeys");
pub const SETTINGS: Anchor = Anchor::new("settings");
pub const REMOTE: Anchor = Anchor::new("remote");
/// The status bar's links: GitHub, Discord, a bug report, support.
pub const LINKS: Anchor = Anchor::new("links");
pub const HELP: Anchor = Anchor::new("help");
