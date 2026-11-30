//! The sidebar's head: the found progress and the quick filters.

use client::map::state::{Tally, View};
use gpui_kit::{
    App, Context, Div, IntoElement,
    component::{h_flex, v_flex},
    prelude::*,
    px,
};
use model::Map;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Press, Size, Variant, button, progress as progress_bar, text, toggle},
};

use super::{super::board::Board, Sidebar};
use crate::{
    Load,
    ui::{key, text::t},
};

pub(super) fn progress(board: &Board, cx: &App) -> Div {
    let tk = tokens(cx);
    let Tally { found, total } = board.tally.iter().flatten().sum();
    let share = if total == 0 { 0. } else { found as f32 / total as f32 };
    v_flex()
        .gap(tk.u(1.5))
        .px(tk.u(3.5))
        .pt(tk.u(3.))
        .pb(tk.u(2.5))
        .child(h_flex().justify_between().child(text(Text::Meta, t(cx, key::MAP_FOUND_COUNT), cx).text_color(tk.color.text_3)).child(
            text(Text::Code, format!("{found} / {total}"), cx).text_color(if found > 0 { tk.color.accent.ink } else { tk.color.text_3 }),
        ))
        .child(progress_bar("map-progress", t(cx, key::MAP_FOUND_COUNT), share).h(px(3.)))
}

pub(super) fn quick_filters(map: &Map, board: &Board, cx: &Context<Sidebar>) -> impl IntoElement {
    let tk = tokens(cx);
    let view = board.saved.view();
    let all_hidden = map.categories.iter().flat_map(|category| &category.groups).all(|group| view.hidden_groups.contains(&group.id));
    let change = |change: fn(&mut View)| {
        cx.listener(move |sidebar: &mut Sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.filter(change, cx)))
    };
    let toggle_all = cx.listener(move |sidebar, _, _, cx| {
        sidebar.board.update(cx, |board, cx| {
            let Load::Ready(map) = &board.map else { return };
            let ids = map.categories.iter().flat_map(|category| &category.groups).map(|group| group.id.clone());
            let hidden = if all_hidden { Default::default() } else { ids.collect() };
            board.filter(|view| view.hidden_groups = hidden, cx);
        })
    });
    h_flex()
        .gap(tk.u(1.5))
        .px(tk.u(3.5))
        .pb(tk.u(3.))
        .child(
            button(
                "map-all",
                t(cx, if all_hidden { key::MAP_SHOW_ALL } else { key::MAP_HIDE_ALL }),
                Variant::Outline,
                Role::Neutral,
                Size::Sm,
                cx,
            )
            .flex_1()
            .min_w_0()
            .px(tk.u(1.))
            .on_press(toggle_all),
        )
        .child(
            toggle("map-teleportable", t(cx, key::MAP_FILTER_TELEPORT), view.teleport_only && map.teleport, Size::Sm, cx)
                .flex_1()
                .min_w_0()
                .px(tk.u(1.))
                .on_press_unless(!map.teleport, change(|view| view.teleport_only ^= true)),
        )
        .child(
            toggle("map-unfound", t(cx, key::MAP_UNFOUND), view.unfound_only, Size::Sm, cx)
                .flex_1()
                .min_w_0()
                .px(tk.u(1.))
                .on_press(change(|view| view.unfound_only ^= true)),
        )
        .child(
            button("map-refresh", t(cx, key::MAP_REFRESH), Variant::Outline, Role::Neutral, Size::Sm, cx)
                .flex_1()
                .min_w_0()
                .px(tk.u(1.))
                .on_press(cx.listener(|sidebar, _, _, cx| sidebar.maps.update(cx, |maps, cx| maps.refresh(cx)))),
        )
}
