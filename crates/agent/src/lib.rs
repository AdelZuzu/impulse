//! The game's process: find it, check what may enter it, load a DLL into it and start an export.
//! No handle crosses this boundary, so it can later run as a helper inside a Proton prefix.

mod elevated;
mod event;
mod exit;
mod handle;
mod image;
mod inject;
mod pause;
mod process;
mod trust;
mod unhook;

use anyhow::Result;
use model::{FailureKind, Process};

pub use elevated::{elevated, serve_elevated};
pub use event::signaled;
pub use exit::{Exit, exit};
pub use image::{Image, Program};
pub use pause::{idle, resume, suspend};
pub use process::{of, settled, wait, x64};
pub use trust::check as signed;

/// Loads `image` into `target` and starts `export` with a pointer to a copy of `arg`, which stays
/// in the target: the thread reads it after this returns. Returns once the thread runs; the DLL
/// stays mapped for the process's lifetime. `target` is checked against the opened process: a
/// reused pid must not receive the DLL. A process that denies us (a game run as administrator) is loaded by an
/// elevated copy of the host executable, once the user accepts UAC's prompt (`serve_elevated`).
pub fn load(target: &Process, image: &Image, export: &str, arg: &[u8]) -> Result<()> {
    let start = inject::export(image.path(), export)?;
    let Some(process) = open_or_elevate(target, image, Some((export, arg)))? else { return Ok(()) };
    inject::load_in(&process, target, image, start, arg)
}

/// Loads `image` into `target` like `load` and starts no export: for a DLL whose `DllMain` does the work. A process
/// that denies us is mapped by the elevated copy too.
pub fn map(target: &Process, image: &Image) -> Result<()> {
    let Some(process) = open_or_elevate(target, image, None)? else { return Ok(()) };
    inject::map_in(&process, target, image)
}

fn open_or_elevate(target: &Process, image: &Image, export: Option<(&str, &[u8])>) -> Result<Option<handle::Handle>> {
    match inject::open(target.pid) {
        Ok(process) => Ok(Some(process)),
        Err(denied) if process::marked(&denied, FailureKind::Protected) && elevated::can_elevate() => {
            elevated::load(target, image, export).map(|()| None)
        }
        Err(e) => Err(e),
    }
}
