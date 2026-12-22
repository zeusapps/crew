# Analysis report: switchyard-fixes / 002

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code / 2.1.356 (from the ledger; not read from the client) / subagent, auto mode / claude-opus-5-6
- Date: 2026-12-22 20:29 UTC
- Change root / assignment: `openspec/changes/switchyard-fixes` / Analysis 2, recheck of fix round 1
- Task and requirement references: tasks 1.1, 1.2 and 3.1 of [tasks.md](../tasks.md); the updated [roles delta](../specs/roles/spec.md) and [design](../design.md)
- Scope and relevant neighboring paths: `roles/`, `templates/`, `docs/ledger.md`, `docs/profile-example.md`, `plugin/`, `codex/`
- Baseline commit: `6dc48c2`
- Implementation identity: HEAD `e229a34a8dfae5aa258d107f9e8e99b8e48a2d77`; 26 modified files, no untracked file; tracked diff SHA-256 `0dca2560aab8a90326d60101a9e7b1d3fce3fb56e3f7df1e392245650cbc7de5`. Summary: `head=e229a34 baseline=6dc48c2 files=26 diff=0dca2560aab8 untracked=0/e3b0c44298fc`
- Before/after identity: equal. The summary line and the diff hash are the same before and after. No unexpected edit.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md); ANALYSIS-001, ANALYSIS-002, ANALYSIS-003, ANALYSIS-004

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." | Passed |
| Template and example | The test "passes the headings and keys of the profile template and the example" of `tests/Check.Tests.ps1` | 1 passed, 0 failed | Passed. No `testResults.xml` was left |
| Change validation | `openspec validate switchyard-fixes --strict` | "Change 'switchyard-fixes' is valid" | Passed |
| Both clients | Search for four of the changed sentences in the generated PM and workflow files | Each sentence is in the Claude Code file and in the Codex file | Passed by inspection |
| Contradictions after the fix | Read `roles/pm.md`, `roles/workflow.md`, `roles/qa.md` and `templates/profile.md` in full, and the changed section of `roles/contract.md`; searched the docs, the templates and the main specs for the changed terms | See "Regression" below | Source inspection. No agent run was watched |
| Full Pester suite | none | QA runs it | Not performed, by assignment |

## Findings

**No findings.** The fix caused no new defect. No ID from ANALYSIS-021 to ANALYSIS-030 is used.

## Re-verification

All checks in this table are source inspection at `diff=0dca2560aab8`.

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `roles/pm.md:31` | Stage 5 now asks for "the running app where it runs with no window, QA's evidence where it does not". `roles/workflow.md:45` still forbids a window for the PM. For a desktop app with only a real window, the PM reads QA's evidence, so one path satisfies both rules. When the visible check did not run, `roles/workflow.md:49` makes the PM name it at gate B | verified |
| ANALYSIS-002 | `roles/workflow.md:46-48`, `roles/qa.md:24` | A visible check is now "one that must open a window", in any place of the profile. Trace of Switchyard's profile at `1e48e47`, which lists both checks under "Tests". Smoke test: its text names the window host, the startup and the packaging, so it applies to those changes. Window check: its text names no kinds, so it applies when the change can affect the window. In both cases the PM asks, QA runs the check after a yes, and the PM proposes to move the entry. `roles/contract.md:13` permits it, because the assignment gives the user's answer | verified |
| ANALYSIS-003 | `roles/workflow.md:160`, `roles/workflow.md:162` | The base branch now excludes only "an implementation file or an open change". The list of records names the roadmap and the main specs. Trace with `merge`: a roadmap note between changes, a closing record, and the archive with its main specs each go on the base branch. Trace with `pull-request`: the same records go on a new branch from the base branch, for a pull request that the user approves. Every case has a permitted commit | verified |
| ANALYSIS-004 | `templates/profile.md:91`, `templates/profile.md:84` | The example check is now "add a recipe through the web interface with no window, restart the app with no window, and find the recipe". It opens no window, and it agrees with lines 17, 24 and 84. The smoke test stays under "Visible checks" | verified |

### Regression

- **Visible checks.** `roles/pm.md:60`, `roles/workflow.md:46-50`, `roles/contract.md:13` and `roles/qa.md:24` agree on who runs them, when they apply, and who allows them. The unattended case in `roles/pm.md:60` agrees with `roles/workflow.md:48`.
- **Platform checks.** `roles/workflow.md:47` says that the kinds of change decide also when the platform checks name the check. `templates/profile.md:139` says "where they apply to the change". The two agree.
- **A waiting change.** `roles/pm.md:62` puts the next change in its own worktree. This agrees with `roles/workflow.md:91`, and with the rule not to commit while a run is active.
- **Records.** Stage 6 of the loop, the `pull-request` flow and the new record rule agree. Each push still needs the user's approval.
- **Plan and text.** The new scenarios of the roles delta and design decisions 3, 6 and 8 match the changed sentences.
- **Size.** Measured in words with `Measure-Object -Word`, against the counts in analysis-001: `roles/pm.md` 1562 to 1603, `roles/workflow.md` 4097 to 4180, `roles/qa.md` 1126 to 1134, `templates/profile.md` 1962 to 1975. `roles/contract.md` did not change (972).

## Assessment and limitations

- The four assigned findings are fixed at the target. The PM decides their status in the ledger.
- Not performed: a run of the rules in Claude Code or Codex, a visible check, and the full Pester suite. The outcomes for the four findings come from reading the text.
- ANALYSIS-005, ANALYSIS-006 and ANALYSIS-007 are deferred and were not rechecked.
- Crew has no `.agents/profile.md`. The brief, the design and the delta were used.
- Writes: only this report.
