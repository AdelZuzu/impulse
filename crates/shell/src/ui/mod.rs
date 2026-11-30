//! What every slice draws with: the texts, the inputs, the dialog, the icons and the art cache. Colors, type and the
//! widgets are the kit's.

use gpui_kit::Global;

pub mod art;
pub mod assets;
pub mod dialog;
pub mod flash;
pub mod fonts;
pub mod input;
pub mod key;
pub mod select;
pub mod text;

/// Set by `Settings` on each change of the look or the language: what a cache of drawn text observes.
pub struct Look;

impl Global for Look {}
