#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
EXPORTS_DIR="$ROOT_DIR/exports"
BUNDLE_NAME="Project Toolkit"

usage() {
  cat <<'USAGE'
build-stakeholder-export.sh - Build the stakeholder-ready Project Toolkit bundle

Usage:
  scripts/build-stakeholder-export.sh
USAGE
}

die() {
  echo "Error: $*" >&2
  exit 1
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || die "Required command missing: $1"
}

copy_into_bundle() {
  local bundle_dir="$1"
  cp -a "$ROOT_DIR/PROFILES.md" "$bundle_dir/"
  cp -a "$ROOT_DIR/templates" "$bundle_dir/"
  mkdir -p "$bundle_dir/START HERE"
  cp -a "$ROOT_DIR/INSTALL_STAKEKIT.command" "$bundle_dir/START HERE/1 - Install Project Toolkit.command"
  cp -a "$ROOT_DIR/START_TESTKIT1.command" "$bundle_dir/START HERE/2 - Open Test Project.command"
  cp -a "$ROOT_DIR/STARTUP_TESTKIT1.md" "$bundle_dir/START HERE/Start Here - Guide.md"

  cp -a "$ROOT_DIR/bin/cleanup-exports" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/install-check" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/new-project" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/new-stakeholder" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/new-work" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/priority-list" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/session-end" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/stakekit" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/stakekit-agent" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/toolkit-cheatsheet" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/toolkit-value-audit" "$bundle_dir/"
  cp -a "$ROOT_DIR/bin/work-session" "$bundle_dir/"

  cp -a "$ROOT_DIR/scripts/cleanup-old-exports.sh" "$bundle_dir/"
  cp -a "$ROOT_DIR/scripts/install-macos.sh" "$bundle_dir/"
  cp -a "$ROOT_DIR/scripts/pilot-testkit1.sh" "$bundle_dir/"
}

archive_existing_bundle() {
  local archive_dir="$EXPORTS_DIR/archive"
  mkdir -p "$archive_dir"
  local stamp
  stamp="$(date +%Y%m%d-%H%M%S)"
  local path
  for path in "$EXPORTS_DIR/$BUNDLE_NAME" "$EXPORTS_DIR/$BUNDLE_NAME.zip" "$EXPORTS_DIR/$BUNDLE_NAME.tar.gz"; do
    [[ -e "$path" ]] || continue
    local base
    base="$(basename "$path")"
    mv "$path" "$archive_dir/${stamp}-${base}"
  done
}

build_archives() {
  local bundle_name="$1"
  python3 -c "import shutil; shutil.make_archive('exports/${bundle_name}', 'zip', root_dir='exports', base_dir='${bundle_name}'); shutil.make_archive('exports/${bundle_name}', 'gztar', root_dir='exports', base_dir='${bundle_name}')"
}

main() {
  require_cmd cp
  require_cmd mkdir
  require_cmd python3

  while [[ $# -gt 0 ]]; do
    case "$1" in
      -h|--help)
        usage
        return
        ;;
      *)
        die "Unknown argument: $1"
        ;;
    esac
    shift
  done

  local bundle_name="$BUNDLE_NAME"
  local bundle_dir="$EXPORTS_DIR/$bundle_name"

  mkdir -p "$EXPORTS_DIR"
  archive_existing_bundle
  mkdir -p "$bundle_dir"

  copy_into_bundle "$bundle_dir"
  build_archives "$bundle_name"

  echo "Built stakeholder export:"
  echo "  $bundle_dir"
  echo "  $bundle_dir.zip"
  echo "  $bundle_dir.tar.gz"
}

main "$@"
