use std::path::PathBuf;

use client::library::GameId;

/// The game a start continues, as `app` names it.
pub enum Pending {
    /// By id: a restart as administrator.
    Game(GameId),
    /// By its executable: a launcher's wrapper started Impulse in the game's place; the library says which game it is.
    Exe(PathBuf),
}

/// What `app` knows of administrator rights: a game run as administrator is attached only by an Impulse that runs as one.
pub struct Elevation {
    /// Impulse runs as administrator.
    pub elevated: bool,
    /// The game a restart as administrator, or a game hosted by Impulse, starts once the library lists it.
    pub resume: Option<Pending>,
    /// Starts Impulse again as administrator to launch `game` (blocking: UAC's prompt); `false` when the user declined.
    pub restart: fn(&GameId) -> anyhow::Result<bool>,
}
