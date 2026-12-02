//! The selected pin's card: its picture or clip, what it is, where, and the pins near it.

use gpui_kit::{
    AnyElement, App, ClipboardItem, Context, Div, Role as Aria, SharedString, Stateful, Window,
    component::{h_flex, v_flex},
    div, img,
    prelude::*,
    px, rgb,
};
use i18n::Arg;
use model::{Map, PIN_LINK};
use tweak_ui::{
    Radius, Role, Text, tokens,
    widgets::{ListBox, Press, Size, Variant, button, clipped, control, icon, icon_button, list_option, markdown, text, well},
};

use super::{Card, PICTURE, found_button};
use crate::{
    Load,
    map::{
        CARD_WIDTH,
        board::Board,
        group, kind,
        markers::{MarkerPalette, ink, legible},
        picture::{fill, picture, stand_in},
    },
    ui::{
        assets::Icon,
        flash::flash,
        key,
        text::{t, tf},
    },
};

const BADGE: f32 = 40.;
const NEARBY: usize = 4;

/// The pins closest to the selected one, closest first: one pass, nothing the size of the map kept.
pub(super) fn nearest(board: &Board) -> Vec<usize> {
    let (Load::Ready(map), Some(index)) = (&board.map, board.selected) else { return Vec::new() };
    let at = map.pins[index].at;
    let mut near: Vec<(f64, usize)> = Vec::with_capacity(NEARBY + 1);
    for (other, pin) in map.pins.iter().enumerate().filter(|&(other, pin)| other != index && !board.saved.hidden(&pin.id)) {
        let distance = (pin.at.x - at.x).powi(2) + (pin.at.y - at.y).powi(2);
        if near.len() < NEARBY || distance < near[NEARBY - 1].0 {
            near.insert(near.partition_point(|&(closer, _)| closer <= distance), (distance, other));
            near.truncate(NEARBY);
        }
    }
    near.into_iter().map(|(_, other)| other).collect()
}

impl Card {
    /// A game position, copied on a click; the map's pins and the user's pins of the player's position show it.
    pub(super) fn coordinates(&self, [x, y, z]: [f64; 3], cx: &Context<Self>) -> Stateful<Div> {
        let tk = tokens(cx);
        let coords = format!("{} {x:.0}  {} {y:.0}  {} {z:.0}", t(cx, key::MAP_AXIS_X), t(cx, key::MAP_AXIS_Y), t(cx, key::MAP_AXIS_Z));
        let copy = coords.clone();
        let hover_stroke = tk.color.stroke_3;
        let row = well(cx)
            .id("coordinates")
            .flex()
            .items_center()
            .px(tk.u(2.))
            .py(tk.u(1.))
            .gap(tk.u(2.))
            .cursor_pointer()
            .hover(move |style| style.border_color(hover_stroke))
            .child(text(Text::Code, coords, cx).flex_1().text_color(tk.color.text_3))
            .child(text(Text::Tag, t(cx, if self.copied { key::MAP_COPIED } else { key::MAP_COPY }), cx).text_color(if self.copied {
                tk.color.accent.ink
            } else {
                tk.color.text_3
            }));
        control(row, Aria::Button, t(cx, key::MAP_COPY), cx).on_press(cx.listener(move |card, _, _, cx| {
            cx.write_to_clipboard(ClipboardItem::new_string(copy.clone()));
            card.copied = true;
            card._flash = flash(cx, |card| card.copied = false);
            cx.notify();
        }))
    }

    pub(super) fn pin_card(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Option<AnyElement> {
        let index = board.selected?;
        let tk = tokens(cx);
        let palette = MarkerPalette::of(cx);
        let pin = &map.pins[index];
        let category = &map.categories[pin.group.0];
        let found = board.saved.found(&pin.id);
        let teleport = pin.position.filter(|_| board.can_teleport(map));
        let badge = h_flex()
            .size(px(BADGE))
            .flex_none()
            .justify_center()
            .rounded(tk.radius(Radius::Base))
            .bg(rgb(category.color))
            .border_2()
            .border_color(tk.material.pop.fill)
            .child(self.images.glyph(board.icon(pin.group, cx), pin.group, rgb(ink(category.color, palette)), 20., window, cx));
        // Under the lightbox the card's clip does not play.
        let clip = self.clip.as_ref().filter(|_| !self.lightbox).map(|clip| clip.view.clone().into_any_element());
        let preview = pin.image.as_ref().map(|image| fill(img(image.preview.clone()), ("pin-media", index)));
        let shown = (pin.image.is_some() || pin.video.is_some()).then(|| {
            let under = stand_in(pin.group, map, board, &mut self.images, window, cx);
            let box_ = div().id("pin-picture").relative().h(px(PICTURE)).flex_none().cursor_pointer().bg(tk.color.sunken).child(picture(
                ("pin-pictures", index),
                under,
                preview.into_iter().chain(clip),
                (CARD_WIDTH - 2., PICTURE),
            ));
            control(box_, Aria::Button, t(cx, key::MAP_MEDIA), cx).on_press(cx.listener(|card, _, _, cx| {
                (card.lightbox, card.photo) = (true, false);
                cx.notify();
            }))
        });
        let close = div().rounded(tk.radius(Radius::Sm)).bg(tk.color.scrim).child(
            icon_button("pin-close", t(cx, key::CLOSE), icon(Icon::Close.path(), 11., tk.color.text_3), 28., cx).keeps_focus().on_press(
                cx.listener(|card, _, _, cx| {
                    card.board.update(cx, |board, cx| {
                        board.deselect(cx);
                    });
                }),
            ),
        );
        let title = v_flex()
            .flex_1()
            .min_w_0()
            .gap(tk.u(0.75))
            .child(text(Text::Lead, pin.name.clone(), cx).text_color(tk.color.text_1))
            .child(text(Text::Meta, kind(map, pin.group), cx).text_color(tk.color.text_3));
        let head = h_flex().items_end().gap(tk.u(3.)).px(tk.u(3.5)).child(badge).child(title);
        let head = match &shown {
            Some(_) => head.mt(px(-BADGE / 2.)),
            None => head.pt(tk.u(3.5)).pr(tk.u(9.)),
        };
        let coordinates = pin.position.map(|position| self.coordinates(position, cx).mx(tk.u(3.5)));
        let mark = found_button("pin-found", found, cx)
            .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.toggle_found(index, cx))));
        let go = teleport.map(|to| {
            let (variant, role) = if self.confirm { (Variant::Soft, Role::Accent) } else { (Variant::Outline, Role::Neutral) };
            // The focus stays where it was: the sidebar's height field, or the stage, whose keys work on.
            button("pin-teleport", t(cx, if self.confirm { key::MAP_CONFIRM } else { key::MAP_TELEPORT }), variant, role, Size::Sm, cx)
                .keeps_focus()
                .flex_1()
                .on_press(cx.listener(move |card, _, _, cx| {
                    if card.confirm {
                        card.confirm = false;
                        card.board.update(cx, |board, cx| board.teleport(to, cx));
                    } else {
                        card.confirm = true;
                        cx.notify();
                    }
                }))
        });
        let hide_id = group(map, pin).id.clone();
        let hide_text = match &self.hide {
            Some((at, text)) if *at == index => text.clone(),
            _ => {
                let name = group(map, pin).name.clone();
                let text = tf(cx, key::MAP_HIDE_GROUP, &[("group", Arg::Str(&name))]);
                self.hide = Some((index, text.clone()));
                text
            }
        };
        let hide_group = link("pin-hide-group", hide_text, cx).on_press(cx.listener(move |card, _, _, cx| {
            card.board.update(cx, |board, cx| {
                board.filter(
                    |view| {
                        view.hidden_groups.insert(hide_id.clone());
                    },
                    cx,
                )
            })
        }));
        // MOVE copies the pin into the user's, which stands in for it; HIDE: its place is gone.
        let hidden = board.saved.hidden(&pin.id);
        let copy = (!hidden).then(|| {
            link("pin-move", t(cx, key::MAP_PIN_MOVE), cx)
                .keeps_focus()
                .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.clone_pin(index, cx))))
        });
        let hide = link("pin-hide", t(cx, if hidden { key::MAP_PIN_UNHIDE } else { key::MAP_PIN_HIDE }), cx)
            .keeps_focus()
            .on_press(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.toggle_hidden(index, cx))));
        let foot =
            v_flex().px(tk.u(3.5)).pb(tk.u(3.)).gap(tk.u(2.)).child(h_flex().gap(tk.u(4.)).children(copy).child(hide)).child(hide_group);
        let card = self
            .panel("pin-card", cx)
            .children(shown)
            .child(head)
            .children(coordinates)
            .when(!pin.description.is_empty(), |card| {
                let board = self.board.downgrade();
                let body = markdown(("pin-text", index), pin.description.clone(), cx).on_link_click(move |url, _, _, cx| {
                    match url.strip_prefix(PIN_LINK) {
                        Some(id) => {
                            let id = id.to_owned();
                            board.update(cx, |board, cx| board.select_id(&id, cx)).ok();
                        }
                        // Links into other apps are not followed from here.
                        None if url.starts_with("https://") || url.starts_with("http://") => cx.open_url(url),
                        None => {}
                    }
                });
                card.child(div().px(tk.u(3.5)).child(body))
            })
            .child(h_flex().gap(tk.u(2.)).px(tk.u(3.5)).child(mark).children(go))
            .children(self.nearby(map, board, window, cx))
            .child(foot)
            .child(div().absolute().top(tk.u(1.5)).right(tk.u(1.5)).child(close));
        Some(card.into_any_element())
    }

    fn nearby(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Option<AnyElement> {
        if self.near.is_empty() {
            return None;
        }
        let tk = tokens(cx);
        let rows: Vec<_> = self
            .near
            .iter()
            .map(|&other| {
                let pin = &map.pins[other];
                let color = legible(map.categories[pin.group.0].color, cx);
                list_option(("pin-nearby", other), pin.name.clone(), false, cx)
                    .px(tk.u(3.5))
                    .py(tk.u(1.))
                    .gap(tk.u(2.5))
                    .child(self.images.glyph(board.icon(pin.group, cx), pin.group, color, 14., window, cx))
                    .child(clipped(("pin-nearby-name", other), Text::Hint, pin.name.clone()).flex_1().min_w_0().text_color(tk.color.text_2))
                    .child(text(Text::Tag, group(map, pin).name.clone(), cx).text_color(tk.color.text_4))
                    .on_activate(cx.listener(move |card, _, _, cx| card.board.update(cx, |board, cx| board.select(other, true, cx))))
            })
            .collect();
        Some(
            v_flex()
                .child(text(Text::Meta, t(cx, key::MAP_NEARBY), cx).text_color(tk.color.text_3).px(tk.u(3.5)).pb(tk.u(1.)))
                .child(ListBox::new(v_flex().id("pin-nearby-list"), t(cx, key::MAP_NEARBY), None).rows(rows))
                .into_any_element(),
        )
    }
}

/// A quiet action at the card's foot.
fn link(id: &'static str, label: SharedString, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let hover = tk.color.text_3;
    let row = h_flex().id(id).cursor_pointer().text_color(tk.color.text_4).hover(move |style| style.text_color(hover)).child(text(
        Text::Tag,
        label.clone(),
        cx,
    ));
    control(row, Aria::Button, label, cx)
}

#[cfg(test)]
mod tests {
    use std::{path::PathBuf, rc::Rc};

    use client::storage::Paths;
    use model::{Map, Pin, Point, Text, TileSet, Tiles};

    use super::*;

    #[test]
    fn the_nearest_pins_come_closest_first() {
        let pin = |x: f64| Pin {
            id: String::new(),
            at: Point { x, y: 0.5 },
            name: String::new(),
            description: String::new(),
            group: (0, 0),
            image: None,
            video: None,
            position: None,
            level: None,
        };
        let tiles = Tiles { template: String::new(), flipped: false, size: 256, min_zoom: 0, max_zoom: 0, bounds: None };
        let pins = [0.5, 0.9, 0.52, 0.3, 0.45, 0.6, 0.51].map(pin).into();
        let map = Map {
            tile_sets: vec![TileSet { id: String::new(), name: Text::Plain(String::new()), tiles }],
            background: 0,
            categories: Vec::new(),
            pins,
            regions: Vec::new(),
            labels: Vec::new(),
            frame: None,
            teleport: false,
            unfinished: false,
        };
        let mut board = Board::new(Paths::new(PathBuf::new()), PathBuf::new());
        board.map = Load::Ready(Rc::new(map));
        assert!(nearest(&board).is_empty());
        board.selected = Some(0);
        assert_eq!(nearest(&board), [6, 2, 4, 5]);
    }
}
