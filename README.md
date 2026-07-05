# Hotkey Plugin for Xournal++

## Features

- **`B`** — Switch to Pen tool
- **`E`** — Switch to Eraser tool
- **`Tab`** — Cycle forward through a 15-color palette
- **`Q`** — Cycle backward through the same palette

## Installation

1. Open Xournal++
2. Go to `Help > Open Plugin Folder` (or locate your plugins directory manually, 
   typically `~/.config/xournalpp/plugins/` on Linux)
3. Create a new folder for this plugin (e.g. `quick-tools-color-cycler`)
4. Place this script inside as `plugin.lua`, along with a `plugin.ini` file describing it
5. Restart Xournal++ and enable the plugin under `Plugin > Manage Plugins` if needed

## Customization

Edit the `colorList` table to change which colors are included in the cycle, 
or adjust the `accelerator` values in `initUi()` to remap keys.
