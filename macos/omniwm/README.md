# OmniWM Config

A personal Luau configuration for OmniWM on macOS, designed
to replicate my Hyprland workflow on Linux while preserving
native macOS functionality.

The configuration emphasises simplicity, modularity,
keyboard-driven window management and mouse-driven window focus.

> This configuration is currently under development.

## Features

- Dwindle tiling layout
- Vim-style window management
- Directional split preselection
- Keyboard-based window resizing
- Mouse-driven window focus
- Workspace navigation and window transfers
- Workspace bar and overview
- Floating window management
- Command palette
- Integrated Kitty Quake terminal
- MRU window switcher
- Layout undo and redo
- Modular Luau configuration
- Preservation of native macOS application switching

## Dependencies

| Component | Purpose |
| --- | --- |
| OmniWM | Tiling window manager |
| Kitty | Terminal emulator and Quake terminal |
| xplr | Terminal file manager |
| Zsh | Command shell |
| Nerd Font | Terminal icons |

### macOS

Install [Homebrew](https://brew.sh/) if not already installed.

```bash
brew install xplr
brew install --cask omniwm kitty
```

Recommended Nerd Font:

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

Any compatible Nerd Font can be used, provided it is
configured as your terminal font.

## Installation

Follow the installation instructions in the
[root README](../../README.md#installation).

Use a version of OmniWM supporting Luau configuration.

Launch OmniWM and grant the necessary permissions:

- Accessibility
- Input Monitoring
- Screen Recording (optional, for window previews)

Ensure "Displays have separate Spaces" is enabled in
macOS System Settings.

## Keybindings

The main modifier is `Option`. No Hyper key is required.

### Applications and Utilities

| Shortcut | Action |
| --- | --- |
| Option + Q | Launch Kitty |
| Option + E | Launch xplr |
| Option + Shift + Q | Toggle Quake terminal |
| Option + Space | Open command palette |
| Option + M | Open focused application menu |

### Window Management

| Shortcut | Action |
| --- | --- |
| Option + C | Close focused window |
| Option + F | Toggle layout fullscreen |
| Option + V | Toggle floating |
| Option + Shift + V | Raise all floating windows |
| Option + Control + V | Toggle floating window focus |
| Option + Shift + H/J/K/L | Move focused window |
| Option + Control + H/J/K/L | Resize focused window |

Window focus within a workspace is primarily controlled
using the mouse.

### Dwindle Layout

| Shortcut | Action |
| --- | --- |
| Option + H | Preselect left |
| Option + J | Preselect down |
| Option + K | Preselect up |
| Option + L | Preselect right |
| Option + 0 | Clear split preselection |
| Option + S | Toggle split orientation |
| Option + Shift + S | Swap split children |
| Option + R | Move window towards the layout root |
| Option + Z | Undo layout change |
| Option + Shift + Z | Redo layout change |

### Workspaces

| Shortcut | Action |
| --- | --- |
| Option + 1–9 | Switch to workspace |
| Option + Shift + 1–9 | Move window to workspace |
| Option + Left | Switch to previous workspace |
| Option + Right | Switch to next workspace |
| Option + Shift + Left | Move window to previous workspace |
| Option + Shift + Right | Move window to next workspace |
| Option + Grave | Return to previously active workspace |
| Option + O | Toggle workspace overview |
| Option + D | Toggle workspace bar |

### Window Switching

| Shortcut | Action |
| --- | --- |
| Option + Tab | Switch windows across workspaces |
| Command + Tab | Native macOS application switching |

## Customisation

The configuration uses modular Luau files located in
`config/`.

| File | Purpose |
| --- | --- |
| `appearance.luau` | Colours, borders and visual appearance |
| `desktop.luau` | Workspace bar and desktop interface |
| `general.luau` | General window manager behaviour |
| `input.luau` | Mouse and input settings |
| `keybinds.luau` | Window management shortcuts |
| `layouts.luau` | Tiling layout configuration |
| `rules.luau` | Application and window rules |
| `tools.luau` | Command palette, Quake terminal and window switcher |
| `workspaces.luau` | Workspace configuration |

Custom application launch bindings are defined in `init.luau`.

The main modifier can be changed through the `mainMod`
variable in `config/keybinds.luau` and `init.luau`.

## Credits

- [OmniWM](https://omniwm.app/)
- [Hyprland](https://hypr.land/)
- [Luau](https://luau.org/)
- [Kitty](https://sw.kovidgoyal.net/kitty/)
- [xplr](https://github.com/sayanarijit/xplr)

## License

This configuration is licensed under the MIT License.
See [LICENSE](../../LICENSE) for details.
