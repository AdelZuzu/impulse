//! The sidebar's packs, under My map's pins: a row each with its switch, badge, name and progress, open to its pins of
//! no group and REMOVE PACK.

use client::map::state::UserPin;
use gpui_kit::{AnyElement, Context, IntoElement, prelude::*};
use tweak_ui::{
    Role, tokens,
    widgets::{Press, Size, Variant, button, checkbox, note},
};

use super::{Sidebar, section, tally};
use crate::{
    map::{
        board::Board,
        packs::{pack_badge, say},
    },
    ui::{
        key,
        text::{failed, t},
    },
};

impl Sidebar {
    pub(super) fn packs_section(&self, board: &Board, cx: &Context<Self>) -> Vec<AnyElement> {
        let mut rows = Vec::new();
        for (index, pack) in board.saved.packs().iter().enumerate() {
            let (id, on) = (pack.about.id.clone(), board.saved.pack_on(&pack.about.id));
            let open = self.packs_open.contains(&id);
            let switched = id.clone();
            let toggle = checkbox(("map-pack-check", index), pack.about.name.clone(), on, cx)
                .on_press(cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.toggle_pack(&switched, cx))));
            let note = board.layers.packs.get(id.as_str()).copied().map(tally).unwrap_or_default();
            let folded = id.clone();
            let header = section(
                ("map-pack", index),
                open,
                Some(pack_badge(pack, cx)),
                pack.about.name.clone(),
                note,
                Some(toggle),
                cx.listener(move |sidebar, _, _, cx| {
                    if !sidebar.packs_open.remove(&folded) {
                        sidebar.packs_open.insert(folded.clone());
                    }
                    cx.notify();
                }),
                cx,
            );
            rows.push(header.into_any_element());
            if open {
                // An off pack's groups are not in the layers: none of its pins is listed.
                let loose: Vec<&UserPin> = pack.pins().iter().filter(|pin| on && board.layers.group_of(pin).is_none()).collect();
                if !loose.is_empty() {
                    rows.push(self.pins_list(("map-pack-pins", index), pack.about.name.clone().into(), &loose, on, board, cx));
                }
                rows.push(self.remove(index, id, cx));
            }
        }
        rows
    }

    /// REMOVE PACK, pressed twice.
    fn remove(&self, index: usize, id: String, cx: &Context<Self>) -> AnyElement {
        let tk = tokens(cx);
        let again = self.removing.as_ref() == Some(&id);
        let label = t(cx, if again { key::MAP_PACK_REMOVE_AGAIN } else { key::MAP_PACK_REMOVE });
        let press = cx.listener(move |sidebar, _, window, cx| {
            if sidebar.removing.as_ref() != Some(&id) {
                sidebar.removing = Some(id.clone());
                return cx.notify();
            }
            sidebar.removing = None;
            if let Err(failure) = sidebar.board.update(cx, |board, cx| board.remove_pack(&id, cx)) {
                log::warn!("a pack not removed: {failure}");
                say(note(failed(cx, key::MAP_PACK_NOT_REMOVED, &failure)).role(Role::Danger), window, cx);
            }
        });
        button(("map-pack-remove", index), label, Variant::Ghost, Role::Danger, Size::Sm, cx)
            .mx(tk.u(6.))
            .mb(tk.u(1.5))
            .on_press(press)
            .into_any_element()
    }
}
