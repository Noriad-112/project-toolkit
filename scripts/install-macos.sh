#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -x "$SCRIPT_DIR/stakekit" ]]; then
  ROOT_DIR="$SCRIPT_DIR"
else
  ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
fi
TARGET_DIR="$HOME/.local/bin"
APP_DIR="$HOME/.local/share/stakekit"
WORK_ROOT="$HOME/work"
TARGET_BIN="$TARGET_DIR/stakekit"
TARGET_NEW_STAKEHOLDER="$TARGET_DIR/new-stakeholder"
TARGET_SESSION_END="$TARGET_DIR/session-end"
TARGET_CHEATSHEET="$TARGET_DIR/toolkit-cheatsheet"
TARGET_VALUE_AUDIT="$TARGET_DIR/toolkit-value-audit"
TARGET_NEW_PROJECT="$TARGET_DIR/new-project"
TARGET_NEW_SEED="$TARGET_DIR/new-seed"
TARGET_NEW_WORK="$TARGET_DIR/new-work"
TARGET_WORK_SESSION="$TARGET_DIR/work-session"
TARGET_AGENT="$TARGET_DIR/stakekit-agent"
TARGET_INSTALL_CHECK="$TARGET_DIR/install-check"
TARGET_CLEANUP_EXPORTS="$TARGET_DIR/cleanup-exports"
TARGET_PRIORITY_LIST="$TARGET_DIR/priority-list"
ZPROFILE="$HOME/.zprofile"
PATH_LINE='export PATH="$HOME/.local/bin:$PATH"'

if [[ -x "$ROOT_DIR/bin/stakekit" ]]; then
  SOURCE_STAKEKIT="$ROOT_DIR/bin/stakekit"
elif [[ -x "$ROOT_DIR/stakekit" ]]; then
  SOURCE_STAKEKIT="$ROOT_DIR/stakekit"
else
  echo "Error: stakekit binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/new-stakeholder" ]]; then
  SOURCE_NEW_STAKEHOLDER="$ROOT_DIR/bin/new-stakeholder"
elif [[ -x "$ROOT_DIR/new-stakeholder" ]]; then
  SOURCE_NEW_STAKEHOLDER="$ROOT_DIR/new-stakeholder"
else
  echo "Error: new-stakeholder binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/session-end" ]]; then
  SOURCE_SESSION_END="$ROOT_DIR/bin/session-end"
elif [[ -x "$ROOT_DIR/session-end" ]]; then
  SOURCE_SESSION_END="$ROOT_DIR/session-end"
else
  echo "Error: session-end binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/toolkit-cheatsheet" ]]; then
  SOURCE_CHEATSHEET="$ROOT_DIR/bin/toolkit-cheatsheet"
elif [[ -x "$ROOT_DIR/toolkit-cheatsheet" ]]; then
  SOURCE_CHEATSHEET="$ROOT_DIR/toolkit-cheatsheet"
else
  echo "Error: toolkit-cheatsheet binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/toolkit-value-audit" ]]; then
  SOURCE_VALUE_AUDIT="$ROOT_DIR/bin/toolkit-value-audit"
elif [[ -x "$ROOT_DIR/toolkit-value-audit" ]]; then
  SOURCE_VALUE_AUDIT="$ROOT_DIR/toolkit-value-audit"
else
  echo "Error: toolkit-value-audit binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/new-project" ]]; then
  SOURCE_NEW_PROJECT="$ROOT_DIR/bin/new-project"
elif [[ -x "$ROOT_DIR/new-project" ]]; then
  SOURCE_NEW_PROJECT="$ROOT_DIR/new-project"
else
  echo "Error: new-project binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/new-seed" ]]; then
  SOURCE_NEW_SEED="$ROOT_DIR/bin/new-seed"
elif [[ -x "$ROOT_DIR/new-seed" ]]; then
  SOURCE_NEW_SEED="$ROOT_DIR/new-seed"
else
  echo "Error: new-seed binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/new-work" ]]; then
  SOURCE_NEW_WORK="$ROOT_DIR/bin/new-work"
elif [[ -x "$ROOT_DIR/new-work" ]]; then
  SOURCE_NEW_WORK="$ROOT_DIR/new-work"
else
  echo "Error: new-work binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/work-session" ]]; then
  SOURCE_WORK_SESSION="$ROOT_DIR/bin/work-session"
elif [[ -x "$ROOT_DIR/work-session" ]]; then
  SOURCE_WORK_SESSION="$ROOT_DIR/work-session"
else
  echo "Error: work-session binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/stakekit-agent" ]]; then
  SOURCE_AGENT="$ROOT_DIR/bin/stakekit-agent"
elif [[ -x "$ROOT_DIR/stakekit-agent" ]]; then
  SOURCE_AGENT="$ROOT_DIR/stakekit-agent"
else
  echo "Error: stakekit-agent binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/install-check" ]]; then
  SOURCE_INSTALL_CHECK="$ROOT_DIR/bin/install-check"
elif [[ -x "$ROOT_DIR/install-check" ]]; then
  SOURCE_INSTALL_CHECK="$ROOT_DIR/install-check"
else
  echo "Error: install-check binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/cleanup-exports" ]]; then
  SOURCE_CLEANUP_EXPORTS="$ROOT_DIR/bin/cleanup-exports"
elif [[ -x "$ROOT_DIR/cleanup-exports" ]]; then
  SOURCE_CLEANUP_EXPORTS="$ROOT_DIR/cleanup-exports"
else
  echo "Error: cleanup-exports binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/bin/priority-list" ]]; then
  SOURCE_PRIORITY_LIST="$ROOT_DIR/bin/priority-list"
elif [[ -x "$ROOT_DIR/priority-list" ]]; then
  SOURCE_PRIORITY_LIST="$ROOT_DIR/priority-list"
else
  echo "Error: priority-list binary not found in $ROOT_DIR/bin or $ROOT_DIR" >&2
  exit 1
fi

if [[ -x "$ROOT_DIR/scripts/cleanup-old-exports.sh" ]]; then
  SOURCE_CLEANUP_SCRIPT="$ROOT_DIR/scripts/cleanup-old-exports.sh"
elif [[ -x "$ROOT_DIR/cleanup-old-exports.sh" ]]; then
  SOURCE_CLEANUP_SCRIPT="$ROOT_DIR/cleanup-old-exports.sh"
else
  echo "Error: cleanup-old-exports.sh script not found in $ROOT_DIR/scripts or $ROOT_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
mkdir -p "$APP_DIR"
mkdir -p "$WORK_ROOT"

cp "$SOURCE_STAKEKIT" "$APP_DIR/stakekit"
cp "$SOURCE_NEW_STAKEHOLDER" "$APP_DIR/new-stakeholder"
cp "$SOURCE_SESSION_END" "$APP_DIR/session-end"
cp "$SOURCE_CHEATSHEET" "$APP_DIR/toolkit-cheatsheet"
cp "$SOURCE_VALUE_AUDIT" "$APP_DIR/toolkit-value-audit"
cp "$SOURCE_NEW_PROJECT" "$APP_DIR/new-project"
cp "$SOURCE_NEW_SEED" "$APP_DIR/new-seed"
cp "$SOURCE_NEW_WORK" "$APP_DIR/new-work"
cp "$SOURCE_WORK_SESSION" "$APP_DIR/work-session"
cp "$SOURCE_AGENT" "$APP_DIR/stakekit-agent"
cp "$SOURCE_INSTALL_CHECK" "$APP_DIR/install-check"
cp "$SOURCE_CLEANUP_EXPORTS" "$APP_DIR/cleanup-exports"
cp "$SOURCE_PRIORITY_LIST" "$APP_DIR/priority-list"
mkdir -p "$APP_DIR/scripts"
cp "$SOURCE_CLEANUP_SCRIPT" "$APP_DIR/scripts/cleanup-old-exports.sh"
if [[ -x "$ROOT_DIR/pilot-testkit1.sh" ]]; then
  cp "$ROOT_DIR/pilot-testkit1.sh" "$APP_DIR/pilot-testkit1.sh"
fi
if [[ -d "$ROOT_DIR/templates" ]]; then
  rm -rf "$APP_DIR/templates"
  cp -R "$ROOT_DIR/templates" "$APP_DIR/templates"
fi
chmod +x "$APP_DIR/stakekit" "$APP_DIR/new-stakeholder" "$APP_DIR/session-end" "$APP_DIR/toolkit-cheatsheet" "$APP_DIR/toolkit-value-audit" "$APP_DIR/new-project" "$APP_DIR/new-seed" "$APP_DIR/new-work" "$APP_DIR/work-session" "$APP_DIR/stakekit-agent" "$APP_DIR/install-check" "$APP_DIR/cleanup-exports" "$APP_DIR/priority-list" "$APP_DIR/scripts/cleanup-old-exports.sh"
if [[ -f "$APP_DIR/pilot-testkit1.sh" ]]; then
  chmod +x "$APP_DIR/pilot-testkit1.sh"
fi

ln -sf "$APP_DIR/stakekit" "$TARGET_BIN"
ln -sf "$APP_DIR/new-stakeholder" "$TARGET_NEW_STAKEHOLDER"
ln -sf "$APP_DIR/session-end" "$TARGET_SESSION_END"
ln -sf "$APP_DIR/toolkit-cheatsheet" "$TARGET_CHEATSHEET"
ln -sf "$APP_DIR/toolkit-value-audit" "$TARGET_VALUE_AUDIT"
ln -sf "$APP_DIR/new-project" "$TARGET_NEW_PROJECT"
ln -sf "$APP_DIR/new-seed" "$TARGET_NEW_SEED"
ln -sf "$APP_DIR/new-work" "$TARGET_NEW_WORK"
ln -sf "$APP_DIR/work-session" "$TARGET_WORK_SESSION"
ln -sf "$APP_DIR/stakekit-agent" "$TARGET_AGENT"
ln -sf "$APP_DIR/install-check" "$TARGET_INSTALL_CHECK"
ln -sf "$APP_DIR/cleanup-exports" "$TARGET_CLEANUP_EXPORTS"
ln -sf "$APP_DIR/priority-list" "$TARGET_PRIORITY_LIST"

echo "Installed: $TARGET_BIN"
echo "Installed: $TARGET_NEW_STAKEHOLDER"
echo "Installed: $TARGET_SESSION_END"
echo "Installed: $TARGET_CHEATSHEET"
echo "Installed: $TARGET_VALUE_AUDIT"
echo "Installed: $TARGET_NEW_PROJECT"
echo "Installed: $TARGET_NEW_SEED"
echo "Installed: $TARGET_NEW_WORK"
echo "Installed: $TARGET_WORK_SESSION"
echo "Installed: $TARGET_AGENT"
echo "Installed: $TARGET_INSTALL_CHECK"
echo "Installed: $TARGET_CLEANUP_EXPORTS"
echo "Installed: $TARGET_PRIORITY_LIST"
echo "App files: $APP_DIR"
echo "Workspace root ready: $WORK_ROOT"
mkdir -p "$WORK_ROOT/_seeds"
echo "Seed queue root ready: $WORK_ROOT/_seeds"

if [[ -f "$ZPROFILE" ]]; then
  if ! grep -Fq "$PATH_LINE" "$ZPROFILE"; then
    printf '\n%s\n' "$PATH_LINE" >> "$ZPROFILE"
    echo "Updated: $ZPROFILE"
  else
    echo "PATH already configured in: $ZPROFILE"
  fi
else
  printf '%s\n' "$PATH_LINE" > "$ZPROFILE"
  echo "Created: $ZPROFILE"
fi

echo "Open a new terminal (or run: source ~/.zprofile) and test:"
echo "stakekit doctor"
