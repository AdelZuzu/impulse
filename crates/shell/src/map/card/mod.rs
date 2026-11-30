//! Over the map: the selected pin's card or the user's own pin's, and the pin's picture or clip full size.
//! A view of its own: what moves on the map does not rebuild it.

mod clip;
mod mark;
mod pin;

use std::{mem, path::PathBuf, sync::Arc};

use gpui_kit::{
    AnyElement, App, Bounds, Context, Div, Entity, Hsla, IntoElement, ObjectFit, Pixels, Render, RenderImage, SharedString, Stateful,
    Subscription, Task, Window, canvas,
    component::{
        h_flex,
        input::{InputState, TextareaState},
    },
    div, img,
    prelude::*,
    px,
};
use model::Map;
use tweak_ui::{
    tokens,
    widgets::{pop, segmented},
};

use super::{
    CARD_WIDTH, CONTROLS, MARGIN,
    board::{Board, BoardEvent},
    markers::Images,
    picture::{ASPECT, fill, picture},
};
use crate::{
    Load,
    ui::{
        Look, key,
        text::{Texts, t},
    },
};
use clip::ClipView;
use video::ID3D11Device;

// The card's picture, 16:9 across it.
const PICTURE: f32 = 190.;
const LIGHTBOX_PADDING: f32 = 24.;

/// The selected pin's clip, on the card or in the lightbox, with what it was started for.
struct Clip {
    pin: usize,
    // The window's GPU: after the device is lost and made again, the clip starts again on the new one.
    device: ID3D11Device,
    view: Entity<ClipView>,
}

pub struct Card {
    board: Entity<Board>,
    video_dir: PathBuf,
    lightbox: bool,
    // The lightbox shows the picture, not the clip.
    photo: bool,
    // Teleport was pressed once and waits for the second press.
    confirm: bool,
    copied: bool,
    mark_name: Entity<InputState>,
    mark_note: Entity<TextareaState>,
    clip: Option<Clip>,
    // The pins closest to the selected one, worked out once: the card redraws with each frame of its clip.
    near: Vec<usize>,
    // The selected pin's "hide group" line, made once per pin and language: the card redraws with each frame of its clip.
    hide: Option<(usize, SharedString)>,
    images: Images,
    // Images to drop from the atlas when the card is next drawn.
    stale: Vec<Arc<RenderImage>>,
    // As last laid out: the map's, which the card spans and the lightbox fills.
    bounds: Bounds<Pixels>,
    _flash: Task<()>,
    // The name field's placeholder follows the language.
    _relabel: Subscription,
}

impl Card {
    pub fn new(board: Entity<Board>, video_dir: PathBuf, window: &mut Window, cx: &mut Context<Self>) -> Self {
        let (mark_name, mark_note, relabel) = mark::inputs(window, cx);
        cx.observe(&board, |_, _, cx| cx.notify()).detach();
        cx.observe_global::<Look>(|card, _| card.stale.extend(card.images.clear())).detach();
        cx.observe_global::<Texts>(|card, cx| {
            card.hide = None;
            cx.notify();
        })
        .detach();
        cx.subscribe_in(&board, window, |card, board, event: &BoardEvent, window, cx| match event {
            // Pin indexes may point elsewhere in a fresher copy.
            BoardEvent::Installed { .. } => {
                (card.lightbox, card.confirm, card.clip) = (false, false, None);
                (card.near, card.hide) = (Vec::new(), None);
                card.stale.extend(card.images.clear());
            }
            BoardEvent::Selected => {
                (card.lightbox, card.confirm) = (false, false);
                card.near = pin::nearest(board.read(cx));
                card.fill_mark(board, window, cx);
            }
            BoardEvent::MarkAdded => card.mark_name.update(cx, |input, cx| input.focus(window, cx)),
            _ => {}
        })
        .detach();
        Self {
            board,
            video_dir,
            lightbox: false,
            photo: false,
            confirm: false,
            copied: false,
            mark_name,
            mark_note,
            clip: None,
            near: Vec::new(),
            hide: None,
            images: Images::default(),
            stale: Vec::new(),
            bounds: Bounds::default(),
            _flash: Task::ready(()),
            _relabel: relabel,
        }
    }

    /// Escape: the lightbox; false when it was not open.
    pub fn close_top(&mut self, cx: &mut Context<Self>) -> bool {
        let open = mem::take(&mut self.lightbox);
        cx.notify();
        open
    }

    pub fn hide(&mut self, window: &mut Window) {
        (self.lightbox, self.clip) = (false, None);
        self.stale.extend(self.images.clear());
        for image in self.stale.drain(..) {
            let _ = window.drop_image(image);
        }
    }

    /// The pin whose clip is due on screen, on the card or in the lightbox, and the window's GPU it plays on.
    fn wanted_clip(&self, board: &Board, window: &Window) -> Option<(usize, ID3D11Device)> {
        let Load::Ready(map) = &board.map else { return None };
        let index = board.selected?;
        let pin = &map.pins[index];
        pin.video.as_ref()?;
        if self.lightbox && self.photo && pin.image.is_some() {
            return None;
        }
        Some((index, window.d3d11_device()?))
    }

    /// Starts the clip wanted unless it plays already; the one it replaces stops.
    fn play(&mut self, wanted: Option<(usize, ID3D11Device)>, cx: &mut Context<Self>) {
        if self.clip.as_ref().map(|clip| (clip.pin, &clip.device)) == wanted.as_ref().map(|(pin, device)| (*pin, device)) {
            return;
        }
        self.clip = wanted.and_then(|(pin, device)| {
            let Load::Ready(map) = &self.board.read(cx).map else { return None };
            let (dir, url) = (self.video_dir.clone(), map.pins[pin].video.clone()?);
            let view = cx.new(|cx| ClipView::new(dir, url, device.clone(), cx));
            Some(Clip { pin, device, view })
        });
    }

    fn lightbox_size(&self) -> (f32, f32) {
        let area = |side: Pixels| (f32::from(side) - LIGHTBOX_PADDING * 2.).max(1.);
        let width = area(self.bounds.size.width).min(area(self.bounds.size.height) * ASPECT);
        (width, width / ASPECT)
    }

    /// A card's frame at the map's top right.
    fn panel(&self, id: &'static str, cx: &App) -> Stateful<Div> {
        let tk = tokens(cx);
        pop(cx)
            .id(id)
            .occlude()
            .absolute()
            .top(px(MARGIN))
            .right(px(MARGIN))
            .w(px(CARD_WIDTH))
            // Above the stage's buttons, which stay at the bottom right.
            .max_h(self.bounds.size.height - px(MARGIN * 3. + CONTROLS))
            .overflow_y_scroll()
            .flex()
            .flex_col()
            .gap(tk.u(2.5))
    }

    /// The selected pin's clip or picture over the whole map; a click anywhere but the switch closes it.
    fn lightbox(&self, map: &Map, board: &Board, cx: &Context<Self>) -> Option<AnyElement> {
        let index = board.selected.filter(|_| self.lightbox)?;
        let tk = tokens(cx);
        let pin = &map.pins[index];
        let clip = self.clip.as_ref().map(|clip| clip.view.clone().into_any_element());
        // The preview is on disk already: it holds the place while the full size loads, or under the clip.
        let under = pin.image.clone().map(|image| {
            let preview = img(image.preview.clone());
            let shown = match clip {
                Some(_) => preview,
                None => img(image.full)
                    .with_loading(move || img(image.preview.clone()).size_full().object_fit(ObjectFit::Cover).into_any_element()),
            };
            fill(shown, ("pin-media", index))
        });
        let switch = pin.video.as_ref().zip(pin.image.as_ref()).map(|_| {
            let card = cx.weak_entity();
            let choices = segmented(
                "lightbox-media",
                t(cx, key::MAP_MEDIA),
                [t(cx, key::MAP_VIDEO), t(cx, key::MAP_PHOTO)],
                usize::from(self.photo),
                move |at, _, cx| {
                    card.update(cx, |card, cx| {
                        card.photo = at == 1;
                        cx.notify();
                    })
                    .ok();
                },
            )
            .bg(tk.color.scrim)
            .on_click(|_, _, cx| cx.stop_propagation());
            h_flex().absolute().top(px(LIGHTBOX_PADDING / 2.)).left_0().w_full().justify_center().child(choices)
        });
        let shut = cx.listener(|card, _, _, cx| {
            card.lightbox = false;
            cx.notify();
        });
        let lightbox = h_flex()
            .id("pin-lightbox")
            .occlude()
            .absolute()
            .top_0()
            .left_0()
            .size_full()
            .justify_center()
            .bg(Hsla { a: 0.94, ..tk.stage.base })
            .cursor_pointer()
            .child(picture(index, under.into_iter().chain(clip), self.lightbox_size()))
            .children(switch)
            .on_click(shut);
        Some(lightbox.into_any_element())
    }
}

impl Render for Card {
    fn render(&mut self, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        for image in self.stale.drain(..) {
            let _ = window.drop_image(image);
        }
        let board = self.board.clone();
        let wanted = self.wanted_clip(board.read(cx), window);
        self.play(wanted, cx);
        let board = board.read(cx);
        // Its size is known once laid out: a change takes one more frame.
        let view = cx.entity();
        let measure = canvas(
            move |bounds, window, cx| {
                if view.update(cx, |card, _| mem::replace(&mut card.bounds, bounds) != bounds) {
                    window.request_animation_frame();
                }
            },
            |_, _, _, _| {},
        )
        .absolute()
        .size_full();
        let root = div().relative().size_full().child(measure);
        let Load::Ready(map) = &board.map else { return root };
        let pin = self.pin_card(map, board, window, cx);
        root.children(pin).children(self.mark_card(map, board, cx)).children(self.lightbox(map, board, cx))
    }
}
