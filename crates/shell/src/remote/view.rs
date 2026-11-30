//! The REMOTE PANEL dialog: the server on or off, its address and pairing QR code, the paired devices, what to check.

use std::sync::Arc;

use gpui_kit::{
    App, Bounds, ClipboardItem, Context, Entity, IntoElement, Render, Task, Window, black, canvas,
    component::{h_flex, scroll::ScrollableElement, v_flex},
    div, fill, point,
    prelude::*,
    px, size, white,
};
use i18n::{Arg, Key};
use qrcodegen::QrCode;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{DialogHandle, Press, Size, Variant, WithTip, button, hint, icon, icon_button, name, switch, text, tip},
};

use super::Remote;
use crate::{
    settings::{Settings, label, row},
    ui::{
        assets::Icon,
        dialog::{show, titled},
        flash::flash,
        key,
        text::{t, tf},
    },
};

/// A QR module's side, and the light border around the code, in modules.
const MODULE: f32 = 4.;
const QUIET: i32 = 4;

/// What keeps a phone out most often, in the order to check it.
const TIPS: [Key; 3] = [key::REMOTE_TIP_NETWORK, key::REMOTE_TIP_FIREWALL, key::REMOTE_TIP_ISOLATION];

pub struct RemoteView {
    remote: Entity<Remote>,
    settings: Entity<Settings>,
    dialog: Option<DialogHandle>,
    // The address was just copied; dropping it hides the confirmation.
    copied: Option<Task<()>>,
}

impl RemoteView {
    pub fn new(remote: Entity<Remote>, settings: Entity<Settings>, cx: &mut Context<Self>) -> Self {
        cx.observe(&remote, |_, _, cx| cx.notify()).detach();
        cx.observe(&settings, |_, _, cx| cx.notify()).detach();
        Self { remote, settings, dialog: None, copied: None }
    }

    pub fn serving(&self, cx: &App) -> bool {
        self.remote.read(cx).link().is_some()
    }

    pub fn open(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        if self.dialog.as_ref().is_some_and(|handle| handle.is_open(cx)) {
            return;
        }
        self.dialog = show(titled(key::REMOTE, 560., cx.entity(), cx), window, cx);
    }

    pub fn close(&self, window: &mut Window, cx: &mut App) {
        if let Some(handle) = &self.dialog {
            handle.close(window, cx);
        }
    }
}

impl Render for RemoteView {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let (remote, on, tk) = (self.remote.read(cx), self.settings.read(cx).prefs().remote, tokens(cx));
        let switch = switch("remote-switch", t(cx, key::REMOTE_SWITCH), on, cx).on_press(
            cx.listener(move |view, _, _, cx| view.settings.update(cx, |settings, cx| settings.edit(|prefs| prefs.remote = !on, cx))),
        );
        let copied = self.copied.is_some();
        let pairing = remote.link().map(|(link, qr)| {
            // The tip stays the same: only the glyph confirms.
            let (said, copy) = (t(cx, key::REMOTE_COPY), link.clone());
            let glyph = match copied {
                true => icon(Icon::Check.path(), 14., tk.color.accent.ink),
                false => icon(Icon::Copy.path(), 14., tk.color.text_3),
            };
            let copier = icon_button("remote-copy", said.clone(), glyph, 28., cx)
                .border_1()
                .border_color(tk.color.stroke_2)
                .on_press(cx.listener(move |view, _, _, cx| {
                    cx.write_to_clipboard(ClipboardItem::new_string(copy.to_string()));
                    view.copied = Some(flash(cx, |view: &mut Self| view.copied = None));
                }))
                .tip(tip(said));
            h_flex().gap(tk.u(4.5)).py(tk.u(3.5)).border_b_1().border_color(tk.color.stroke_1).children(qr.map(code)).child(
                v_flex()
                    .flex_1()
                    .min_w_0()
                    .gap(tk.u(3.))
                    .child(label(t(cx, key::REMOTE_ADDRESS), t(cx, key::REMOTE_ADDRESS_HINT), cx))
                    .child(h_flex().gap(tk.u(2.5)).child(text(Text::Code, link, cx).min_w_0().text_color(tk.color.text_1)).child(copier)),
            )
        });
        let devices = remote.devices().iter().map(|device| {
            let id = device.id;
            let who = match device.name.is_empty() {
                true => t(cx, key::REMOTE_UNKNOWN_DEVICE),
                false => device.name.clone().into(),
            };
            let revoke = button(("revoke", id as usize), t(cx, key::REMOTE_REVOKE), Variant::Outline, Role::Neutral, Size::Sm, cx)
                .on_press(cx.listener(move |view, _, _, cx| view.remote.update(cx, |remote, cx| remote.revoke(id, cx))));
            row(who, tf(cx, key::REMOTE_DEVICE, &[("number", Arg::Num(f64::from(id)))]), cx).child(revoke)
        });
        let tips = TIPS.map(|tip| {
            h_flex()
                .items_start()
                .gap(tk.u(2.5))
                .child(div().size(px(4.)).flex_none().mt(px(6.)).bg(tk.color.accent.base))
                .child(hint(t(cx, tip), cx).flex_1().min_w_0())
        });
        let note = |key: Key, tone, pad: f32| text(Text::Meta, t(cx, key), cx).py(tk.u(pad)).text_color(tone);
        let body = v_flex()
            .px(tk.u(4.5))
            .py(tk.u(2.5))
            .child(row(t(cx, key::REMOTE_SWITCH), t(cx, key::REMOTE_HINT), cx).child(switch))
            .children(pairing)
            .when(remote.failed(), |body| body.child(note(key::REMOTE_FAILED, tk.color.warning.ink, 2.5)))
            .when(on, |body| {
                body.child(
                    v_flex()
                        .gap(tk.u(2.))
                        .py(tk.u(3.5))
                        .border_b_1()
                        .border_color(tk.color.stroke_1)
                        .child(name(t(cx, key::REMOTE_TIPS), cx))
                        .children(tips),
                )
            })
            .child(row(t(cx, key::REMOTE_DEVICES), t(cx, key::REMOTE_DEVICES_HINT), cx))
            .children(devices)
            .when(remote.devices().is_empty(), |body| body.child(note(key::REMOTE_NO_DEVICES, tk.color.text_3, 2.5)))
            .child(note(key::REMOTE_TRUST, tk.color.warning.ink, 3.5));
        div().id("remote-page").overflow_y_scrollbar().child(body)
    }
}

/// Dark modules on a light square (some phone cameras read no inverted code), painted: one quad each.
fn code(qr: Arc<QrCode>) -> impl IntoElement {
    let side = (qr.size() + 2 * QUIET) as f32 * MODULE;
    canvas(
        |_, _, _| (),
        move |bounds, _, window, _| {
            window.paint_quad(fill(bounds, white()));
            for (x, y) in (0..qr.size()).flat_map(|y| (0..qr.size()).map(move |x| (x, y))).filter(|&(x, y)| qr.get_module(x, y)) {
                let at = point(bounds.left() + px((x + QUIET) as f32 * MODULE), bounds.top() + px((y + QUIET) as f32 * MODULE));
                window.paint_quad(fill(Bounds::new(at, size(px(MODULE), px(MODULE))), black()));
            }
        },
    )
    .size(px(side))
    .flex_none()
}
