#!/usr/bin/env bash
# Symlinks everything in bin/ into ~/.local/bin.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.local/bin"

mkdir -p "$TARGET_DIR"

for script in "$DOTFILES_DIR"/bin/*; do
  name="$(basename "$script")"
  ln -sf "$script" "$TARGET_DIR/$name"
  echo "linked $name -> $TARGET_DIR/$name"
done
