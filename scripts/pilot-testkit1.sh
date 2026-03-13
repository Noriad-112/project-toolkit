#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -x "$SCRIPT_DIR/stakekit" ]]; then
  ROOT_DIR="$SCRIPT_DIR"
else
  ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
fi

if [[ -x "$ROOT_DIR/bin/stakekit" ]]; then
  STAKEKIT_BIN="$ROOT_DIR/bin/stakekit"
elif [[ -x "$ROOT_DIR/stakekit" ]]; then
  STAKEKIT_BIN="$ROOT_DIR/stakekit"
else
  echo "Error: stakekit CLI not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

PROJECT_DIR="${1:-$HOME/work/test project}"
PROFILE="${2:-manager}"

mkdir -p "$(dirname "$PROJECT_DIR")"

if [[ -e "$PROJECT_DIR" ]]; then
  echo "Project already exists: $PROJECT_DIR"
  echo "Reusing existing project."
else
  "$STAKEKIT_BIN" init --profile "$PROFILE" "$PROJECT_DIR"
fi

mkdir -p "$PROJECT_DIR/artifacts"
CHECKLIST="$PROJECT_DIR/artifacts/first-day-checklist.md"
cat > "$CHECKLIST" <<'MD'
# Test Project First Day Checklist

- [ ] Run `stakekit status` and confirm all required files are present.
- [ ] Open guided mode with `stakekit app`.
- [ ] Complete one task from `tasks.md`.
- [ ] Add one note in app mode (menu option: Add Note).
- [ ] Add one feedback item in app mode (menu option: Add Feedback).
- [ ] Create an export package (menu option: Share Export).
MD

"$STAKEKIT_BIN" review "$PROJECT_DIR" add idea "First session started on test project; capture friction during setup and first task."

cat <<TXT

Test project bootstrap complete.
Project: $PROJECT_DIR
Profile: $PROFILE

Next commands:
  $STAKEKIT_BIN status "$PROJECT_DIR"
  $STAKEKIT_BIN app "$PROJECT_DIR"

Checklist:
  $CHECKLIST
TXT
