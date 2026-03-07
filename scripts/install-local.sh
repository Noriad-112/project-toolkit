#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TARGET_DIR="$HOME/.local/bin"
TARGET_BIN="$TARGET_DIR/stakekit"

mkdir -p "$TARGET_DIR"
ln -sf "$ROOT_DIR/bin/stakekit" "$TARGET_BIN"

echo "Installed: $TARGET_BIN"
echo "If needed, add to PATH: export PATH=\"$HOME/.local/bin:$PATH\""
