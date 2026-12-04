//! The sidebar's list of My map's pins of no group, with a switch for them.

use client::map::state::{UserPin, View};
use gpui_kit::{AnyElement, App, Context, ElementId, IntoElement, SharedString, component::v_flex, div, prelude::*, px, rgb};
use i18n::Arg;
use tweak_ui::{
    Text, tokens,
    widgets::{ListBox, Press, checkbox, clipped, hint, list_option},
};

use super::{Sidebar, section};
use crate::{
    map::board::Board,
    ui::{
        key,
        text::{t, tf},
    },
};

impl Sidebar {
    pub(super) fn marks_section(&self, board: &Board, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        // Those in a group are listed with it.
        let loose: Vec<&UserPin> = board.saved.my_pins().filter(|pin| board.layers.group_of(pin).is_none()).collect();
        let (count, shown) = (loose.len(), board.saved.view().pins_shown());
        let toggle = checkbox("marks-check", t(cx, key::MAP_MY_PINS), shown, cx).on_press(cx.listener(|sidebar, _, _, cx| {
            sidebar.board.update(cx, |board, cx| board.filter(View::toggle_pins, cx));
        }));
        let header = section(
            "map-marks",
            self.marks_open,
            None,
            t(cx, key::MAP_MY_PINS),
            count.to_string(),
            Some(toggle),
            cx.listener(|sidebar, _, _, cx| {
                sidebar.marks_open ^= true;
                cx.notify();
            }),
            cx,
        );
        let mut rows = vec![header.into_any_element()];
        if !self.marks_open {
            return rows;
        }
        if count == 0 {
            let empty = hint(t(cx, key::MAP_NO_PINS), cx).px(tk.u(8.)).pb(tk.u(2.));
            rows.push(empty.into_any_element());
            return rows;
        }
        rows.push(self.pins_list("map-marks-list", t(cx, key::MAP_MY_PINS), &loose, shown, board, cx));
        rows
    }

    /// `pins`, a row each, which opens its card; dimmed unless `shown`.
    pub(super) fn pins_list(
        &self,
        id: impl Into<ElementId>,
        label: SharedString,
        pins: &[&UserPin],
        shown: bool,
        board: &Board,
        cx: &Context<Self>,
    ) -> AnyElement {
        let tk = tokens(cx);
        let current = board.mark.as_ref().and_then(|open| pins.iter().position(|mark| mark.id == *open));
        let items: Vec<_> = pins
            .iter()
            .enumerate()
            .map(|(index, mark)| {
                let (id, label) = (mark.id.clone(), title(index, mark, cx));
                list_option(("map-mark", index), label.clone(), current == Some(index), cx)
                    .h(px(28.))
                    .pl(tk.u(8.))
                    .pr(tk.u(3.5))
                    .gap(tk.u(2.5))
                    .child(div().size(px(10.)).flex_none().bg(rgb(mark.color)))
                    .child(clipped(("map-mark-name", index), Text::Body, label).flex_1().min_w_0().text_color(if shown {
                        tk.color.text_2
                    } else {
                        tk.color.text_4
                    }))
                    .on_activate(
                        cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.select_mark(id.clone(), true, cx))),
                    )
            })
            .collect();
        ListBox::new(v_flex().id(id), label, current).rows(items).into_any_element()
    }
}

/// An unnamed mark goes by its place in the list.
fn title(index: usize, mark: &UserPin, cx: &App) -> SharedString {
    if mark.name.trim().is_empty() {
        let number = (index + 1).to_string();
        tf(cx, key::MAP_PIN_NAME, &[("number", Arg::Str(&number)), ("count", Arg::Num((index + 1) as f64))])
    } else {
        mark.name.clone().into()
    }
}
