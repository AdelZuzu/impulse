//! The card of a pin of the user's own: named, noted, colored, kept with the map's state.

use std::rc::Rc;

use client::map::state::{PALETTE, PinEdit, UserPin};
use gpui_kit::{
    AnyElement, Context, Entity, EventEmitter, Subscription, Window,
    component::{
        h_flex,
        input::{InputEvent, InputState, TextareaState},
        v_flex,
    },
    prelude::*,
    px, rgb,
};
use model::Map;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Press, Size, Variant, button, icon, swatch, text, text_field, textarea},
};

use super::{
    Card, Confirm,
    media::paste_into,
    parts::{action, badge, foot, found, head, named, section, title},
};
use crate::{
    Load,
    map::{
        axis,
        board::{Board, Target, plane},
        decimal,
        markers::{MarkerPalette, ink},
    },
    ui::{
        assets::Icon,
        input::{input, relabel},
        key,
        text::t,
    },
};

// A typed axis value's box, in px.
const AXIS: f32 = 60.;

/// The open mark's name and note fields; edits go straight into the mark.
pub(super) fn inputs(window: &mut Window, cx: &mut Context<Card>) -> (Entity<InputState>, Entity<TextareaState>, Subscription) {
    let (name, named) = input(key::MAP_NAME_FIELD, window, cx);
    let note = cx.new(|cx| {
        let mut note = TextareaState::new(window, cx).placeholder(t(cx, key::MAP_NOTE_FIELD));
        note.set_auto_grow(2, 6, cx);
        note
    });
    let relabels = Subscription::join(named, relabel(&note, key::MAP_NOTE_FIELD, window, cx));
    edits(&name, |input| input.value().to_string(), PinEdit::Name, cx);
    edits(&note, |input| input.value().to_string(), PinEdit::Description, cx);
    (name, note, relabels)
}

fn edits<T: EventEmitter<InputEvent>>(input: &Entity<T>, text: fn(&T) -> String, edit: fn(String) -> PinEdit, cx: &mut Context<Card>) {
    cx.subscribe(input, move |card, input, event: &InputEvent, cx| match event {
        InputEvent::Change => {
            let text = text(input.read(cx));
            card.board.update(cx, |board, cx| board.edit_mark(edit(text), cx));
        }
        InputEvent::Blur => card.board.update(cx, |board, _| board.save()),
        _ => {}
    })
    .detach();
}

/// The open mark's game position, X, Y and Z in the game's order: typed, it moves there on Enter or blur.
pub(super) fn axes(window: &mut Window, cx: &mut Context<Card>) -> [Entity<InputState>; 3] {
    [(); 3].map(|_| {
        let field = cx.new(|cx| InputState::new(window, cx));
        cx.subscribe_in(&field, window, |card, _, event: &InputEvent, window, cx| {
            if matches!(event, InputEvent::PressEnter { .. } | InputEvent::Blur) {
                card.place_mark(window, cx);
            }
        })
        .detach();
        field
    })
}

/// What the axes show: the mark's game position, else its plane point at height 0; none without a frame.
fn shown_position(board: &Board, target: &Target) -> Option<[f64; 3]> {
    let (Load::Ready(map), Some(mark)) = (&board.map, board.target_pin(target)) else { return None };
    let frame = map.frame.as_ref()?;
    Some(mark.position.unwrap_or_else(|| frame.to_game(plane(mark.at), 0.)))
}

impl Card {
    /// What was typed for the mark shown before goes to it first: its card may close before its field blurs.
    pub(super) fn fill_mark(&mut self, board: &Entity<Board>, window: &mut Window, cx: &mut Context<Self>) {
        self.place_mark(window, cx);
        let board = board.read(cx);
        self.axes_for = board.mark_target();
        let Some(mark) = board.open_mark() else { return };
        let (name, note) = (mark.name.clone(), mark.description.clone());
        self.mark_name.update(cx, |input, cx| input.set_value(name, window, cx));
        self.mark_note.update(cx, |input, cx| input.set_value(note, window, cx));
        self.fill_axes(window, cx);
    }

    pub(super) fn fill_axes(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let Some(position) = self.axes_for.as_ref().and_then(|target| shown_position(self.board.read(cx), target)) else { return };
        for (field, value) in self.mark_axes.iter().zip(position) {
            let text = axis(value);
            if *field.read(cx).value() != text {
                field.update(cx, |field, cx| field.set_value(text, window, cx));
            }
        }
    }

    /// A field that does not parse, or shows the value as it was, keeps it; a mark without a position gets one once
    /// typed.
    pub(super) fn place_mark(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let Some(target) = self.axes_for.clone() else { return };
        let Some(old) = shown_position(self.board.read(cx), &target) else { return };
        let mut position = old;
        for (value, field) in position.iter_mut().zip(&self.mark_axes) {
            if let Some(typed) = decimal(&field.read(cx).value())
                && axis(typed) != axis(*value)
            {
                *value = typed;
            }
        }
        if position != old {
            self.board.update(cx, |board, cx| board.place_mark(&target, position, cx));
        }
        self.fill_axes(window, cx);
    }

    /// With a frame, the typed axes and COPY; without one, a game position as it is.
    fn axes_row(&self, map: &Map, mark: &UserPin, cx: &Context<Self>) -> Option<AnyElement> {
        if map.frame.is_none() {
            return mark.position.map(|position| self.coordinates(position, cx).into_any_element());
        }
        let tk = tokens(cx);
        let fields = key::MAP_AXES.into_iter().zip(&self.mark_axes).map(|(label, field)| {
            let name = t(cx, label);
            h_flex()
                .gap(tk.u(1.))
                .child(text(Text::Tag, name.clone(), cx).text_color(tk.color.text_3))
                .child(text_field(field, name).w(px(AXIS)).editor(|editor| editor.text_center()))
        });
        // What was typed counts first: the press may come before the field's blur.
        let copy = button(
            "mark-copy",
            t(cx, if self.copied { key::MAP_COPIED } else { key::MAP_COPY }),
            Variant::Ghost,
            Role::Neutral,
            Size::Sm,
            cx,
        )
        .ml_auto()
        .keeps_focus()
        .on_press(cx.listener(|card, _, window, cx| {
            card.place_mark(window, cx);
            let position = card.axes_for.as_ref().and_then(|target| shown_position(card.board.read(cx), target));
            if let Some(position) = position {
                card.copy_position(position, axis, cx);
            }
        }));
        Some(h_flex().gap(tk.u(2.)).children(fields).child(copy).into_any_element())
    }

    pub(super) fn mark_card(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Option<AnyElement> {
        let mark = board.open_mark()?;
        let (id, color) = (mark.id.clone(), mark.color);
        let tk = tokens(cx);
        let swatches = PALETTE.iter().enumerate().map(|(slot, &hex)| {
            swatch(("mark-color", slot), format!("#{hex:06X}"), rgb(hex), hex == color, cx).on_press(cx.listener(move |card, _, _, cx| {
                card.board.update(cx, |board, cx| {
                    board.edit_mark(PinEdit::Color(hex), cx);
                    board.save();
                })
            }))
        });
        // A picture or files pasted into either field go to the mark.
        let (paste_name, paste_note) = (paste_into(self.board.clone()), paste_into(self.board.clone()));
        let name = text_field(&self.mark_name, t(cx, key::MAP_NAME_FIELD)).editor(move |editor| editor.on_paste(paste_name));
        let note = textarea(&self.mark_note, t(cx, key::MAP_NOTE_FIELD), cx).editor(move |editor| editor.on_paste(paste_note));
        let glyph = icon(Icon::Pin.path(), 20., rgb(ink(color, MarkerPalette::of(cx))));
        let head = head(self.mark_picture(mark, cx), badge(color, glyph, cx), title(name, t(cx, key::MAP_MY_PIN), cx), cx);
        let edits = v_flex()
            .px(tk.u(3.5))
            .gap(tk.u(3.))
            .children(self.axes_row(map, mark, cx))
            .child(note)
            .child(h_flex().gap(tk.u(2.)).children(swatches))
            .child(self.mark_strip(mark, cx));
        let parts = [head.into_any_element(), edits.into_any_element(), self.this_mark(&id, cx)];
        // A copy of a map's pin carries its FOUND.
        let found = board.saved.found_of(mark).map(|on| {
            let id = id.clone();
            found(on, cx).on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.toggle_mark_found(&id, cx))))
        });
        let teleport = board.teleports(map).then(|| {
            let id = id.clone();
            self.teleport(board.can_teleport_to_mark(map, mark), move |board, cx| board.teleport_to_mark(&id, cx), cx)
        });
        Some(self.frame("mark-card", parts, foot(found, teleport, board.running(), cx), cx))
    }

    /// DELETE PIN, which asks to be pressed again, and how the pin moves.
    fn this_mark(&self, id: &Rc<str>, cx: &Context<Self>) -> AnyElement {
        let tk = tokens(cx);
        let (name, hint) = match self.confirm == Some(Confirm::Delete) {
            true => (key::MAP_CONFIRM_DELETE, key::MAP_CONFIRM_DELETE_HINT),
            false => (key::MAP_DELETE_PIN, key::MAP_DELETE_PIN_HINT),
        };
        let id = id.clone();
        let delete =
            action("mark-delete", Icon::Trash, t(cx, name), hint, Role::Danger, cx).on_press(cx.listener(move |card, _, _, cx| {
                if card.confirm == Some(Confirm::Delete) {
                    card.board.update(cx, |board, cx| board.delete_mark(&id, cx));
                } else {
                    card.confirm = Some(Confirm::Delete);
                    cx.notify();
                }
            }));
        let drag = text(Text::Hint, t(cx, key::MAP_PIN_DRAG), cx).px(tk.u(1.5)).pt(tk.u(1.)).text_color(tk.color.text_4);
        section(cx).child(named(key::MAP_THIS_PIN, cx)).child(delete).child(drag).into_any_element()
    }
}
