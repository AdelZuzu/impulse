//! The card of a pin of My map's: named, noted, colored, kept with the map's state; or of a pack's, as its pack has it.

use std::rc::Rc;

use client::map::state::{PALETTE, PinEdit, UserPin, pack_of};
use gpui_kit::{
    AnyElement, Context, Div, Entity, EventEmitter, SharedString, Subscription, Window,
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
    widgets::{Press, Size, Variant, button, clipped, icon, swatch, text, text_field, textarea},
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
        groups::{GroupPicker, IconPicker, icon_name},
        kind,
        markers::{MarkerPalette, ink, legible},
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
        self.axes_for = board.read(cx).mark_target();
        self.refill_mark(window, cx);
    }

    /// The open mark as it is now, in its fields: an edit elsewhere leaves no edit of theirs.
    pub(super) fn refill_mark(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        if let Some(mark) = self.board.read(cx).open_mark() {
            let name = (*self.mark_name.read(cx).value() != mark.name).then(|| mark.name.clone());
            let note = (*self.mark_note.read(cx).value() != mark.description).then(|| mark.description.clone());
            if let Some(name) = name {
                self.mark_name.update(cx, |input, cx| input.set_value(name, window, cx));
            }
            if let Some(note) = note {
                self.mark_note.update(cx, |input, cx| input.set_value(note, window, cx));
            }
        }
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

    pub(super) fn mark_card(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Option<AnyElement> {
        let mark = board.open_mark()?;
        let (id, group, color) = (mark.id.clone(), board.layers.group_of(mark), board.layers.color_of(mark));
        let pack = pack_of(&id).and_then(|pack| board.saved.pack(pack));
        let mark_ink = rgb(ink(color, MarkerPalette::of(cx)));
        let glyph = match board.layers.face_of(mark) {
            Some(face) => self.images.glyph(board.icon(Some(face), cx), mark_ink, 20., window, cx),
            None => icon(Icon::Pin.path(), 20., mark_ink).into_any_element(),
        };
        let owner = pack.map_or_else(|| t(cx, key::MAP_MINE), |pack| pack.about.name.clone().into());
        let line = match group {
            Some(at) => format!("{} · {owner}", kind(&board.layers, at)).into(),
            None if pack.is_some() => owner,
            None => t(cx, key::MAP_MY_PIN),
        };
        let face = (badge(color, glyph, cx), line);
        let parts = match pack {
            None => self.mark_parts(map, board, mark, face, window, cx),
            Some(_) => self.pack_pin_parts(mark, face, cx),
        };
        let found = {
            let id = id.clone();
            let on = board.saved.found_mine(mark);
            Some(
                found(on, cx)
                    .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.toggle_mark_found(&id, cx)))),
            )
        };
        let teleport = board.teleports(map).then(|| {
            let id = id.clone();
            self.teleport(board.can_teleport_to_mark(map, mark), move |board, cx| board.teleport_to_mark(&id, cx), cx)
        });
        Some(self.frame("mark-card", parts, foot(found, teleport, board.running(), cx), cx))
    }

    /// My map's pin, every part of it to change.
    fn mark_parts(
        &mut self,
        map: &Map,
        board: &Board,
        mark: &UserPin,
        (face, line): (Div, SharedString),
        window: &Window,
        cx: &Context<Self>,
    ) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let (group, color) = (board.layers.group_of(mark), board.layers.color_of(mark));
        // One in a group takes its color.
        let swatches = PALETTE.iter().enumerate().filter(|_| group.is_none()).map(|(slot, &hex)| {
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
        let icon_row = self.icon_row(board, mark, window, cx);
        let head = head(self.mark_picture(mark, cx), face, title(name, line, cx), cx);
        let edits = v_flex()
            .px(tk.u(3.5))
            .gap(tk.u(3.))
            .child(self.group_row(board, group, cx))
            .child(icon_row)
            .children(self.axes_row(map, mark, cx))
            .child(note)
            .child(h_flex().gap(tk.u(2.)).children(swatches))
            .child(self.mark_strip(mark, true, cx));
        vec![head.into_any_element(), edits.into_any_element(), self.this_mark(&mark.id, cx)]
    }

    /// A pack's pin as its pack has it, and MAKE MY OWN COPY to change it.
    fn pack_pin_parts(&self, mark: &UserPin, (face, line): (Div, SharedString), cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let name = text(Text::Lead, mark.name.clone(), cx).text_color(tk.color.text_1);
        let head = head(self.mark_picture(mark, cx), face, title(name, line, cx), cx);
        let about = (mark.position.is_some() || !mark.description.is_empty() || !mark.media.is_empty()).then(|| {
            let description =
                (!mark.description.is_empty()).then(|| text(Text::Body, mark.description.clone(), cx).text_color(tk.color.text_2));
            let media = (!mark.media.is_empty()).then(|| self.mark_strip(mark, false, cx));
            let at = mark.position.map(|position| self.coordinates(position, cx));
            v_flex().px(tk.u(3.5)).gap(tk.u(3.)).children(at).children(description).children(media).into_any_element()
        });
        let id = mark.id.clone();
        let copy = action("mark-adopt", Icon::Copy, t(cx, key::MAP_PIN_COPY), key::MAP_PACK_PIN_COPY_HINT, Role::Neutral, cx)
            .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.adopt_mark(&id, cx))));
        let this = section(cx).child(named(key::MAP_THIS_PIN, cx)).child(copy).into_any_element();
        [Some(head.into_any_element()), about, Some(this)].into_iter().flatten().collect()
    }

    /// GROUP: the pin's, and CHANGE… to pick another.
    fn group_row(&self, board: &Board, group: Option<(usize, usize)>, cx: &Context<Self>) -> Div {
        let tk = tokens(cx);
        let named = group.map_or_else(|| t(cx, key::MAP_GROUP_NONE), |at| kind(&board.layers, at).into());
        h_flex()
            .gap(tk.u(2.5))
            .child(text(Text::Meta, t(cx, key::MAP_GROUP), cx).text_color(tk.color.text_3))
            .child(clipped("mark-group", Text::Body, named).flex_1().min_w_0())
            .child(GroupPicker::popover(&self.groups, cx))
    }

    /// ICON: what the pin wears, and CHANGE… to pick another.
    fn icon_row(&mut self, board: &Board, mark: &UserPin, window: &Window, cx: &Context<Self>) -> Div {
        let tk = tokens(cx);
        let color = legible(board.layers.color_of(mark), cx);
        let face = self.images.glyph(board.icon(board.layers.face_of(mark), cx), color, 16., window, cx);
        h_flex()
            .gap(tk.u(2.5))
            .child(text(Text::Meta, t(cx, key::MAP_ICON), cx).text_color(tk.color.text_3))
            .child(face)
            .child(clipped("mark-icon", Text::Body, icon_name(board, mark.icon.as_ref(), cx)).flex_1().min_w_0())
            .child(IconPicker::popover(&self.icons, cx))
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
