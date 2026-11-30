//! The first-launch notice about the account of the apps Impulse works with. Nothing closes it but its two buttons.

use std::sync::Arc;

use client::Registry;
use gpui_kit::{App, Context, Entity, IntoElement, Render, Window};
use i18n::Arg;
use tweak_ui::{
    Role,
    widgets::{DialogHandle, Press, Size, Variant, button, dialog},
};

use crate::{
    settings::Settings,
    ui::{
        dialog::{card, message, show},
        key,
        text::{t, text, tf},
    },
};

pub struct Disclaimer {
    settings: Entity<Settings>,
    registry: Arc<Registry>,
    dialog: Option<DialogHandle>,
}

impl Disclaimer {
    pub fn new(settings: Entity<Settings>, registry: Arc<Registry>, window: &mut Window, cx: &mut Context<Self>) -> Self {
        // Accepted: the dialog goes.
        cx.observe_in(&settings, window, |view, _, window, cx| view.sync(window, cx)).detach();
        let mut disclaimer = Self { settings, registry, dialog: None };
        disclaimer.sync(window, cx);
        disclaimer
    }

    /// Not accepted yet, and some source has an account to speak of.
    pub fn is_open(&self, cx: &App) -> bool {
        !self.settings.read(cx).prefs().disclaimer_seen && !self.registry.account_names().is_empty()
    }

    /// The dialog is up while the notice is due.
    fn sync(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let has = self.dialog.as_ref().is_some_and(|handle| handle.is_open(cx));
        match (self.is_open(cx), has) {
            (true, false) => {
                let view = cx.entity();
                // Nothing runs before the notice is accepted: only its buttons end it.
                let notice =
                    dialog(t(cx, key::DISCLAIMER_TITLE), move |_, _, cx| card(t(cx, key::DISCLAIMER_TITLE), 560., None, view.clone(), cx))
                        .persistent();
                self.dialog = show(notice, window, cx);
            }
            (false, true) => {
                if let Some(handle) = &self.dialog {
                    handle.close(window, cx);
                }
            }
            _ => {}
        }
        cx.notify();
    }
}

/// The names of the sources with an account, for a text that speaks of them: no catalog text names a source.
pub(super) fn account_sources(registry: &Registry, cx: &App) -> String {
    registry.account_names().iter().map(|name| text(cx, name).to_string()).collect::<Vec<_>>().join(", ")
}

impl Render for Disclaimer {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let names = account_sources(&self.registry, cx);
        let buttons = [
            // Nothing runs before the notice is accepted, and the tray icon goes with the app.
            button("disclaimer-exit", t(cx, key::DISCLAIMER_EXIT), Variant::Outline, Role::Neutral, Size::Md, cx)
                .on_press(cx.listener(|_, _, _, cx| cx.quit())),
            button("disclaimer-accept", t(cx, key::DISCLAIMER_ACCEPT), Variant::Solid, Role::Accent, Size::Md, cx).on_press(cx.listener(
                |view, _, _, cx| {
                    view.settings.update(cx, |settings, cx| settings.edit(|prefs| prefs.disclaimer_seen = true, cx));
                },
            )),
        ];
        message(tf(cx, key::DISCLAIMER_BODY, &[("sources", Arg::Str(&names))]), buttons, cx)
    }
}
