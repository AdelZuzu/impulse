//! A select's trigger for the kit's `Dropdown`: the current label and a chevron, in a frame.

use gpui_kit::{App, Div, ElementId, InteractiveElement, ParentElement, SharedString, Stateful, Styled, px};
use tweak_ui::{
    Text, tokens,
    widgets::{frame, icon, text},
};

use super::{
    assets::Icon,
    input::{shown, tint},
};

pub fn select_face(id: impl Into<ElementId>, label: impl Into<SharedString>, cx: &App) -> Stateful<Div> {
    let t = tokens(cx);
    let (size, weight) = shown(cx);
    frame(cx)
        .id(id)
        .bg(tint(cx))
        .h(px(30.))
        .flex()
        .items_center()
        .justify_between()
        .gap(t.u(2.))
        .px(t.u(2.5))
        .cursor_pointer()
        .child(text(Text::Field, label, cx).text_size(size).font_weight(weight).min_w_0().overflow_hidden())
        .child(icon(Icon::ChevronDown.path(), 11., t.color.text_3))
}
