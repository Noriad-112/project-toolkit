# Project Toolkit

Project Toolkit is a local-first stakeholder starter kit: a structured project
template, a lightweight CLI, and a simple installation bundle for people who
need guided project work without a heavy technical setup.

## What It Is

- A project scaffold built around markdown files and small shell scripts
- A CLI for orientation, task review, status checks, feedback capture, and export
- A guided app mode for lower-technical-comfort users
- An optional launcher that opens a project in Codex or Claude with the right context

## Who It Is For

- Stakeholders who need a repeatable way to work inside `~/work/<project>`
- Operators piloting a simple project workflow on a new Mac or Linux machine
- Teams who want structured local project memory before adopting heavier systems

## Current Scope

- Base project template with `README.md`, `NOW.md`, `tasks.md`, `decisions.md`, and `notes.md`
- Profile overlays: `board-member`, `operator`, `finance`, `manager`
- Core CLI commands: `init`, `profiles`, `quickstart`, `app`, `orient`, `task`,
  `status`, `prompt`, `run`, `review`, `session-end`, `priority-list`, `doctor`,
  and `export`
- Packaged export bundle with a `START HERE` folder for Mac pilot users

## Install

### macOS

Use:

- [`INSTALL_STAKEKIT.command`](INSTALL_STAKEKIT.command)
- [`START_TESTKIT1.command`](START_TESTKIT1.command)

Or run:

```bash
./scripts/install-macos.sh
```

### Linux / local shell environment

Run:

```bash
./scripts/install-local.sh
```

Then verify:

```bash
stakekit doctor
```

## Quick Start

Create a project:

```bash
stakekit init --profile manager ~/work/my-project
```

Open guided mode:

```bash
stakekit app ~/work/my-project
```

Or open the latest project in an assistant-aware session:

```bash
work-session
```

## Build Export Bundle

Rebuild the stakeholder-facing bundle:

```bash
./scripts/build-stakeholder-export.sh
```

This creates distributable archives in `exports/`.

## Design Position

This is a docs-first workflow toolkit, not a full orchestration system and not a
RAG stack. It standardizes local project context so both humans and AI assistants
can work from the same project memory.
