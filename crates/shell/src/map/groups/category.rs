//! NEW CATEGORY and EDIT CATEGORY: a category of the user's, its name and color.

use std::rc::Rc;

use client::map::state::{OwnCategory, PALETTE};
use gpui_kit::{
    App, Context, Entity, IntoElement, Render, Subscription, Window,
    component::{
        h_flex,
        input::{InputEvent, InputState},
        v_flex,
    },
    prelude::*,
};
use tweak_ui::{
    Role, tokens,
    widgets::{DialogHandle, Press, Size, Variant, button, eyebrow, text_field},
};

use super::swatches;
use crate::{
    map::board::{Board, Target},
    ui::{
        dialog::{show, titled},
        input::input,
        key,
        text::t,
    },
};

const WIDTH: f32 = 360.;

pub struct CategoryEditor {
    board: Entity<Board>,
    target: Target,
    /// My map's category it changes; `None`, it makes one.
    category: Option<Rc<str>>,
    name: Entity<InputState>,
    color: u32,
    dialog: Option<DialogHandle>,
    _typed: Subscription,
}

impl CategoryEditor {
    pub fn new(board: Entity<Board>, target: Target, window: &mut Window, cx: &mut Context<Self>) -> Self {
        let (name, named) = input(key::MAP_GROUP_NAME, window, cx);
        let typed = cx.subscribe_in(&name, window, |editor, _, event: &InputEvent, window, cx| match event {
            InputEvent::PressEnter { .. } => editor.keep(window, cx),
            _ => cx.notify(),
        });
        let color = PALETTE[board.read(cx).layers.categories.len() % PALETTE.len()];
        Self { board, target, category: None, name, color, dialog: None, _typed: Subscription::join(typed, named) }
    }

    /// EDIT CATEGORY of My map's `category`, as it is.
    pub fn edit(board: Entity<Board>, target: Target, category: OwnCategory, window: &mut Window, cx: &mut Context<Self>) -> Self {
        let mut editor = Self::new(board, target, window, cx);
        editor.name.update(cx, |name, cx| name.set_value(category.name, window, cx));
        (editor.category, editor.color) = (Some(category.id), category.color);
        editor
    }

    pub fn open(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let title = if self.category.is_some() { key::MAP_CATEGORY_EDIT_TITLE } else { key::MAP_CATEGORY_NEW_TITLE };
        self.dialog = show(titled(title, WIDTH, cx.entity(), cx), window, cx);
        // After the dialog took the focus for its card.
        self.name.update(cx, |name, cx| name.focus(window, cx));
    }

    fn close(&self, window: &mut Window, cx: &mut App) {
        if let Some(handle) = &self.dialog {
            handle.close(window, cx);
        }
    }

    fn named(&self, cx: &App) -> Option<String> {
        Some(self.name.read(cx).value().trim().to_owned()).filter(|name| !name.is_empty())
    }

    fn keep(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let Some(name) = self.named(cx) else { return };
        let (target, category, color) = (self.target.clone(), self.category.clone(), self.color);
        self.board.update(cx, |board, cx| match category {
            Some(id) => board.edit_category(&target, &id, name, color, cx),
            None => board.add_category(&target, name, color, cx),
        });
        self.close(window, cx);
    }
}

impl Render for CategoryEditor {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let part = |caption, cx: &App| v_flex().gap(tokens(cx).u(2.)).child(eyebrow(t(cx, caption), cx));
        let swatches = swatches(
            "map-category-color",
            Some(self.color),
            |editor: &mut Self, hex, cx| {
                editor.color = hex;
                cx.notify();
            },
            cx,
        );
        let buttons = h_flex()
            .justify_end()
            .gap(tk.u(2.))
            .child(
                button("map-category-cancel", t(cx, key::MAP_GROUP_CANCEL), Variant::Outline, Role::Neutral, Size::Md, cx)
                    .on_press(cx.listener(|editor, _, window, cx| editor.close(window, cx))),
            )
            .child(
                button("map-category-save", t(cx, key::MAP_CATEGORY_SAVE), Variant::Solid, Role::Accent, Size::Md, cx)
                    .on_press_unless(self.named(cx).is_none(), cx.listener(|editor, _, window, cx| editor.keep(window, cx))),
            );
        v_flex()
            .p(tk.u(4.))
            .gap(tk.u(4.))
            .child(part(key::MAP_GROUP_NAME, cx).child(text_field(&self.name, t(cx, key::MAP_GROUP_NAME))))
            .child(part(key::MAP_GROUP_COLOR, cx).child(h_flex().gap(tk.u(2.)).children(swatches)))
            .child(buttons)
    }
}
