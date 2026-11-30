//! The card of a pin of the user's own: named, noted, colored, kept with the map's state.

use client::map::state::{Mark, PALETTE};
use gpui_kit::{
    AnyElement, Context, Entity, EventEmitter, Subscription, Window,
    component::{
        h_flex,
        input::{InputEvent, InputState, TextareaState},
    },
    div,
    prelude::*,
    px, rgb,
};
use model::Map;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Press, Size, Variant, button, icon, icon_button, swatch, text, text_field, textarea},
};

use super::Card;
use crate::{
    map::board::{Board, plane},
    ui::{
        assets::Icon,
        input::{input, relabel},
        key,
        text::t,
    },
};

/// The open mark's name and note fields; edits go straight into the mark.
pub(super) fn inputs(window: &mut Window, cx: &mut Context<Card>) -> (Entity<InputState>, Entity<TextareaState>, Subscription) {
    let (name, named) = input(key::MAP_NAME_FIELD, window, cx);
    let note = cx.new(|cx| {
        let mut note = TextareaState::new(window, cx).placeholder(t(cx, key::MAP_NOTE_FIELD));
        note.set_auto_grow(2, 6, cx);
        note
    });
    let relabels = Subscription::join(named, relabel(&note, key::MAP_NOTE_FIELD, window, cx));
    edits(&name, |input| input.value().to_string(), |mark| &mut mark.name, cx);
    edits(&note, |input| input.value().to_string(), |mark| &mut mark.note, cx);
    (name, note, relabels)
}

fn edits<T: EventEmitter<InputEvent>>(
    input: &Entity<T>,
    text: fn(&T) -> String,
    field: fn(&mut Mark) -> &mut String,
    cx: &mut Context<Card>,
) {
    cx.subscribe(input, move |card, input, event: &InputEvent, cx| match event {
        InputEvent::Change => {
            let text = text(input.read(cx));
            card.board.update(cx, |board, cx| board.edit_mark(|mark| *field(mark) = text, cx));
        }
        InputEvent::Blur => card.board.read(cx).save(),
        _ => {}
    })
    .detach();
}

impl Card {
    pub(super) fn fill_mark(&mut self, board: &Entity<Board>, window: &mut Window, cx: &mut Context<Self>) {
        let board = board.read(cx);
        let Some(mark) = board.mark.and_then(|index| board.saved.marks.get(index)) else { return };
        let (name, note) = (mark.name.clone(), mark.note.clone());
        self.mark_name.update(cx, |input, cx| input.set_value(name, window, cx));
        self.mark_note.update(cx, |input, cx| input.set_value(note, window, cx));
    }

    pub(super) fn mark_card(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Option<AnyElement> {
        let index = board.mark?;
        let mark = board.saved.marks.get(index)?;
        let (at, color) = (mark.at, mark.color);
        let tk = tokens(cx);
        let swatches = PALETTE.iter().enumerate().map(|(slot, &hex)| {
            swatch(("mark-color", slot), format!("#{hex:06X}"), rgb(hex), hex == color, cx).on_press(cx.listener(move |card, _, _, cx| {
                card.board.update(cx, |board, cx| {
                    board.edit_mark(|mark| mark.color = hex, cx);
                    board.save();
                })
            }))
        });
        let teleport = board.can_teleport_to_plane(map).then(|| {
            button("mark-teleport", t(cx, key::MAP_TELEPORT), Variant::Outline, Role::Neutral, Size::Sm, cx)
                .flex_1()
                .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.teleport_to_plane(plane(at), cx))))
        });
        let delete = button("mark-delete", t(cx, key::MAP_DELETE), Variant::Outline, Role::Danger, Size::Sm, cx)
            .flex_1()
            .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.delete_mark(index, cx))));
        let close = icon_button("mark-close", t(cx, key::CLOSE), icon(Icon::Close.path(), 11., tk.color.text_3), 28., cx).on_press(
            cx.listener(|card, _, _, cx| {
                card.board.update(cx, |board, cx| board.deselect(cx));
            }),
        );
        let head = h_flex()
            .gap(tk.u(2.5))
            .child(div().size(px(14.)).flex_none().bg(rgb(color)))
            .child(text(Text::Meta, t(cx, key::MAP_MY_PIN), cx).flex_1().text_color(tk.color.text_3))
            .child(close);
        let card = self
            .panel("mark-card", cx)
            .p(tk.u(3.5))
            .child(head)
            .child(text_field(&self.mark_name, t(cx, key::MAP_NAME_FIELD)))
            .child(textarea(&self.mark_note, t(cx, key::MAP_NOTE_FIELD), cx))
            .child(h_flex().gap(tk.u(2.)).children(swatches))
            .child(h_flex().gap(tk.u(2.)).children(teleport).child(delete));
        Some(card.into_any_element())
    }
}
