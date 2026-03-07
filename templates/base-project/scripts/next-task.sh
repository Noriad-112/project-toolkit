#!/usr/bin/env bash
set -euo pipefail

if command -v rg >/dev/null 2>&1; then
  rg -n "^- \[ \]" tasks.md | head -n 1 || true
else
  grep -n "^- \[ \]" tasks.md | head -n 1 || true
fi
