#!/usr/bin/env bash

set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"
CONFIG_DIR="$HOME/.config"

echo "Installing dotfiles from $DOTFILES"
echo

shopt -s dotglob

# Create ~/.config if it doesn't exist
mkdir -p "$CONFIG_DIR"


# --------------------------------------------------
# Home files
# --------------------------------------------------

for file in "$DOTFILES/home/"*; do
    [ -e "$file" ] || continue

    name="$(basename "$file")"
    target="$HOME_DIR/$name"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "Skipping $target (already exists)"
        continue
    fi

    ln -s "$file" "$target"
    echo "Linked $target"
done


# --------------------------------------------------
# ~/.config files
# --------------------------------------------------

for file in "$DOTFILES/config/"*; do
    [ -e "$file" ] || continue

    name="$(basename "$file")"
    target="$CONFIG_DIR/$name"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "Skipping $target (already exists)"
        continue
    fi

    ln -s "$file" "$target"
    echo "Linked $target"
done


echo
echo "Dotfiles installation complete!"
