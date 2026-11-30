//! Left of the map: the search, progress, quick filters, the user's pins, the hidden ones, regions, the categories and
//! their groups;
//! while something is typed, the places it finds. A view of its own: what moves on the map does not rebuild it.

mod head;
mod hidden;
mod marks;
mod teleport;

use std::{collections::HashSet, rc::Rc, sync::Arc};

use client::map::state::{Tally, View};
use gpui_kit::{
    AnyElement, App, ClickEvent, Context, Div, ElementId, Entity, Focusable, IntoElement, MouseButton, Render, RenderImage, Role as Aria,
    SharedString, Stateful, Subscription, Toggled, Window,
    component::{
        h_flex,
        input::{InputEvent, InputState},
        v_flex,
    },
    div,
    prelude::*,
    px, rgb,
};
use i18n::Arg;
use model::Map;
use rustc_hash::FxHashSet;
use tweak_ui::{
    Radius, Text, tokens,
    widgets::{Edge, ListBox, Press, bar, clipped, control, icon, list_option, list_row, text},
};

use super::{
    Maps,
    board::{Board, BoardEvent},
    kind,
    markers::{Images, MarkerPalette, ink, legible},
};
use crate::{
    Load,
    ui::{
        Look,
        assets::Icon,
        input::{filter, input},
        key,
        text::{t, tf},
    },
};

pub const WIDTH: f32 = 320.;
// Search results listed at once.
const LISTED: usize = 100;
const ICON: f32 = 16.;

pub struct Sidebar {
    maps: Entity<Maps>,
    board: Entity<Board>,
    search: Entity<InputState>,
    lift: Entity<InputState>,
    // The search's placeholder follows the language.
    _relabel: Subscription,
    folded: HashSet<usize>,
    regions_open: bool,
    marks_open: bool,
    hidden_open: bool,
    // What the search finds, names first; dropped when what shows changes.
    matches: Option<Rc<[usize]>>,
    images: Images,
    // Images to drop from the atlas when the sidebar is next drawn.
    stale: Vec<Arc<RenderImage>>,
}

impl Sidebar {
    pub fn new(maps: Entity<Maps>, window: &mut Window, cx: &mut Context<Self>) -> Self {
        let board = maps.read(cx).board().clone();
        let (search, relabel) = input(key::MAP_SEARCH, window, cx);
        cx.subscribe(&search, |sidebar, search, event: &InputEvent, cx| {
            if matches!(event, InputEvent::Change) {
                let query = search.read(cx).value().trim().to_lowercase();
                sidebar.board.update(cx, |board, cx| board.set_query(query, cx));
            }
        })
        .detach();
        cx.observe_in(&board, window, |sidebar, _, window, cx| {
            sidebar.follow_lift(window, cx);
            cx.notify();
        })
        .detach();
        cx.observe_global::<Look>(|sidebar, _| sidebar.stale.extend(sidebar.images.clear())).detach();
        cx.subscribe(&board, |sidebar, _, event: &BoardEvent, _| match event {
            BoardEvent::Installed { first, .. } => {
                sidebar.stale.extend(sidebar.images.clear());
                sidebar.matches = None;
                if *first {
                    sidebar.folded.clear();
                }
            }
            BoardEvent::Filtered => sidebar.matches = None,
            _ => {}
        })
        .detach();
        let lift = teleport::lift_field(board.read(cx).lift(), window, cx);
        Self {
            maps,
            board,
            search,
            lift,
            _relabel: relabel,
            folded: HashSet::new(),
            regions_open: false,
            marks_open: true,
            hidden_open: false,
            matches: None,
            images: Images::default(),
            stale: Vec::new(),
        }
    }

    pub fn focus_search(&self, window: &mut Window, cx: &mut App) {
        self.search.update(cx, |search, cx| search.focus(window, cx));
    }

    pub fn has_focus(&self, window: &Window, cx: &App) -> bool {
        [&self.search, &self.lift].iter().any(|field| field.focus_handle(cx).is_focused(window))
    }

    pub fn hide(&mut self, window: &mut Window) {
        self.matches = None;
        self.stale.extend(self.images.clear());
        for image in self.stale.drain(..) {
            let _ = window.drop_image(image);
        }
    }

    fn filters(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let mut rows = vec![head::progress(board, cx).into_any_element()];
        if map.unfinished {
            let notice = h_flex().gap(tk.u(2.)).mx(tk.u(3.5)).mb(tk.u(2.)).child(icon(Icon::Warn.path(), 12., tk.color.warning.ink));
            let note = text(Text::Hint, t(cx, key::MAP_UNFINISHED), cx).flex_1().min_w_0().text_color(tk.color.text_3);
            rows.push(notice.child(note).into_any_element());
        }
        rows.push(head::quick_filters(map, board, cx).into_any_element());
        if teleport::lift_shown(board) {
            rows.push(self.lift_row(cx).into_any_element());
        }
        rows.extend(self.marks_section(board, cx));
        rows.extend(self.hidden_section(map, board, cx));
        rows.extend(self.regions(map, board, cx));
        for index in 0..map.categories.len() {
            rows.extend(self.category(map, board, index, window, cx));
        }
        rows
    }

    fn regions(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        // Regions of one name are a region in parts: one row.
        let mut seen = HashSet::new();
        let names: Vec<(&str, u32)> = map
            .regions
            .iter()
            .filter(|region| !region.name.is_empty() && seen.insert(region.name.as_str()))
            .map(|region| (region.name.as_str(), region.color))
            .collect();
        if names.is_empty() {
            return Vec::new();
        }
        let open = self.regions_open;
        let header = section(
            "map-regions",
            open,
            t(cx, key::MAP_REGIONS),
            names.len().to_string(),
            None,
            cx.listener(|sidebar, _, _, cx| {
                sidebar.regions_open ^= true;
                cx.notify();
            }),
            cx,
        );
        let mut rows = vec![header.into_any_element()];
        if open {
            for (index, (name, color)) in names.into_iter().enumerate() {
                let parts: Vec<String> = map.regions.iter().filter(|region| region.name == name).map(|region| region.id.clone()).collect();
                let shown = parts.iter().any(|part| !board.saved.view().hidden_regions.contains(part));
                let row = item(("map-region", index), check(color, shown, cx), name, shown, cx).pl(tk.u(8.));
                let toggle = cx.listener(move |sidebar, _, _, cx| flip(&sidebar.board, |view| &mut view.hidden_regions, &parts, shown, cx));
                rows.push(row.on_press(toggle).into_any_element());
            }
        }
        rows
    }

    fn category(&mut self, map: &Map, board: &Board, index: usize, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let category = &map.categories[index];
        let ids: Vec<String> = category.groups.iter().map(|group| group.id.clone()).collect();
        let shown = ids.iter().any(|id| !board.saved.view().hidden_groups.contains(id));
        let counted: Tally = board.tally[index].iter().sum();
        let open = !self.folded.contains(&index);
        let toggle = cx.listener(move |sidebar, _, _, cx| flip(&sidebar.board, |view| &mut view.hidden_groups, &ids, shown, cx));
        let mark = section_check(("map-category-check", index), category.name.clone(), category.color, shown, cx).on_press(toggle);
        let header = section(
            ("map-category", index),
            open,
            category.name.clone(),
            tally(counted),
            Some(mark),
            cx.listener(move |sidebar, _, _, cx| {
                if !sidebar.folded.remove(&index) {
                    sidebar.folded.insert(index);
                }
                cx.notify();
            }),
            cx,
        );
        let mut rows = vec![header.into_any_element()];
        if open {
            let cells: Vec<_> = (0..category.groups.len()).map(|group| self.group_cell(map, board, (index, group), window, cx)).collect();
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

    fn group_cell(&mut self, map: &Map, board: &Board, at: (usize, usize), window: &Window, cx: &Context<Self>) -> AnyElement {
        let tk = tokens(cx);
        let category = &map.categories[at.0];
        let group = &category.groups[at.1];
        let shown = !board.saved.view().hidden_groups.contains(&group.id);
        let color = if shown { legible(category.color, cx) } else { tk.color.text_4 };
        let glyph = self.images.glyph(board.icon(at, cx), at, color, ICON, window, cx);
        let (toggle_id, only_id) = (group.id.clone(), group.id.clone());
        let counted = tally(board.tally[at.0][at.1]);
        let row = list_row(("map-group", at.1), false, cx)
            .h(px(32.))
            .px(tk.u(1.5))
            .gap(tk.u(2.))
            .text_color(if shown { tk.color.text_2 } else { tk.color.text_4 })
            .child(glyph)
            .child(clipped(("map-group-name", at.0 * 1000 + at.1), Text::Body, group.name.clone()).flex_1().min_w_0())
            .child(text(Text::Meta, counted, cx).text_color(if shown { tk.color.text_3 } else { tk.color.text_4 }));
        control(row, Aria::CheckBox, group.name.clone(), cx)
            .aria_toggled(if shown { Toggled::True } else { Toggled::False })
            .on_press(cx.listener(move |sidebar, _, _, cx| {
                sidebar.board.update(cx, |board, cx| {
                    board.filter(
                        |view| {
                            if !view.hidden_groups.remove(&toggle_id) {
                                view.hidden_groups.insert(toggle_id.clone());
                            }
                        },
                        cx,
                    )
                })
            }))
            // A right click shows this group alone.
            .on_mouse_down(
                MouseButton::Right,
                cx.listener(move |sidebar, _, _, cx| {
                    sidebar.board.update(cx, |board, cx| {
                        let Load::Ready(map) = &board.map else { return };
                        let others = map.categories.iter().flat_map(|category| &category.groups).filter(|group| group.id != only_id);
                        let hidden = others.map(|group| group.id.clone()).collect();
                        board.filter(|view| view.hidden_groups = hidden, cx);
                    })
                }),
            )
            .into_any_element()
    }

    fn results(&mut self, map: &Map, board: &Board, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let tk = tokens(cx);
        let palette = MarkerPalette::of(cx);
        let matching = self.matches(map, board);
        let places = matching.len().to_string();
        let places = tf(cx, key::MAP_PLACES, &[("places", Arg::Str(&places)), ("count", Arg::Num(matching.len() as f64))]);
        let header = text(Text::Meta, places.clone(), cx).text_color(tk.color.text_3).px(tk.u(3.5)).pt(tk.u(3.)).pb(tk.u(1.5));
        if matching.is_empty() {
            let empty = text(Text::Hint, t(cx, key::MAP_NO_MATCHES), cx).px(tk.u(3.5)).text_color(tk.color.text_4);
            return vec![header.into_any_element(), empty.into_any_element()];
        }
        let rows: Vec<_> = matching
            .iter()
            .take(LISTED)
            .map(|&index| {
                let pin = &map.pins[index];
                let category = &map.categories[pin.group.0];
                let badge = h_flex().size(px(28.)).flex_none().justify_center().rounded(tk.radius(Radius::Sm)).bg(rgb(category.color));
                let glyph = self.images.glyph(board.icon(pin.group, cx), pin.group, rgb(ink(category.color, palette)), ICON, window, cx);
                list_option(("map-found", index), pin.name.clone(), board.selected == Some(index), cx)
                    .px(tk.u(3.5))
                    .py(tk.u(1.5))
                    .gap(tk.u(2.5))
                    .child(badge.child(glyph))
                    .child(
                        v_flex()
                            .flex_1()
                            .min_w_0()
                            .child(clipped(("map-found-name", index), Text::Name, pin.name.clone()).text_color(tk.color.text_2))
                            .child(clipped(("map-found-kind", index), Text::Meta, kind(map, pin)).text_color(tk.color.text_4)),
                    )
                    .when(board.saved.found(&pin.id), |row| row.child(icon(Icon::Check.path(), 12., tk.color.accent.ink)))
                    .on_activate(cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.select(index, true, cx))))
            })
            .collect();
        let current = matching.iter().take(LISTED).position(|&index| board.selected == Some(index));
        let list = ListBox::new(v_flex().id("map-found-list"), places, current).rows(rows);
        vec![header.into_any_element(), list.into_any_element()]
    }

    /// The pins the search finds, names first; worked out once per query and filter.
    fn matches(&mut self, map: &Map, board: &Board) -> Rc<[usize]> {
        if let Some(matches) = &self.matches {
            return matches.clone();
        }
        let mut matching: Vec<usize> = (0..map.pins.len()).filter(|&index| board.shows(map, index)).collect();
        matching.sort_by_cached_key(|&index| !board.named(index));
        let matches: Rc<[usize]> = matching.into();
        self.matches = Some(matches.clone());
        matches
    }
}

impl Render for Sidebar {
    fn render(&mut self, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        for image in self.stale.drain(..) {
            let _ = window.drop_image(image);
        }
        let tk = tokens(cx);
        let board = self.board.clone();
        let board = board.read(cx);
        let body = match &board.map {
            Load::Ready(map) if !board.searching() => self.filters(map, board, window, cx),
            Load::Ready(map) => self.results(map, board, window, cx),
            _ => Vec::new(),
        };
        bar(Edge::Right, cx)
            .size_full()
            .flex()
            .flex_col()
            .child(filter(&self.search, cx).h(px(40.)).flex_none().px(tk.u(3.5)).border_b_1().border_color(tk.color.stroke_1))
            .child(v_flex().id("map-sidebar").flex_1().min_h_0().pb(tk.u(2.5)).overflow_y_scroll().children(body))
    }
}

fn tally(Tally { found, total }: Tally) -> String {
    if found > 0 { format!("{found}/{total}") } else { total.to_string() }
}

/// A box in `color`, filled while what it stands for shows.
fn check(color: u32, on: bool, cx: &App) -> Div {
    let tk = tokens(cx);
    let color = legible(color, cx);
    div()
        .size(px(12.))
        .flex_none()
        .rounded(tk.radius(Radius::Sm))
        .border_1()
        .border_color(if on { color } else { tk.color.stroke_3 })
        .when(on, |box_| box_.bg(color))
}

/// A foldable section's header: chevron, title, a note, and an optional control on the right.
pub(super) fn section(
    id: impl Into<ElementId>,
    open: bool,
    title: impl Into<SharedString>,
    note: String,
    toggle: Option<Stateful<Div>>,
    on_toggle: impl Fn(&ClickEvent, &mut Window, &mut App) + 'static,
    cx: &App,
) -> Div {
    let tk = tokens(cx);
    let (id, title): (ElementId, _) = (id.into(), title.into());
    let fold = list_row(id.clone(), false, cx)
        .h(px(34.))
        .flex_1()
        .min_w_0()
        .pl(tk.u(3.5))
        .pr(if toggle.is_some() { tk.u(1.5) } else { tk.u(3.5) })
        .gap(tk.u(2.))
        .child(icon(
            if open { Icon::ChevronDown } else { Icon::ChevronRight }.path(),
            11.,
            if open { tk.color.accent.ink } else { tk.color.text_3 },
        ))
        .child(clipped((id, "title"), Text::Name, title.clone()).flex_1().min_w_0().text_color(tk.color.text_1))
        .child(text(Text::Meta, note, cx).text_color(tk.color.text_3));
    let fold = control(fold, Aria::Button, title, cx).aria_expanded(open).on_press(on_toggle);
    h_flex().when(toggle.is_some(), |row| row.pr(tk.u(2.5))).gap(tk.u(1.)).child(fold).children(toggle)
}

pub(super) fn section_check(id: impl Into<ElementId>, name: impl Into<SharedString>, color: u32, shown: bool, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let mark = div()
        .id(id)
        .p(tk.u(1.))
        .rounded(tk.radius(Radius::Sm))
        .cursor_pointer()
        .hover(move |style| style.bg(tk.color.hover))
        .child(check(color, shown, cx));
    control(mark, Aria::CheckBox, name, cx).aria_toggled(if shown { Toggled::True } else { Toggled::False })
}

fn item(id: impl Into<ElementId>, mark: Div, name: &str, shown: bool, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let (id, name): (ElementId, _) = (id.into(), name.to_owned());
    let row = list_row(id.clone(), false, cx)
        .h(px(28.))
        .pr(tk.u(3.5))
        .gap(tk.u(2.5))
        .text_color(if shown { tk.color.text_2 } else { tk.color.text_4 })
        .child(mark)
        .child(clipped((id, "name"), Text::Body, name.clone()).flex_1().min_w_0());
    control(row, Aria::CheckBox, name, cx).aria_toggled(if shown { Toggled::True } else { Toggled::False })
}

/// A check's click: `ids` hide while any shows, else they all show.
fn flip(board: &Entity<Board>, set: fn(&mut View) -> &mut FxHashSet<String>, ids: &[String], shown: bool, cx: &mut App) {
    let apply = |view: &mut View| {
        let set = set(view);
        if shown {
            set.extend(ids.iter().cloned());
        } else {
            ids.iter().for_each(|id| {
                set.remove(id);
            });
        }
    };
    board.update(cx, |board, cx| board.filter(apply, cx));
}
