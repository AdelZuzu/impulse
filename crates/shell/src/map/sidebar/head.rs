//! The sidebar's head: the search, an open group's bar, the view, the found progress and TELEPORTABLE ONLY.

use client::map::state::{Builtin, Tally};
use gpui_kit::{
    AnyElement, App, Context, Div, IntoElement, Role as Aria, Toggled, Window,
    component::{h_flex, v_flex},
    div,
    prelude::*,
    px,
};
use i18n::{Arg, Key};
use model::Map;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{
        Dropdown, MenuEvent, Press, Size, Variant, checkbox, clipped, control, icon, icon_button, input as bare, keycap, list_row,
        pressable, progress as progress_bar, switch, text,
    },
};

use super::{super::board::Board, Sidebar};
use crate::{
    Load,
    map::kind,
    ui::{
        assets::Icon,
        input::slash,
        key,
        select::select_face,
        text::{t, tf},
    },
};

impl Sidebar {
    /// `/`, the open group's chip, the field, then CLEAR while something is typed, else the search's key.
    pub(super) fn search_row(&self, board: &Board, cx: &Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let typed = !self.search.read(cx).value().is_empty();
        let chip = board.scoped_group().map(|group| {
            pressable("map-scope-chip", t(cx, key::MAP_BACK), Variant::Soft, Role::Accent, Size::Sm, cx)
                .flex_none()
                .max_w(px(140.))
                .gap(tk.u(1.5))
                .child(clipped("map-scope-name", Text::Tag, group.name.clone()).min_w_0())
                .child(icon(Icon::Close.path(), 8., tk.color.accent.ink))
                .on_press(cx.listener(|sidebar, _, window, cx| sidebar.open_group(None, window, cx)))
        });
        let end = if typed {
            icon_button("map-search-clear", t(cx, key::MAP_SEARCH_CLEAR), icon(Icon::Close.path(), 10., tk.color.text_3), 24., cx)
                .on_press(cx.listener(|sidebar, _, window, cx| sidebar.clear_search(window, cx)))
                .into_any_element()
        } else {
            keycap("map-search-key", t(cx, key::MAP_SEARCH_KEY), cx).into_any_element()
        };
        h_flex()
            .h(px(40.))
            .flex_none()
            .px(tk.u(3.5))
            .gap(tk.u(2.))
            .border_b_1()
            .border_color(tk.color.stroke_1)
            .child(slash(cx))
            .children(chip)
            .child(div().flex_1().min_w_0().child(bare(&self.search, Text::Field, cx)))
            .child(end)
    }

    /// What shows over the tree or the list.
    pub(super) fn head(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let mut rows = Vec::new();
        if let Some(at) = board.scope() {
            rows.push(self.group_bar(map, board, at, cx).into_any_element());
        }
        let tally = counted(board);
        rows.push(self.view_row(map, board, tally, cx).into_any_element());
        rows.push(progress(board, tally, cx).into_any_element());
        if map.unfinished {
            let notice = h_flex().gap(tk.u(2.)).mx(tk.u(3.5)).mb(tk.u(2.)).child(icon(Icon::Warn.path(), 12., tk.color.warning.ink));
            let note = text(Text::Hint, t(cx, key::MAP_UNFINISHED), cx).flex_1().min_w_0().text_color(tk.color.text_3);
            rows.push(notice.child(note).into_any_element());
        }
        if board.teleports(map) {
            rows.push(self.teleportable(board, cx).into_any_element());
        }
        rows
    }

    /// VIEW and the built-in views, each with how many places it shows (the open group's); filters that are none of
    /// them show as CUSTOM.
    fn view_row(&self, map: &Map, board: &Board, Tally { found, total }: Tally, cx: &Context<Self>) -> Div {
        let tk = tokens(cx);
        let counted =
            |view: Key, count: usize| tf(cx, key::MAP_VIEW_COUNT, &[("view", Arg::Str(&t(cx, view))), ("count", Arg::Num(count as f64))]);
        let views = Builtin::ALL.map(|view| match view {
            Builtin::Everything => counted(name(view), total),
            Builtin::Unfound => counted(name(view), total - found),
            Builtin::Found => counted(name(view), found),
            Builtin::Nothing => t(cx, name(view)),
        });
        let current = board.saved.view().builtin(map, board.teleports(map));
        let at = current.and_then(|current| Builtin::ALL.iter().position(|view| *view == current));
        let shown = at.map_or_else(
            || counted(key::MAP_VIEW_CUSTOM, (0..map.pins.len()).filter(|&index| board.shows(map, index)).count()),
            |at| views[at].clone(),
        );
        let at = at.unwrap_or(usize::MAX);
        let sidebar = cx.weak_entity();
        let on_event = move |event, _: &mut Window, cx: &mut App| {
            sidebar
                .update(cx, |sidebar, cx| {
                    sidebar.views_open = matches!(event, MenuEvent::Open(true));
                    if let MenuEvent::Pick(at) = event {
                        sidebar.board.update(cx, |board, cx| {
                            let Load::Ready(map) = &board.map else { return };
                            let map = map.clone();
                            board.filter(|view| view.apply(Builtin::ALL[at], &map), cx);
                        });
                    }
                    cx.notify();
                })
                .ok();
        };
        let select = Dropdown::new(move |_| select_face("map-view", shown, cx), t(cx, key::MAP_VIEW), views, at, on_event)
            .flex_1()
            .min_w_0()
            .open(self.views_open);
        h_flex()
            .px(tk.u(3.5))
            .pt(tk.u(2.5))
            .gap(tk.u(2.5))
            .child(text(Text::Meta, t(cx, key::MAP_VIEW), cx).text_color(tk.color.text_3))
            .child(select)
    }

    /// Back to the tree under the group's crumb, and ON MAP for the whole group.
    fn group_bar(&self, map: &Map, board: &Board, at: (usize, usize), cx: &Context<Self>) -> Div {
        let tk = tokens(cx);
        let group = &map.categories[at.0].groups[at.1];
        let shown = !board.saved.view().hidden_groups.contains(&group.id);
        let back = pressable("map-back", t(cx, key::MAP_BACK), Variant::Ghost, Role::Neutral, Size::Sm, cx)
            .flex_1()
            .min_w_0()
            .justify_start()
            .px(tk.u(1.5))
            .gap(tk.u(1.5))
            .child(icon(Icon::ChevronLeft.path(), 12., tk.color.text_3))
            .child(clipped("map-crumb", Text::Tag, kind(map, at)).min_w_0().text_color(tk.color.text_2))
            .on_press(cx.listener(|sidebar, _, window, cx| sidebar.open_group(None, window, cx)));
        let id = group.id.clone();
        let on_map = switch("map-on-map", t(cx, key::MAP_ON_MAP), shown, cx).on_press(cx.listener(move |sidebar, _, _, cx| {
            sidebar.board.update(cx, |board, cx| {
                board.filter(
                    |view| {
                        if !view.hidden_groups.remove(&id) {
                            view.hidden_groups.insert(id.clone());
                        }
                    },
                    cx,
                )
            })
        }));
        h_flex().px(tk.u(2.)).pt(tk.u(2.)).gap(tk.u(2.)).child(back).child(
            h_flex()
                .flex_none()
                .gap(tk.u(2.))
                .child(text(Text::Meta, t(cx, key::MAP_ON_MAP), cx).text_color(tk.color.text_3))
                .child(on_map),
        )
    }

    fn teleportable(&self, board: &Board, cx: &Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let (name, on) = (t(cx, key::MAP_TELEPORTABLE_ONLY), board.saved.view().teleport_only);
        let row = list_row("map-teleportable", false, cx)
            .h(px(30.))
            .px(tk.u(3.5))
            .gap(tk.u(2.5))
            .child(checkbox("map-teleportable-box", name.clone(), on, cx))
            .child(text(Text::Body, name.clone(), cx).text_color(tk.color.text_2));
        control(row, Aria::CheckBox, name, cx).aria_toggled(if on { Toggled::True } else { Toggled::False }).on_press(
            cx.listener(|sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.filter(|view| view.teleport_only ^= true, cx))),
        )
    }
}

/// FOUND (in the open group), how many of how many and the share, over a bar.
fn progress(board: &Board, Tally { found, total }: Tally, cx: &App) -> Div {
    let tk = tokens(cx);
    let percent = (found * 100 + total / 2).checked_div(total).unwrap_or(0);
    let label = match board.scoped_group() {
        Some(group) => tf(cx, key::MAP_FOUND_IN, &[("group", Arg::Str(&group.name))]),
        None => t(cx, key::MAP_FOUND_COUNT),
    };
    let share = if total == 0 { 0. } else { found as f32 / total as f32 };
    let numbers = h_flex()
        .gap(tk.u(1.5))
        .child(text(Text::Code, format!("{found} / {total}"), cx).text_color(if found > 0 { tk.color.accent.ink } else { tk.color.text_3 }))
        .child(text(Text::Code, tf(cx, key::MAP_FOUND_PERCENT, &[("percent", Arg::Num(percent as f64))]), cx).text_color(tk.color.text_3));
    v_flex()
        .gap(tk.u(1.5))
        .px(tk.u(3.5))
        .pt(tk.u(2.5))
        .pb(tk.u(2.5))
        .child(h_flex().justify_between().child(text(Text::Meta, label.clone(), cx).text_color(tk.color.text_3)).child(numbers))
        .child(progress_bar("map-progress", label, share).h(px(3.)))
}

/// The open group's tally, else the map's.
fn counted(board: &Board) -> Tally {
    match board.scope() {
        Some((category, group)) => board.tally[category][group],
        None => board.tally.iter().flatten().sum(),
    }
}

fn name(view: Builtin) -> Key {
    match view {
        Builtin::Everything => key::MAP_VIEW_EVERYTHING,
        Builtin::Unfound => key::MAP_UNFOUND,
        Builtin::Found => key::MAP_FOUND,
        Builtin::Nothing => key::MAP_VIEW_NOTHING,
    }
}
