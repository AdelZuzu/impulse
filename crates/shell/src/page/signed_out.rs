//! The notice that no source could sign in: its app is not installed, not signed in, or not reachable.
//! Unlike the disclaimer it can be closed; the header keeps saying so.

use std::sync::Arc;

use client::Registry;
use gpui_kit::{App, Context, Entity, IntoElement, Render, Window, component::v_flex, prelude::*};
use i18n::Arg;
use model::FailureKind;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{DialogHandle, Press, Size, Variant, button, text},
};

use super::disclaimer::{Disclaimer, account_sources};
use crate::{
    about::Link,
    account::Account,
    ui::{
        dialog::{message, show, titled},
        key,
        text::{failed, t, tf},
    },
};

pub struct SignedOut {
    account: Entity<Account>,
    disclaimer: Entity<Disclaimer>,
    registry: Arc<Registry>,
    // Closed by the user, until the next start.
    dismissed: bool,
    dialog: Option<DialogHandle>,
}

impl SignedOut {
    pub fn new(
        account: Entity<Account>,
        disclaimer: Entity<Disclaimer>,
        registry: Arc<Registry>,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) -> Self {
        cx.observe_in(&account, window, |view, _, window, cx| view.sync(window, cx)).detach();
        // The disclaimer comes first: this one shows when it is accepted.
        cx.observe_in(&disclaimer, window, |view, _, window, cx| view.sync(window, cx)).detach();
        let mut notice = Self { account, disclaimer, registry, dismissed: false, dialog: None };
        notice.sync(window, cx);
        notice
    }

    pub fn is_open(&self, cx: &App) -> bool {
        !self.dismissed && self.account.read(cx).signed_out() && !self.disclaimer.read(cx).is_open(cx)
    }

    /// A sign-in is under way: the notice may yet come.
    pub fn pending(&self, cx: &App) -> bool {
        !self.dismissed && self.account.read(cx).trying()
    }

    /// The dialog is up while the notice is due.
    fn sync(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let has = self.dialog.as_ref().is_some_and(|handle| handle.is_open(cx));
        match (self.is_open(cx), has) {
            (true, false) => {
                let closed = cx.weak_entity();
                let notice = titled(key::SIGNED_OUT_TITLE, 560., cx.entity(), cx).on_close(move |_, cx| {
                    closed
                        .update(cx, |view, cx| {
                            // Still due: the user closed it; else it went as its cause did. The notice waiting behind hears both.
                            view.dismissed |= view.is_open(cx);
                            cx.notify();
                        })
                        .ok();
                });
                self.dialog = show(notice, window, cx);
            }
            (false, true) => self.close(window, cx),
            _ => {}
        }
        cx.notify();
    }

    fn close(&self, window: &mut Window, cx: &mut App) {
        if let Some(handle) = &self.dialog {
            handle.close(window, cx);
        }
    }

    fn retry(&mut self, cx: &mut Context<Self>) {
        self.account.update(cx, |account, cx| account.reload(cx));
    }
}

impl Render for SignedOut {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let names = account_sources(&self.registry, cx);
        // The missing runtime is a cause of its own: the body says so and the download is one press away.
        let no_browser = self.account.read(cx).failure().is_some_and(|failure| failure.kind == FailureKind::NoBrowser);
        let mut buttons =
            vec![button("signed-out-close", t(cx, key::SIGNED_OUT_CLOSE), Variant::Outline, Role::Neutral, Size::Md, cx).on_press(
                cx.listener(|view, _, window, cx| {
                    view.dismissed = true;
                    view.close(window, cx);
                }),
            )];
        if no_browser {
            buttons.push(
                button("signed-out-get-browser", t(cx, key::SIGNED_OUT_GET_BROWSER), Variant::Outline, Role::Neutral, Size::Md, cx)
                    .on_press(|_, _, cx| Link::WebView2.open(cx)),
            );
        }
        buttons.push(
            button("signed-out-retry", t(cx, key::SIGNED_OUT_RETRY), Variant::Solid, Role::Accent, Size::Md, cx)
                .on_press(cx.listener(|view, _, _, cx| view.retry(cx))),
        );
        // A retry that fails again changes nothing else: the line shows it was tried.
        let account = self.account.read(cx);
        let status = match (account.trying(), account.failure()) {
            (true, _) => Some((t(cx, key::SIGNED_OUT_TRYING), tk.color.text_3)),
            (false, Some(_)) if no_browser => None,
            (false, Some(failure)) => Some((failed(cx, key::SIGNED_OUT_WHY, failure), tk.color.warning.ink)),
            (false, None) => None,
        };
        let about = if no_browser { key::SIGNED_OUT_NO_BROWSER } else { key::SIGNED_OUT_BODY };
        let body = v_flex()
            .gap(tk.u(3.))
            .child(tf(cx, about, &[("sources", Arg::Str(&names))]))
            .children(status.map(|(line, color)| text(Text::Body, line, cx).text_color(color)));
        message(body, buttons, cx)
    }
}
