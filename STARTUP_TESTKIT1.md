# Project Toolkit Setup Guide (Human-Friendly, Mac)

Date: 2026-03-12
User-profile: A low-technical-comfort user setting up Project Toolkit on a clean Mac.

## Before You Start

System specs are assumed to be already collected by the operator.
You only need to do setup and first use.

## What You Should Have

A folder named:
- `Project Toolkit`

Inside it, open:
- `START HERE`

Inside `START HERE`, you will use:
- `1 - Install Project Toolkit.command`
- `2 - Open Test Project.command`

## Step 1: Move Folder to the Mac (No Terminal)

Use one of these:
- AirDrop
- Email attachment / cloud drive
- USB drive
- Finder network copy

Extract or move the folder to:
- `~/work/Project Toolkit`

`~/work` is the expected home-project root.
If it does not exist, setup scripts now create it automatically.

## Step 2: Install (Double-Click)

1. Open Finder.
2. Open `~/work/Project Toolkit/START HERE`.
3. Double-click `1 - Install Project Toolkit.command`.
4. If macOS blocks it, allow it in Privacy & Security and run again.
5. Wait for `INSTALL CHECK: PASS`.
6. Press Enter when prompted to close the installer window.

If you do not see `INSTALL CHECK: PASS`, stop and send the full installer window output to the operator.

## Step 3: Open Test Project (Double-Click)

1. In the same folder, double-click `2 - Open Test Project.command`.
2. It first checks that CLI is runnable.
3. It then creates `~/work/test project` and opens a guided menu.

In the menu, do:
1. Start Day
2. See Tasks
3. Add Note
4. Add Feedback
5. Share Export
6. Quit

## Step 4: Check the Results (Finder)

Confirm these exist:
- `~/work/test project/artifacts/first-day-checklist.md`
- `~/work/test project/artifacts/review-feedback.md`
- `~/work/test project/exports/` (has an export file)

## If Something Fails

Send the operator:
- Which step failed (1, 2, 3, or 4)
- A screenshot of the error
- Any file generated in `~/work/test project/artifacts/`

## Out of Scope for This Test

- Installing local AI models
- Installing extra AI tools
- Changing toolkit features during setup
