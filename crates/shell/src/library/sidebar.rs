//! The game list at the left: favorites first (those not installed after them), a filter, `+ ADD`; and the pane's
//! notice before there is a game.

use std::{
    sync::{Arc, Weak},
    time::Duration,
};

use client::{
    Load,
    library::{Game, GameId, Support, by_name},
};
use gpui_kit::{
    App, Context, Div, Entity, IntoElement, ObjectFit, Render, Role as Aria, SharedString, Stateful, Window,
    component::{h_flex, input::InputState, scroll::ScrollableElement, v_flex},
    div, img,
    prelude::*,
    px,
};
use tweak_ui::{
    Radius, Role, Text,
    motion::cycle,
    tokens,
    widgets::{Edge, Press, Size, Variant, anchor, bar, button, clipped, control, eyebrow, icon, list_row, panel, text, text_field},
};

use model::Ref;

use super::{GamePicker, Library};
use crate::{
    settings::{Lead, Settings},
    ui::{
        anchor,
        assets::Icon,
        input::{filter_input, slash},
        key,
        text::{failed, t},
    },
};

pub const WIDTH: f32 = 248.;

/// What other slices mark on a game's row.
pub struct Marks {
    pub favorite: bool,
    pub live: bool,
}

type MarksOf = Box<dyn Fn(&GameId, &App) -> Marks>;
type Starred = Box<dyn Fn(&App) -> Vec<GameId>>;

/// A starred catalog game not installed.
struct Away {
    id: GameId,
    record: Ref,
    name: SharedString,
    /// Lower case, for the filter.
    search: String,
    thumbnail: Option<String>,
}

pub struct Sidebar {
    library: Entity<Library>,
    settings: Entity<Settings>,
    picker: Entity<GamePicker>,
    filter: Entity<InputState>,
    marks: MarksOf,
    /// The starred games, installed or not.
    starred: Starred,
    /// The starred games the list does not hold, by name; made again only when they or the catalog change.
    away: Vec<Away>,
    /// What `away` was made of: the catalog and the ids, sorted.
    away_of: (Weak<Vec<model::Game>>, Vec<GameId>),
}

impl Sidebar {
    pub fn new(
        library: Entity<Library>,
        settings: Entity<Settings>,
        picker: Entity<GamePicker>,
        marks: impl Fn(&GameId, &App) -> Marks + 'static,
        starred: impl Fn(&App) -> Vec<GameId> + 'static,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) -> Self {
        cx.observe(&library, |_, _, cx| cx.notify()).detach();
        cx.observe(&settings, |_, _, cx| cx.notify()).detach();
        let (filter, typed) = filter_input(key::LIBRARY_FILTER, window, cx);
        typed.detach();
        let (marks, starred) = (Box::new(marks), Box::new(starred));
        Self { library, settings, picker, filter, marks, starred, away: Vec::new(), away_of: (Weak::new(), Vec::new()) }
    }

    /// Makes `away` again when the starred games the list does not hold, or the catalog, changed.
    fn refresh_away(&mut self, cx: &App) {
        let library = self.library.read(cx);
        let catalog = match library.list() {
            Load::Ready(list) => Arc::downgrade(&list.catalog),
            _ => Weak::new(),
        };
        let mut ids: Vec<GameId> = (self.starred)(cx).into_iter().filter(|id| library.game(id).is_none()).collect();
        ids.sort();
        if catalog.ptr_eq(&self.away_of.0) && ids == self.away_of.1 {
            return;
        }
        self.away = library
            .records(&ids)
            .into_iter()
            .map(|record| Away {
                id: GameId::of(&record.id),
                record: record.id.clone(),
                name: record.name.clone().into(),
                search: record.name.to_lowercase(),
                thumbnail: record.thumbnail.clone(),
            })
            .collect();
        self.away.sort_by(|a, b| by_name(&a.search, &b.search));
        self.away_of = (catalog, ids);
    }

    fn game_row(&self, number: usize, game: &Game, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let warn = tokens(cx).color.warning.ink;
        let id = game.id.clone();
        self.row(number, &game.id, SharedString::from(&game.name), game.thumbnail.clone(), game.support == Support::NoTrainer, cx)
            .on_press(cx.listener(move |view, _, _, cx| view.library.update(cx, |library, cx| library.open(id.clone(), cx))))
            .when((self.marks)(&game.id, cx).live, |row| row.child(live_label(window, cx)))
            .when(game.support == Support::UpdatePending, |row| row.child(icon(Icon::Warn.path(), 14., warn)))
    }

    fn away_row(&self, number: usize, away: &Away, cx: &mut Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let record = away.record.clone();
        self.row(number, &away.id, away.name.clone(), away.thumbnail.clone(), true, cx)
            .on_press(cx.listener(move |view, _, _, cx| view.library.update(cx, |library, cx| library.browse(record.clone(), cx))))
            .child(text(Text::Tag, t(cx, key::TRAINER_NOT_INSTALLED), cx).flex_none().text_color(tk.color.text_4))
    }

    /// A row's mark, lead and name; `faint`: no trainer, or not installed.
    fn row(&self, number: usize, game: &GameId, name: SharedString, thumbnail: Option<String>, faint: bool, cx: &App) -> Stateful<Div> {
        let tk = tokens(cx);
        let current = Some(game) == self.library.read(cx).open_id();
        let name_color = match (current, faint) {
            (true, _) => tk.color.accent.ink,
            (false, true) => tk.color.text_4,
            (false, false) => tk.color.text_2,
        };
        let lead = match self.settings.read(cx).prefs().lead {
            Lead::Number => text(Text::Meta, format!("{number:02}"), cx)
                .w(px(22.))
                .flex_none()
                .text_color(if current { tk.color.accent.ink } else { tk.color.text_4 })
                .into_any_element(),
            Lead::Thumbnail => div()
                .size(px(22.))
                .flex_none()
                .rounded(tk.radius(Radius::Sm))
                .overflow_hidden()
                .bg(tk.color.hover)
                .when_some(thumbnail, |lead, url| lead.child(img(url).size_full().object_fit(ObjectFit::Cover).grayscale(faint)))
                .into_any_element(),
        };
        let row = list_row(("game", number), current, cx)
            .h(px(36.))
            .flex_none()
            .px(tk.u(2.))
            .gap(tk.u(2.5))
            .child(div().w(px(8.)).flex_none().when(current, |cell| cell.child(div().size(px(6.)).flex_none().bg(tk.color.accent.base))))
            .child(lead)
            // 13 px, not the role's 14: a list of names reads tighter.
            .child(
                clipped(("game-name", number), Text::Name, name.clone()).text_size(tk.text(13.)).flex_1().min_w_0().text_color(name_color),
            );
        control(row, Aria::Button, name, cx)
    }
}

impl Render for Sidebar {
    fn render(&mut self, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let query = self.filter.read(cx).value().to_lowercase();
        let games = self.library.read(cx).games().to_vec();
        // Favorites first; the numbers follow that order and stay through the filter.
        let (starred, rest): (Vec<_>, Vec<_>) = games.iter().partition(|game| (self.marks)(&game.id, cx).favorite);
        self.refresh_away(cx);
        let away = &self.away;
        let sectioned = !starred.is_empty() || !away.is_empty();
        let mut number = 0;
        let mut rows = Vec::new();
        for (title, section, away) in [(t(cx, key::LIBRARY_FAVORITES), starred, &away[..]), (t(cx, key::LIBRARY_GAMES), rest, &[])] {
            // Numbers follow the order and stay through the filter.
            let mut next = || {
                number += 1;
                number
            };
            let shown: Vec<_> = section.into_iter().map(|game| (next(), game)).collect();
            let away: Vec<_> = away.iter().map(|away| (next(), away)).collect();
            let shown: Vec<_> = shown.into_iter().filter(|(_, game)| game.search.contains(&query)).collect();
            let away: Vec<_> = away.into_iter().filter(|(_, away)| away.search.contains(&query)).collect();
            if sectioned && shown.len() + away.len() > 0 {
                rows.push(section_title(title, shown.len() + away.len(), cx).into_any_element());
            }
            rows.extend(shown.into_iter().map(|(number, game)| self.game_row(number, game, window, cx).into_any_element()));
            rows.extend(away.into_iter().map(|(number, away)| self.away_row(number, away, cx).into_any_element()));
        }
        let tk = tokens(cx);
        if rows.is_empty() && !games.is_empty() {
            rows.push(
                text(Text::Meta, t(cx, key::LIBRARY_NO_MATCH), cx)
                    .px(tk.u(2.))
                    .py(tk.u(2.5))
                    .text_color(tk.color.text_4)
                    .into_any_element(),
            );
        }
        let add = button("add", t(cx, key::LIBRARY_ADD), Variant::Ghost, Role::Neutral, Size::Lg, cx)
            .justify_start()
            .w_full()
            .h(px(44.))
            .px(tk.u(4.))
            .rounded_none()
            .border_t_1()
            .border_color(tk.color.stroke_1)
            .text_color(tk.color.text_3)
            .on_press(cx.listener(|view, _, window, cx| view.picker.update(cx, |picker, cx| picker.add(window, cx))));
        bar(Edge::Right, cx)
            .flex()
            .flex_col()
            .w(px(WIDTH))
            .flex_none()
            .h_full()
            .child(
                h_flex()
                    .h(px(44.))
                    .flex_none()
                    .pl(tk.u(4.))
                    .pr(tk.u(2.5))
                    .justify_between()
                    .border_b_1()
                    .border_color(tk.color.stroke_1)
                    .child(
                        h_flex()
                            .gap(tk.u(1.75))
                            .child(text(Text::Meta, t(cx, key::LIBRARY_GAMES), cx).text_color(tk.color.text_3))
                            .child(text(Text::Meta, "/", cx).text_color(tk.color.text_4))
                            .child(text(Text::Meta, games.len().to_string(), cx).text_color(tk.color.text_2)),
                    ), // Hidden until reordering works (needs `icon_button`): .child(icon_button("sort", ...))
            )
            .child(
                text_field(&self.filter, t(cx, key::LIBRARY_FILTER))
                    .flex_none()
                    .mx(tk.u(3.))
                    .mt(tk.u(2.5))
                    .mb(tk.u(1.5))
                    .leading(slash(cx)),
            )
            .child(v_flex().id("games").flex_1().min_h_0().px(tk.u(2.)).pt(tk.u(1.)).pb(tk.u(3.)).children(rows).overflow_y_scrollbar())
            .child(anchor(anchor::ADD, add))
    }
}

/// Blinks while motion is full: the kit's loop is still at a lower level or under the system's reduced motion.
fn live_label(window: &mut Window, cx: &mut App) -> impl IntoElement {
    let dim = cycle("live", Duration::from_millis(1200), window, cx).is_some_and(|at| at >= 0.5);
    text(Text::Tag, t(cx, key::LIBRARY_LIVE), cx).text_color(tokens(cx).color.accent.ink).opacity(if dim { 0.35 } else { 1. })
}

fn section_title(title: SharedString, count: usize, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    h_flex()
        .h(px(26.))
        .flex_none()
        .px(tk.u(2.))
        .gap(tk.u(1.75))
        .child(eyebrow(title, cx))
        .child(text(Text::Eyebrow, format!("{count:02}"), cx).text_color(tk.color.text_4))
}

/// The pane before there is a game to open.
pub fn vacant(library: &Library, cx: &App) -> impl IntoElement {
    let (tag, heading, body) = match library.list() {
        Load::Pending => (key::LIBRARY_SCANNING_TAG, t(cx, key::LIBRARY_SCANNING), t(cx, key::LIBRARY_SCANNING_BODY)),
        Load::Failed(failure) => (key::CATALOG_FAILED_TAG, t(cx, key::CATALOG_FAILED), failed(cx, key::CATALOG_FAILED_BODY, failure)),
        Load::Ready(_) => (key::LIBRARY_EMPTY_TAG, t(cx, key::LIBRARY_EMPTY), t(cx, key::LIBRARY_EMPTY_BODY)),
    };
    let tk = tokens(cx);
    panel(cx)
        .flex()
        .flex_col()
        .items_center()
        .gap(tk.u(3.5))
        .px(tk.u(6.))
        .py(tk.u(14.))
        .child(text(Text::Eyebrow, t(cx, tag), cx).text_color(tk.color.text_3))
        .child(text(Text::Title, heading, cx).text_center().text_color(tk.color.text_1))
        .child(text(Text::Body, body, cx).max_w(px(420.)).text_center().text_color(tk.color.text_3))
}
