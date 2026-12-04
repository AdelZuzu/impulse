//! The sidebar's list: an open group's places, or what the search finds, each with its FOUND box, under MARK ALL AS
//! FOUND for them all. A row brings its pin up close and opens its card.

use std::rc::Rc;

use client::map::state::{Face, pack_of};
use gpui_kit::{
    AnyElement, App, Context, Div, IntoElement, SharedString, Window,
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
    map::{
        board::{Board, Place},
        markers::legible,
        packs::pack_badge,
        plain,
    },
    ui::{
        key,
        text::{t, tf},
    },
};

// Rows drawn at first, and added by each SHOW MORE.
pub(super) const SHOWN: usize = 100;

/// The places listed, the map's then the user's, names first while searching, and the drawn ones' descriptions as
/// plain text.
pub(super) struct Listed {
    places: Rc<[Place]>,
    about: Vec<SharedString>,
}

/// What a place's row shows.
struct Row {
    name: SharedString,
    found: bool,
    face: Option<Face>,
    color: u32,
    selected: bool,
    // The pack's initials, on a pack's pin.
    badge: Option<Div>,
}

impl Sidebar {
    /// The places listed and the descriptions of the first `shown`, made once per filter, search and group.
    fn listed(&mut self, map: &Map, board: &Board) -> (Rc<[Place]>, Vec<SharedString>) {
        if self.listed.is_none() {
            let marks = board.marks(map);
            let mut places: Vec<Place> = (0..map.pins.len()).filter(|&index| board.listed(map, index)).map(Place::Map).collect();
            places.extend(board.saved.pins().filter(|pin| marks.listed(pin)).map(|pin| Place::Mine(pin.id.clone())));
            if board.searching() {
                places.sort_by_cached_key(|place| !board.named(place));
            }
            (self.listed, self.shown) = (Some(Listed { places: places.into(), about: Vec::new() }), SHOWN);
        }
        let shown = self.shown;
        let Some(Listed { places, about }) = &mut self.listed else { unreachable!("made above") };
        let (have, end) = (about.len(), shown.min(places.len()));
        about.extend(places[have.min(end)..end].iter().map(|place| {
            let description = match place {
                Place::Map(index) => &map.pins[*index].description,
                Place::Mine(id) => board.saved.pin(id).map_or("", |pin| &pin.description),
            };
            SharedString::from(plain(description))
        }));
        (places.clone(), about[..end].to_vec())
    }

    pub(super) fn list(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let (places, about) = self.listed(map, board);
        let count = places.len();
        let label = tf(cx, key::MAP_PLACES, &[("places", Arg::Num(count as f64)), ("count", Arg::Num(count as f64))]);
        let found = places.iter().filter(|place| found(map, board, place)).count();
        let all = tri(found, count);
        let mark_label = t(cx, if all == Check::On { key::MAP_CLEAR_FOUND } else { key::MAP_MARK_ALL_FOUND });
        let every = places.clone();
        let mark_all =
            checkbox("map-found-all", mark_label.clone(), all, cx).disabled(count == 0).on_press(cx.listener(move |sidebar, _, _, cx| {
                sidebar.board.update(cx, |board, cx| board.set_found(&every, all != Check::On, cx));
            }));
        let header = h_flex()
            .px(tk.u(3.5))
            .pt(tk.u(2.))
            .pb(tk.u(1.5))
            .gap(tk.u(2.5))
            .child(mark_all)
            .child(text(Text::Meta, mark_label, cx).flex_1().min_w_0().text_color(tk.color.text_2))
            .child(text(Text::Meta, label.clone(), cx).text_color(tk.color.text_3));
        if count == 0 {
            let empty = text(Text::Hint, t(cx, key::MAP_NO_MATCHES), cx).px(tk.u(3.5)).text_color(tk.color.text_4);
            return vec![header.into_any_element(), empty.into_any_element()];
        }
        let rows: Vec<_> = places
            .iter()
            .zip(&about)
            .enumerate()
            .filter_map(|(index, (place, about))| {
                let Row { name, found, face, color, selected, badge } = row(map, board, place, cx)?;
                let glyph = self.images.glyph(board.icon(face.as_ref(), cx), legible(color, cx), ICON, window, cx);
                let toggled = place.clone();
                let mark = checkbox(("map-place-found", index), t(cx, key::MAP_MARK_FOUND), found, cx).mt(px(2.)).on_press(cx.listener(
                    move |sidebar, _, _, cx| {
                        // The row under it opens the pin.
                        cx.stop_propagation();
                        sidebar.board.update(cx, |board, cx| match &toggled {
                            Place::Map(pin) => board.toggle_found(*pin, cx),
                            Place::Mine(id) => board.toggle_mark_found(id, cx),
                        });
                    },
                ));
                let words = v_flex()
                    .flex_1()
                    .min_w_0()
                    .gap(tk.u(0.5))
                    .child(clipped(("map-place-name", index), Text::Name, name.clone()).text_color(if found {
                        tk.color.text_3
                    } else {
                        tk.color.text_1
                    }))
                    .when(!about.is_empty(), |words| {
                        words.child(text(Text::Hint, about.clone(), cx).line_clamp(2).text_color(tk.color.text_3))
                    });
                let opened = place.clone();
                let option = list_option(("map-place", index), name, selected, cx)
                    .items_start()
                    .px(tk.u(3.5))
                    .py(tk.u(1.5))
                    .gap(tk.u(2.5))
                    .child(mark)
                    .child(glyph)
                    .child(words)
                    .children(badge)
                    .on_activate(cx.listener(move |sidebar, _, _, cx| {
                        sidebar.board.update(cx, |board, cx| match &opened {
                            Place::Map(pin) => board.select(*pin, true, cx),
                            Place::Mine(id) => board.select_mark(id.clone(), true, cx),
                        })
                    }));
                Some(option)
            })
            .collect();
        let current = places.iter().take(about.len()).position(|place| match place {
            Place::Map(index) => board.selected == Some(*index),
            Place::Mine(id) => board.mark.as_ref() == Some(id),
        });
        let list = ListBox::new(v_flex().id("map-places"), label, current).rows(rows);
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

fn found(map: &Map, board: &Board, place: &Place) -> bool {
    match place {
        Place::Map(index) => board.saved.found(&map.pins[*index].id),
        Place::Mine(id) => board.saved.pin(id).is_some_and(|pin| board.saved.found_mine(pin)),
    }
}

/// `None`: a pin of the user's deleted or out of its group since the list was made.
fn row(map: &Map, board: &Board, place: &Place, cx: &App) -> Option<Row> {
    Some(match place {
        Place::Map(index) => {
            let pin = &map.pins[*index];
            let (found, color) = (board.saved.found(&pin.id), map.categories[pin.group.0].color);
            let selected = board.selected == Some(*index);
            Row { name: pin.name.clone().into(), found, face: Some(Face::Map(pin.group)), color, selected, badge: None }
        }
        Place::Mine(id) => {
            let pin = board.saved.pin(id)?;
            let (found, group) = (board.saved.found_mine(pin), board.layers.group_of(pin)?);
            let selected = board.mark.as_deref() == Some(&**id);
            let face = board.layers.face_of(pin).cloned();
            let badge = pack_of(id).and_then(|pack| board.saved.pack(pack)).map(|pack| pack_badge(pack, cx));
            Row { name: pin.name.clone().into(), found, face, color: board.layers.group(group).color, selected, badge }
        }
    })
}
