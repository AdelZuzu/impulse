//! The question before a run on a build the trainer was not confirmed on: some mods may not work.

use client::library::{GameId, Support};
use gpui_kit::{Context, Entity, EventEmitter, IntoElement, Render, Window};
use tweak_ui::{
    Role,
    widgets::{DialogHandle, Press, Size, Variant, button},
};

use super::Runs;
use crate::{
    settings::Settings,
    ui::{
        dialog::{message, show, titled},
        key,
        text::t,
    },
};

/// The question closed: whoever drew it takes the focus back.
pub struct Closed;

pub struct Unconfirmed {
    runs: Entity<Runs>,
    settings: Entity<Settings>,
    /// The game asked about; it stays after the answer, until the next question replaces it.
    asking: Option<GameId>,
    dialog: Option<DialogHandle>,
}

impl EventEmitter<Closed> for Unconfirmed {}

impl Unconfirmed {
    pub fn new(runs: Entity<Runs>, settings: Entity<Settings>) -> Self {
        Self { runs, settings, asking: None, dialog: None }
    }

    /// LAUNCH: the run starts, after the question when the game's build is newer than the trainer's.
    pub fn launch(&mut self, game: GameId, support: Support, window: &mut Window, cx: &mut Context<Self>) {
        if support != Support::UpdatePending || self.settings.read(cx).prefs().skip_unconfirmed_warning {
            return self.runs.update(cx, |runs, cx| runs.start(game, cx));
        }
        self.asking = Some(game);
        let closed = cx.weak_entity();
        let question = titled(key::RUN_UNCONFIRMED_TITLE, 480., cx.entity(), cx).on_close(move |_, cx| {
            closed.update(cx, |_, cx| cx.emit(Closed)).ok();
        });
        self.dialog = show(question, window, cx);
    }

    /// Closes the question, and starts the run when the answer is to play.
    fn answer(&mut self, play: bool, window: &mut Window, cx: &mut Context<Self>) {
        let Some(handle) = self.dialog.as_ref().filter(|handle| handle.is_open(cx)) else { return };
        handle.close(window, cx);
        if let Some(game) = self.asking.clone().filter(|_| play) {
            self.runs.update(cx, |runs, cx| runs.start(game, cx));
        }
    }
}

impl Render for Unconfirmed {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let buttons = [
            button("unconfirmed-skip", t(cx, key::RUN_UNCONFIRMED_SKIP), Variant::Outline, Role::Neutral, Size::Md, cx).on_press(
                cx.listener(|view, _, window, cx| {
                    view.settings.update(cx, |settings, cx| settings.edit(|prefs| prefs.skip_unconfirmed_warning = true, cx));
                    view.answer(true, window, cx);
                }),
            ),
            button("unconfirmed-cancel", t(cx, key::RUN_UNCONFIRMED_CANCEL), Variant::Outline, Role::Neutral, Size::Md, cx)
                .on_press(cx.listener(|view, _, window, cx| view.answer(false, window, cx))),
            button("unconfirmed-play", t(cx, key::RUN_UNCONFIRMED_PLAY), Variant::Solid, Role::Accent, Size::Md, cx)
                .on_press(cx.listener(|view, _, window, cx| view.answer(true, window, cx))),
        ];
        message(t(cx, key::RUN_UNCONFIRMED_BODY), buttons, cx)
    }
}
