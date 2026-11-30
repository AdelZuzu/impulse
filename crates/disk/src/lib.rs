//! Files the app keeps between runs.

mod stored;

use std::{
    fs,
    path::Path,
    process,
    sync::atomic::{AtomicU32, Ordering},
};

use anyhow::{Context, Result};

pub use stored::{Stored, VERSION, read, write, write_json, write_versioned};

/// How `replace`'s temporary files start: a folder sweep leaves them alone.
pub const TEMP: &str = ".t-";

/// Writes through a temporary file, so a crash never leaves a half-written one.
pub fn replace(path: &Path, data: &[u8]) -> Result<()> {
    // Two writers of one path, in this process or another instance, must not share the temporary file.
    static NEXT: AtomicU32 = AtomicU32::new(0);
    let dir = path.parent().context("no folder to write in")?;
    fs::create_dir_all(dir).with_context(|| format!("create {}", dir.display()))?;
    // A short name of its own: a 255-character target still fits beside it.
    let tmp = dir.join(format!("{TEMP}{}-{}", process::id(), NEXT.fetch_add(1, Ordering::Relaxed)));
    let written = fs::write(&tmp, data)
        .with_context(|| format!("write {}", tmp.display()))
        .and_then(|()| fs::rename(&tmp, path).with_context(|| format!("replace {}", path.display())));
    if written.is_err() {
        let _ = fs::remove_file(&tmp);
    }
    written
}

/// Bytes under `path`, a file or a folder (blocking); what cannot be read counts as nothing.
pub fn size(path: &Path) -> u64 {
    let Ok(meta) = fs::symlink_metadata(path) else { return 0 };
    if !meta.is_dir() {
        return meta.len();
    }
    fs::read_dir(path).into_iter().flatten().flatten().map(|entry| size(&entry.path())).sum()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn replace_takes_a_long_name_and_leaves_no_temporary_file_when_it_fails() {
        let dir = std::env::temp_dir().join(format!("impulse-disk-replace-{}", process::id()));
        let _ = fs::remove_dir_all(&dir);
        fs::create_dir_all(&dir).unwrap();
        let long = dir.join(format!("{}.json", "a".repeat(250)));
        replace(&long, b"ok").unwrap();
        assert_eq!(fs::read(&long).unwrap(), b"ok");
        let blocked = dir.join("dir");
        fs::create_dir_all(&blocked).unwrap();
        assert!(replace(&blocked, b"data").is_err());
        assert!(fs::read_dir(&dir).unwrap().flatten().all(|e| !e.file_name().to_string_lossy().starts_with(TEMP)));
        fs::remove_dir_all(&dir).unwrap();
    }
}
