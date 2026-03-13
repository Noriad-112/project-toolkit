#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$SCRIPT_DIR"
if [[ -x "$SCRIPT_DIR/../scripts/pilot-testkit1.sh" ]]; then
  ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
fi

cd "$ROOT_DIR"

WORK_ROOT="$HOME/work"
mkdir -p "$WORK_ROOT"
echo "Workspace root ready: $WORK_ROOT"

STAKEKIT_BIN=""
if [[ -x "$HOME/.local/bin/stakekit" ]]; then
  STAKEKIT_BIN="$HOME/.local/bin/stakekit"
elif [[ -x "./bin/stakekit" ]]; then
  STAKEKIT_BIN="./bin/stakekit"
elif [[ -x "./stakekit" ]]; then
  STAKEKIT_BIN="./stakekit"
else
  echo "CLI not ready: stakekit binary not found."
  echo "Run the install command in START HERE first."
  echo
  echo "Press Enter to close this window."
  read -r
  exit 1
fi

if ! "$STAKEKIT_BIN" help >/dev/null 2>&1; then
  echo "CLI not ready: stakekit command failed to run."
  echo "Run the install command in START HERE again, then retry."
  echo
  echo "Press Enter to close this window."
  read -r
  exit 1
fi

PILOT_SCRIPT=""
if [[ -x "./scripts/pilot-testkit1.sh" ]]; then
  PILOT_SCRIPT="./scripts/pilot-testkit1.sh"
elif [[ -x "./pilot-testkit1.sh" ]]; then
  PILOT_SCRIPT="./pilot-testkit1.sh"
else
  echo "Missing pilot bootstrap script."
  echo "Expected ./scripts/pilot-testkit1.sh or ./pilot-testkit1.sh"
  echo
  echo "Press Enter to close this window."
  read -r
  exit 1
fi
"$PILOT_SCRIPT" "$HOME/work/test project"

"$STAKEKIT_BIN" app "$HOME/work/test project"

echo
echo "Session ended. Press Enter to close this window."
read -r
