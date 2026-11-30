//! The user's preferences in `settings.json` and the look in `theme.json`, kept here alone, and the Settings dialog.

mod advanced;
mod appearance;
mod folder_rows;
mod folders;
mod fonts;
mod look;
mod look_fields;
mod view;

use std::{
    collections::{BTreeMap, BTreeSet},
    path::{Path, PathBuf},
    sync::Arc,
};

use gpui_kit::{App, Context, Entity};
use i18n::Language;
use serde::{Deserialize, Serialize};
use sound::Cue;
use tweak_theme::{Knobs, Overrides, Patch};
use tweak_ui::{Words, set_words};

use client::{
    Registry,
    library::GameId,
    looks::{Looks, Refused},
    storage::{Paths, Stored},
};
pub(super) use folders::Folders;
use folders::Shown;
pub(super) use view::{Looked, SettingsView, Tabs, label, row};

use super::{
    sources::{Sources, SourcesChanged},
    ui::{
        Look as Drawn, key,
        text::{Texts, t},
    },
};
use look::Look;

/// The leading item of a sidebar row.
#[derive(Clone, Copy, Default, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Lead {
    Number,
    #[default]
    Thumbnail,
}

/// Where the map and session panels sit.
#[derive(Clone, Copy, Default, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum Panels {
    /// In a row over the cheat list.
    #[default]
    Top,
    /// In a column beside it.
    Side,
}

/// The cues that play, and the WAV the user chose for a cue in place of its tone. A slider and a number fire
/// on every step of a drag, so they start off.
#[derive(Serialize, Deserialize)]
#[serde(default)]
pub struct Sounds {
    on: BTreeSet<Cue>,
    files: BTreeMap<Cue, PathBuf>,
}

impl Default for Sounds {
    fn default() -> Self {
        Self { on: BTreeSet::from([Cue::ToggleOn, Cue::ToggleOff, Cue::Button, Cue::Selection]), files: BTreeMap::new() }
    }
}

impl Sounds {
    pub fn plays(&self, cue: Cue) -> bool {
        self.on.contains(&cue)
    }

    pub fn set(&mut self, cue: Cue, on: bool) {
        if on {
            self.on.insert(cue);
        } else {
            self.on.remove(&cue);
        }
    }

    pub fn file(&self, cue: Cue) -> Option<&Path> {
        self.files.get(&cue).map(PathBuf::as_path)
    }

    pub fn set_file(&mut self, cue: Cue, file: Option<PathBuf>) {
        match file {
            Some(file) => self.files.insert(cue, file),
            None => self.files.remove(&cue),
        };
    }
}

#[derive(Default, Serialize, Deserialize)]
#[serde(default)]
pub struct Prefs {
    /// The accent an older build kept by name, until it is in `theme.json`.
    #[serde(skip_serializing_if = "String::is_empty")]
    accent: String,
    pub lead: Lead,
    pub panels: Panels,
    /// Off, the default: the game's art shows behind its title.
    pub no_banner: bool,
    pub game: Option<GameId>,
    /// Off, the default: the close button hides Impulse in the tray.
    pub quit_on_close: bool,
    /// Screenshots, recordings and streams show no Impulse window.
    pub hide_from_capture: bool,
    /// A shipped language's tag; `None` or an unknown one means the system's.
    pub language: Option<String>,
    /// The remote panel's server listens; off by default.
    pub remote: bool,
    /// The first-launch notice about the account data was accepted.
    pub disclaimer_seen: bool,
    /// The overlay no longer asks about an exclusive fullscreen game.
    pub skip_exclusive_warning: bool,
    /// LAUNCH no longer asks about a build newer than the trainer's.
    pub skip_unconfirmed_warning: bool,
    /// IN-GAME: the HUD draws inside the game's frame where its source can. Off, the default: over the game.
    pub overlay_in_game: bool,
    /// On, Impulse does not look for a new version by itself; CHECK NOW still does.
    pub no_update_check: bool,
    pub update_channel: updater::Channel,
    /// A release feed in place of the project's own: whoever runs it publishes what Impulse installs.
    pub update_feed: Option<String>,
    pub cues: Sounds,
}

impl Prefs {
    /// The language the user picked, if it ships.
    pub fn chosen(&self) -> Option<Language> {
        self.language.as_deref().and_then(Language::find)
    }

    pub fn language(&self) -> Language {
        self.chosen().unwrap_or_else(Language::system)
    }
}

pub struct Settings {
    prefs: Stored<Prefs>,
    look: Look,
    /// The sources' catalogs, for each language's `Texts`.
    registry: Arc<Registry>,
}

impl Settings {
    pub fn new(paths: &Paths, registry: Arc<Registry>, sources: &Entity<Sources>, cx: &mut Context<Self>) -> Self {
        // A source's catalogs come and go with it; the language stays.
        cx.subscribe(sources, |settings, _, _: &SourcesChanged, cx| {
            cx.set_global(Texts::new(settings.prefs.language(), &settings.registry.texts()));
            cx.refresh_windows();
        })
        .detach();
        let mut prefs = Stored::<Prefs>::load(paths.settings());
        let (look, moved) = Look::open(paths, &prefs.accent, cx);
        if moved && !prefs.accent.is_empty() {
            prefs.edit(|prefs| prefs.accent.clear());
        }
        let settings = Self { prefs, look, registry };
        settings.apply(cx);
        settings
    }

    pub fn prefs(&self) -> &Prefs {
        &self.prefs
    }

    /// Changes the prefs and saves them.
    pub fn edit(&mut self, change: impl FnOnce(&mut Prefs), cx: &mut Context<Self>) {
        self.prefs.edit(change);
        self.apply(cx);
        cx.notify();
    }

    /// A knob changed: drawn at once, written once it settles.
    pub fn tweak(&mut self, edit: impl FnOnce(&mut Knobs), cx: &mut Context<Self>) {
        self.look.tweak(edit, cx);
        Self::looked(cx);
    }

    /// A built-in preset, the user's keys dropped.
    pub fn pick(&mut self, preset: &str, cx: &mut Context<Self>) {
        self.look.pick(preset, cx);
        Self::looked(cx);
    }

    /// A theme file pasted; anything but one changes nothing.
    pub fn paste(&mut self, json: &str, cx: &mut Context<Self>) {
        self.look.paste(json, cx);
        Self::looked(cx);
    }

    pub fn colors(&self, cx: &App) -> Overrides {
        self.look.colors(cx)
    }

    /// A color set by hand (`overrides`' `slot`), or `None` back to the derived one.
    pub fn recolor(&mut self, slot: &str, color: Option<u32>, cx: &mut Context<Self>) {
        self.look.recolor(slot, color, cx);
        Self::looked(cx);
    }

    /// A knob back to what its preset and language give.
    pub fn forget(&mut self, key: &str, cx: &mut Context<Self>) {
        self.look.forget(key, cx);
        Self::looked(cx);
    }

    pub fn looks(&self) -> &Looks {
        self.look.looks()
    }

    /// The look on screen kept as `name`.
    pub fn save_look(&mut self, name: &str, cx: &mut Context<Self>) -> Result<(), Refused> {
        let saved = self.look.save(name, cx);
        cx.notify();
        saved
    }

    pub fn load_look(&mut self, id: u32, cx: &mut Context<Self>) {
        self.look.load(id, cx);
        Self::looked(cx);
    }

    pub fn remove_look(&mut self, id: u32, cx: &mut Context<Self>) {
        self.look.remove(id);
        cx.notify();
    }

    pub fn rename_look(&mut self, id: u32, name: &str, cx: &mut Context<Self>) -> Result<(), Refused> {
        let renamed = self.look.rename(id, name);
        cx.notify();
        renamed
    }

    fn looked(cx: &mut Context<Self>) {
        cx.set_global(Drawn);
        cx.notify();
    }

    fn apply(&self, cx: &mut App) {
        let language = self.prefs.language();
        if cx.try_global::<Texts>().is_none_or(|texts| texts.language() != language) {
            cx.set_global(Texts::new(language, &self.registry.texts()));
            gpui_kit::component::set_locale(language.tag);
            let words = Words { off: t(cx, key::OFF), on: t(cx, key::ON), decrease: t(cx, key::DECREASE), increase: t(cx, key::INCREASE) };
            set_words(cx, words);
            tweak_ui::look::set_defaults(cx, fonts(language));
            cx.set_global(Drawn);
            // Cached views draw again only when refreshed.
            cx.refresh_windows();
        }
    }
}

/// The language's fallbacks, and its font where the presets' fonts lack its script: a font the user chose still wins.
fn fonts(language: Language) -> Patch {
    let mut patch = Patch::new();
    patch.insert("fallbacks".into(), language.fallbacks.to_vec().into());
    if let Some(font) = language.fonts.first().filter(|_| language.is_cyrillic() || language.is_cjk()) {
        patch.insert("font".into(), (*font).into());
    }
    patch
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn missing_fields_mean_the_defaults_and_a_moved_accent_is_no_longer_written() {
        let mut prefs: Prefs = serde_json::from_str(r#"{"accent":"CYAN","lead":"number"}"#).unwrap();
        assert!(prefs.accent == "CYAN" && prefs.lead == Lead::Number && prefs.panels == Panels::Top);
        assert!(serde_json::to_string(&prefs).unwrap().contains("CYAN"), "kept until the theme holds it");
        prefs.accent.clear();
        assert!(!serde_json::to_string(&prefs).unwrap().contains("accent"));
    }

    #[test]
    fn sounds_start_on_for_the_cues_that_do_not_repeat_and_use_their_own_tone() {
        let prefs: Prefs = serde_json::from_str("{}").unwrap();
        let plays = Cue::ALL.map(|cue| prefs.cues.plays(cue));
        assert_eq!(plays, [true, true, false, false, true, true]);
        assert!(Cue::ALL.iter().all(|&cue| prefs.cues.file(cue).is_none()));
        assert!(!prefs.disclaimer_seen && !prefs.skip_exclusive_warning);
    }

    #[test]
    fn a_saved_choice_of_cues_replaces_the_defaults_and_keeps_its_files() {
        let json = r#"{"cues":{"on":["slider"],"files":{"slider":"C:\\clicks\\tick.wav"}}}"#;
        let mut prefs: Prefs = serde_json::from_str(json).unwrap();
        assert!(prefs.cues.plays(Cue::Slider) && !prefs.cues.plays(Cue::ToggleOn));
        assert_eq!(prefs.cues.file(Cue::Slider), Some(Path::new(r"C:\clicks\tick.wav")));
        prefs.cues.set_file(Cue::Slider, None);
        prefs.cues.set(Cue::Slider, false);
        assert_eq!(serde_json::to_string(&prefs.cues).unwrap(), r#"{"on":[],"files":{}}"#);
    }

    #[test]
    fn the_array_an_older_build_saved_as_sounds_is_ignored() {
        let prefs: Prefs = serde_json::from_str(r#"{"sounds":["toggle"]}"#).unwrap();
        assert!(prefs.cues.plays(Cue::Button));
    }
}
