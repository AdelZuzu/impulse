//! The sidebar's list: an open group's places, or what the search finds, each with its FOUND box, under MARK ALL AS
//! FOUND for them all. A row brings its pin up close and opens its card.

use std::rc::Rc;

use gpui_kit::{
    AnyElement, Context, IntoElement, SharedString, Window,
    component::{h_flex, v_flex},
    prelude::*,
    px,
};
use i18n::Arg;
use model::Map;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Check, ListBox, Press, Size, Variant, button, checkbox, clipped, list_option, text},
};

use super::{ICON, Sidebar, tri};
use crate::{
    map::{board::Board, markers::legible, plain},
    ui::{
        key,
        text::{t, tf},
    },
};

// Rows drawn at first, and added by each SHOW MORE.
pub(super) const SHOWN: usize = 100;

/// The pins listed, names first while searching, and the drawn ones' descriptions as plain text.
pub(super) struct Listed {
    pins: Rc<[usize]>,
    about: Vec<SharedString>,
}

impl Sidebar {
    /// The pins listed and the descriptions of the first `shown`, made once per filter, search and group.
    fn listed(&mut self, map: &Map, board: &Board) -> (Rc<[usize]>, Vec<SharedString>) {
        if self.listed.is_none() {
            let mut pins: Vec<usize> = (0..map.pins.len()).filter(|&index| board.listed(map, index)).collect();
            if board.searching() {
                pins.sort_by_cached_key(|&index| !board.named(index));
            }
            (self.listed, self.shown) = (Some(Listed { pins: pins.into(), about: Vec::new() }), SHOWN);
        }
        let shown = self.shown;
        let Some(Listed { pins, about }) = &mut self.listed else { unreachable!("made above") };
        let (have, end) = (about.len(), shown.min(pins.len()));
        about.extend(pins[have.min(end)..end].iter().map(|&index| SharedString::from(plain(&map.pins[index].description))));
        (pins.clone(), about[..end].to_vec())
    }

    pub(super) fn list(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let (pins, about) = self.listed(map, board);
        let count = pins.len();
        let places = tf(cx, key::MAP_PLACES, &[("places", Arg::Num(count as f64)), ("count", Arg::Num(count as f64))]);
        let found = pins.iter().filter(|&&index| board.saved.found(&map.pins[index].id)).count();
        let all = tri(found, count);
        let label = t(cx, if all == Check::On { key::MAP_CLEAR_FOUND } else { key::MAP_MARK_ALL_FOUND });
        let every = pins.clone();
        let mark_all =
            checkbox("map-found-all", label.clone(), all, cx).disabled(count == 0).on_press(cx.listener(move |sidebar, _, _, cx| {
                sidebar.board.update(cx, |board, cx| board.set_found(&every, all != Check::On, cx));
            }));
        let header = h_flex()
            .px(tk.u(3.5))
            .pt(tk.u(2.))
            .pb(tk.u(1.5))
            .gap(tk.u(2.5))
            .child(mark_all)
            .child(text(Text::Meta, label, cx).flex_1().min_w_0().text_color(tk.color.text_2))
            .child(text(Text::Meta, places.clone(), cx).text_color(tk.color.text_3));
        if count == 0 {
            let empty = text(Text::Hint, t(cx, key::MAP_NO_MATCHES), cx).px(tk.u(3.5)).text_color(tk.color.text_4);
            return vec![header.into_any_element(), empty.into_any_element()];
        }
        let rows: Vec<_> = pins
            .iter()
            .zip(&about)
            .map(|(&index, about)| {
                let pin = &map.pins[index];
                let found = board.saved.found(&pin.id);
                let color = legible(map.categories[pin.group.0].color, cx);
                let glyph = self.images.glyph(board.icon(pin.group, cx), pin.group, color, ICON, window, cx);
                let mark = checkbox(("map-place-found", index), t(cx, key::MAP_MARK_FOUND), found, cx).mt(px(2.)).on_press(cx.listener(
                    move |sidebar, _, _, cx| {
                        // The row under it opens the pin.
                        cx.stop_propagation();
                        sidebar.board.update(cx, |board, cx| board.toggle_found(index, cx));
                    },
                ));
                let words = v_flex()
                    .flex_1()
                    .min_w_0()
                    .gap(tk.u(0.5))
                    .child(clipped(("map-place-name", index), Text::Name, pin.name.clone()).text_color(if found {
                        tk.color.text_3
                    } else {
                        tk.color.text_1
                    }))
                    .when(!about.is_empty(), |words| {
                        words.child(text(Text::Hint, about.clone(), cx).line_clamp(2).text_color(tk.color.text_3))
                    });
                list_option(("map-place", index), pin.name.clone(), board.selected == Some(index), cx)
                    .items_start()
                    .px(tk.u(3.5))
                    .py(tk.u(1.5))
                    .gap(tk.u(2.5))
                    .child(mark)
                    .child(glyph)
                    .child(words)
                    .on_activate(cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.select(index, true, cx))))
            })
            .collect();
        let current = pins.iter().take(about.len()).position(|&index| board.selected == Some(index));
        let list = ListBox::new(v_flex().id("map-places"), places, current).rows(rows);
        let mut body = vec![header.into_any_element(), list.into_any_element()];
        let more = SHOWN.min(count - about.len());
        if more > 0 {
            let label = tf(cx, key::MAP_SHOW_MORE, &[("count", Arg::Num(more as f64))]);
            let button = button("map-show-more", label, Variant::Ghost, Role::Neutral, Size::Sm, cx).mx(tk.u(2.)).mt(tk.u(1.)).on_press(
                cx.listener(|sidebar, _, _, cx| {
                    sidebar.shown += SHOWN;
                    cx.notify();
                }),
            );
            body.push(button.into_any_element());
        }
        body
    }
}
