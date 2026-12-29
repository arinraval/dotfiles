#!/usr/bin/env bash

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

mkdir -p "$HOME/.config"

link() {
  local src="$DOTFILES/$1"
  local dest="$HOME/.config/$2"

  if [[ ! -f "$src/$3" ]]; then
    echo "Skipping incomplete configuration: $1"
    return
  fi

  if [[ -L "$dest" ]]; then
    if [[ "$(readlink "$dest")" == "$src" ]]; then
      echo "Already linked: $2"
    else
      echo "Skipping existing symlink: $dest"
    fi
    return
  fi

  if [[ -e "$dest" ]]; then
    echo "Backing up: $dest"
    mkdir -p "$BACKUP"
    chmod 700 "$BACKUP"
    mv "$dest" "$BACKUP/$2"
  fi

  ln -s "$src" "$dest"
  echo "Linked: $dest -> $src"
}

# Shared configurations
link shared/kitty kitty kitty.conf
link shared/xplr xplr init.lua

# Platform-specific configurations
case "$(uname -s)" in
Linux)
  link linux/hyprland hypr hyprland.lua
  link linux/quickshell quickshell shell.qml
  link linux/fastfetch fastfetch config.jsonc
  link linux/i3 i3 config
  ;;
Darwin)
  link macos/omniwm omniwm settings.luau
  link macos/fastfetch fastfetch config.jsonc
  ;;
*)
  echo "Unsupported operating system"
  exit 1
  ;;
esac

echo "Installation complete."
