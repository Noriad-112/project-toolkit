#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$SCRIPT_DIR"
if [[ -x "$SCRIPT_DIR/../scripts/install-macos.sh" ]]; then
  ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
fi

cd "$ROOT_DIR"

INSTALLER=""
if [[ -x "./scripts/install-macos.sh" ]]; then
  INSTALLER="./scripts/install-macos.sh"
elif [[ -x "./install-macos.sh" ]]; then
  INSTALLER="./install-macos.sh"
else
  echo "FAIL: install-macos.sh not found in ./scripts or current folder."
  echo "Press Enter to close this window."
  read -r
  exit 1
fi

"$INSTALLER"

echo
echo "Running CLI preflight checks..."
if "$HOME/.local/bin/stakekit" doctor --install-check; then
  echo "Next: open the second command in the START HERE folder."
else
  echo
  echo "Preflight failed. Do not proceed to the test project launcher yet."
  echo "Ask operator to run this in Terminal and share output:"
  echo "  ~/.local/bin/stakekit doctor --install-check"
fi

echo
echo "Install complete. Press Enter to close this window."
read -r
