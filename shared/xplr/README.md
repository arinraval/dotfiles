# xplr-config

Personal Lua configuration (`init.lua`) for [xplr](https://github.com/sayanarijit/xplr): a hackable, minimal, and fast terminal file explorer for Linux. 

<img width="2560" height="1600" alt="xplr-config_preview" src="https://github.com/user-attachments/assets/053ccc52-2f76-40ac-94a2-1c18fcf93b77" />

## Features

- **Custom File Icons & Color Coding:** Maps Nerd Font icons and extension-specific terminal colors across programming languages (Python, Lua, C/C++, Java, QML), LaTeX/BibTeX, archives, media, and Office/OpenDocument suites.
- **Custom Table Layout:** Replaces the default layout (`no_help_no_selection`) with a 6-column table displaying **Name**, **Binary Size** (`KiB`/`MiB`/`GiB`), **Human-Readable File Type** (resolved via extension and MIME type), **ISO-8601 Timestamps** (`YYYY-MM-DD HH:MM:SS`), **Permissions**, and **Owner Username** (resolved from `/etc/passwd`).
- **Context-aware file opener:**
  - Opens plain text and config files (`.txt`, `.lua`, `.toml`, `.json`, `.conf`, `.ini`) directly in **Neovim**.
  - Automatically routes PDFs based on filename or directory path—opening academic papers, journals, and textbooks in **Sioyek**, and standard PDFs in **Zathura**.
  - Falls back to `xdg-open` for other file formats.
- **Bulk Renaming:** integrates `renamer` with Neovim to batch-rename selected files (or all files in current directory).

## Dependencies

- xplr
- Bash
- A Nerd Font

### Optional

- Neovim — Text file editing
- ImageMagick — Image conversion
- LibreOffice — Document conversion
- renamer — Bulk file renaming

### Linux-specific

- xdg-utils — Opening files in default applications
- GLib — Launching desktop entries
- Zathura — PDF viewing
- Sioyek — Academic PDF viewing

### macOS-specific

- Bash 4+ — Compatibility with modern Bash syntax

Homebrew is recommended for installing additional
utilities on macOS.

### Arch Linux

Install the required dependencies:

```bash
sudo pacman -S --needed xplr bash xdg-utils glib2 \
    coreutils util-linux
```

Optional utilities:

```bash
sudo pacman -S --needed neovim imagemagick libreoffice-fresh
```

Recommended Nerd Font:

```bash
sudo pacman -S --needed ttf-jetbrains-mono-nerd
```

### macOS

Install [Homebrew](https://brew.sh/) if not already installed.

```bash
brew install xplr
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

The configuration supports the Bash version included with macOS.

### Additional Integrations

The following utilities are optional:

- Zathura — General PDF viewing
- Sioyek — Academic PDF viewing
- PdfCraft — Alternative PDF viewer
- renamer — Bulk file renaming

Any compatible Nerd Font can be used. Ensure it is configured
as your terminal font.

## Keybindings
| Key | Action |
| --- | --- |
| `Enter` / `l` / `→` | Open file or enter directory |
| `Shift + Z` | Open PDF in Zathura |
| `Shift + S` | Open PDF in Sioyek |
| `Shift + P` | Open PDF in PDFcraft |
| `Shift + R` | Bulk rename files using Neovim |
| `Shift + C` | Convert file type |

All unmodified keybindings retain the default xplr behaviour.

Bulk renaming operates on selected files, or all
entries in the current directory if none are selected.
