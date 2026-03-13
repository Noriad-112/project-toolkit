#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
EXPORT_DIR="$ROOT_DIR/exports"
KEEP_COUNT="${1:-2}"

if ! [[ "$KEEP_COUNT" =~ ^[0-9]+$ ]] || [[ "$KEEP_COUNT" -lt 1 ]]; then
  echo "Usage: cleanup-old-exports.sh [keep-count>=1]" >&2
  exit 1
fi

if [[ ! -d "$EXPORT_DIR" ]]; then
  echo "No exports directory found: $EXPORT_DIR"
  exit 0
fi

ids=()
while IFS= read -r entry; do
  entry="$(basename "$entry")"
  [[ "$entry" =~ ^stakeholder-onboarding- ]] || continue
  entry="$(printf '%s\n' "$entry" | sed -E 's/\.tar\.gz$//; s/\.zip$//')"
  ids+=("$entry")
done < <(find "$EXPORT_DIR" -maxdepth 1 -mindepth 1)

if [[ "${#ids[@]}" -gt 0 ]]; then
  IFS=$'\n' ids=($(printf '%s\n' "${ids[@]}" | sort -u))
  unset IFS
fi

if [[ "${#ids[@]}" -le "$KEEP_COUNT" ]]; then
  echo "Nothing to clean. Found ${#ids[@]} bundle set(s), keep-count=$KEEP_COUNT."
  exit 0
fi

sorted_ids=()
while IFS= read -r id; do
  sorted_ids+=("$id")
done < <(printf '%s\n' "${ids[@]}" | sort)
cutoff=$(( ${#sorted_ids[@]} - KEEP_COUNT ))
old_ids=()
if [[ "$cutoff" -gt 0 ]]; then
  while IFS= read -r id; do
    old_ids+=("$id")
  done < <(printf '%s\n' "${sorted_ids[@]:0:$cutoff}")
fi

moved=0
for id in "${old_ids[@]}"; do
  for p in "$EXPORT_DIR/$id" "$EXPORT_DIR/$id.tar.gz" "$EXPORT_DIR/$id.zip"; do
    [[ -e "$p" ]] || continue
    if command -v gio >/dev/null 2>&1 && gio trash "$p" 2>/dev/null; then
      :
    else
      mkdir -p "$EXPORT_DIR/archive"
      mv "$p" "$EXPORT_DIR/archive/"
    fi
    echo "Archived: $p"
    moved=$((moved + 1))
  done
done

echo "Done. Archived $moved path(s)."
echo "Kept latest $KEEP_COUNT bundle set(s):"
printf '  %s\n' "${sorted_ids[@]:$cutoff}"
