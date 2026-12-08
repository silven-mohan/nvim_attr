#!/bin/bash

## This script installs and configures the setup files like lazynvim required for autocomplete, suggest in neovim.
## It is safe to run more than once.

### Directory of this script (so it works from any current directory):
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

### Install lazynvim (skipped if it is already there):
if [ -d ~/.local/share/nvim/lazy/lazy.nvim ]; then
    echo "lazy.nvim is already installed, skipping clone."
else
    git clone --filter=blob:none https://github.com/folke/lazy.nvim.git ~/.local/share/nvim/lazy/lazy.nvim
fi

### Create the config file for nvim:
mkdir -p ~/.config/nvim

### Add the settings in the config file for nvim (skipped if lazy.nvim is already set up there):
if grep -qF 'require("lazy").setup' ~/.config/nvim/init.lua 2>/dev/null; then
    echo "init.lua already contains the lazy.nvim setup, skipping."
else
    cat "$SCRIPT_DIR/lazynvimsettings.lua" >> ~/.config/nvim/init.lua
fi
