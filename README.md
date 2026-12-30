# Dotfiles

My personal cross-platform dotfiles for Arch Linux and macOS, designed to provide a consistent desktop experience across both operating systems.

## Preview

### Arch Linux

![Arch Linux desktop](preview/linux.png)
## Configurations

| Software | Purpose | Platform |
| --- | --- | --- |
| [Hyprland](linux/hyprland/) | Wayland compositor | Linux |
| [Quickshell](linux/quickshell/) | Desktop shell | Linux |
| [OmniWM](macos/omniwm/) | Tiling window manager | macOS |
| [OmniShell](macos/omniwm/shell/) | Desktop shell | macOS |
| [Fastfetch](linux/fastfetch/) | System information | Linux / macOS |
| [Kitty](shared/kitty/) | Terminal emulator | Cross-platform |
| [xplr](shared/xplr/) | Terminal file manager | Cross-platform |

The macOS configurations are currently under development.

## Repository Structure
```text
.
├── linux/
│   ├── fastfetch/
│   │   └── config.jsonc
│   ├── hyprland/
│   │   ├── config/
│   │   ├── hyprland.lua
│   │   └── hyprpaper.conf
│   └── quickshell/
│       ├── icons/
│       ├── src/
│       └── shell.qml
├── macos/
│   ├── fastfetch/
│   └── omniwm/
│       ├── config/
│       ├── shell/
│       ├── init.luau
│       └── settings.luau
├── shared/
│   ├── kitty/
│   │   └── kitty.conf
│   └── xplr/
│       ├── convert.sh
│       └── init.lua
├── preview/
├── install.sh
├── LICENSE
└── README.md
```

- `linux/` — Linux-specific configurations.
- `macos/` — macOS-specific configurations.
- `shared/` — Configurations shared across both platforms.
- `preview/` — Desktop previews.
- `install.sh` — Platform-aware configuration installer.
Platform-specific configurations are separated into `linux/` and `macos/`, while portable configurations are stored in `shared/`.

## Dependencies


### Arch Linux

Install the dependencies for the Linux configuration:

```bash
sudo pacman -S --needed git bash zsh \
    hyprland quickshell hyprpaper hyprlauncher hyprpolkitagent hyprshutdown \
    kitty xplr fastfetch papirus-icon-theme \
    pipewire wireplumber networkmanager upower bluez bluez-utils \
    brightnessctl playerctl grim slurp wl-clipboard \
    xdg-utils xdg-user-dirs glib2 curl
```

Optional utilities:

```bash
sudo pacman -S --needed neovim imagemagick libreoffice-fresh
```

Recommended Nerd Font:

```bash
sudo pacman -S --needed ttf-jetbrains-mono-nerd
```

Ensure NetworkManager and Bluetooth services are running
if their respective applets are required.

### macOS

Install [Homebrew](https://brew.sh/) if not already installed.

```bash
brew install git xplr fastfetch
brew install --cask omniwm kitty
```

Optional utilities:

```bash
brew install neovim imagemagick
brew install --cask libreoffice
```

Recommended Nerd Font:

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

Grant OmniWM the required permissions when prompted.

### Additional Dependencies

See the individual configuration READMEs for additional
dependencies, optional integrations and configuration instructions.

- [Hyprland](linux/hyprland/)
- [Quickshell](linux/quickshell/)
- [OmniWM](macos/omniwm/)
- [xplr](shared/xplr/)
=======
- Git
- Bash
- Kitty
- xplr
- Fastfetch
- A Nerd Font (JetBrains Mono Nerd Font recommended)
- Homebrew (macOS)

## Installation

Clone the repository:

```sh
git clone https://github.com/arinraval/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Install the required applications and dependencies using your preferred package manager, then run:

```sh
bash install.sh
```

The installation script detects the operating system, backs up existing configurations and creates symbolic links to the appropriate directories.

Review the configurations before installing, as certain settings may be specific to my hardware and environment.

## Configuration

All configurations are maintained directly within this repository. Symbolic links allow applications to access their configurations from their expected locations without maintaining duplicate copies.

Application-specific documentation can be found within the corresponding directories.

## Synchronisation

Configurations can be synchronised between machines using Git:

```sh
git pull
```

After making changes, commit and push them to the repository.

## License

This repository is licensed under the [MIT License](LICENSE).

Third-party assets retain their respective licenses.
