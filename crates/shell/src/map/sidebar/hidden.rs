//! The sidebar's list of the map's pins the user hid: a row opens its pin, whose card shows it again.

use gpui_kit::{AnyElement, Context, IntoElement, component::v_flex, div, prelude::*, px, rgb};
use model::Map;
use tweak_ui::{
    Text, tokens,
    widgets::{ListBox, Press, clipped, list_option, text},
};

use super::{Sidebar, section};
use crate::{
    map::{board::Board, group},
    ui::{key, text::t},
};

impl Sidebar {
    pub(super) fn hidden_section(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let hidden: Vec<usize> = (0..map.pins.len()).filter(|&index| board.layers.hides(index)).collect();
        if hidden.is_empty() {
            return Vec::new();
        }
        let header = section(
            "map-hidden",
            self.hidden_open,
            None,
            t(cx, key::MAP_HIDDEN_PINS),
            hidden.len().to_string(),
            None,
            cx.listener(|sidebar, _, _, cx| {
                sidebar.hidden_open ^= true;
                cx.notify();
            }),
            cx,
        );
        let mut rows = vec![header.into_any_element()];
        if !self.hidden_open {
            return rows;
        }
        let current = hidden.iter().position(|&index| board.selected == Some(index));
        let items: Vec<_> = hidden
            .into_iter()
            .map(|index| {
                let pin = &map.pins[index];
                list_option(("map-hidden-pin", index), pin.name.clone(), board.selected == Some(index), cx)
                    .h(px(28.))
                    .pl(tk.u(8.))
                    .pr(tk.u(3.5))
                    .gap(tk.u(2.5))
                    .child(div().size(px(10.)).flex_none().bg(rgb(map.categories[pin.group.0].color)))
                    .child(clipped(("map-hidden-name", index), Text::Body, pin.name.clone()).flex_1().min_w_0().text_color(tk.color.text_4))
                    .child(text(Text::Tag, group(map, pin).name.clone(), cx).text_color(tk.color.text_4))
                    .on_activate(cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.select(index, true, cx))))
            })
            .collect();
        rows.push(ListBox::new(v_flex().id("map-hidden-list"), t(cx, key::MAP_HIDDEN_PINS), current).rows(items).into_any_element());
        rows
    }
}
