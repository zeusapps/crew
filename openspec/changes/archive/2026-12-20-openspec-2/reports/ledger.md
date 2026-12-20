Ledger format: 1

# Ledger: openspec-2

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): 2026-12-20 15:15
- Stage: 7. Archived
- Target: `main` at the archive commit
- Waiting for the user: nothing
- Next: none in this change

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `5755e614-b68c-430a-ad17-be9137e4c9c9`
- Since (UTC): 2026-12-20 11:40
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 11:40 | "continue" after the addons archive | Planning of step 4a starts |
| 2026-12-20 11:53 | "i like the /opsx: prefix" (11:45); "yes, ad the opsx prefix" | Group 3: the `opsx` plugin |
| 2026-12-20 11:45 | Upgrade the OpenSpec CLI on this machine to 2.4.1: "Yes. go ahead" | The PM installed 2.4.1 during planning |
| 2026-12-20 11:53 | Project or global skills: "I don't know, it's hard to maintain. Each approach have pros and cons" | No choice in this change: every repository keeps project skills; the roadmap records the open question for step 6 |
| 2026-12-20 12:00 | "okay, let's put skills on the project level", to the plan at gate A | Gate A approved with the decision: skills stay in each project, `skillsScope: project`, and `crew check` warns without it. The plan, the roadmap and the brief say so; Build 1 starts |
| 2026-12-20 15:12 | "yes" to gate B | Push the branch, fast-forward `main`, push; close commit for task 4.1 |
| 2026-12-20 15:15 | "archive it" | `openspec archive openspec-2 --yes`; archive commit pushed |

## Runs

Specialists are general-purpose agents of the client that follow the role files in `plugin/agents/`, because this session did not load the plugin.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code / sonnet | none | group 1, tasks 1.1-1.2 | `4f71ccc` | 2026-12-20 12:03 | partial: 1.1 and 1.2 done; one check of 1.1 failed on a wrong plan fact | `reports/handoff-build-1.md` | none |
| Build 2 | developer | Claude Code / sonnet | none | group 2, tasks 2.1-2.3 | `4f71ccc` | 2026-12-20 12:14 | done | `reports/handoff-build-2.md` | none |
| QA 1 | qa | Claude Code / sonnet | none | Milestone: tasks 1.1-2.3 | `4f71ccc` + `files=63 diff=ef49260155e2 untracked=8/777b6db352a9` | 2026-12-20 12:15 | 2026-12-20 12:20 | handed off: no findings | [`qa-001.md`](qa-001.md) | QA-001-020 (none used) |
| Analysis 1 | code-analyzer | Claude Code / opus, effort high | none | Milestone: tasks 1.1-2.3 | same as QA 1 | 2026-12-20 12:15 | 2026-12-20 12:27 | handed off: 5 findings | [`analysis-001.md`](analysis-001.md) | ANALYSIS-001-020 (used 001-005) |
| Build 3 | developer | Claude Code / sonnet | none | Fix round 1: ANALYSIS-001 to ANALYSIS-004 | `4f71ccc` + `files=63 diff=ef49260155e2 untracked=8/777b6db352a9` | 2026-12-20 12:27 | 2026-12-20 12:43 | handed off: 4 fixed | `reports/handoff-build-3.md` | none |
| Analysis 2 | code-analyzer | Claude Code / opus, effort high | none | Recheck: ANALYSIS-001 to ANALYSIS-004 | `4f71ccc` + `files=63 diff=e1aca13c8532 untracked=8/777b6db352a9` | 2026-12-20 12:43 | 2026-12-20 13:08 | handed off: 4 verified | [`analysis-002.md`](analysis-002.md) | ANALYSIS-021-040 (021 added by the PM) |
| Build 4 | developer | Claude Code / sonnet | none | Group 3, tasks 3.1-3.2, and ANALYSIS-021 | `4f71ccc` + `files=63 diff=e1aca13c8532 untracked=8/777b6db352a9` | 2026-12-20 13:08 | 2026-12-20 13:17 | handed off: done | `reports/handoff-build-4.md` | none |
| QA 2 | qa | Claude Code / sonnet | none | Final: whole change | `4f71ccc` + `files=80 diff=3b56ae9b08fd untracked=21/3f411a7b7134` (paths of the brief plus `opsx`) | 2026-12-20 13:17 | 2026-12-20 13:23 | handed off: no findings | [`qa-002.md`](qa-002.md) | QA-021-040 (none used) |
| Analysis 3 | code-analyzer | Claude Code / opus, effort high | none | Final: whole change | same as QA 2 | 2026-12-20 13:17 | 2026-12-20 13:27 | handed off: 4 findings | [`analysis-003.md`](analysis-003.md) | ANALYSIS-041-060 (used 041-044) |
| Build 5 | developer | Claude Code / sonnet | none | Fix round 2: ANALYSIS-041 (document), ANALYSIS-042, ANALYSIS-044 | `4f71ccc` + `files=80 diff=3b56ae9b08fd untracked=21/3f411a7b7134` (paths of the brief plus `opsx`) | 2026-12-20 13:27 | 2026-12-20 13:31 | handed off: 3 fixed | [`handoff-build-5.md`](handoff-build-5.md), written by the PM | none |
| Analysis 4 | code-analyzer | Claude Code / opus, effort high | none | Recheck: ANALYSIS-041, ANALYSIS-042, ANALYSIS-044 | `4f71ccc` + `files=80 diff=5f4fcbb20796 untracked=21/9b2c42d4bde8` (paths of the brief plus `opsx`) | 2026-12-20 13:31 | 2026-12-20 13:48 | handed off: 3 verified, 1 new | [`analysis-004.md`](analysis-004.md) | ANALYSIS-061-080 (used 061) |
| Build 6 | developer | Claude Code / sonnet | none | Fix round 1: ANALYSIS-061 | `4f71ccc` + `files=80 diff=5f4fcbb20796 untracked=21/9b2c42d4bde8` (paths of the brief plus `opsx`) | 2026-12-20 13:49 | 2026-12-20 13:51 | handed off: fixed | [`handoff-build-6.md`](handoff-build-6.md) | none |
| Analysis 5 | code-analyzer | Claude Code / opus, effort high | none | Recheck: ANALYSIS-061 | `4f71ccc` + `files=80 diff=5cb9247ef3e4 untracked=21/9b2c42d4bde8` (paths of the brief plus `opsx`) | 2026-12-20 13:51 | 2026-12-20 15:11 | handed off: verified | [`analysis-005.md`](analysis-005.md) | ANALYSIS-081-100 (none used) |

## Findings

Open 0 · deferred 1 · verified 9 · dismissed 1 · duplicate 0

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| ANALYSIS-001 | Analysis 1 | 2.2 / Version comparison | warning | yes | verified | developer | Analysis 2 |
| ANALYSIS-002 | Analysis 1 | 2.3 | warning | yes | verified | developer | Analysis 2 |
| ANALYSIS-003 | Analysis 1 | 2.2 | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-004 | Analysis 1 | 2.2 / Version comparison | suggestion | no | verified | developer | Analysis 2 |
| ANALYSIS-021 | Analysis 2 (note), PM | 2.2 / Version comparison | warning | yes | verified | developer | QA 2, Analysis 3 |
| ANALYSIS-041 | Analysis 3 | 2.2, 2.3 / Version comparison | warning | yes | verified | PM (specs, design), developer (document) | Analysis 4 |
| ANALYSIS-042 | Analysis 3 | 3.1 / The opsx plugin | suggestion | no | verified | developer | Analysis 4 |
| ANALYSIS-043 | Analysis 3 | ANALYSIS-021 | suggestion | no | dismissed | PM | |
| ANALYSIS-044 | Analysis 3 | 3.1 | suggestion | no | verified | developer | Analysis 4 |
| ANALYSIS-061 | Analysis 4 | 2.2 / Version comparison | warning | yes | verified | developer | Analysis 5 |
| ANALYSIS-005 | Analysis 1 | Version comparison | suggestion | no | deferred: F-1 | PM | |

## History

### 2026-12-20 11:59 · Plan

- Release notes v1.13.2 to v2.4.1 read from GitHub. The changes that touch Crew are in the design's Context.
- The user approved the CLI upgrade. The PM ran `npm install -g @fission-ai/openspec@2.4.1`; `openspec --version` gives 2.4.1. Under 2.4.1, `openspec validate --all --strict` fails 6 of 9 main specs on 8 requirements over 500 characters; the change's spec deltas split them. `openspec validate openspec-2 --strict` passed.
- Bulk-archive still exists in 2.4.1; the core profile of a new install leaves it and verify out. This machine's profile is custom with all 12 workflows.

### 2026-12-20 12:01 · Gate A

- The user approved the plan and chose project-level skills. The plan, specs and roadmap were updated to say so, and committed as `4f71ccc`. Build 1 started.

### 2026-12-20 12:05 · Build 1 and a plan update

- `openspec update` ran in Crew with no question. `.claude/skills/` holds copies, not links. `.claude/commands/opsx/` is gone. `skillsScope: project` is in `openspec/config.yaml`. A second dry run reports no change.
- The plan said the 2.4.1 skills carry `generatedBy`. They do not: the package strips the line (`stripVolatileFrontmatter`). The PM checked the package and tried `openspec update --dry-run --json` on Crew (`"changes": []`) and on a temporary copy at `4f71ccc` with 1.13.1 skills (45 changes; nothing written). Plan update: the version comparison reads the dry run for skills without `generatedBy` (design decision 3, `openspec-versions` "Version comparison", task 2.2).
- Skill comparison (handoff): two Crew rules change in task 2.3: the PM's archive step names `retire_capabilities: true`, and QA says "not verified" for a skipped verify check. The apply skill now ticks boxes at a line; Crew's PM still ticks them, so no change.

### 2026-12-20 12:15 · Build 2

- Pin 2.4.1; `crew check` has the workflow-skill table, the scope warning and the dry run (test parameter `-OpenSpecDryRun`, one CLI call). `roles/pm.md` names `retire_capabilities: true`; `roles/qa.md` names "not verified". Pester 102/102, build 42 files, `-Verify` up to date. `crew check .` on Crew prints only the missing-profile error, which is expected for Crew. Milestone review started.

### 2026-12-20 12:27 · Milestone review and triage

- QA 1: no findings. All scenarios passed on fixtures and real copies; 1.13.1 skills work under the 2.4.1 CLI (decision 6); Pester 102/102.
- Analysis 1: 5 findings. PM triage:
  - ANALYSIS-001 accepted: the tests do not catch a missing `--dry-run`, a missing path or a missing exit-code check. A missing `--dry-run` would make `crew check` write files.
  - ANALYSIS-002 accepted: keep Crew's term "not performed"; `roles/qa.md` drops "not verified".
  - ANALYSIS-003 accepted: set `OPENSPEC_TELEMETRY=0` for the dry-run call only (the package honors it).
  - ANALYSIS-004 accepted, widened by the PM with the analyzer's noted risk: a failed dry run reports the CLI's own message and `failures`; when the dry run would delete one of the six workflow skills, the warning says the OpenSpec profile lacks it and to fix the profile before `openspec update`.
  - ANALYSIS-005 deferred as F-1.

### 2026-12-20 13:08 · Recheck and Build 4

- Analysis 2: ANALYSIS-001 to ANALYSIS-004 verified; 7 mutations now fail a test; the real CLI confirmed the profile warning with a core profile. No new findings.
- The PM promoted one of its notes to ANALYSIS-021: on a machine with no global OpenSpec config, the dry run plans an `add` of that config file in the home folder, and `crew check` then says the repository is behind. The check must count only changes inside the repository. Fixed in Build 4 together with group 3; the brief's permitted paths for Build 4 add `scripts/crew.ps1` and `tests/Check.Tests.ps1`.
- The two untested trial results (telemetry restore, single "not installed" warning) get tests in the same build.

### 2026-12-20 13:17 · Build 4 and final review

- Build 4: the `opsx` plugin (12 generated commands from `$OpsxTable` in `build.ps1`, `opsx/.claude-plugin/plugin.json`, a second marketplace entry), the how-to and README text, and ANALYSIS-021 (`Test-InsideRepository`). Check tests 63/63 after a fix of two new tests; Build, Install and Migrate passed in the first full run and did not change after; build 54 files, `-Verify` up to date. The plugin was not installed or tried in Claude Code.
- Final review started on the whole change.

### 2026-12-20 13:27 · Final review and triage

- QA 2: no findings. Pester 113/113 in one run, `-Verify` 54 files, strict validation passed, `claude plugin validate` passed with warnings for optional fields only. ANALYSIS-021 proved on fixtures. Live `/opsx:` trial not performed by assignment.
- Analysis 3: ANALYSIS-021 verified; 4 new findings. PM triage:
  - ANALYSIS-041 accepted. The PM changed the `openspec-versions` delta ("Version comparison": only changes in the repository count; a failed dry run gives the CLI's message; new scenarios for a home-folder change, a failed dry run and an update that would remove a workflow skill) and design decision 3. The developer fixes `docs/openspec-upgrade.md`.
  - ANALYSIS-042 accepted: the `opsx` commands get `disable-model-invocation: true`, so only the user starts them; the session already picks the `openspec-*` skills. The PM added the rule and a scenario to "The opsx plugin" and to design decision 4.
  - ANALYSIS-043 dismissed: the check of absolute paths costs little and keeps the check right if a later CLI prints absolute paths.
  - ANALYSIS-044 accepted: the Build mark test reads `opsx/`.
- `openspec validate openspec-2 --strict` passed after the edits.

### 2026-12-20 13:49 · Recheck and fix round for ANALYSIS-061

- Analysis 4: ANALYSIS-041, ANALYSIS-042 and ANALYSIS-044 verified; 7 mutations fail a test; Pester 113/113 in a scratch copy; the Claude Code docs confirm `disable-model-invocation` for plugin commands. New: ANALYSIS-061, the help text of `crew.ps1` still says "warns when the result lists a change". Accepted.
- The Build 5 developer did not write `handoff-build-5.md`. The PM wrote it from the hand-back, as the fallback rule says.
- The analyzer reports that it called the artifact publishing tool once by mistake, with an invalid slug; the call was rejected and published nothing.

### 2026-12-20 15:11 · Recheck and build commit

- Analysis 5: ANALYSIS-061 verified; `-Verify` up to date. It noted an older problem: `Get-Help` does not read the help block of `crew.ps1`, because `#Requires` comes first. Recorded as F-2.
- All findings closed: 9 verified, 1 dismissed (ANALYSIS-043), 1 deferred (ANALYSIS-005 as F-1). Last full Pester run: 113/113 (Build 5); Build 6 changed only help text and ran Check and Build tests, 82/82.
- Build commit made on `change/openspec-2`. No CI workflow exists in the repository.

### 2026-12-20 15:13 · Gate B and close

- The user approved gate B ("yes", 15:12). The PM pushed `change/openspec-2`, fast-forwarded `main` to `0badddc` and pushed it.
- Task 4.1: the roadmap marks step 4a done and lists F-1 and F-2 as small changes. Close commit on the branch, fast-forwarded to `main`.

### 2026-12-20 15:15 · Archive

- The user approved the archive. `openspec archive openspec-2 --yes` applied 14 added and 11 modified requirements to 6 main specs and moved the change to `archive/2026-12-20-openspec-2/`. No new main spec, so no Purpose to fill. `openspec validate --all --strict`: 9 passed, 0 failed, under 2.4.1.

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| F-1 | ANALYSIS-005: drop the `generatedBy` comparison in `crew check` once no repository has 1.x skills; the dry run already finds them. Needs a spec change | Roadmap, small changes |
| F-2 | `Get-Help` does not show the help of `scripts/crew.ps1`: `#Requires -Version 7.0` comes before the `<#` block (Analysis 5; older than this change, also at `4f71ccc`) | Roadmap, small changes |

## Completion

- Current reports: `qa-002.md`, `analysis-003.md`, `analysis-004.md`, `analysis-005.md`
- Acceptance: QA 2 and Analysis 3 to 5 on the final target; all scenarios passed
- Findings: 9 verified, 1 dismissed, 1 deferred (F-1); none open
- Gaps not verified: a live Claude Code session with the `opsx` plugin; macOS; the Codex client; the other repositories (they keep 1.13.1 skills until each is updated)
- Commit: `0badddc` (build), merged to `main` on 2026-12-20, then the close commit, and its CI run: none, the repository has no CI workflow
- OpenSpec tasks: all done
