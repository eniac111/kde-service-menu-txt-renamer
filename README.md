# KDE Service Menu — Txt Renamer (Plasma 6)

A KDE Plasma service menu for Dolphin that renames `.txt` files to lowercase directly from the context menu.

## Features

- **Rename .txt files (this folder)** — renames all `.txt` files in the selected directory
- **Rename .txt files (recursive)** — renames all `.txt` files in the selected directory and all subdirectories
- Skips files already in lowercase
- Reports conflicts (when the lowercase target already exists)
- Shows a summary popup via kdialog

### Supported Languages

English · Български · Deutsch · Español · Français · Italiano · Português

## Requirements

- KDE Plasma 5 or 6
- `kdialog` (included in KDE)
- `bash` ≥ 4.0
- GNU `find` and `mv` (standard on all Linux systems)

## Installation

### Local (recommended)

```bash
git clone https://github.com/eniac111/kde-service-menu-txt-renamer.git
cd kde-service-menu-txt-renamer
./install.sh
```

### System-wide

```bash
sudo ./install.sh
```

## Uninstallation

```bash
./uninstall.sh          # local
sudo ./uninstall.sh     # system-wide
```

## Usage

Right-click any folder in Dolphin → **Txt Renamer** → choose an action.

## License

Copyright (C) 2026 Blagovest Petrov

Licensed under the GNU General Public License v3.0 or later.  
See [doc/copyright](doc/copyright) for the full license text.
