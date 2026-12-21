Ledger format: 1

# Ledger: overlay-mode

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-21 09:18
- Stage: 2. Build of group 1 (Build 1 running)
- Target: base `f5ae8cd`
- Waiting for the user: nothing
- Next: check Build 1's handoff, then Build 2 (group 2)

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

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet (role default) | none | Group 1: task 1.1 | `f5ae8cd` (plan commit on top) | 2026-12-21 09:18 | | running | handoff in History | none |

## Findings

Open 0 · deferred 0 · verified 0 · dismissed 0 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |

No findings yet: no review has run.

## History

### 2026-12-21 09:18 · Plan

- Change created with the `openspec-propose` skill from roadmap step 6 and the user's answers. `openspec validate overlay-mode --strict` passes.
- Research for the plan: OpenSpec 2.4.1 stores (`openspec store setup --no-init-git`, `--store <id>`, registry in `%APPDATA%/openspec` or `$XDG_CONFIG_HOME/openspec`; a `store:` pointer needs a file in the project, so it is not used); Claude Code `.claude/settings.local.json` and `permissions.additionalDirectories`; Codex `AGENTS.override.md`, which replaces `AGENTS.md` in its folder, and `--add-dir`. Sources: the OpenSpec, Claude Code and Codex documentation and source through Context7, 2026-12-21.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |

## Completion

- Current reports: none yet
- Acceptance: not started
- Findings: none
- Gaps not verified: not started
- Commit: not yet committed, and its CI run: not run
- OpenSpec tasks: none done
