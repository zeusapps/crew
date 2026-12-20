# Analysis report: openspec-2 / 001

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / auto mode / `claude-opus-5-5`
- Date: 2026-12-20 12:25 UTC
- Change root / assignment: `openspec/changes/openspec-2` / analysis 001, milestone of tasks 1.1-2.3
- Task and requirement references: tasks 1.1, 1.2, 2.1, 2.2, 2.3; [specs/openspec-versions/spec.md](../specs/openspec-versions/spec.md) ("Crew's workflow skills are present", "OpenSpec skills stay in the project", "Version comparison", "Upgrade procedure"); [specs/crew-check/spec.md](../specs/crew-check/spec.md) ("Kinds of problems")
- Scope and relevant neighboring paths: `scripts/crew.ps1` (focus), `tests/Check.Tests.ps1`, `docs/openspec-upgrade.md`, `docs/how-to.md`, `roles/pm.md`, `roles/qa.md`, generated copies in `plugin/` and `codex/`; neighbors `templates/qa-report.md`, `roles/workflow.md`; the installed OpenSpec 2.4.1 package (read only)
- Baseline commit: `4f71ccc`
- Implementation identity: `Summary: head=4f71ccc baseline=4f71ccc files=63 diff=ef49260155e2 untracked=8/777b6db352a9` (the brief's command; matches the assignment)
- Before/after identity: after the analysis the same command gives the same summary line. No unexpected change.
- Prior reports / rechecked findings: none ([handoff-build-1.md](handoff-build-1.md), [handoff-build-2.md](handoff-build-2.md) read)

## Analysis performed

All trials ran in disposable folders outside the repository, with `OPENSPEC_TELEMETRY=0` set in the trial shell so that the CLI writes nothing to the home folder and sends nothing.

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| architecture | `crew check` on a 2.x copy (the working tree's `.agents/skills`, `.claude/skills`, `openspec/config.yaml`) in a folder whose path has spaces | Only the expected `error: .agents/profile.md: There is no profile...`. No OpenSpec line, so the dry run ran and parsed. | passed |
| architecture | `crew check` on a 1.x copy made with `git archive 4f71ccc .claude/skills .claude/commands .agents/skills openspec/config.yaml` | Warnings: `openspec/config.yaml ... skillsScope: project`, and `OpenSpec versions differ. CLI: 2.4.1; Crew pin: 2.4.1; claude skills: 1.13.1; codex skills: 1.13.1. Update the repository's skills after Crew is on 2.4.1.` No dry run (skills have `generatedBy`). | passed |
| architecture | Stale 2.x copy: one skill folder removed, one skill edited | `warning: .claude/skills/openspec/SKILL.md: ... openspec update would change 2 file(s), for example .agents/skills/openspec-onboard/SKILL.md, .claude/skills/openspec-explore/SKILL.md. Run openspec update in the repository.` | passed |
| architecture | Dry-run failure: copy without `openspec/` | CLI exit 1, stdout `{"changes":[],...,"status":[{"code":"update_error","message":"No OpenSpec directory found. Run 'openspec init' first."}]}`. `crew check` gives "version is unknown ... Install OpenSpec". The exit-code check in `Get-DryRun` is what makes this a warning; without it the `changes: []` reads as "up to date". | passed; message wording, see ANALYSIS-004 |
| architecture | Unparseable `openspec/config.yaml` that still has the line `skillsScope: project` | CLI: stderr "could not parse ... ignoring it", exit 0, `changes: []`, `asks: true`. `crew check`: no OpenSpec warning. | see ANALYSIS-004 |
| architecture | `asks` field | Copy with `skillsScope: project`: `asks: false`. Copy without it: `asks: true`. The CLI confirms that a missing scope line makes an interactive update ask. | the scope check matches the CLI |
| architecture | Writes | File list with size and write time of each trial copy, before and after `crew check` | 0 changed files (2.x and 1.x copies) |
| architecture | Hang | Source of `dist/cli/index.js` (update action, dry-run branch): "no network check, no upgrade prompt"; the plan is printed and the action returns. Telemetry requests have a 1 s timeout (`dist/telemetry/index.js`). The command does not read stdin. | no hang path found (source observation) |
| architecture | Telemetry and home folder | `preAction` hook calls `trackCommand` for every command, `--json` runs included, once the notice was seen. On this machine the telemetry state has `noticeSeen` and an id (keys read, values not printed). | see ANALYSIS-003 (source observation; not run with telemetry on) |
| architecture | Profile dependence of the dry run | `dist/core/update.js` lines 224-226 and 467-551: the plan follows the machine's global profile and removes skills of deselected workflows. | assessment note |
| architecture | Name-check skip for `openspec` and `openspec-*` (`scripts/crew.ps1` lines 334-336, 762-765) | The only name check on skill folders is `Test-Shadow`: it reports only Crew names and names that start with `crew`. `openspec` is neither. | The skip has no visible effect for the router. It agrees with the spec. No finding. |
| architecture | Workflow-skill table (`scripts/crew.ps1` line 57) | One table, used once (lines 401-407); the six names match the spec and the design. | passed |
| architecture | Scope check regex (`scripts/crew.ps1` line 410) | Works with CRLF and a trailing comment (reading). Accepts only column 0 and plain or double-quoted `project`. | passed; single-quoted form not accepted, not a defect for OpenSpec's own output |
| architecture | JSON parsing (`scripts/crew.ps1` lines 348-352, 393-396) | Matches the `UpdatePlan` type in `dist/core/update-plan.d.ts` (`changes[].path`, `action`, `tool`). `failures`, `notes`, `asks` are ignored. | passed; see ANALYSIS-004 |
| architecture | Docs and role text against the specs | `docs/openspec-upgrade.md`, `docs/how-to.md`, `roles/pm.md` agree with the specs. `retire_capabilities` is a known key of `.openspec.yaml` in 2.4.1 (`dist/core/change-metadata/schema.js`). `roles/qa.md` conflicts with the QA template. Grep for `/opsx`, `generatedBy`, `claude/commands` in `roles/`, `skills/`, `templates/`, `docs/`, `addons/`: only `docs/roadmap.md`. | see ANALYSIS-002 |
| duplication | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 42 generated files.` | passed |
| complexity | Check tests on a copy of the kit (`scripts`, `templates`, `addons`, `roles`, `tests/Check.Tests.ps1`, pin) in the scratch folder | 53 passed, 1 failed: the profile-example test, because the copy has no `docs/profile-example.md` (copy setup, not the target) | passed for the OpenSpec tests |
| complexity | Mutation trials on that copy, 18 OpenSpec and version tests each | M1 `update --dry-run --json` -> `update --json`: 18 passed. M2 exit-code check removed: 18 passed. M3 router skip reverted to `-like 'openspec-*'`: 18 passed. M4 repository argument removed: 18 passed. | see ANALYSIS-001; M3 is behavior-neutral |
| performance | `Measure-Command`, telemetry off, 2.x copy | `openspec update --dry-run --json`: 2.1 s. `openspec --version`: 0.4 s. `crew check` with `-OpenSpecDryRun`: 1.8 s. `crew check` with the real CLI: 5.7 s. | measured, one run each |
| simplification | Two version mechanisms | The dry run on the 1.x copy lists 45 changes (`.agents/skills/openspec-apply-change/SKILL.md` and others), so it also detects 1.x skills. | see ANALYSIS-005 |
| platform | macOS / Linux | not available on this machine | not performed |

## Findings

### ANALYSIS-001: The tests do not catch a dry run that writes, uses the wrong folder, or fails

- Severity: warning
- Related task / requirement: 2.2; "Version comparison" (scenarios "Current skills without a version line", "Skills behind the CLI")
- Locations: `tests/Check.Tests.ps1` lines 361-379 (fake CLI), 341-348 (unknown result); `scripts/crew.ps1` lines 344-345
- Observation: Every OpenSpec test except one gives the result through `-OpenSpecDryRun`, so the real call is not exercised. The one test with a fake `openspec` on PATH counts calls but ignores the arguments and always exits 0. Three mutations of the call pass all 18 OpenSpec and version tests: without `--dry-run` (`crew check` would then run a real `openspec update` in every repository it checks: it writes files and removes skills of deselected workflows); without the repository argument (the CLI would read the current folder, not the checked repository); without the `$LASTEXITCODE` check (a CLI failure prints `{"changes":[],...}` with exit 1, observed, and would read as "up to date").
- Proposed improvement and benefit: In the fake CLI, write `%*` (or `"$@"`) to the counter file, and assert that the one call is `update --dry-run --json` followed by the fixture path. Put a space in that fixture path. Add one case where the fake prints the CLI's failure document and exits 1, and assert "version is unknown". About 10 test lines. The most harmful regression, a check that writes, then fails a test.
- Behavior-preservation risks: none for the script. Quoting of `%*` in a `.cmd` file keeps the quotes around a path with spaces; assert with a pattern, not exact text.
- Evidence type: measured result (mutation trials)
- Verification / measurement plan: Apply M1, M2 and M4 again to a scratch copy; each must fail at least one test.
- Relationship: none

### ANALYSIS-002: QA's "not verified" conflicts with the status words of the QA template and the workflow

- Severity: warning
- Related task / requirement: 2.3
- Locations: `roles/qa.md` line 22 (and its generated copies `plugin/agents/qa.md`, `codex/agents/crew-qa.toml`); `templates/qa-report.md` lines 22, 28; `roles/workflow.md` line 88; `roles/qa.md` lines 32, 43
- Observation: The same bullet says "Distinguish passed, failed, not performed, and not applicable" and then "For a check you could not run, write "not verified" and the reason." The QA template allows only `passed / failed / not performed / not applicable`, and the PM's acceptance check in `roles/workflow.md` line 88 looks for those four. A check that QA could not run now has two names. Build 1 asked for "not verified" only for the verify skill's checks (`reports/handoff-build-1.md`, verify-change); the new sentence covers every check.
- Proposed improvement and benefit: One word for one state. Either replace the sentence with "Mark a check you could not run not performed, with the reason; never score it as passed", or add "not verified" to the template and to `roles/workflow.md` line 88 and drop "not performed". The first is a one-line change. Task 2.3 names "not verified", so the choice is the orchestrator's.
- Behavior-preservation risks: none in code; the build regenerates the QA agent files.
- Evidence type: source observation
- Verification / measurement plan: grep `roles/`, `templates/` for "not verified" and "not performed" after the change; `build.ps1 -Verify`.
- Relationship: none

### ANALYSIS-003: `crew check` makes the OpenSpec CLI send telemetry on each run

- Severity: suggestion
- Related task / requirement: 2.2; the script help "It reads and never writes" (`scripts/crew.ps1` lines 13-16)
- Locations: `scripts/crew.ps1` line 344
- Observation: The CLI's `preAction` hook calls `trackCommand` for every command, `update --dry-run --json` included, once the telemetry notice was seen (`dist/cli/index.js` lines 164-182, `dist/telemetry/index.js` `trackCommand`). On this machine the notice was seen and the id exists, so each `crew check` of a 2.x repository sends one event (1 s timeout). On a machine where the notice was seen but no id exists, the CLI writes the id to the home folder's OpenSpec config once. Before this change `crew check` ran only `openspec --version`, which the hook does not reach.
- Proposed improvement and benefit: Set `$env:OPENSPEC_TELEMETRY = '0'` for the call in `Get-DryRun` and restore the old value after it (3 lines). The check then has no network or home-folder side effect, and does not wait for the request.
- Behavior-preservation risks: none for the result; the user's own OpenSpec runs keep telemetry.
- Evidence type: source observation; not run with telemetry on, to keep the home folder untouched
- Verification / measurement plan: with ANALYSIS-001's fake CLI, have the fake write `%OPENSPEC_TELEMETRY%` and assert `0`.
- Relationship: none

### ANALYSIS-004: The dry-run failure message is wrong when the CLI is installed, and `failures` is ignored

- Severity: suggestion
- Related task / requirement: 2.2; "Version comparison" ("Each warning SHALL say what to update")
- Locations: `scripts/crew.ps1` lines 345, 351, 389-398
- Observation: (a) When the CLI is installed but the dry run fails, `crew check` says "Install OpenSpec, then run openspec update". Observed: for a repository without `openspec/`, the CLI's JSON has `status[0].message` "No OpenSpec directory found. Run 'openspec init' first.", which the script drops. Also, when the CLI is missing, the user gets two warnings for one cause (line 362 and line 391). (b) The plan's `failures` lists tools that the real update would fail on (`dist/core/update-plan.d.ts`); the script reads only `changes`, so a plan with failures and no changes gives no warning.
- Proposed improvement and benefit: Keep the parsed document on exit 1, and put `status[0].message` in the "unknown" warning when present; skip that warning when line 362 already said the CLI is missing. Count `failures` with `changes` in the "behind the CLI" warning. About 6 lines. The user then gets the CLI's own fix. Not needed: a warning for `asks`; the scope check already covers the normal case.
- Behavior-preservation risks: the tests that match "version is unknown" stay valid if the text keeps those words.
- Evidence type: measured result (a); source observation (b)
- Verification / measurement plan: the failure case of ANALYSIS-001 asserts the CLI's message; one `-OpenSpecDryRun` case with a `failures` entry.
- Relationship: none

### ANALYSIS-005: Two mechanisms detect old skills; the `generatedBy` branch can go after the last 1.x repository moves

- Severity: suggestion
- Related task / requirement: "Version comparison"; roadmap step 5 and the updates of WorkLog and Bell Tower
- Locations: `scripts/crew.ps1` lines 365-381 (the `$skills` list), 414-432 (the skill part of the advice); `tests/Check.Tests.ps1` the version tests near lines 290-310 and 'treats a generatedBy value that is not a version like a missing line', 'runs no dry run for skills that have generatedBy'
- Observation: The dry run also detects 1.x skills: on the 1.x copy it lists 45 changes. The `generatedBy` comparison is needed today only for Switchyard, WorkLog and Bell Tower, which keep 1.13.1 skills until each is updated. After that it is a branch for a version older than the installed one: about 20 script lines and 3-4 tests.
- Proposed improvement and benefit: Not now. When the last repository is on 2.x, drop the `generatedBy` branch, run the dry run whenever OpenSpec skills exist, and keep the CLI-against-pin comparison. One mechanism, fewer tests.
- Behavior-preservation risks: loses the message that names the skill versions and the "repository is newer than Crew's pin" case for skills. The spec "Version comparison" requires the `generatedBy` comparison, so the removal needs a spec change.
- Evidence type: measured result (45 changes on the 1.x copy); source observation
- Verification / measurement plan: after the removal, `crew check` on a 1.x copy still warns (through the dry run).
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| none | - | - | - |

## Assessment and limitations

- Result: the script works for a 1.x and a 2.x repository, for a path with spaces, and on the failure path; it wrote nothing in the trials and has no prompt or unbounded network wait on the dry-run path. The weak point is the tests: they would pass a `crew check` that runs a real `openspec update` (ANALYSIS-001). The QA role text has two words for one state (ANALYSIS-002).
- Risk to note, no finding: the dry-run plan follows the machine's OpenSpec profile, not the repository. On a machine with the core profile, the dry run lists the deletion of `openspec-verify-change`, and the advice "Run openspec update" removes it; the next check then warns that it is missing. This machine uses the custom profile with all 12 workflows, so it is not hit today. A second machine (for example macOS later) starts on core.
- The `openspec` name-check skip agrees with the spec but changes no output, because `openspec` is not a Crew name (mutation M3). The router test's `Should -Not -Match 'name of a Crew'` cannot fail. No change needed.
- Not performed: macOS and Linux (not available); `crew check` with telemetry on (to keep the home folder untouched); a full Pester run (the Check tests ran on a scratch copy; the handoff reports 102 passed).
- Unexpected writes: none. The identity before and after is the same.
- Decisions needed: ANALYSIS-002, which word to keep. ANALYSIS-005, whether to record the later removal in the roadmap.
