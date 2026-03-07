#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TARGET_DIR="$HOME/.local/bin"
TARGET_BIN="$TARGET_DIR/stakekit"
ZPROFILE="$HOME/.zprofile"
PATH_LINE='export PATH="$HOME/.local/bin:$PATH"'

mkdir -p "$TARGET_DIR"
ln -sf "$ROOT_DIR/bin/stakekit" "$TARGET_BIN"

echo "Installed: $TARGET_BIN"

if [[ -f "$ZPROFILE" ]]; then
  if ! grep -Fq "$PATH_LINE" "$ZPROFILE"; then
    printf '\n%s\n' "$PATH_LINE" >> "$ZPROFILE"
    echo "Updated: $ZPROFILE"
  else
    echo "PATH already configured in: $ZPROFILE"
  fi
else
  printf '%s\n' "$PATH_LINE" > "$ZPROFILE"
  echo "Created: $ZPROFILE"
fi

echo "Open a new terminal (or run: source ~/.zprofile) and test:"
echo "stakekit doctor"
