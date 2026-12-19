# Analysis report: lighter-context / 004

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, general-purpose subagent that follows `plugin/agents/code-analyzer.md`, auto mode / `claude-opus-5-5`
- Date: 2026-12-19T23:08:54Z
- Change root / assignment: `openspec/changes/lighter-context` / Analysis 4 (fix tier: recheck)
- Task and requirement references: tasks 1.3, 1.5, 2.1, 2.2, 3.1; [roles spec](../specs/roles/spec.md); [local-extras spec](../specs/local-extras/spec.md); [design](../design.md) decision 1
- Scope and relevant neighboring paths: ANALYSIS-031 to ANALYSIS-036 from [analysis-003.md](analysis-003.md), and regression in `docs/how-to.md`, `roles/pm.md`, `roles/workflow.md`, `scripts/build.ps1` and their generated copies under `plugin/` and `codex/`
- Baseline commit: `5d4ac1b`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 5d4ac1b -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md plugin codex` -> `head=5d4ac1b baseline=5d4ac1b files=36 diff=c01f73dd5787 untracked=3/e66d682f1fb2`
- Before/after identity: the same command after the analysis gave the same summary line. No unexpected mutation.
- Prior reports / rechecked findings: [analysis-003.md](analysis-003.md) (target `diff=35cd7df0c944`); ANALYSIS-031 to ANALYSIS-036

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Fix diff | `git diff 5d4ac1b -- docs/how-to.md roles/pm.md roles/workflow.md scripts/build.ps1` | Each fix is in the place that analysis 3 proposed | See Re-verification |
| Generated files | `pwsh -File scripts/build.ps1 -Verify` | `Up to date: 34 generated files.` | Passed |
| Tests | `Invoke-Pester -Path tests` (Pester 6.3.0, Windows) | 74 passed, 0 failed | Passed |
| Required key trial | Copy of the tracked and untracked files in a temporary folder outside the repository; `claude-max-turns` removed from `roles/qa.md`; `build.ps1 -Root <copy> -Verify` | `build: roles/qa.md front matter: required key 'claude-max-turns' is missing.`, exit 1 | Passed. The copy was deleted |
| Searches | `git grep -n -i "plain words"` in `roles`, `docs/how-to.md`, `templates` and the change's specs; `git grep -n -E "150\|five times\|docs/ledger.md"` in `docs/how-to.md`, `roles/pm.md` and their generated copies; `git grep -n maxTurns\|max-turns` | One list of records (`roles/workflow.md` line 10); no number, ratio or bare `docs/ledger.md`; `maxTurns` 150/100/100 in the three agent files, nothing in Codex files | Passed |
| Performance | Not applicable | Text and a build key only | Not performed |

## Findings

No new findings. No regression found.

## Re-verification

| Finding | Result | Evidence |
| --- | --- | --- |
| ANALYSIS-031 | Fixed as proposed | `docs/how-to.md` line 91 is now "Recheck these when a client is upgraded." with no count. Each item gives its own source: the first item "observed in another project", and the failure with no message "reported by the user; versions not recorded"; the Codex 0.179.0 item "documentation and source, checked on 2026-12-19, not at run time"; the Codex CLI 0.164.0 item "documentation and source". |
| ANALYSIS-032 | Fixed as proposed | `roles/pm.md` line 56 keeps finding IDs, hashes and report paths in the ledger and says "ask for approval in plain words". The voice rule is only in "Local extras" (lines 48-50). This matches the scenario "A voice at a gate". With no voice file, line 48 still says "use plain words everywhere", so that behavior is unchanged. |
| ANALYSIS-033 | Fixed as proposed | `roles/pm.md` line 51 says "as the ledger format describes". No bare `docs/` path is left in `roles/pm.md`, `plugin/output-styles/pm.md` or `codex/crew/roles/pm.md`. |
| ANALYSIS-034 | Fixed as proposed | The full list is in `roles/workflow.md` line 10 only: "the ledger, reports, OpenSpec artifacts, commit messages, pull request descriptions". It holds every record that the local-extras spec names (spec line 9). `roles/pm.md` line 50 points to the workflow ("as the workflow says") and adds approval questions. `docs/how-to.md` line 67 gives no list ("Its written records and its approval questions"). |
| ANALYSIS-035 | Fixed as proposed | `scripts/build.ps1` line 145 has `claude-max-turns` in the required keys, and line 153 sets `$front['maxTurns']` with no `if`. The trial above shows the clear error for a role with no key. The three roles still build with 150, 100 and 100. |
| ANALYSIS-036 | Fixed as proposed | `docs/how-to.md` line 58 names the `claude-max-turns` field and says it "stops only a run that does not end", with no values and no ratio. The values are in the role sources and the Build test only. |

Regression: the generated copies of the four files match their sources (`-Verify`). The new text in the four files does not contradict group 1 text (the contract's "Plain words", the workflow's brief and report fallback) or the two specs. `crew-extras` and screenshot rules are unchanged by this round.

## Assessment and limitations

All six findings are fixed as analysis 3 proposed, and I found no regression. `build.ps1 -Verify` passes and all 74 Pester tests pass on Windows. macOS was not run. The behavior of Claude Code at `maxTurns` was not tried at run time; that gap stays as analysis 3 recorded it.

No measurement was performed. Unexpected writes: none. The orchestrator owns triage and closes the findings.
