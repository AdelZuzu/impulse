//! Our dialogs over the kit's `Dialogs` host: it owns the scrim, the focus, Escape and the press beside the box.

use gpui_kit::{App, Div, ElementId, Entity, IntoElement, Render, SharedString, Stateful, Window, div, prelude::*, px};
use i18n::Key;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Dialog, DialogCard, DialogHandle, Dialogs, Press, Size, Variant, button, dialog, dialog_card, styled},
};

use super::{key, text::t};

/// Opens `dialog` over the window's others, hung from the top: Settings' tabs and the lists differ in height, and a
/// centered card would jump. None without a host (a window made without `Root`).
pub fn show(dialog: Dialog, window: &mut Window, cx: &mut App) -> Option<DialogHandle> {
    Dialogs::of(window, cx).map(|dialogs| dialogs.open(dialog.at_top(), window, cx))
}

/// A titled box `width` wide around `body`. With a `close` it has a ×; without, only the body's buttons end it.
pub fn card(title: impl Into<SharedString>, width: f32, close: Option<&DialogHandle>, body: impl IntoElement, cx: &App) -> DialogCard {
    let card = dialog_card().headed().title(title).w(px(width)).child(body);
    match close {
        Some(handle) => card.close_label(t(cx, key::CLOSE)).closable(handle),
        None => card,
    }
}

/// A dialog of `view`'s body under the fixed `title`, which is its name for assistive tech in the language it opens in.
pub fn titled<V: Render>(title: Key, width: f32, view: Entity<V>, cx: &App) -> Dialog {
    dialog(t(cx, title), move |handle, _, cx| card(t(cx, title), width, Some(handle), view.clone(), cx))
}

/// A dialog's body: `words` at reading size over `buttons` pressed to the right.
pub fn message(words: impl IntoElement, buttons: impl IntoIterator<Item = Stateful<Div>>, cx: &App) -> Div {
    let t = tokens(cx);
    div()
        .flex()
        .flex_col()
        .gap(t.u(5.))
        .p(t.u(5.))
        .child(styled(div(), Text::Body, t).child(words))
        .child(div().flex().justify_end().gap(t.u(2.5)).children(buttons))
}

/// A source's page: only a web address opens.
pub fn link(id: impl Into<ElementId>, label: SharedString, role: Role, url: &str, cx: &App) -> Stateful<Div> {
    let url = url.to_owned();
    button(id, label, Variant::Link, role, Size::Sm, cx).on_press(move |_, _, cx| {
        if url.starts_with("https://") || url.starts_with("http://") {
            cx.open_url(&url);
        }
    })
}
