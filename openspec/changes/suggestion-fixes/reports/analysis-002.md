# Analysis report: suggestion-fixes / Analysis 2

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 12:21 UTC
- Change root / assignment: `openspec/changes/suggestion-fixes` / Analysis 2, the recheck of Fix 1
- Task and requirement references: tasks 2.1 and 3.1 of [tasks.md](../tasks.md); [design.md](../design.md), decisions 2 and 3 and "Risks / Trade-offs"; the delta [review-settings](../specs/review-settings/spec.md)
- Scope and relevant neighboring paths: `roles/workflow.md` and `docs/how-to.md`, the parts that Fix 1 changed. Neighbors read: `roles/developer.md`, the `review` text of `templates/profile.md`
- Baseline commit: `bebe077`
- Implementation identity: `head=137956e baseline=bebe077 files=13 diff=96d12c886243 untracked=0/e3b0c44298fc`. Full diff SHA-256: `96d12c886243556882dd3388f32e48c1f125598da1d8f0ed308f47a5e0e59a43`
- Before/after identity: the same summary line and the same full hash before and after the analysis. No unexpected difference
- Prior reports / rechecked findings: [Analysis 1](analysis-001.md); ANALYSIS-001, ANALYSIS-002, ANALYSIS-003, ANALYSIS-005, ANALYSIS-008

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| The five fixes | Read `git diff bebe077 -- roles/workflow.md docs/how-to.md` against the design and the delta | "Re-verification" below | All five hold |
| The six cases of the assignment | Traced each through `roles/workflow.md` | "Traces" below | One answer for each |
| Sentences about the gate | Searched `roles/`, `templates/`, `docs/`, `addons/`, `scripts/crew.ps1` and the main specs for "severity gate", "outside the gate", `fix-small` and `review.suggestions` | No sentence says that a setting changes the gate | Passed |
| Regression | "Regression" below | No rule lost | Passed |
| Generated copies | `pwsh -File scripts/build.ps1 -Verify` | `Up to date: 54 generated files.` | Passed |
| Performance | None | The fix changes only text | Not applicable |

### Traces

All line numbers are in `roles/workflow.md`.

| Case | Answer of the text | Result |
| --- | --- | --- |
| A `critical` finding with `fix-small` | It gets fix rounds, and no setting changes this (line 138). `fixRounds` applies (line 141), because line 156 excludes only a finding that is assigned under the section | One answer |
| A suggestion with `defer` | Deferred, with no fix or recheck unless the user asks (line 138) | One answer |
| A suggestion that meets the conditions, with `fix-small` | The PM may assign it (line 148), as optional (line 160), for one fix round (line 156), after the copy is saved (line 161) | One answer |
| A failed small fix in a file that also holds a gated fix | The developer puts back only what the failed fix changed, from the named copy. The gated fix stays (lines 165 and 166) | One answer |
| A restore that the reporter cannot confirm | A gated finding with its own ID. The restore is its first fix round, and `fixRounds` applies. The first finding stays deferred (line 167). With `fixRounds` 1, line 141 stops at once and asks the user | One answer |
| A small fix of an analyzer finding in the finished change, after QA reported | Line 163 sends the PM to line 111: QA runs again for what the fix touched, or the PM records why its coverage carries forward. Line 238 still needs a current QA report | One answer |

## Findings

**No findings.** The fix caused no regression and no new contradiction. ANALYSIS-021 to ANALYSIS-030 are not used.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `diff=96d12c886243`, `roles/workflow.md:56`, `:138`, `:148`, `:156` | Line 138 says which findings get fix rounds and that no setting changes this. The entry decides about the other findings of a reviewer's report. The words "`fix-small` changes this" are gone. Line 56 is true as it stands. It agrees with design decision 2 and the scenario "A gated finding with the entry on" | verified |
| ANALYSIS-002 | `diff=96d12c886243`, `roles/workflow.md:163`; `docs/how-to.md`, the cost list | Line 163 points to "Review target identity" and repeats its rule only in short. The last cost bullet names the possible QA run and its reason. It agrees with the scenario "A fix after the QA report" | verified |
| ANALYSIS-003 | `diff=96d12c886243`, `roles/workflow.md:161`, `:166` | The PM saves the copy before the run, names its folder in the restore assignment, and the reporter uses the same copy. The copy of all files with uncommitted changes gives a source for each file, also for one that the developer was not expected to touch. A gated fix in the same file stays. It agrees with design decision 3 and the scenarios "A copy before the run" and "A failed small fix beside a gated fix" | verified |
| ANALYSIS-005 | `diff=96d12c886243`, `roles/workflow.md:167` | Both open points have an end: a failed restore, and a failed fix that broke agreed behavior, are each a gated finding with its own ID. The restore is its first fix round, so no second run for the same break is implied. Line 168, "Its Blocking cell says no", is about the first finding only. It agrees with the scenario "A restore that the reporter cannot confirm" | verified |
| ANALYSIS-008 | `diff=96d12c886243`, `docs/how-to.md`, the cost list; `design.md`, "Risks / Trade-offs" | The wrong bullet is gone, and the QA cost has its place. The design's risk is replaced. The four cost bullets agree with lines 158, 159, 163 and 165 of the workflow | verified |

### Regression

- Kept from before the fix, by the lines that Analysis 1 cites: the three conditions, the example, the one round, one run with or without gated fixes, the hand-back, the recheck with no new suggestions, the end after a failed recheck, and the ledger states.
- With `defer`: a gated finding still gets fix rounds, and a `suggestion` is still deferred unless the user asks. A `warning` outside the gate had no fix round before, and its deferral is written. The exception for a pull request comment has the same words as in `bebe077`.
- The fix of QA-002 (line 160) agrees with the hand-back in line 162 and with `roles/developer.md`. QA gives its outcome.
- The deferred findings ANALYSIS-004, ANALYSIS-006, ANALYSIS-007, ANALYSIS-009 and ANALYSIS-010: the fix made none of them worse.

## Assessment and limitations

- All five fixes hold in the text. The outcomes above are for the PM, who owns the ledger status.
- The target before the fix is not in Git. The comparison used the lines and the traces of Analysis 1.
- For the PM, outside the review target: the cost line in `proposal.md:45` names one more developer run and the reporters' recheck, and not the possible QA run that the design now gives.
- Not performed: Pester, because QA runs one test file in this checkout. No live session followed the new rules. The evidence is source reading.
- No unexpected write was seen.
