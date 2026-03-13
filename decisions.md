# Decisions

## 2026-03-07 - Utility-First Delivery
Context: Stakeholders need tangible operational value before deeper orchestration onboarding.
Decision: Prioritize a local Starter Kit (template + CLI) as immediate deliverable.
Reason: Reduces cognitive load while creating adoption momentum and real usage signals.
Impact: Orchestration architecture continues in parallel as R&D track.

## 2026-03-07 - Bash-First MVP
Context: Need fast, inspectable, low-dependency CLI for Linux-first environment.
Decision: Implement MVP CLI in bash.
Reason: Fastest path to usable artifact with minimal tooling assumptions.
Impact: Future rewrite to another language remains open if cross-platform pressure increases.

## 2026-03-13 - Close v1.0 As A Delivery Project
Context: The toolkit now has a branded starter bundle, install paths, a public GitHub repo, and a `v1.0.0` release.
Decision: Treat `2026-03-stakeholder-starter-kit` as the completed delivery project for `Project Toolkit v1.0.0`.
Reason: The work has crossed from MVP construction into release, maintenance, and next-version planning.
Impact: Future product evolution should move into a separate `2.0` project so the first public release remains a stable reference point.

## 2026-03-13 - Use Separate Terms For Bundle, Installation, And Workspace
Context: The toolkit now exists both as a public release artifact and as an installed local toolset on real machines.
Decision: Canonize distinct terms: starter bundle, installation, workspace, and source repo.
Reason: This avoids ambiguity between the downloadable artifact, the machine-local toolchain, and the user's actual project folders.
Impact: Product docs and future tooling should use these terms consistently.
