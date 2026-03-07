#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

PROJECT_DIR="${1:-$HOME/work/testkit-1}"
PROFILE="${2:-manager}"

if [[ ! -x "$ROOT_DIR/bin/stakekit" ]]; then
  echo "Error: stakekit CLI not found or not executable at $ROOT_DIR/bin/stakekit" >&2
  exit 1
fi

mkdir -p "$(dirname "$PROJECT_DIR")"

if [[ -e "$PROJECT_DIR" ]]; then
  echo "Project already exists: $PROJECT_DIR"
  echo "Reusing existing project."
else
  "$ROOT_DIR/bin/stakekit" init --profile "$PROFILE" "$PROJECT_DIR"
fi

mkdir -p "$PROJECT_DIR/artifacts"
CHECKLIST="$PROJECT_DIR/artifacts/first-day-checklist.md"
cat > "$CHECKLIST" <<'MD'
# Testkit-1 First Day Checklist

- [ ] Run `stakekit status` and confirm all required files are present.
- [ ] Open guided mode with `stakekit app`.
- [ ] Complete one task from `tasks.md`.
- [ ] Add one note in app mode (menu option: Add Note).
- [ ] Add one feedback item in app mode (menu option: Add Feedback).
- [ ] Create an export package (menu option: Share Export).
MD

"$ROOT_DIR/bin/stakekit" review "$PROJECT_DIR" add idea "First session started on testkit-1; capture friction during setup and first task."

cat <<TXT

Testkit-1 bootstrap complete.
Project: $PROJECT_DIR
Profile: $PROFILE

Next commands:
  $ROOT_DIR/bin/stakekit status "$PROJECT_DIR"
  $ROOT_DIR/bin/stakekit app "$PROJECT_DIR"

Checklist:
  $CHECKLIST
TXT
