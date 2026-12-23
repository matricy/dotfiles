#!/bin/bash
set -e

install_if_missing() {
    local cmd="$1"
    local brew_pkg="$2"
    local apt_pkg="${3:-$2}"

    if command -v "$cmd" >/dev/null 2>&1; then
        echo "Skipping $brew_pkg ($cmd already installed)"
        return
    fi

    echo "Installing $brew_pkg..."
    if command -v brew >/dev/null 2>&1; then
        brew install "$brew_pkg"
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed --noconfirm "$brew_pkg"
    elif command -v apt-get >/dev/null 2>&1; then
        sudo apt-get install -y "$apt_pkg"
    else
        echo "Warning: No supported package manager found. Please install '$brew_pkg' manually."
    fi
}

# Neovim & plugin dependencies
install_if_missing nvim neovim
install_if_missing tree-sitter tree-sitter-cli
install_if_missing rg ripgrep
install_if_missing fd fd fd-find

mkdir -p ~/.config

ln -sfn ~/dotfiles/nvim ~/.config/nvim
ln -sfn ~/dotfiles/starship.toml ~/.config/starship.toml
ln -sfn ~/dotfiles/fastfetch ~/.config/fastfetch

# macOS only
if [[ "$OSTYPE" == "darwin"* ]]; then
    ln -sfn ~/dotfiles/skhd ~/.config/skhd
    ln -sfn ~/dotfiles/yabai ~/.config/yabai
fi

echo "Dotfiles installed!"
