use client::library::GameId;

/// What `app` knows of administrator rights: a game run as administrator is attached only by an Impulse that runs as one.
pub struct Elevation {
    /// Impulse runs as administrator.
    pub elevated: bool,
    /// The game whose launch a restart as administrator continues.
    pub resume: Option<GameId>,
    /// Starts Impulse again as administrator to launch `game` (blocking: UAC's prompt); `false` when the user declined.
    pub restart: fn(&GameId) -> anyhow::Result<bool>,
}
