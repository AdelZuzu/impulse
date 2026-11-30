//! The sidebar's list of the user's own pins, with a switch for all of them.

use client::map::state::{Mark, PALETTE};
use gpui_kit::{AnyElement, App, Context, IntoElement, SharedString, component::v_flex, div, prelude::*, px, rgb};
use i18n::Arg;
use tweak_ui::{
    Text, tokens,
    widgets::{ListBox, Press, clipped, hint, list_option},
};

use super::{Sidebar, section, section_check};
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
        let (marks, shown) = (&board.saved.marks, board.saved.marks_shown);
        let toggle =
            section_check("marks-check", t(cx, key::MAP_MY_PINS), PALETTE[0], shown, cx).on_press(cx.listener(|sidebar, _, _, cx| {
                sidebar.board.update(cx, |board, cx| board.filter(|saved| saved.marks_shown ^= true, cx));
            }));
        let header = section(
            "map-marks",
            self.marks_open,
            t(cx, key::MAP_MY_PINS),
            marks.len().to_string(),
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
        if marks.is_empty() {
            let empty = hint(t(cx, key::MAP_NO_PINS), cx).px(tk.u(8.)).pb(tk.u(2.));
            rows.push(empty.into_any_element());
            return rows;
        }
        let items: Vec<_> = marks
            .iter()
            .enumerate()
            .map(|(index, mark)| {
                let label = title(index, mark, cx);
                list_option(("map-mark", index), label.clone(), board.mark == Some(index), cx)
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
                        cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.select_mark(index, true, cx))),
                    )
            })
            .collect();
        let list =
            ListBox::new(v_flex().id("map-marks-list"), t(cx, key::MAP_MY_PINS), board.mark.filter(|&i| i < marks.len())).rows(items);
        rows.push(list.into_any_element());
        rows
    }
}

/// An unnamed mark goes by its place in the list.
fn title(index: usize, mark: &Mark, cx: &App) -> SharedString {
    if mark.name.trim().is_empty() {
        let number = (index + 1).to_string();
        tf(cx, key::MAP_PIN_NAME, &[("number", Arg::Str(&number)), ("count", Arg::Num((index + 1) as f64))])
    } else {
        mark.name.clone().into()
    }
}
