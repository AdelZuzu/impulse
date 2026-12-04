//! VIEW's list: the built-in views with their counts, the user's with what each keeps, RENAME and DELETE under the one
//! on, and SAVE CURRENT AS VIEW….

use client::map::state::{Builtin, Current};
use gpui_kit::{
    App, Context, Div, ElementId, Entity, FocusHandle, IntoElement, Render, SharedString, Stateful, Window,
    base::Align,
    component::{h_flex, v_flex},
    div,
    prelude::*,
    px,
};
use tweak_ui::{
    Role, Text, tokens,
    widgets::{ListBox, Popover, PopoverHandle, Press, Size, Variant, button, clipped, eyebrow, list_option, popover, rule},
};

use super::{builtin, editor::ViewEditor, found, groups};
use crate::{
    Load,
    map::board::Board,
    ui::{key, select::select_face, text::t},
};

pub struct ViewPicker {
    board: Entity<Board>,
    // Where a dialog gives the focus back: the popover's controls are gone by then.
    back: FocusHandle,
    handle: Option<PopoverHandle>,
    editor: Option<Entity<ViewEditor>>,
    // Just opened: its current row takes the focus, for the arrows.
    entering: bool,
}

#[derive(Clone, Copy)]
enum Pick {
    Builtin(Builtin),
    Own(usize),
}

impl ViewPicker {
    pub fn new(board: Entity<Board>, back: FocusHandle) -> Self {
        Self { board, back, handle: None, editor: None, entering: false }
    }

    /// VIEW's select, `shown` on its face.
    pub fn popover(picker: &Entity<Self>, shown: SharedString, cx: &App) -> Popover {
        let (held, opened) = (picker.clone(), picker.downgrade());
        popover(t(cx, key::MAP_VIEW), select_face("map-view", shown, cx), move |handle, _, cx| {
            held.update(cx, |picker, _| picker.handle = Some(handle.clone()));
            held
        })
        .align(Align::Start)
        .on_open_change(move |open, window, cx| {
            let opened = opened.clone();
            // A close comes from inside the picker's own update too (`close`); the handle kept would keep the pop.
            match open {
                true => _ = opened.update(cx, |picker, _| picker.entering = true),
                false => window.defer(cx, move |_, cx| _ = opened.update(cx, |picker, _| picker.handle = None)),
            }
        })
    }

    /// Closes the list; the sidebar's hiding does too.
    pub fn close(&mut self, window: &mut Window, cx: &mut App) {
        if let Some(handle) = self.handle.take() {
            handle.close(window, cx);
        }
    }

    fn pick(&mut self, pick: Pick, window: &mut Window, cx: &mut Context<Self>) {
        self.board.update(cx, |board, cx| {
            board.views(
                |saved, layers| match pick {
                    Pick::Builtin(view) => saved.view_mut().apply(view, layers),
                    Pick::Own(at) => saved.apply_view(at),
                },
                cx,
            )
        });
        self.close(window, cx);
    }

    /// SAVE VIEW, the popover giving way to the dialog.
    pub fn save_as(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        self.edit(None, window, cx);
    }

    /// SAVE VIEW, or RENAME VIEW for the view `rename`.
    fn edit(&mut self, rename: Option<String>, window: &mut Window, cx: &mut Context<Self>) {
        self.close(window, cx);
        window.focus(&self.back, cx);
        let board = self.board.clone();
        let editor = cx.new(|cx| ViewEditor::new(board, rename, window, cx));
        editor.update(cx, |editor, cx| editor.open(window, cx));
        self.editor = Some(editor);
    }

    /// A view to pick: its name, and under it what it keeps.
    fn option(
        &self,
        id: ElementId,
        name: SharedString,
        about: Option<SharedString>,
        here: bool,
        pick: Pick,
        cx: &Context<Self>,
    ) -> Stateful<Div> {
        let tk = tokens(cx);
        let words = v_flex()
            .flex_1()
            .min_w_0()
            .child(clipped((id.clone(), "name"), Text::Body, name.clone()))
            .children(about.map(|about| clipped((id.clone(), "about"), Text::Hint, about).text_color(tk.color.text_3)));
        list_option(id, name, here, cx)
            .min_h(px(30.))
            .py(tk.u(1.))
            .px(tk.u(3.))
            .child(words)
            .on_activate(cx.listener(move |picker, _, window, cx| picker.pick(pick, window, cx)))
    }

    fn action(&self, id: &'static str, name: SharedString, cx: &Context<Self>) -> Stateful<Div> {
        button(id, name, Variant::Ghost, Role::Neutral, Size::Sm, cx)
    }
}

impl Render for ViewPicker {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let (tk, entering) = (tokens(cx), std::mem::take(&mut self.entering));
        let board = self.board.read(cx);
        let Load::Ready(map) = &board.map else { return div() };
        let (current, tally) = (board.saved.current(map, &board.layers, board.teleports(map)), board.tally());
        let picked = match current {
            Current::Builtin(view) => Builtin::ALL.iter().position(|each| *each == view),
            Current::Own { at, .. } => Some(Builtin::ALL.len() + at),
            Current::Custom => None,
        };
        let section = |name, cx: &App| eyebrow(t(cx, name), cx).px(tk.u(3.)).pt(tk.u(2.)).pb(tk.u(1.)).into_any_element();
        let options = v_flex().id("map-view-options").max_h(px(360.)).overflow_y_scroll();
        let mut list = ListBox::new(options, t(cx, key::MAP_VIEW), picked).in_pop(entering).child(section(key::MAP_BUILT_IN, cx));
        for (slot, view) in Builtin::ALL.into_iter().enumerate() {
            let here = current == Current::Builtin(view);
            list =
                list.rows([self.option(("map-view-builtin", slot).into(), builtin(view, tally, cx), None, here, Pick::Builtin(view), cx)]);
        }
        let views = board.saved.views();
        if !views.is_empty() {
            list = list.child(section(key::MAP_MY_VIEWS, cx));
        }
        for (at, view) in views.iter().enumerate() {
            let here = picked == Some(Builtin::ALL.len() + at);
            let about = format!("{} · {}", groups(&view.filters, &board.layers, cx), found(&view.filters, cx)).into();
            list = list.rows([self.option(("map-view-own", at).into(), view.name.clone().into(), Some(about), here, Pick::Own(at), cx)]);
            if here {
                let rename = self.action("map-view-rename", t(cx, key::MAP_VIEW_RENAME), cx).on_press({
                    let id = view.id.clone();
                    cx.listener(move |picker, _, window, cx| picker.edit(Some(id.clone()), window, cx))
                });
                let delete =
                    self.action("map-view-delete", t(cx, key::MAP_VIEW_DELETE), cx).on_press(cx.listener(|picker, _, window, cx| {
                        picker.board.update(cx, |board, cx| board.views(|saved, _| saved.delete_view(), cx));
                        picker.close(window, cx);
                    }));
                list = list.child(h_flex().px(tk.u(1.5)).gap(tk.u(1.)).child(rename).child(delete));
            }
        }
        let save = self
            .action("map-view-save", t(cx, key::MAP_VIEW_SAVE_CURRENT), cx)
            .mx(tk.u(1.5))
            .justify_start()
            .on_press(cx.listener(|picker, _, window, cx| picker.save_as(window, cx)));
        v_flex().py(tk.u(1.5)).child(list).child(rule(cx).my(tk.u(1.5))).child(save)
    }
}
