//! A corner menu's parts, the map's and the HUD's: a section's title, a row with a name and its control.

use gpui_kit::{App, Div, IntoElement, SharedString, component::h_flex, prelude::*, px};
use i18n::Key;
use tweak_ui::{Text, tokens, widgets::text};

use super::text::t;

pub fn menu_title(label: Key, cx: &App) -> impl IntoElement + use<> {
    let tk = tokens(cx);
    text(Text::Meta, t(cx, label), cx).px(tk.u(2.5)).pt(tk.u(2.)).pb(tk.u(1.)).text_color(tk.color.text_3)
}

pub fn menu_row(name: SharedString, control: impl IntoElement, cx: &App) -> Div {
    let tk = tokens(cx);
    h_flex()
        .h(px(30.))
        .px(tk.u(2.5))
        .gap(tk.u(2.5))
        .justify_between()
        .child(text(Text::Body, name, cx).min_w_0().text_color(tk.color.text_2))
        .child(control)
}
