//! What floats over the map and moves with it: the hovered pin's chip, the right click menu,
//! the buttons and layers, the player's readout.

use client::map::state::View;
use gpui_kit::{
    AnyElement, App, Context, Div, Hsla, IntoElement, Role as Aria, SharedString, Stateful, Toggled, Window,
    component::{h_flex, v_flex},
    div, img,
    prelude::*,
    px,
};
use model::Map;
use tweak_ui::{
    Radius, Role, Text, tokens,
    widgets::{Press, Size, Tip, Variant, WithTip, button, control as kit_control, icon, list_row, pop, text, tip},
};

use super::{Stage, input::KEY_ZOOM};
use crate::{
    map::{
        BUTTON, MARGIN,
        board::Board,
        kind,
        markers::HEAD_ABOVE,
        picture::{fill, picture, stand_in},
    },
    ui::{
        assets::Icon,
        key,
        text::{failed, t, text as source_text},
    },
};

// The right click menu's size, about.
const MENU: (f64, f64) = (150., 70.);
const CHIP_WIDTH: f32 = 260.;
// 16:9 across the chip.
const CHIP_PICTURE: f32 = 146.;
// The chip's height below its picture, about.
const CHIP_TEXT: f32 = 76.;

impl Stage {
    /// The pin the cursor rests on, beside it: its picture across the top, then what it is.
    pub(super) fn chip(&mut self, map: &Map, board: &Board, window: &Window, cx: &App) -> Option<AnyElement> {
        let (index, camera) = (self.shown.chip.filter(|pin| board.selected != Some(*pin))?, self.camera?);
        let tk = tokens(cx);
        let pin = &map.pins[index];
        let ((x, y), (width, height)) = (camera.to_view(pin.at, self.size()), self.size());
        let (wide, tall) = (f64::from(CHIP_WIDTH), f64::from(CHIP_TEXT + if pin.image.is_some() { CHIP_PICTURE } else { 0. }));
        let left = if x + 24. + wide > width { x - 24. - wide } else { x + 24. };
        let top = (y - HEAD_ABOVE - 40.).min(height - tall - f64::from(MARGIN)).max(f64::from(MARGIN));
        let about = plain(&pin.description);
        let info = v_flex()
            .p(tk.u(2.5))
            .gap(tk.u(0.75))
            .child(text(Text::Name, pin.name.clone(), cx).truncate().text_color(tk.color.text_1))
            .child(text(Text::Tag, kind(map, pin), cx).truncate().text_color(tk.color.text_3))
            .when(!about.is_empty(), |info| {
                info.child(text(Text::Hint, about, cx).pt(tk.u(0.75)).line_clamp(2).text_color(tk.color.text_2))
            })
            .when(board.saved.found(&pin.id), |info| {
                let accent = tk.color.accent.ink;
                info.child(
                    h_flex()
                        .pt(tk.u(0.75))
                        .gap(tk.u(1.25))
                        .child(icon(Icon::Check.path(), 10., accent))
                        .child(text(Text::Tag, t(cx, key::MAP_FOUND), cx).text_color(accent)),
                )
            });
        let preview = pin.image.as_ref().map(|image| {
            let under = stand_in(pin.group, map, board, &mut self.images, window, cx);
            picture(
                ("pin-pictures", index),
                under,
                [fill(img(image.preview.clone()), ("pin-media", index))],
                (CHIP_WIDTH - 2., CHIP_PICTURE),
            )
        });
        let chip = pop(cx)
            .overflow_hidden()
            .absolute()
            .left(px(left as f32))
            .top(px(top as f32))
            .w(px(CHIP_WIDTH))
            .flex()
            .flex_col()
            .children(preview)
            .child(info);
        Some(chip.into_any_element())
    }

    /// What a right click beside the pins offers: a pin of the user's own, the player moved there.
    pub(super) fn target_menu(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Option<AnyElement> {
        let (target, camera) = (self.shown.target?, self.camera?);
        let tk = tokens(cx);
        let ((x, y), (width, height)) = (camera.to_view(target, self.size()), self.size());
        let (x, y) = (x.min(width - MENU.0).max(0.), y.min(height - MENU.1).max(0.));
        let teleport = board.can_teleport_to_plane(map).then(|| {
            button("map-teleport", t(cx, key::MAP_TELEPORT_HERE), Variant::Soft, Role::Accent, Size::Sm, cx).on_press(cx.listener(
                move |stage, _, _, cx| {
                    stage.shown.target = None;
                    stage.board.update(cx, |board, cx| board.teleport_to_plane(target, cx));
                },
            ))
        });
        let add = button("map-add-mark", t(cx, key::MAP_ADD_PIN), Variant::Outline, Role::Neutral, Size::Sm, cx).on_press(cx.listener(
            move |stage, _, _, cx| {
                stage.board.update(cx, |board, cx| {
                    board.add_mark(target, None, cx);
                })
            },
        ));
        let menu = pop(cx)
            .occlude()
            .absolute()
            .left(px(x as f32))
            .top(px(y as f32))
            .p(tk.u(1.))
            .flex()
            .flex_col()
            .gap(tk.u(1.))
            .child(add)
            .children(teleport);
        Some(menu.into_any_element())
    }

    /// Bottom right: follow the player, pin the player's position, zoom, layers.
    pub(super) fn buttons(&self, map: &Map, board: &Board, cx: &Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let locate = board.player.filter(|_| map.frame.is_some()).map(|_| {
            let pin = board.here;
            let (first, last) = (if pin { Corner::Top } else { Corner::All }, Corner::Bottom);
            let follow = control("map-follow", t(cx, key::MAP_FOLLOW), Icon::Player, self.follow, first, cx)
                .aria_toggled(if self.follow { Toggled::True } else { Toggled::False })
                .on_press(cx.listener(|stage, _, _, cx| {
                    stage.follow ^= true;
                    stage.center_on_player();
                    cx.notify();
                }));
            let hint = t(cx, key::MAP_PIN_POSITION);
            let at_player = pin.then(|| {
                control("map-pin-position", hint.clone(), Icon::Pin, false, last, cx)
                    .on_press(cx.listener(|stage, _, _, cx| stage.board.update(cx, |board, cx| board.mark_player(cx))))
            });
            let cells = [(follow, None)].into_iter().chain(at_player.map(|button| (button, Some(tip(hint))))).collect();
            plate(self.follow, cells, cx)
        });
        let zoom_in = control("map-zoom-in", t(cx, key::MAP_ZOOM_IN), Icon::Plus, false, Corner::Top, cx)
            .on_press(cx.listener(|stage, _, _, cx| stage.key_zoom(KEY_ZOOM, cx)));
        let zoom_out = control("map-zoom-out", t(cx, key::MAP_ZOOM_OUT), Icon::Minus, false, Corner::Bottom, cx)
            .on_press(cx.listener(|stage, _, _, cx| stage.key_zoom(1. / KEY_ZOOM, cx)));
        let layers = control("map-layers", t(cx, key::MAP_LAYERS), Icon::Layers, self.layers_open, Corner::All, cx)
            .aria_expanded(self.layers_open)
            .on_press(cx.listener(|stage, _, _, cx| {
                stage.layers_open ^= true;
                cx.notify();
            }));
        let layers = plate(self.layers_open, vec![(layers, None)], cx);
        h_flex()
            .occlude()
            .absolute()
            .right(px(MARGIN))
            .bottom(px(MARGIN))
            .items_end()
            .gap(tk.u(2.))
            .when(self.layers_open, |row| row.child(layers_menu(map, board, cx)))
            .child(v_flex().gap(tk.u(2.)).children(locate).child(plate(false, vec![(zoom_in, None), (zoom_out, None)], cx)).child(layers))
    }

    /// Where the player is, and what went wrong last.
    pub(super) fn readout(&self, board: &Board, cx: &App) -> impl IntoElement {
        let tk = tokens(cx);
        let chip = |role: Text, content: SharedString, ink: Hsla, edge: Hsla| {
            text(role, content, cx)
                .px(tk.u(2.))
                .py(tk.u(1.))
                .rounded(tk.radius(Radius::Base))
                .border_1()
                .border_color(edge)
                .bg(tk.color.scrim)
                .text_color(ink)
        };
        h_flex()
            .absolute()
            .left(px(MARGIN))
            .bottom(px(MARGIN))
            .gap(tk.u(2.))
            .when_some(board.player, |strip, [x, y, z]| {
                strip.child({
                    let (ax, ay, az) = (t(cx, key::MAP_AXIS_X), t(cx, key::MAP_AXIS_Y), t(cx, key::MAP_AXIS_Z));
                    chip(Text::Code, format!("{ax} {x:.0} · {ay} {y:.0} · {az} {z:.0}").into(), tk.color.accent.ink, tk.color.accent.edge)
                })
            })
            .when_some(board.note.as_ref(), |strip, failure| {
                strip.child(chip(Text::Meta, failed(cx, key::TELEPORT_FAILED, failure), tk.color.warning.ink, tk.color.warning.edge))
            })
    }
}

/// The map's tile sets, when it has more than one, then its layers: grouping on the minimap for a map it shows, the
/// rises while the player's height is told.
fn layers_menu(map: &Map, board: &Board, cx: &Context<Stage>) -> impl IntoElement {
    let (tk, view) = (tokens(cx), board.saved.view());
    let option = |id: (&'static str, usize), role: Aria, label: SharedString, on: bool| {
        let row = list_row(id, false, cx)
            .h(px(28.))
            .px(tk.u(2.5))
            .gap(tk.u(2.5))
            .child(
                div()
                    .size(px(11.))
                    .flex_none()
                    .rounded(tk.radius(Radius::Sm))
                    .border_1()
                    .border_color(if on { tk.color.accent.base } else { tk.color.stroke_3 })
                    .when(on, |check| check.bg(tk.color.accent.base)),
            )
            .child(text(Text::Tag, label.clone(), cx).text_color(if on { tk.color.text_1 } else { tk.color.text_3 }));
        kit_control(row, role, label, cx).aria_toggled(if on { Toggled::True } else { Toggled::False })
    };
    let layer = |slot: usize, label: SharedString, on: bool, flip: fn(&mut View)| {
        option(("map-layer", slot), Aria::CheckBox, label, on)
            .on_press(cx.listener(move |stage, _, _, cx| stage.board.update(cx, |board, cx| board.filter(flip, cx))))
    };
    let chosen = view.tile_set_of(map).0;
    let sets = map.tile_sets.iter().enumerate().map(|(index, set)| {
        let id = set.id.clone();
        option(("map-tiles", index), Aria::RadioButton, source_text(cx, &set.name), index == chosen).on_press(cx.listener(
            move |stage, _, _, cx| {
                let id = id.clone();
                stage.board.update(cx, |board, cx| board.filter(|view| view.tile_set = Some(id), cx));
            },
        ))
    });
    pop(cx)
        .w(px(170.))
        .p(tk.u(1.))
        .flex()
        .flex_col()
        .when(map.tile_sets.len() > 1, |menu| menu.child(v_flex().children(sets)).child(div().h(px(1.)).my(tk.u(1.)).bg(tk.color.stroke_1)))
        .when(!map.labels.is_empty(), |menu| menu.child(layer(0, t(cx, key::MAP_LAYER_LABELS), view.labels, |view| view.labels ^= true)))
        .when(!map.regions.is_empty(), |menu| {
            menu.child(layer(1, t(cx, key::MAP_LAYER_REGIONS), view.regions, |view| view.regions ^= true))
        })
        .child(layer(2, t(cx, key::MAP_LAYER_CLUSTERS), view.clusters, |view| view.clusters ^= true))
        .when(view.clusters && map.frame.is_some(), |menu| {
            // Under its square: a choice within the one above.
            let mini = layer(3, t(cx, key::MAP_LAYER_MINI_CLUSTERS), view.mini_clusters, |view| view.mini_clusters ^= true);
            menu.child(mini.pl(tk.u(7.5)))
        })
        .when(board.here, |menu| menu.child(layer(4, t(cx, key::MAP_LAYER_RISES), view.rises, |view| view.rises ^= true)))
}

#[derive(Clone, Copy)]
enum Corner {
    All,
    Top,
    Bottom,
}

/// A map button without a panel, for a `plate`; `on` lights it in the accent, `corner` rounds its wash to the plate's.
fn control(id: &'static str, name: SharedString, glyph: Icon, on: bool, corner: Corner, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let hover = tk.color.hover;
    let inner = (tk.radius(Radius::Base) - px(1.)).max(px(0.));
    let shape = |el: Stateful<Div>| match corner {
        Corner::All => el.rounded(inner),
        Corner::Top => el.rounded_t(inner),
        Corner::Bottom => el.rounded_b(inner),
    };
    let face = shape(div().id(id))
        .flex()
        .items_center()
        .justify_center()
        .cursor_pointer()
        .when(on, |el| el.bg(tk.color.accent.soft))
        .hover(move |style| style.bg(hover))
        .child(icon(glyph.path(), 15., if on { tk.color.accent.ink } else { tk.color.text_2 }));
    kit_control(face, Aria::Button, name, cx)
}

/// One panel for its buttons, a hairline between them: a panel each would be a glass each, seamed where they meet. A
/// button may carry a tip.
fn plate(on: bool, buttons: Vec<(Stateful<Div>, Option<Tip>)>, cx: &App) -> Div {
    let tk = tokens(cx);
    let hairline = tk.material.pop.stroke;
    pop(cx)
        .rounded(tk.radius(Radius::Base))
        .when(on, |el| el.border_color(tk.color.accent.edge))
        .w(px(BUTTON))
        .h(px(BUTTON * buttons.len() as f32))
        .flex()
        .flex_col()
        .children(buttons.into_iter().enumerate().map(|(at, (button, hint))| {
            let button = button.flex_1().w_full().when(at > 0, |button| button.border_t_1().border_color(hairline));
            match hint {
                Some(hint) => button.tip(hint).into_any_element(),
                None => button.into_any_element(),
            }
        }))
}

/// The first paragraph of markdown as plain text.
fn plain(markdown: &str) -> String {
    let mut rest = markdown.lines().map(str::trim).find(|line| !line.is_empty()).unwrap_or_default();
    // Links keep their text.
    let mut text = String::new();
    while let Some(at) = rest.find("](") {
        text.push_str(&rest[..at]);
        rest = closing(&rest[at + 1..]).map_or("", |end| &rest[at + end + 2..]);
    }
    text.push_str(rest);
    text.chars().filter(|c| !"*_#>`[".contains(*c)).collect::<String>().trim().to_owned()
}

/// The `)` closing the `(` that `text` starts with, past pairs inside it.
fn closing(text: &str) -> Option<usize> {
    let mut depth = 0;
    text.char_indices().find_map(|(at, c)| {
        match c {
            '(' => depth += 1,
            ')' => depth -= 1,
            _ => {}
        }
        (depth == 0).then_some(at)
    })
}

#[cfg(test)]
mod tests {
    #[test]
    fn plain_text_keeps_what_links_say() {
        assert_eq!(
            super::plain(
                "
**Read** [Fallout](https://w/Fallout_(series)) or [Gate](pin:a).
More"
            ),
            "Read Fallout or Gate."
        );
    }
}
