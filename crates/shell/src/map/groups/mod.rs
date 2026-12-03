//! The user's groups and icons as a pin's card shows them: the pickers of the pin's group and icon, the dialog that
//! makes a group.

mod editor;
mod icons;
mod picker;

pub use icons::{IconPicker, named as icon_name};
pub use picker::GroupPicker;
