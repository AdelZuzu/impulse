//! The custom title bar: gaps drag the window, controls occlude the drag area.

use super::signed_out::SignedOut;
use crate::{
    account::Account,
    help::Help,
    library::{GamePicker, Library},
    remote::RemoteView,
    settings::SettingsView,
    ui::{
        anchor,
        assets::Icon,
        key,
        text::{digits, t, tf},
    },
};
use client::Load;
use gpui_kit::{
    App, Div, Entity, FontWeight, IntoElement, SharedString, Stateful, Window, WindowControlArea, component::h_flex, div, prelude::*, px,
};
use i18n::Arg;
use tweak_ui::{
    Role, Text, tokens,
    widgets::{Edge, Press, Size, Variant, WithTip, anchor, bar, icon, icon_button, keycap, pressable, text, tip},
};

#[expect(clippy::too_many_arguments, reason = "the slices the title bar draws")]
pub fn header(
    search: impl IntoElement,
    account: &Account,
    signed_out: &Entity<SignedOut>,
    settings: &Entity<SettingsView>,
    remote: Option<&Entity<RemoteView>>,
    help: &Entity<Help>,
    elevated: bool,
    window: &Window,
    cx: &App,
) -> impl IntoElement {
    let tk = tokens(cx);
    let maximized = window.is_maximized();
    let (maximize_icon, maximize_name) = match maximized {
        true => (Icon::WinRestore, t(cx, key::PAGE_RESTORE)),
        false => (Icon::WinMax, t(cx, key::PAGE_MAXIMIZE)),
    };
    // A kept name is no session: NOT SIGNED IN wins, and opens the sign-in again.
    let sign_in = account.signed_out().then(|| sign_in_button(signed_out, cx));
    let name = account.user().filter(|_| sign_in.is_none()).map(|user| SharedString::from(user.name.clone()));
    let (settings, help) = (settings.clone(), help.clone());
    let help_label = t(cx, key::HELP);
    bar(Edge::Bottom, cx)
        .flex()
        .items_center()
        .h(px(52.))
        .flex_none()
        .pl(tk.u(5.))
        .gap(tk.u(7.))
        .window_control_area(WindowControlArea::Drag)
        .child(
            h_flex()
                .gap(tk.u(2.5))
                .child(div().size(px(9.)).flex_none().bg(tk.color.accent.base))
                // The brand keeps its size and wide tracking: a role's are close but not the same.
                .child(text(Text::Title, "IMPULSE", cx).text_size(tk.text(16.)).letter_spacing(0.22).text_color(tk.color.text_1)),
        )
        .child(search)
        .child(div().flex_1())
        .child(
            h_flex()
                .h_full()
                .gap(tk.u(3.5))
                .when(elevated, |row| row.child(elevated_mark(cx)))
                .children(remote.map(|remote| anchor(anchor::REMOTE, remote_button(remote, cx))))
                .child(anchor(
                    anchor::HELP,
                    header_control("help", help_label.clone(), Icon::Help, cx)
                        .on_press(move |_, window, cx| help.update(cx, |help, cx| help.open(window, cx)))
                        .tip(tip(help_label)),
                ))
                .children(sign_in)
                .child(anchor(
                    anchor::SETTINGS,
                    header_control("settings", t(cx, key::SETTINGS), Icon::Settings, cx)
                        .gap(tk.u(2.5))
                        .on_press(move |_, window, cx| settings.update(cx, |view, cx| view.open(window, cx)))
                        .when_some(name.filter(|name| !name.is_empty()), |button, name| {
                            let label = text(Text::Body, name, cx).font_weight(FontWeight::SEMIBOLD).text_size(tk.text(13.));
                            button.child(label.text_color(tk.color.text_1))
                        }),
                ))
                .child(
                    h_flex()
                        .h_full()
                        .child(caption("minimize", t(cx, key::PAGE_MINIMIZE), Icon::WinMin, WindowControlArea::Min, cx))
                        .child(caption("maximize", maximize_name, maximize_icon, WindowControlArea::Max, cx))
                        .child(caption("close", t(cx, key::CLOSE), Icon::Close, WindowControlArea::Close, cx)),
                ),
        )
}

/// `> SEARCH 3,654 TRAINERS  CTRL K`: opens the picker's search.
pub fn search_box(library: &Library, picker: &Entity<GamePicker>, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    let search = match library.list() {
        Load::Ready(library) => {
            let count = library.trainers;
            let trainers = digits(cx, &format!("{},{:03}", count / 1000, count % 1000));
            tf(cx, key::PAGE_SEARCH, &[("trainers", Arg::Str(&trainers)), ("count", Arg::Num(count as f64))])
        }
        _ => t(cx, key::PAGE_SEARCH_NONE),
    };
    let picker = picker.clone();
    // The kit's text field rule: the keycap is as far from the right edge as from the top and bottom.
    let inset = tk.u(1.25);
    let button = pressable("search", search.clone(), Variant::Outline, Role::Neutral, Size::Md, cx)
        .occlude()
        .flex_initial()
        .justify_start()
        .w(px(380.))
        .min_w(px(220.))
        .pl(tk.u(3.))
        .pr(inset)
        .gap(tk.u(2.5))
        .text_color(tk.color.text_3)
        .on_press(move |_, window, cx| picker.update(cx, |picker, cx| picker.find(window, cx)))
        .child(text(Text::Field, ">", cx).text_color(tk.color.accent.ink))
        .child(text(Text::Field, search, cx).flex_1().min_w_0().truncate())
        .child(div().h_full().py(inset).child(keycap("search-key", t(cx, key::PAGE_SEARCH_KEY), cx).h_full()));
    anchor(anchor::SEARCH, button)
}

/// A shield while Impulse runs as administrator.
fn elevated_mark(cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    let label = t(cx, key::PAGE_ADMIN);
    let h = tk.character.controls[Size::Md as usize].height;
    h_flex().id("elevated").occlude().h(px(h)).px(tk.u(2.25)).child(icon(Icon::Shield.path(), 16., tk.color.warning.ink)).tip(tip(label))
}

/// NOT SIGNED IN, a press away from the sign-in a closed notice left.
fn sign_in_button(signed_out: &Entity<SignedOut>, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    let (signed_out, label) = (signed_out.clone(), t(cx, key::SIGNED_OUT_SIGN_IN));
    pressable("sign-in", label.clone(), Variant::Ghost, Role::Accent, Size::Md, cx)
        .occlude()
        .px(tk.u(2.25))
        .child(text(Text::Name, t(cx, key::PAGE_SIGNED_OUT), cx).text_color(tk.color.accent.ink))
        .on_press(move |_, window, cx| signed_out.update(cx, |notice, cx| notice.open(window, cx)))
        .tip(tip(label))
}

/// The phone opens the REMOTE PANEL dialog; the mark shows the server is on.
fn remote_button(remote: &Entity<RemoteView>, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    let (remote, label) = (remote.clone(), t(cx, key::REMOTE_OPEN));
    header_control("remote", label.clone(), Icon::Phone, cx)
        .gap(tk.u(1.75))
        .when(remote.read(cx).serving(cx), |button| button.child(div().size(px(6.)).flex_none().bg(tk.color.accent.base)))
        .on_press(move |_, window, cx| remote.update(cx, |view, cx| view.open(window, cx)))
        .tip(tip(label))
}

/// A title bar button: its glyph lights on hover; the caller adds the rest.
fn header_control(id: &'static str, name: SharedString, glyph: Icon, cx: &App) -> Stateful<Div> {
    let tk = tokens(cx);
    let lit = tk.color.text_1;
    pressable(id, name, Variant::Ghost, Role::Neutral, Size::Md, cx)
        .group(id)
        .occlude()
        .px(tk.u(2.25))
        .child(icon(glyph.path(), 16., tk.color.text_3).group_hover(id, move |style| style.text_color(lit)))
}

fn caption(id: &'static str, name: SharedString, glyph: Icon, area: WindowControlArea, cx: &App) -> impl IntoElement {
    let tk = tokens(cx);
    icon_button(id, name, icon(glyph.path(), 12., tk.color.text_3), 12., cx)
        .w(px(44.))
        .h_full()
        .rounded_none()
        .occlude()
        .window_control_area(area)
}
