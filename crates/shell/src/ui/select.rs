//! A select's trigger for the kit's `Dropdown`, as every field of Settings is: darkened a little, its text as `shown`.

use gpui_kit::{App, Div, ElementId, SharedString, Stateful, Styled};
use tweak_ui::widgets::select;

use super::input::{shown, tint};

pub fn select_face(id: impl Into<ElementId>, label: impl Into<SharedString>, cx: &App) -> Stateful<Div> {
    let (size, weight) = shown(cx);
    select(id, label, cx).bg(tint(cx)).text_size(size).font_weight(weight)
}
