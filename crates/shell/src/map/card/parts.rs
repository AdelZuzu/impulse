//! What both cards are made of: the frame with its foot, the head, a section of labelled actions, FOUND and TELEPORT.
//! Their buttons keep the focus where it was: a field, or the stage, whose keys work on.

use gpui_kit::{
    AnyElement, App, Context, Div, IntoElement, SharedString, Stateful, Toggled,
    component::{h_flex, v_flex},
    div,
    prelude::*,
    px, rgb,
};
use i18n::Key;
use tweak_ui::{
    Radius, Role, Text, tokens,
    widgets::{Press, Size, Variant, checkbox, icon, icon_button, keycap, pop, pressable, text},
};

use super::Card;
use crate::{
    map::{CARD_WIDTH, CONTROLS, MARGIN, board::Board},
    ui::{assets::Icon, key, text::t},
};

const BADGE: f32 = 40.;

/// What a second press of the open card's action does.
#[derive(Clone, Copy, PartialEq)]
pub(super) enum Confirm {
    Teleport,
    Delete,
}

impl Card {
    /// A card at the map's top right: `parts` scroll, `foot` stays under it, the close button over both.
    pub(super) fn frame(
        &self,
        id: &'static str,
        parts: impl IntoIterator<Item = AnyElement>,
        foot: Option<Div>,
        cx: &Context<Self>,
    ) -> AnyElement {
        let tk = tokens(cx);
        let close = icon_button("card-close", t(cx, key::CLOSE), icon(Icon::Close.path(), 11., tk.color.text_3), 28., cx)
            .keeps_focus()
            .on_press(cx.listener(|card, _, _, cx| {
                card.board.update(cx, |board, cx| board.deselect(cx));
            }));
        // Occluding, so a part scrolled under it does not take its click too.
        let close =
            div().occlude().absolute().top(tk.u(1.5)).right(tk.u(1.5)).rounded(tk.radius(Radius::Sm)).bg(tk.color.scrim).child(close);
        let body = div().id("card-body").flex_shrink_1().min_h_0().overflow_y_scroll().flex().flex_col().gap(tk.u(3.)).pb(tk.u(3.5));
        let foot = foot.map(|foot| foot.flex_none().px(tk.u(3.5)).py(tk.u(2.5)).border_t_1().border_color(tk.color.stroke_2));
        pop(cx)
            .id(id)
            .occlude()
            .absolute()
            .top(px(MARGIN))
            .right(px(MARGIN))
            .w(px(CARD_WIDTH))
            // Above the stage's buttons, which stay at the bottom right.
            .max_h(self.bounds.size.height - px(MARGIN * 3. + CONTROLS))
            .flex()
            .flex_col()
            .overflow_hidden()
            .child(body.children(parts))
            .children(foot)
            .child(close)
            .into_any_element()
    }

    /// TELEPORT, which asks to be pressed again; off while it cannot go (the game not running).
    pub(super) fn teleport(&self, can: bool, go: impl Fn(&mut Board, &mut Context<Board>) + 'static, cx: &Context<Self>) -> Stateful<Div> {
        let tk = tokens(cx);
        let armed = self.confirm == Some(Confirm::Teleport);
        let name = t(cx, if armed { key::MAP_CONFIRM_TELEPORT } else { key::MAP_TELEPORT });
        pressable("card-teleport", name.clone(), Variant::Solid, Role::Accent, Size::Sm, cx)
            .flex_1()
            .min_w_0()
            .keeps_focus()
            .child(icon(Icon::Zap.path(), 13., tk.color.accent.fg))
            .child(name)
            .on_press_unless(
                !can,
                cx.listener(move |card, _, _, cx| {
                    if card.confirm == Some(Confirm::Teleport) {
                        card.confirm = None;
                        card.board.update(cx, |board, cx| go(board, cx));
                    } else {
                        card.confirm = Some(Confirm::Teleport);
                    }
                    cx.notify();
                }),
            )
    }
}

/// The picture across the card's top, the badge half over it, the title under it; with no picture, room for the close
/// button.
pub(super) fn head(picture: Option<impl IntoElement>, badge: Div, title: Div, cx: &App) -> Div {
    let tk = tokens(cx);
    let row = h_flex().gap(tk.u(3.)).px(tk.u(3.5));
    match picture {
        Some(picture) => v_flex().child(picture).child(row.items_start().child(badge.mt(px(-BADGE / 2.))).child(title.pt(tk.u(2.)))),
        None => v_flex().child(row.items_end().pt(tk.u(3.5)).pr(tk.u(9.)).child(badge).child(title)),
    }
}

/// A pin's square in its color, edged in the card's own.
pub(super) fn badge(color: u32, glyph: impl IntoElement, cx: &App) -> Div {
    let tk = tokens(cx);
    h_flex()
        .size(px(BADGE))
        .flex_none()
        .justify_center()
        .rounded(tk.radius(Radius::Base))
        .bg(rgb(color))
        .border_2()
        .border_color(tk.material.pop.fill)
        .child(glyph)
}

/// The name over what kind of pin it is.
pub(super) fn title(name: impl IntoElement, kind: impl Into<SharedString>, cx: &App) -> Div {
    let tk = tokens(cx);
    v_flex().flex_1().min_w_0().gap(tk.u(0.75)).child(name).child(text(Text::Meta, kind, cx).text_color(tk.color.text_3))
}

/// A section under a line; its rows line up with `named`.
pub(super) fn section(cx: &App) -> Div {
    let tk = tokens(cx);
    v_flex().px(tk.u(2.)).pt(tk.u(2.5)).border_t_1().border_color(tk.color.stroke_1)
}

/// A section's name.
pub(super) fn named(title: Key, cx: &App) -> impl IntoElement + use<> {
    let tk = tokens(cx);
    text(Text::Meta, t(cx, title), cx).px(tk.u(1.5)).pb(tk.u(1.)).text_color(tk.color.text_3)
}

/// An action named in words, with what it does under the name.
pub(super) fn action(id: &'static str, glyph: Icon, name: SharedString, hint: Key, role: Role, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let ink = if role == Role::Neutral { tk.color.text_3 } else { tk.color.tone(role).ink };
    pressable(id, name.clone(), Variant::Ghost, role, Size::Sm, cx)
        .keeps_focus()
        .h_auto()
        .w_full()
        .items_start()
        .justify_start()
        .px(tk.u(1.5))
        .py(tk.u(2.))
        .child(div().pt(px(2.)).child(icon(glyph.path(), 14., ink)))
        .child(
            v_flex()
                .flex_1()
                .min_w_0()
                .gap(tk.u(0.5))
                .child(text(Text::Body, name, cx))
                .child(text(Text::Hint, t(cx, hint), cx).text_color(tk.color.text_4)),
        )
}

/// MARK AS FOUND with its box and its key, or FOUND with the box checked.
pub(super) fn found(found: bool, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let name = t(cx, if found { key::MAP_FOUND } else { key::MAP_MARK_FOUND });
    pressable("card-found", name.clone(), Variant::Outline, Role::Neutral, Size::Sm, cx)
        .keeps_focus()
        .flex_1()
        .min_w_0()
        .justify_start()
        .px(tk.u(2.5))
        .aria_toggled(if found { Toggled::True } else { Toggled::False })
        .child(checkbox("card-found-box", name.clone(), found, cx))
        .child(text(Text::Label, name, cx).flex_1().min_w_0())
        .child(keycap("card-found-key", t(cx, key::MAP_FOUND_KEY), cx))
}

/// FOUND then TELEPORT, and why TELEPORT is off until the game runs; none without either.
pub(super) fn foot(found: Option<Stateful<Div>>, teleport: Option<Stateful<Div>>, running: bool, cx: &App) -> Option<Div> {
    let tk = tokens(cx);
    let why = (teleport.is_some() && !running).then(|| text(Text::Hint, t(cx, key::MAP_TELEPORT_OFF), cx).text_color(tk.color.text_4));
    (found.is_some() || teleport.is_some())
        .then(|| v_flex().gap(tk.u(1.5)).child(h_flex().gap(tk.u(2.)).children(found).children(teleport)).children(why))
}
