# helix.yazi
Plugin for `helix` to edit from within yazi.
## Dependencies
Make sure `helix` is installed and in your `PATH`.
## Installation

### Using `ya pkg`
```
 ya pkg add Ascyii/helix
```
## Configuration
add this to your **keymap.toml** file
```toml
[[mgr.prepend_keymap]]
on   = [ "g", "H" ]
run  = "plugin helix"
desc = "run helix"
```
you can customize the keybinding however you like. Please refer to the [keymap.toml](https://yazi-rs.github.io/docs/configuration/keymap) documentation

## Disclaimer
Copied from `lazygit.yazi`.
