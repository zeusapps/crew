Ledger format: 1

# Ledger: overlay-mode

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-21 10:38
- Stage: 6. Close; merged into `main`
- Target: `main` at the close commit
- Waiting for the user: approval to archive `overlay-mode`
- Next: on approval, archive the change and push `main`

## Current orchestrator

- Client / version: Claude Code / Opus 5.5
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-21 09:18
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-21 | "in my current setup certain folders are just git ignored. But let's implement a proper way" | Roadmap step 6 is planned now, before step 7 |
| 2026-12-21 | At work, OpenSpec is only the user's; the team does not use it | Specs and changes live outside the repository, in an OpenSpec store |
| 2026-12-21 | Claude Code at work; Codex support is welcome | Both clients get client files; Codex is checked on this machine only |
| 2026-12-21 | Changes reach `develop` by pull requests | `commits.flow: "pull-request"`; the PM never merges |
| 2026-12-21 | The records stay plain files on disk, no Git history | The store is created with `--no-init-git` |
| 2026-12-21 09:18 | Gate A: "yes" | Plan committed on `change/overlay-mode`; groups 1 to 3 may start, one after the other |
| 2026-12-21 10:37 | Gate B: "yes" | Push `change/overlay-mode`, merge into `main` after its CI run passes |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet (role default) | none | Group 1: task 1.1 | `f5ae8cd` (plan commit on top) | 2026-12-21 09:18 | 2026-12-21 09:31 | handed off | handoff in History | none |
| Build 2 | developer | Claude Code / sonnet (role default) | none | Group 2: task 2.1 | `f5ae8cd` + Build 1 | 2026-12-21 09:33 | 2026-12-21 09:50 | handed off | handoff in History | none |
| Build 3 | developer | Claude Code / sonnet (role default) | none | Group 3: task 3.1 | `f5ae8cd` + Builds 1-2 | 2026-12-21 09:51 | 2026-12-21 09:52 | handed off | handoff in History | none |
| QA 1 | qa | Claude Code / sonnet (role default) | none | Final review; the full Pester suite; a scratch overlay trial | `f5ae8cd` + `files=21 diff=13f6a7395e70 untracked=1` | 2026-12-21 09:53 | 2026-12-21 10:04 | reported 2 findings | `qa-001.md` | QA-001-020 |
| Analysis 1 | code-analyzer | Claude Code / opus, effort high (role default) | none | Final review; targeted tests only | `f5ae8cd` + `files=21 diff=13f6a7395e70 untracked=1` | 2026-12-21 09:53 | 2026-12-21 10:01 | reported 8 findings | `analysis-001.md` | ANALYSIS-001-020 |
| Build 4 | developer | Claude Code / sonnet (role default) | none | Fix round 1: QA-001, QA-002, ANALYSIS-001 to 005, 007 | `f5ae8cd` + reviewed identity | 2026-12-21 10:05 | 2026-12-21 10:12 | handed off | handoff in History | none |
| QA 2 | qa | Claude Code / sonnet (role default) | none | Verify QA-001, QA-002, ANALYSIS-004, 005; full Pester suite; the scratch trial again | `f5ae8cd` + `files=25 diff=9892ff310b11` | 2026-12-21 10:13 | 2026-12-21 10:18 | verified 4, no new findings | `qa-002.md` | QA-021-040 |
| Analysis 2 | code-analyzer | Claude Code / opus, effort high (role default) | none | Verify ANALYSIS-001 to 005, 007; targeted tests only | `f5ae8cd` + `files=25 diff=9892ff310b11` | 2026-12-21 10:13 | 2026-12-21 10:18 | verified 5, 1 in part, 3 new | `analysis-002.md` | ANALYSIS-021-040 |
| Build 5 | developer | Claude Code / sonnet (role default) | none | Fix round 2: ANALYSIS-002 rest, 021, 022, 023; a test for the overlay advice | `f5ae8cd` + `files=25 diff=9892ff310b11` | 2026-12-21 10:19 | 2026-12-21 10:27 | handed off | handoff in History | none |
| QA 3 | qa | Claude Code / sonnet (role default) | none | Regression after fix round 2: full Pester suite, scratch trial | `f5ae8cd` + `files=25 diff=4d3b1052acca` | 2026-12-21 10:27 | 2026-12-21 10:36 | passed, 1 new | `qa-003.md` | QA-041-060 |
| Analysis 3 | code-analyzer | Claude Code / opus, effort high (role default) | none | Verify ANALYSIS-002, 021, 022, 023; targeted tests only | `f5ae8cd` + `files=25 diff=4d3b1052acca` | 2026-12-21 10:27 | 2026-12-21 10:32 | verified 4, 1 new | `analysis-003.md` | ANALYSIS-041-060 |

## Findings

Open 0 · deferred 3 · verified 11 · dismissed 0 · duplicate 1

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QA-001 | QA 1 | 1.1, `overlay-mode` "OpenSpec skills in overlay mode" | warning | no | verified | Build 4 | QA 2 |
| QA-002 | QA 1 | 1.1 | suggestion | no | verified | Build 4 | QA 2 |
| ANALYSIS-001 | Analysis 1 | 1.1, 2.1 | suggestion | no | verified | Build 4 | Analysis 2 |
| ANALYSIS-002 | Analysis 1 | 1.1, 2.1 | suggestion | no | verified | Build 5 | Analysis 3 |
| ANALYSIS-003 | Analysis 1 | 1.1 | suggestion | no | verified | Build 4 | Analysis 2 |
| ANALYSIS-004 | Analysis 1 | 2.1, `crew-check` "Check in overlay mode" | warning | no | verified | Build 4 | QA 2 |
| ANALYSIS-005 | Analysis 1 | 3.1, `profile` "The commit flow" | warning | no | verified | Build 4 | QA 2 |
| ANALYSIS-006 | Analysis 1 | 1.1 | warning | no | duplicate of QA-001 | | |
| ANALYSIS-007 | Analysis 1 | 1.1 | suggestion | no | verified | Build 4 | Analysis 2 |
| ANALYSIS-008 | Analysis 1 | 1.1 tests | suggestion | no | deferred | PM | |
| ANALYSIS-021 | Analysis 2 | 2.1 | suggestion | no | verified | Build 5 | Analysis 3 |
| ANALYSIS-022 | Analysis 2 | 3.1 | suggestion | no | verified | Build 5 | Analysis 3 |
| ANALYSIS-023 | Analysis 2 | 1.1 tests | suggestion | no | verified | Build 5 | Analysis 3 |
| ANALYSIS-041 | Analysis 3 | 1.1 tests | suggestion | no | deferred | PM | |
| QA-041 | QA 3 | 1.1 | suggestion | no | deferred | PM | |

## History

### 2026-12-21 09:18 · Plan

- Change created with the `openspec-propose` skill from roadmap step 6 and the user's answers. `openspec validate overlay-mode --strict` passes.
- Research for the plan: OpenSpec 2.4.1 stores (`openspec store setup --no-init-git`, `--store <id>`, registry in `%APPDATA%/openspec` or `$XDG_CONFIG_HOME/openspec`; a `store:` pointer needs a file in the project, so it is not used); Claude Code `.claude/settings.local.json` and `permissions.additionalDirectories`; Codex `AGENTS.override.md`, which replaces `AGENTS.md` in its folder, and `--add-dir`. Sources: the OpenSpec, Claude Code and Codex documentation and source through Context7, 2026-12-21.

### 2026-12-21 09:33 · Build 1 handed off

- Build 1 (claude-sonnet-5-5): task 1.1, the `overlay` subcommand of `scripts/crew.ps1` with `-Name` and `-OverlayRoot`, and `tests/Overlay.Tests.ps1` (12 tests). Overlay, Check, Migrate and Build tests 137 passed; build and `-Verify` passed. The PM recomputed the identity: `head=456ee1d baseline=f5ae8cd files=4 diff=e3ad39eab0b0 untracked=1`, the same as the handoff.
- Safety: the developer's first probe set only `XDG_CONFIG_HOME` (as the brief said) and so registered one store in the real registry, `%LOCALAPPDATA%\openspec\stores`. The developer deleted that folder, which held only its entry. The PM checked: `openspec store list --json` gives no stores, as at the start of this session; `projects.json` is unchanged (last written 2026-12-20); the real `config.json` hash is the same as before the build (`d524ce5d541d3985`); `~/agent-work` does not exist. The cause was the PM's brief; the PM corrected the brief and design decisions 4 and 9 with the facts that Build 1 found (the registry follows `XDG_DATA_HOME`; store layout; id rule; skills by `openspec init --tools claude,codex --scope project`).
- Developer's additions beyond the brief: the command stops when the installed OpenSpec is not the pinned version, when an untracked `AGENTS.override.md` is not Crew's, and when `.claude/settings.local.json` is not valid JSON. For the final review to judge.

### 2026-12-21 09:51 · Build 2 handed off

- Build 2 (claude-sonnet-5-5): task 2.1, `crew check` in overlay mode and `commits.flow`. Check, Overlay, Migrate and Build tests 144 passed; build and `-Verify` passed. The PM recomputed the identity: `files=5 diff=f0a4bf223c71 untracked=1`, the same as the handoff. The PM checked the machine: real `config.json` hash unchanged, `openspec store list --json` has no stores, `~/agent-work` does not exist.
- Note for the final review: the test adds `openspec-verify-change` to the store, because OpenSpec's default profile does not generate it. This machine's OpenSpec configuration uses a custom profile with every workflow, so `crew overlay` here gets all skills; a machine with the default profile would get an overlay that misses Crew's workflow skills (`verify`, `update`), and `crew check` would warn. The reviewers judge whether `crew overlay` must ask OpenSpec for Crew's workflows itself.

### 2026-12-21 09:53 · Build 3 handed off; final review starts

- Build 3 (claude-sonnet-5-5): task 3.1 in `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `README.md`, copies by the build. Build and `-Verify` passed. The PM recomputed the identity: `files=21 diff=13f6a7395e70 untracked=1`, the same as the handoff.
- For the final review: the how-to's overlay check asks "which store do you use?" in place of the standard second question ("which subagents can you start?"); the developer chose this wording.

### 2026-12-21 10:05 · Final review and triage

- QA 1 (claude-sonnet-5-5): full Pester suite 153 passed; `-Verify` and `openspec validate --strict` passed; a scratch end-to-end trial (repository with `develop`, a worktree, `crew overlay` in both, clean `git status`, `crew check` on both, the stops for a tracked or foreign `AGENTS.override.md`, invalid JSON and a bad `flow`) passed. Real `config.json` and `openspec store list` unchanged; `~/agent-work` absent. Not done: macOS, a real Codex session. Report `qa-001.md`.
- Analysis 1 (claude-opus-5-5, effort high): 8 findings, none blocking; agreed with the developers' four choices. Report `analysis-001.md`. Both reviews and the PM saw the same identity before and after.
- Triage by the PM: fix the three warnings (QA-001 with ANALYSIS-006 as its duplicate, ANALYSIS-004, ANALYSIS-005) and the small suggestions in one round. For QA-001, `crew overlay` should give OpenSpec Crew's workflows itself, so that a machine with OpenSpec's default profile works without changing its configuration; the stop with advice is the fallback. ANALYSIS-008 (test time) is deferred: the QA-001 fix removes a second setup, and Build 4 reports the new time.
- The review identity gains `docs/ledger.md` and `docs/openspec-upgrade.md`, which the fixes touch.

### 2026-12-21 10:13 · Build 4 handed off

- Build 4 (claude-sonnet-5-5): fixes for QA-001, QA-002, ANALYSIS-001 to 005 and 007. QA-001 the preferred way: `crew overlay` runs the store's `openspec init` with a private, temporary OpenSpec configuration that holds a custom profile with Crew's six workflows, deletes it afterwards, and stops if a workflow skill is still missing; the check's dry run in overlay mode uses the same private configuration. Overlay 14, Check 86, Migrate 27, Build 19 tests passed; build and `-Verify` passed; overlay tests now 56 s. The PM recomputed the identity: `files=25 diff=9892ff310b11 untracked=1/5318915ea7e7`, the same as the handoff; real `config.json` hash unchanged, `openspec store list` empty, `~/agent-work` absent.

### 2026-12-21 10:19 · Fix round 1 verified; triage of round 2

- QA 2 (claude-sonnet-5-5): QA-001, QA-002, ANALYSIS-004 and ANALYSIS-005 verified; full Pester suite 155 passed; `-Verify` and `openspec validate --strict` passed; the scratch trial with an empty OpenSpec configuration (default profile) passed: six workflow skills in the store, the main checkout and the worktree, `crew check` clean, no temporary configuration left. Machine unchanged. No new findings. Report `qa-002.md`.
- Analysis 2 (claude-opus-5-5, effort high): ANALYSIS-001, 003, 004, 005, 007 fixed; ANALYSIS-002 fixed in part (the installed CLI version is still read in two ways); the private-configuration design is sound, including cleanup on failure. New suggestions: ANALYSIS-021 (the overlay advice is written in four places), ANALYSIS-022 (`roles/workflow.md` points to `docs/ledger.md` without `{{crew}}/`, so the installed kit's PM may not find it), ANALYSIS-023 (a test looks at the machine's temp folder and can fail when runs overlap). Report `analysis-002.md`. ANALYSIS-004 is marked verified by QA 2; the analyzer agreed.
- Triage by the PM: fix all four in round 2, the last of the two allowed, because each is small and in files this change owns; add a test for the two overlay messages of the version check, which no test covers (Analysis 2).

### 2026-12-21 10:27 · Build 5 handed off

- Build 5 (claude-sonnet-5-5): ANALYSIS-002 (one way to read the CLI version), ANALYSIS-021 (one helper for the overlay advice), ANALYSIS-022 (`{{crew}}/docs/ledger.md`), ANALYSIS-023 (the leftover-folder test uses its own temp folder), and a test for both overlay messages of the version check. Overlay 14, Check 87, Migrate 27, Build 19 passed; build and `-Verify` passed. The PM recomputed the identity: `files=25 diff=4d3b1052acca untracked=1/0859fa8e582b`, the same as the handoff; machine unchanged. The developer did not rerun the Overlay tests after the last test edit; QA 3 runs the full suite.

### 2026-12-21 10:32 · Analysis 3

- Analysis 3 (claude-opus-5-5, effort high): ANALYSIS-002, 021, 022, 023 verified; targeted tests passed; identity unchanged before and after. New ANALYSIS-041 (suggestion): on macOS the leftover-folder test does not set `TMPDIR`, so it cannot see a leftover folder there. Report `analysis-003.md`.
- Triage by the PM: ANALYSIS-041 is deferred to the follow-up list. Both fix rounds are used, it does not affect Windows, and no macOS run is planned for this change.

### 2026-12-21 10:36 · QA 3; the review is done

- QA 3 (claude-sonnet-5-5): full Pester suite 156 passed; `-Verify` and `openspec validate --strict` passed; the scratch trial with OpenSpec's default profile passed (a removed skill copy gives the `crew overlay` advice and is clear after `crew overlay`). Real `config.json` and store list unchanged, `~/agent-work` absent, hygiene search clean; identity unchanged before and after. New QA-041 (suggestion): the profile that `crew overlay` seeds from the template says `defaultBranch` `main`, so a repository with only `develop` gets one warning until the user edits the profile. Report `qa-003.md`.
- Triage by the PM: QA-041 deferred to the follow-up list. The warning is right until the user fills the profile, which the how-to asks for; seeding `defaultBranch` from the repository is a later improvement.
- Not verified: macOS; a real Codex session; other OpenSpec install methods; the trial on the work machine.

### 2026-12-21 10:38 · Close

- `change/overlay-mode` pushed after gate B. Crew has no CI check, so there is no run to wait for. Task 4.1: `docs/roadmap.md` step 6 says built, with the work trial as the user's next step; F-1 to F-3 are in its small-change list. `main` fast-forwards to the close commit, and both branches are pushed.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| F-1 | ANALYSIS-008: the overlay tests are slow (now about 1 minute; was 3) | `docs/roadmap.md`, small changes (moved 2026-12-21) |
| F-3 | QA-041: `crew overlay` seeds the profile with `defaultBranch` `main`; it could use the repository's default branch | `docs/roadmap.md`, small changes (moved 2026-12-21) |
| F-2 | ANALYSIS-041: the leftover-folder test in `tests/Overlay.Tests.ps1` sets `TEMP`/`TMP` but not `TMPDIR`, so on macOS it does not check the cleanup | `docs/roadmap.md`, small changes (moved 2026-12-21) |

## Completion

- Current reports: `qa-001.md`, `qa-002.md`, `qa-003.md`, `analysis-001.md`, `analysis-002.md`, `analysis-003.md`
- Acceptance: every scenario of the four delta specs has evidence in the QA reports (QA 1 to 3)
- Findings: 16 in all; 11 verified, 1 duplicate, 3 deferred (F-1 to F-3), 0 open
- Gaps not verified: macOS; a real Codex session; other OpenSpec install methods; the trial on the work machine
- Commit: build commit `b04f336`, gate B record `1f88e66` and the close commit on `change/overlay-mode`, merged into `main` by fast-forward on 2026-12-21; CI run: none (Crew has no CI check)
- OpenSpec tasks: all done (1.1, 2.1, 3.1, 4.1)
