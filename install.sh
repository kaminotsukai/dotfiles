#!/usr/bin/env bash
# Symlinks bin/ into ~/.local/bin, and wires zsh/ into ~/.zshrc etc via a
# `source` line (append-only — never overwrites machine-specific config
# that may already live in those files, e.g. work-only settings).
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.local/bin"

mkdir -p "$TARGET_DIR"

for script in "$DOTFILES_DIR"/bin/*; do
  name="$(basename "$script")"
  ln -sf "$script" "$TARGET_DIR/$name"
  echo "linked $name -> $TARGET_DIR/$name"
done

for rc in zshenv zprofile zshrc; do
  src="$DOTFILES_DIR/zsh/$rc"
  dest="$HOME/.$rc"
  line="[[ -f \"$src\" ]] && source \"$src\""
  touch "$dest"
  if ! grep -qF "$src" "$dest"; then
    printf '\n%s\n' "$line" >> "$dest"
    echo "added source line for $rc -> $dest"
  else
    echo "$rc already wired into $dest, skipping"
  fi
done
