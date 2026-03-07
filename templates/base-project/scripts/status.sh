#!/usr/bin/env bash
set -euo pipefail

required=(README.md NOW.md tasks.md decisions.md notes.md)
for f in "${required[@]}"; do
  if [[ -f "$f" ]]; then
    echo "[ok] $f"
  else
    echo "[missing] $f"
  fi
done
