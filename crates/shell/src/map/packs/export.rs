//! EXPORT PACK: My map as a pack the user names, with their progress when ticked and their views unless unticked,
//! written where they choose.

use std::path::Path;

use client::map::{
    pack::SUFFIX,
    state::{About, Counts, Share},
};
use gpui_kit::{
    App, Context, Entity, IntoElement, Render, SharedString, Subscription, Window,
    component::{
        h_flex,
        input::{InputEvent, InputState, TextareaState},
        v_flex,
    },
    prelude::*,
};
use i18n::Arg;
use model::Ref;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{DialogHandle, Press, Size, Variant, button, eyebrow, note, text, text_field, textarea, toast},
};

use super::{counts, say, tick};
use crate::{
    map::board::Board,
    resources::sized,
    ui::{
        dialog::{show, titled},
        input::{input, relabel},
        key,
        text::{failed, t, tf},
    },
};

const WIDTH: f32 = 380.;
// What an export shares at first; its size is told for it.
const SHARED: Share = Share { progress: false, views: true };

pub struct PackExport {
    board: Entity<Board>,
    // The map it opened on, and its name.
    map: Option<Ref>,
    title: String,
    name: Entity<InputState>,
    author: Entity<InputState>,
    description: Entity<TextareaState>,
    share: Share,
    counts: Counts,
    // The user's views, which go along unless unticked.
    views: usize,
    // Worded once it is known.
    size: Option<SharedString>,
    busy: bool,
    dialog: Option<DialogHandle>,
    _typed: Subscription,
}

impl PackExport {
    /// Opens over the map `board` shows, named `title`.
    pub fn open(board: Entity<Board>, title: String, window: &mut Window, cx: &mut App) {
        let export = cx.new(|cx| Self::new(board, title, window, cx));
        export.update(cx, |export, cx| {
            export.dialog = show(titled(key::MAP_PACK_EXPORT_TITLE, WIDTH, cx.entity(), cx), window, cx);
            // After the dialog took the focus for its card.
            export.name.update(cx, |name, cx| name.focus(window, cx));
        });
    }

    fn new(board: Entity<Board>, title: String, window: &mut Window, cx: &mut Context<Self>) -> Self {
        let (name, named) = input(key::MAP_PACK_NAME, window, cx);
        let (author, authored) = input(key::MAP_PACK_AUTHOR, window, cx);
        let description = cx.new(|cx| {
            let mut description = TextareaState::new(window, cx).placeholder(t(cx, key::MAP_PACK_DESCRIPTION));
            description.set_auto_grow(2, 6, cx);
            description
        });
        let described = relabel(&description, key::MAP_PACK_DESCRIPTION, window, cx);
        let typed = cx.subscribe(&name, |_, _, _: &InputEvent, cx| cx.notify());
        let typed = Subscription::join(Subscription::join(typed, named), Subscription::join(authored, described));
        let shown = board.read(cx);
        let last = shown.saved.exported().cloned().unwrap_or_default();
        let (map, export) = (shown.id().cloned(), shown.pack(&title, About::default(), SHARED));
        let (counts, views) = (export.as_ref().map(|export| export.counts).unwrap_or_default(), shown.saved.views().len());
        let size = export.map(|export| shown.pack_size(export));
        let words = [(&name, if last.name.is_empty() { title.clone() } else { last.name }), (&author, last.author)];
        for (field, value) in words {
            field.update(cx, |field, cx| field.set_value(value, window, cx));
        }
        description.update(cx, |field, cx| field.set_value(last.description, window, cx));
        if let Some(size) = size {
            cx.spawn(async move |this, cx| {
                let size = size.await;
                this.update(cx, |this, cx| {
                    this.size = Some(tf(cx, key::MAP_PACK_SIZE, &[("size", Arg::Str(&sized(cx, size)))]));
                    cx.notify();
                })
                .ok();
            })
            .detach();
        }
        let (share, size, busy, dialog) = (SHARED, None, false, None);
        Self { board, map, title, name, author, description, share, counts, views, size, busy, dialog, _typed: typed }
    }

    fn close(&self, window: &mut Window, cx: &mut App) {
        if let Some(handle) = &self.dialog {
            handle.close(window, cx);
        }
    }

    fn named(&self, cx: &App) -> Option<String> {
        Some(self.name.read(cx).value().trim().to_owned()).filter(|name| !name.is_empty())
    }

    /// Something to share (progress or views alone too), named, on the map it opened on.
    fn ready(&self, cx: &App) -> bool {
        let holds = self.counts != Counts::default() || self.share.progress || self.share.views && self.views > 0;
        !self.busy && holds && self.named(cx).is_some() && self.board.read(cx).id() == self.map.as_ref()
    }

    /// Asks where, then writes it there.
    fn save(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let Some(name) = self.named(cx).filter(|_| self.ready(cx)) else { return };
        let author = self.author.read(cx).value().trim().to_owned();
        let description = self.description.read(cx).value().trim().to_owned();
        let about = About { name: name.clone(), author, description, ..About::default() };
        let Some(map) = self.map.clone() else { return };
        let (title, share) = (self.title.clone(), self.share);
        let asked = cx.prompt_for_new_path(Path::new(""), Some(&format!("{}.{SUFFIX}", file_name(&name))));
        self.busy = true;
        cx.notify();
        cx.spawn_in(window, async move |this, cx| {
            let file = match asked.await {
                Ok(Ok(Some(file))) => file,
                _ => {
                    this.update(cx, |this, cx| {
                        this.busy = false;
                        cx.notify();
                    })
                    .ok();
                    return;
                }
            };
            // As picked: the picker asked before a file of that name was replaced.
            let shown = file.file_name().map(|name| name.to_string_lossy().into_owned()).unwrap_or_default();
            let export = |this: &mut Self, cx: &mut Context<Self>| {
                this.board.update(cx, |board, cx| board.export_pack(&map, &title, about, share, file, cx))
            };
            let Ok(written) = this.update(cx, export) else { return };
            let written = written.await;
            this.update_in(cx, |this, window, cx| {
                this.busy = false;
                match written {
                    Ok(()) => {
                        say(toast(t(cx, key::MAP_PACK_SAVED)).description(shown).role(Role::Success), window, cx);
                        this.close(window, cx);
                    }
                    Err(failure) => say(note(failed(cx, key::MAP_PACK_NOT_SAVED, &failure)).role(Role::Danger), window, cx),
                }
                cx.notify();
            })
            .ok();
        })
        .detach();
    }
}

/// `name` as a file's: what Windows refuses in one becomes `-`.
fn file_name(name: &str) -> String {
    name.chars().map(|c| if c.is_control() || r#"<>:"/\|?*"#.contains(c) { '-' } else { c }).collect()
}

impl Render for PackExport {
    fn render(&mut self, _: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        let tk = tokens(cx);
        let part = |caption, cx: &App| v_flex().gap(tokens(cx).u(2.)).child(eyebrow(t(cx, caption), cx));
        let size = self.size.clone();
        let holds = part(key::MAP_PACK_HOLDS, cx)
            .child(text(Text::Body, counts(self.counts, cx), cx))
            .children(size.map(|size| text(Text::Meta, size, cx).text_color(tk.color.text_3)))
            .child(tick("map-pack-progress", t(cx, key::MAP_PACK_WITH_PROGRESS), self.share.progress, cx).on_press(cx.listener(
                |export, _, _, cx| {
                    export.share.progress ^= true;
                    cx.notify();
                },
            )))
            .when(self.views > 0, |holds| {
                let label = tf(cx, key::MAP_PACK_WITH_VIEWS, &[("count", Arg::Num(self.views as f64))]);
                holds.child(tick("map-pack-views", label, self.share.views, cx).on_press(cx.listener(|export, _, _, cx| {
                    export.share.views ^= true;
                    cx.notify();
                })))
            });
        let buttons = h_flex()
            .justify_end()
            .gap(tk.u(2.))
            .child(
                button("map-pack-cancel", t(cx, key::MAP_PACK_CANCEL), Variant::Outline, Role::Neutral, Size::Md, cx)
                    .on_press(cx.listener(|export, _, window, cx| export.close(window, cx))),
            )
            .child(
                button("map-pack-save", t(cx, key::MAP_PACK_SAVE), Variant::Solid, Role::Accent, Size::Md, cx)
                    .on_press_unless(!self.ready(cx), cx.listener(|export, _, window, cx| export.save(window, cx))),
            );
        v_flex()
            .p(tk.u(4.))
            .gap(tk.u(4.))
            .child(part(key::MAP_PACK_NAME, cx).child(text_field(&self.name, t(cx, key::MAP_PACK_NAME))))
            .child(part(key::MAP_PACK_AUTHOR, cx).child(text_field(&self.author, t(cx, key::MAP_PACK_AUTHOR))))
            .child(part(key::MAP_PACK_DESCRIPTION, cx).child(textarea(&self.description, t(cx, key::MAP_PACK_DESCRIPTION), cx)))
            .child(holds)
            .child(buttons)
    }
}
