# Command Phrases

This file defines plain-language phrases that `work-session` understands.

Project start commands (run before `work-session`):

- `new-project <prjct name>`: create a manager-profile project (defaults to `~/work/<prjct name>` when name-only), then run guided intake questions.
- `new-work <prjct name>`: create a new work project using the same default location behavior, then run guided intake questions.

Use:

```bash
work-session <prjct name>
```

Then type one of these phrases:

- `start day`: show orientation and first reading order.
- `show tasks`: list open tasks only.
- `status`: check project file structure and current profile.
- `add feedback`: prompt for a feedback type and message.
- `end session`: run session closeout summary, then offer export.
- `cheat sheet`: create/print the toolkit cheat sheet.
- `help`: show phrase list.
- `quit`: leave prompt mode.

Design principle:
- Keep phrase actions deterministic.
- No hidden AI behavior.
- One phrase maps to a known command sequence.
