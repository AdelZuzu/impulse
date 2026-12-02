//! A launcher's wrapper starts Impulse in a game's place: `--game <exe> [arguments]`. Impulse starts the game, so
//! the two share a Wine session, and ends with it.

use std::{
    env,
    path::PathBuf,
    process::{Child, Command},
};

use gpui_kit::App;

const GAME: &str = "--game";

pub struct Hosted {
    pub exe: PathBuf,
    game: std::io::Result<Child>,
}

impl Hosted {
    /// Starts the game named after the flag, in its folder, before anything can turn Impulse away: a second
    /// Impulse must not lose the game.
    pub fn start() -> Option<Self> {
        let mut args = env::args_os().skip(1);
        args.find(|arg| arg == GAME)?;
        let exe = PathBuf::from(args.next()?);
        let mut command = Command::new(&exe);
        command.args(args);
        if let Some(dir) = exe.parent().filter(|dir| !dir.as_os_str().is_empty()) {
            command.current_dir(dir);
        }
        Some(Self { game: command.spawn(), exe })
    }

    /// Quits Impulse when the game ends, as the wrapper's session does with it.
    pub fn quit_with_game(self, cx: &mut App) {
        let exit = match self.game {
            Ok(game) => agent::of(game.id()).and_then(|process| agent::exit(&[process]).ok()),
            Err(e) => {
                log::warn!("the game {} did not start: {e}", self.exe.display());
                return;
            }
        };
        let Some(exit) = exit else {
            log::warn!("the game {} cannot be watched; Impulse stays", self.exe.display());
            return;
        };
        cx.spawn(async move |cx| {
            exit.await;
            cx.update(|cx| cx.quit());
        })
        .detach();
    }
}
