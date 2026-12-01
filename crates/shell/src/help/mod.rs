//! HELP: the tours the kit's runner plays over the window and the answers, found in one dialog; the onboarding tour
//! runs by itself once on a fresh install.

mod guide;
mod tours;
mod view;

use gpui_kit::{App, AppContext, Context, Deferred, Entity, Subscription, Window, component::input::InputState};
use tweak_ui::{
    tour::{Tour, Tours},
    widgets::DialogHandle,
};

use crate::{
    library::Library,
    trainer::Trainers,
    ui::{
        dialog::{show, titled},
        input::filter_input,
        key,
    },
};
use guide::Bridge;

pub struct Help {
    tours: Entity<Tours>,
    /// A fresh install whose onboarding has not run.
    onboard: bool,
    open: Option<Open>,
    dialog: Option<DialogHandle>,
}

/// The dialog's state while it is up.
struct Open {
    filter: Entity<InputState>,
    /// The answer unfolded, by its place in `ANSWERS`.
    unfolded: Option<usize>,
    _typed: Subscription,
}

impl Help {
    /// `fresh`: no notice was accepted before this start. `remote`: the build has the remote panel. `main` closes what
    /// lies over the page.
    pub fn new(
        library: Entity<Library>,
        trainers: Entity<Trainers>,
        remote: bool,
        fresh: bool,
        main: impl Fn(&mut Window, &mut App) + 'static,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) -> Self {
        let bridge = Bridge { library, trainers, remote, main };
        let tours = cx.new(|cx| Tours::new(bridge, window, cx));
        // Whoever reads `touring` observes HELP.
        cx.observe(&tours, |_, _, cx| cx.notify()).detach();
        Self { tours, onboard: fresh, open: None, dialog: None }
    }

    /// The runner, over everything the window draws.
    pub fn layer(help: &Entity<Self>, cx: &App) -> Deferred {
        Tours::layer(&help.read(cx).tours)
    }

    pub fn open(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        if self.dialog.as_ref().is_some_and(|dialog| dialog.is_open(cx)) {
            return;
        }
        let (filter, typed) = filter_input(key::HELP_FILTER, window, cx);
        self.open = Some(Open { filter, unfolded: None, _typed: typed });
        self.dialog = show(titled(key::HELP, 560., cx.entity(), cx), window, cx);
    }

    /// The startup notices are gone: a fresh install's onboarding runs, once.
    pub fn onboard(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        if std::mem::take(&mut self.onboard) {
            self.start(&tours::ONBOARDING, window, cx);
        }
    }

    pub fn close(&self, window: &mut Window, cx: &mut App) {
        if let Some(dialog) = &self.dialog {
            dialog.close(window, cx);
        }
    }

    /// A tour covers the page: the page's shortcuts stay shut.
    pub fn touring(&self, cx: &App) -> bool {
        self.tours.read(cx).is_running()
    }

    /// The user went where no tour follows: over the game.
    pub fn exit(&mut self, cx: &mut Context<Self>) {
        self.tours.update(cx, |tours, cx| tours.exit(cx));
    }

    fn start(&mut self, tour: &'static Tour, window: &mut Window, cx: &mut Context<Self>) {
        self.close(window, cx);
        self.tours.update(cx, |tours, cx| tours.start(tour, cx));
    }
}
