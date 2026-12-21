# Analysis report: pilot-fixes / Analysis 2 (recheck after fix round 1)

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code (version not visible to the subagent) / auto mode / `claude-opus-5-5`
- Date: 2026-12-21 UTC
- Change root / assignment: `openspec/changes/pilot-fixes` / Analysis 2, recheck of ANALYSIS-002, ANALYSIS-003 and ANALYSIS-005
- Task and requirement references: task 3.1, `crew-check` "Stage line problems"; task 1.1, `roles` "A change starts from the base branch"; task 2.1, `profile` "The template guides product rules and rules for specialists"; design decisions 1, 7 and 8 in [design.md](../design.md)
- Scope and relevant neighboring paths: the Build 5 fix lines in `scripts/crew.ps1` (`Test-Ledgers`, lines 875-883), `tests/Check.Tests.ps1` (lines 765-770), `roles/workflow.md` ("Commits"), `templates/profile.md:51`, `docs/profile-example.md:37`; the change's [design.md](../design.md) decision 7 and [specs/profile/spec.md](../specs/profile/spec.md). Neighbor read: `Split-Sections` (`scripts/crew.ps1:593-607`).
- Baseline commit: `debd80b`
- Implementation identity (before): `head=de7131d baseline=debd80b files=28 diff=4de93d198a05 untracked=0/e3b0c44298fc`
- Before/after identity: after the analysis the same command gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md): ANALYSIS-002, ANALYSIS-003, ANALYSIS-005. ANALYSIS-001, 004 and 006 are deferred and not rechecked.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Stage check parser | Read `scripts/crew.ps1:875-883` against `Split-Sections` | `Test-Ledgers` takes the first section whose heading is `-ceq 'Now'` from `Split-Sections`, then the first `- Stage:` line in it. The own heading loop is gone. The case-sensitive match is kept. | One heading parser for the ledger format |
| New test | Read `tests/Check.Tests.ps1:765-770` | A good Now block (`3. Review`), then `## Before format 1` with a fenced `## Now` / `- Stage: Closed`; expects no "Stage line" output. This is the probe case of Analysis 1. | Covers the false warning |
| Targeted tests | `Invoke-Pester` on `tests/Check.Tests.ps1` with `Filter.FullName = '*Stage*'`, run from the session scratchpad, test results off | Passed: 4, Failed: 0, NotRun: 75 | The three earlier Stage tests and the new fenced test pass. No `testResults.xml` in the scratchpad or the repository. |
| Commits paragraph | `git diff debd80b -- roles/workflow.md` | The sentence "When the checkout is on the default branch ... create a change branch first." is replaced by "Never commit a change on the base branch; "Base branch and worktrees" says where the change branch is made." The merge sentence is kept. | One rule for where the change branch is made |
| Profile sentence | Read `templates/profile.md:51`, `docs/profile-example.md:37`, design decision 7, `specs/profile/spec.md:5` | All four now say that specialists do not read "Product rules" and name "Product", "Commands", "Layout", "Scope of robustness", "Tests", "Safety" and the sections of their add-ons. No "only". | Matches the roles |
| Build output | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." exit 0 | `plugin/` and `codex/` match the sources |

## Findings

**No findings.** This is a recheck; no new suggestions are raised.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-002 | `head=de7131d ... diff=4de93d198a05` | `Test-Ledgers` uses `Split-Sections` (fence-aware) and `-ceq 'Now'`; the second parser is removed. New test "ignores a fenced Now heading with a bad Stage line in another section" passes with the other three Stage tests (4 passed, 0 failed). | verified |
| ANALYSIS-003 | same | "Commits" no longer says when or from where the change branch is made; it keeps the guard "Never commit a change on the base branch" and points to "Base branch and worktrees". | verified |
| ANALYSIS-005 | same | `templates/profile.md:51`, `docs/profile-example.md:37`, design decision 7 and `specs/profile/spec.md:5` name the full set of sections that specialists read, which agrees with the four role files. | verified |

## Assessment and limitations

- Regression in the fix lines: none found. `Split-Sections` matches `^##\s+`, so `### ` headings do not start a section, which is the same as before. A Now block with no `- Stage:` line still gives no warning (design decision 8 behavior unchanged). The extra `ReadAllText` of the ledger is the same cost as before.
- Observations, not findings (recheck rule): the "Commits" merge sentence still names `commits.defaultBranch` as the merge target without the fallback to the repository's default branch; this sentence was not changed by the fix, and "Base branch and worktrees" defines the base branch with the fallback. The design's "Context" bullet (`design.md:7`) still lists five specialist sections; it describes the state before the change, so it is not a contradiction.
- Not performed: the full Pester suite (QA runs it at the same time in this checkout); `build.ps1` without `-Verify` (it writes).
- Writes: only this report.
