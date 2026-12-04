//! The sidebar's tree: the user's pins, the hidden ones, regions, then the categories (the map's, then the user's),
//! whose boxes show or hide all their groups and whose groups open their lists.

use client::map::state::{Link, View};
use gpui_kit::{AnyElement, App, Context, Entity, IntoElement, Role as Aria, Toggled, Window, div, prelude::*, px, rgb};
use model::Map;
use rustc_hash::FxHashSet;
use tweak_ui::{
    Text, tokens,
    widgets::{Check, Press, checkbox, clipped, control, icon, list_row, text},
};

use super::{ICON, Sidebar, section, tally, tri};
use crate::{
    map::{board::Board, markers::legible, named_regions, packs::pack_badge},
    ui::{assets::Icon, key, text::t},
};

impl Sidebar {
    pub(super) fn tree(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let mut rows = Vec::new();
        rows.extend(self.marks_section(board, cx));
        rows.extend(self.packs_section(board, cx));
        rows.extend(self.hidden_section(map, board, cx));
        rows.extend(self.regions(map, board, cx));
        for index in 0..board.layers.categories.len() {
            rows.extend(self.category(board, index, window, cx));
        }
        rows
    }

    fn regions(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let hidden = &board.saved.view().filters.hidden_regions;
        // A region in parts: one row, shown while any part shows.
        let names: Vec<(&str, u32, Vec<String>, bool)> = named_regions(map)
            .into_iter()
            .map(|(region, parts)| {
                let shown = parts.iter().any(|part| !hidden.contains(part));
                (region.name.as_str(), region.color, parts, shown)
            })
            .collect();
        if names.is_empty() {
            return Vec::new();
        }
        // The box is every region's, unnamed outlines too.
        let every: Vec<String> = map.regions.iter().map(|region| region.id.clone()).collect();
        let check = tri(every.iter().filter(|id| !hidden.contains(*id)).count(), every.len());
        let title = t(cx, key::MAP_REGIONS);
        let mark = checkbox("map-regions-check", title.clone(), check, cx).on_press(cx.listener(move |sidebar, _, _, cx| {
            flip(&sidebar.board, |view| &mut view.filters.hidden_regions, &every, check == Check::On, cx)
        }));
        let header = section(
            "map-regions",
            self.regions_open,
            None,
            title,
            names.len().to_string(),
            Some(mark),
            cx.listener(|sidebar, _, _, cx| {
                sidebar.regions_open ^= true;
                cx.notify();
            }),
            cx,
        );
        let mut rows = vec![header.into_any_element()];
        if self.regions_open {
            for (index, (name, color, parts, shown)) in names.into_iter().enumerate() {
                let row = list_row(("map-region", index), false, cx)
                    .h(px(28.))
                    .pl(tk.u(8.))
                    .pr(tk.u(3.5))
                    .gap(tk.u(2.5))
                    .text_color(if shown { tk.color.text_2 } else { tk.color.text_4 })
                    .child(checkbox(("map-region-box", index), name.to_owned(), shown, cx))
                    .child(div().size(px(8.)).flex_none().bg(rgb(color)))
                    .child(clipped(("map-region-name", index), Text::Body, name.to_owned()).flex_1().min_w_0());
                let toggle =
                    cx.listener(move |sidebar, _, _, cx| flip(&sidebar.board, |view| &mut view.filters.hidden_regions, &parts, shown, cx));
                let row =
                    control(row, Aria::CheckBox, name.to_owned(), cx).aria_toggled(if shown { Toggled::True } else { Toggled::False });
                rows.push(row.on_press(toggle).into_any_element());
            }
        }
        rows
    }

    fn category(&mut self, board: &Board, index: usize, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let category = &board.layers.categories[index];
        let ids: Vec<Link> = category.groups.iter().map(|group| group.id.clone()).collect();
        let shown = ids.iter().filter(|id| !board.saved.view().hides(id)).count();
        let check = tri(shown, ids.len());
        let fold = fold(index, &category.id);
        let open = !self.folded.contains(&fold);
        let mark =
            checkbox(("map-category-check", index), category.name.clone(), check, cx).on_press(cx.listener(move |sidebar, _, _, cx| {
                let hide = |view: &mut View| ids.iter().for_each(|id| view.hide(id, check == Check::On));
                sidebar.board.update(cx, |board, cx| board.filter(hide, cx));
            }));
        let header = section(
            ("map-category", index),
            open,
            None,
            category.name.clone(),
            tally(category.groups.iter().map(|group| &group.tally).sum()),
            Some(mark),
            cx.listener(move |sidebar, _, _, cx| {
                if !sidebar.folded.remove(&fold) {
                    sidebar.folded.insert(fold.clone());
                }
                cx.notify();
            }),
            cx,
        );
        let mut rows = vec![header.into_any_element()];
        if open {
            let cells: Vec<_> = (0..category.groups.len()).map(|group| self.group_cell(board, (index, group), window, cx)).collect();
            rows.push(
                div()
                    .id(("map-groups", index))
                    .grid()
                    .grid_cols(2)
                    .gap_x(tk.u(1.))
                    .px(tk.u(2.5))
                    .pb(tk.u(1.5))
                    .children(cells)
                    .into_any_element(),
            );
        }
        rows
    }

    /// A group: its mark, name and count (a dot: it holds the user's pins), a crossed eye while hidden; a press opens
    /// its list.
    fn group_cell(&mut self, board: &Board, at: (usize, usize), window: &Window, cx: &Context<Self>) -> AnyElement {
        let tk = tokens(cx);
        let group = board.layers.group(at);
        let shown = !board.saved.view().hides(&group.id);
        let color = if shown { legible(group.color, cx) } else { tk.color.text_4 };
        let glyph = self.images.glyph(board.icon(group.face.as_ref(), cx), color, ICON, window, cx);
        let dim = if shown { tk.color.text_3 } else { tk.color.text_4 };
        let row = list_row(("map-group", at.1), false, cx)
            .h(px(32.))
            .px(tk.u(1.5))
            .gap(tk.u(1.5))
            .text_color(if shown { tk.color.text_2 } else { tk.color.text_4 })
            .child(glyph)
            .child(clipped(("map-group-name", at.0 * 1000 + at.1), Text::Body, group.name.clone()).flex_1().min_w_0())
            .when(!shown, |row| row.child(icon(Icon::EyeOff.path(), 12., dim)))
            .when(group.mine, |row| row.child(div().size(px(5.)).flex_none().rounded_full().bg(tk.color.accent.ink)))
            .when_some(group.id.pack().and_then(|pack| board.saved.pack(pack)), |row, pack| row.child(pack_badge(pack, cx)))
            .child(text(Text::Meta, tally(group.tally), cx).text_color(dim))
            .child(icon(Icon::ChevronRight.path(), 9., dim));
        control(row, Aria::Button, group.name.clone(), cx)
            .on_press(cx.listener(move |sidebar, _, window, cx| sidebar.open_group(Some(at), window, cx)))
            .into_any_element()
    }
}

/// A category's fold key: the map's by place, the others by id, which stays as packs come and go.
fn fold(index: usize, id: &Link) -> Result<usize, Link> {
    if matches!(id, Link::Map(_)) { Ok(index) } else { Err(id.clone()) }
}

/// A box's press: `ids` hide when all show, else they all show.
fn flip(board: &Entity<Board>, set: fn(&mut View) -> &mut FxHashSet<String>, ids: &[String], all_shown: bool, cx: &mut App) {
    let apply = |view: &mut View| {
        let set = set(view);
        if all_shown {
            set.extend(ids.iter().cloned());
        } else {
            ids.iter().for_each(|id| {
                set.remove(id);
            });
        }
    };
    board.update(cx, |board, cx| board.filter(apply, cx));
}
