# Notes

Date: 2026-03-07
Context: Pivot to deliver immediate stakeholder utility before deeper coordination architecture rollout.

Key framing:
- Ship utility first, complexity later.
- Keep cognitive load low for non-technical stakeholders.
- Reuse proven `~/work` operating pattern as template baseline.

MVP assumptions:
- Stakeholders can run bash scripts locally.
- Markdown-first project operation is acceptable.
- CLI should be simple, deterministic, and easy to inspect.

## 2026-03-13 Closeout

- `Project Toolkit v1.0.0` published to GitHub and released publicly.
- Human friction during publication centered on long command copy-paste into Terminal.
- This should become a core `2.0` product focus: replace fragile operator copy-paste with short scripts and purpose-built publish/release commands.
- Cross-platform work should explicitly separate:
  - operating system differences: Linux vs macOS vs Windows
  - shell differences: `bash` vs `zsh`
  - install surface differences: package install, PATH setup, launcher behavior, and GUI double-click flows
