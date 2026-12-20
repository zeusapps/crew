# Analysis report: openspec-2 / 002

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / auto mode / `claude-opus-5-5`
- Date: 2026-12-20 UTC
- Change root / assignment: `openspec/changes/openspec-2` / analysis 002, recheck of ANALYSIS-001 to ANALYSIS-004 after fix round 1
- Task and requirement references: tasks 2.2, 2.3; [specs/openspec-versions/spec.md](../specs/openspec-versions/spec.md) ("Version comparison"); ledger History "Milestone review and triage" (ANALYSIS-004 widened by the PM)
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `roles/qa.md` and its generated copies `plugin/agents/qa.md`, `codex/agents/crew-qa.toml`; the installed OpenSpec 2.4.1 package (read only)
- Baseline commit: `4f71ccc`
- Implementation identity: `Summary: head=4f71ccc baseline=4f71ccc files=63 diff=e1aca13c8532 untracked=8/777b6db352a9` (the brief's command without `opsx`, which does not exist yet; matches the assignment)
- Before/after identity: after the analysis the same command gives the same summary line. No unexpected change. No `testResults.xml` at the repository root.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md) (ANALYSIS-001 to ANALYSIS-004); [handoff-build-3.md](handoff-build-3.md)

## Analysis performed

All trials ran in disposable folders outside the repository. Every real CLI run had `OPENSPEC_TELEMETRY=0`, either from the trial shell or from `crew check` itself. The profile trials set `XDG_CONFIG_HOME` and `XDG_DATA_HOME` to a temporary folder, so the CLI read no home-folder config.

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| complexity | `Invoke-Pester` on `tests/Check.Tests.ps1` in a scratch copy of the kit (`scripts`, `templates`, `addons`, `roles`, `docs/profile-example.md`, pin) | 58 passed, 0 failed | passed |
| complexity | Mutation trials on that copy, whole Check test file for each, `scripts/crew.ps1` restored after (hash equal to the working tree) | M1 no `--dry-run`: 1 failed ('runs the CLI as update --dry-run --json ...'). M2 no exit-code check: 1 failed ('reports the version as unknown, with the CLI message ...'). M4 no repository argument: 1 failed ('runs the CLI as update ...'). M5 no `OPENSPEC_TELEMETRY = '0'`: 1 failed ('runs the CLI as update ...'). M7 CLI message dropped: 1 failed ('reports the version as unknown, with the CLI message ...'). M9 `failures` ignored: 1 failed ('gives the failures of a dry run ...'). M10 no delete match: 1 failed ('says the OpenSpec profile lacks the workflow ...'). M6 no restore of `OPENSPEC_TELEMETRY`: 0 failed. M8 second "not installed" warning back: 0 failed. | the assigned mutations now fail a test; M6 and M8 are covered only by trials below |
| architecture | Telemetry restore: `& scripts/crew.ps1 check <copy>` in the same `pwsh` process (not `-File`), real CLI | `OPENSPEC_TELEMETRY` unset before: unset after. Set to `1` before: `1` after. | passed (measured) |
| architecture | Profile warning with the real CLI: copy of the working tree's skills and `openspec/config.yaml`; temporary config `{"profile":"core","delivery":"skills"}` | Dry run exit 0, 12 `delete` changes (5 skills x 2 folders that are not Crew's, plus `openspec-verify-change` x 2). `crew check`: `warning: .claude/skills/openspec/SKILL.md: This machine's OpenSpec profile lacks the workflow for 'openspec-verify-change', so openspec update would delete it, and Crew's workflow uses it. Fix the profile with 'openspec config profile' before you run openspec update.` The temporary config was not changed. | passed; `openspec config --help` lists `profile [name]` |
| architecture | Delete match against the plan type | `dist/core/update-plan.d.ts`: `UpdatePlanAction = 'add' \| 'update' \| 'delete'`; `path` is project-relative POSIX. The script matches `action -eq 'delete'` and the folder name between separators (`scripts/crew.ps1` line 432). | passed |
| architecture | Failed dry run with the real CLI: copy without `openspec/` | `warning: .claude/skills/openspec/SKILL.md: The skill's OpenSpec version is unknown: it has no 'generatedBy' value, and 'openspec update --dry-run --json' did not give a result. The CLI said: No OpenSpec directory found. Run 'openspec init' first.` No "Install OpenSpec". | passed |
| architecture | CLI not on PATH (folder of `openspec.ps1` removed from PATH for the child) | One OpenSpec line only: `warning: openspec: The openspec command is not installed, so its version is unknown. Install OpenSpec.` | passed |
| architecture | Writes | Hash of every file in the repository copy before and after the trials above | 0 changed files |
| architecture | ANALYSIS-002: grep "not verified" in `roles/`, `templates/`, `skills/`, `plugin/`, `codex/` | No hit in QA files. Hits remain in `roles/pm.md` line 58 and `templates/ledger.md` line 61 (and their copies): gaps the PM reports at a gate, not a QA check state. `roles/qa.md` line 22, `plugin/agents/qa.md` line 22, `codex/agents/crew-qa.toml` line 19 say "mark it not performed, with the reason". | passed |
| duplication | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 42 generated files.` | passed |
| platform | macOS / Linux | not available on this machine | not performed |

## Findings

No findings.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `files=63 diff=e1aca13c8532 untracked=8/777b6db352a9` | M1, M2 and M4 each fail one test in a scratch copy. The fake CLI records its arguments; the fixture path has a space; a case exits 1 with the CLI's failure document (`tests/Check.Tests.ps1` lines 412-430). | verified |
| ANALYSIS-002 | same | `roles/qa.md` line 22 uses "not performed" for a check that could not run; generated copies match; `build.ps1 -Verify` passes. | verified |
| ANALYSIS-003 | same | M5 fails the test that asserts `TELEMETRY=0` (line 412). In-process trial: the old value comes back, unset or `1` (`scripts/crew.ps1` lines 345-352). | verified |
| ANALYSIS-004 | same | (a) Real CLI: the warning gives "The CLI said: No OpenSpec directory found. ..."; with no CLI, one warning only. M7 fails a test. (b) M9 fails a test with a `failures` entry. Widened part: with a core profile, the real dry run plans the delete of `openspec-verify-change`, and `crew check` gives the profile warning with `openspec config profile`; M10 fails a test. | verified |

## Assessment and limitations

- Result: all four findings are verified. The fix added no new problem in the warning texts, the restore of `OPENSPEC_TELEMETRY`, or the profile warning. No new findings.
- Notes for the orchestrator. These are not findings, because this is a recheck:
  - Two fixed behaviors have no test. They are the restore of `OPENSPEC_TELEMETRY` (M6) and the single warning when the CLI is missing (M8). The trials above show that both work. The tests run `crew check` with `pwsh -File`, so a child process cannot show the restore.
  - When a delete hits a workflow skill, the profile warning replaces the "behind the CLI" warning (`elseif`, line 433). The other planned changes then show on the next check, after the profile is fixed. This is one step at a time, not a defect.
  - This was seen in the trial with an empty temporary config folder. It comes from build 2, not from this fix. With no global OpenSpec config, the dry run plans one `add` of the config file in the user's config folder (`~/<temp>/openspec/config.json` in the trial), and it plans no deletes. `crew check` then says "The repository's OpenSpec files are behind the CLI" and names that home-folder file. The repository is not behind. `openspec update` would write the global config. This can happen on a new machine. The risk in analysis 001 ("a second machine starts on core") applies only after a profile is saved. A machine with no config gets the add, not the deletes.
- Not performed: macOS and Linux (not available); a full Pester run of all test files (the Check tests ran in a scratch copy; the handoff reports 106 passed).
- Unexpected writes: none. The identity before and after is the same.
- Decisions needed: whether the home-folder `add` case above should get a follow-up.
