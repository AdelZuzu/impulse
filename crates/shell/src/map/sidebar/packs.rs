//! The sidebar's packs, under My map's pins: a row each with its switch, badge, name and what it adds and hides, open
//! to its pins of no group, DETAILS… and REMOVE PACK.

use client::map::state::{Diff, UserPin};
use gpui_kit::{AnyElement, Context, IntoElement, MouseButton, Window, component::h_flex, prelude::*};
use tweak_ui::{
    Role, tokens,
    widgets::{Press, Size, Variant, button, checkbox, note},
};

use super::{Sidebar, changed, menu::Spot, section};
use crate::{
    Load,
    map::{
        board::{Board, Target},
        packs::{details, pack_badge, say},
    },
    ui::{
        dialog::show,
        key,
        text::{failed, t},
    },
};

impl Sidebar {
    pub(super) fn packs_section(&mut self, board: &Board, window: &Window, cx: &Context<Self>) -> Vec<AnyElement> {
        let mut rows = Vec::new();
        for (index, pack) in board.saved.packs().iter().enumerate() {
            let (id, on) = (pack.about.id.clone(), board.saved.pack_on(&pack.about.id));
            let open = self.packs_open.contains(&id);
            let switched = id.clone();
            let toggle = checkbox(("map-pack-check", index), pack.about.name.clone(), on, cx)
                .on_press(cx.listener(move |sidebar, _, _, cx| sidebar.board.update(cx, |board, cx| board.toggle_pack(&switched, cx))));
            // On, what it adds and hides: its count is what it adds.
            let added = board.layers.packs.get(id.as_str()).map_or(0, |tally| tally.total);
            let hidden = board.layers.pack_hides.get(id.as_str()).copied().unwrap_or(0);
            let note = changed(Diff { added, hidden }, cx);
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
            )
            .on_mouse_down(MouseButton::Right, self.on_right(Spot::Pack(id.clone()), cx));
            rows.push(header.into_any_element());
            if open {
                // An off pack's groups are not in the layers: none of its pins is listed.
                let loose: Vec<&UserPin> = pack.pins().iter().filter(|pin| on && board.layers.group_of(pin).is_none()).collect();
                if !loose.is_empty() {
                    rows.push(self.pins_list((("map-pack-pins", index), pack.about.name.clone().into()), &loose, on, board, window, cx));
                }
                rows.push(self.actions(index, id, cx));
            }
        }
        rows
    }

    /// DETAILS… and REMOVE PACK, pressed twice.
    fn actions(&self, index: usize, id: String, cx: &Context<Self>) -> AnyElement {
        let tk = tokens(cx);
        let shown = id.clone();
        let details = button(("map-pack-details", index), t(cx, key::MAP_PACK_DETAILS), Variant::Ghost, Role::Neutral, Size::Sm, cx)
            .on_press(cx.listener(move |sidebar, _, window, cx| sidebar.show_details(&shown, window, cx)));
        let again = self.removing.as_ref() == Some(&id);
        let label = t(cx, if again { key::MAP_PACK_REMOVE_AGAIN } else { key::MAP_PACK_REMOVE });
        let press = cx.listener(move |sidebar, _, window, cx| {
            if sidebar.removing.as_ref() != Some(&id) {
                sidebar.removing = Some(id.clone());
                return cx.notify();
            }
            if let Some(target) = sidebar.board.read(cx).map_target() {
                sidebar.drop_pack(&target, &id, window, cx);
            }
        });
        let remove = button(("map-pack-remove", index), label, Variant::Ghost, Role::Danger, Size::Sm, cx).flex_1().on_press(press);
        h_flex().mx(tk.u(6.)).mt(tk.u(1.)).mb(tk.u(1.5)).gap(tk.u(2.)).child(details.flex_1()).child(remove).into_any_element()
    }

    /// DETAILS of pack `id`, over the map shown.
    pub(super) fn show_details(&self, id: &str, window: &mut Window, cx: &mut Context<Self>) {
        let board = self.board.read(cx);
        let (Load::Ready(map), Some(pack)) = (&board.map, board.saved.pack(id)) else { return };
        let dialog = details(pack.clone(), map, cx);
        show(dialog, window, cx);
    }

    /// Removes pack `id` of `target`'s map; a failure is a toast.
    pub(super) fn drop_pack(&mut self, target: &Target, id: &str, window: &mut Window, cx: &mut Context<Self>) {
        self.removing = None;
        if let Err(failure) = self.board.update(cx, |board, cx| board.remove_pack(target, id, cx)) {
            log::warn!("a pack not removed: {failure}");
            say(note(failed(cx, key::MAP_PACK_NOT_REMOVED, &failure)).role(Role::Danger), window, cx);
        }
    }
}
