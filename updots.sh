#!/usr/bin/env bash
set -euo pipefail

DOTS="$HOME/.dotfiles"

link_item() {
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"

    if [ -L "$dst" ]; then
        rm -f "$dst"
    elif [ -e "$dst" ]; then
        mv "$dst" "${dst}.bak.$(date +%Y%m%d%H%M%S)"
    fi

    ln -s "$src" "$dst"
}

# Home dotfiles
link_item "$DOTS/.bashrc"        "$HOME/.bashrc"
link_item "$DOTS/.gitconfig"     "$HOME/.gitconfig"
link_item "$DOTS/.tmux.conf"     "$HOME/.tmux.conf"
link_item "$DOTS/.vimrc"         "$HOME/.vimrc"
link_item "$DOTS/.Xdefaults"     "$HOME/.Xdefaults"
link_item "$DOTS/.alacritty.toml" "$HOME/.alacritty.toml"

# Shell
link_item "$DOTS/fish/config.fish" "$HOME/.config/fish/config.fish"

# Neovim (lazy.nvim + native LSP)
link_item "$DOTS/nvim" "$HOME/.config/nvim"

# Hyprland & HyprPanel (link config files individually so wallpapers/cache stay local)
link_item "$DOTS/hypr/hyprland.lua"  "$HOME/.config/hypr/hyprland.lua"
link_item "$DOTS/hypr/hyprpaper.conf" "$HOME/.config/hypr/hyprpaper.conf"
link_item "$DOTS/hyprpanel"          "$HOME/.config/hyprpanel"

# Wayland terminal-first & Gruvbox media stack
link_item "$DOTS/yazi"    "$HOME/.config/yazi"
link_item "$DOTS/swayimg" "$HOME/.config/swayimg"
link_item "$DOTS/mpv"     "$HOME/.config/mpv"
link_item "$DOTS/zathura" "$HOME/.config/zathura"
link_item "$DOTS/mako"    "$HOME/.config/mako"
link_item "$DOTS/wofi"    "$HOME/.config/wofi"

# GTK3 / GTK4 Gruvbox overrides
link_item "$DOTS/gtk-3.0" "$HOME/.config/gtk-3.0"
link_item "$DOTS/gtk-4.0" "$HOME/.config/gtk-4.0"

echo "Dotfiles linked successfully!"
