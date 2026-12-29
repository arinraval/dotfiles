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
dotfiles/
├── linux/
│   ├── fastfetch/
│   ├── hyprland/
│   └── quickshell/
├── macos/
│   ├── fastfetch/
│   └── omniwm/
│       └── shell/
├── shared/
│   ├── kitty/
│   └── xplr/
├── .gitignore
├── install.sh
├── LICENSE
└── README.md
```

Platform-specific configurations are separated into `linux/` and `macos/`, while portable configurations are stored in `shared/`.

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
