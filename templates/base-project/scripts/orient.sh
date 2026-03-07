#!/usr/bin/env bash
set -euo pipefail

echo "Orientation order:"
for f in README.md NOW.md tasks.md decisions.md notes.md; do
  if [[ -f "$f" ]]; then
    echo "- $f"
  fi
done

echo
echo "Open tasks:"
if command -v rg >/dev/null 2>&1; then
  rg -n "^- \[ \]" tasks.md || true
else
  grep -n "^- \[ \]" tasks.md || true
fi
