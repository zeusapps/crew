# Analysis report: lighter-context / Analysis 2

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-19 22:43 UTC
- Change root / assignment: `openspec/changes/lighter-context` / Analysis 2 (fix tier: recheck)
- Task and requirement references: tasks 1.1-1.7; `specs/roles/spec.md`
- Scope and relevant neighboring paths: the files that the fix round touched, in `roles/`, `templates/`, `docs/how-to.md` and the generated `plugin/` and `codex/` files
- Baseline commit: `5d4ac1b`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 5d4ac1b -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md plugin codex` -> `head=5d4ac1b baseline=5d4ac1b files=34 diff=64cf0a9e4b17 untracked=3/e66d682f1fb2`
- Before/after identity: the same summary line before and after the analysis. No unexpected change.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md); ANALYSIS-001 to ANALYSIS-010. ANALYSIS-011 is deferred (follow-up F-1) and not rechecked.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Recheck of ANALYSIS-001 to -010 | Read the source diff against `5d4ac1b` for `roles/`, `templates/`, `docs/how-to.md`, `docs/profile-example.md`, `scripts/` | Re-verification table below | All 10 fixed as proposed |
| Word use | `git grep -n -i -E "hand-back\|hand back\|15 lines"` over `roles`, `templates`, `docs/how-to.md`, `docs/profile-example.md`, `scripts` | Only `roles/contract.md:25` and `:50` | The contract uses only "handoff". "hand-back" stays in `docs/ledger.md:105`, which is older than this change and outside ANALYSIS-006 |
| Screenshot rule | `git grep -n -i screenshot` over `roles`, `templates`, `docs/how-to.md`, `docs/profile-example.md` | `roles/qa.md:15`, `:22`; `templates/profile.md:76`; `templates/qa-report.md:24`; `roles/pm.md:27`, `:48` | The rule is in `roles/qa.md:22` only. The other places say what to write, the link form, or the PM's own step |
| Cross-references | `git grep -n "^## " -- roles/workflow.md`; read `docs/how-to.md` lines 1-5 and 78-86 | "Reports and evidence" and "Assignment and reservation" exist | The how-to links resolve. "The first two" again names the Claude Code and Codex items |
| Build and tests (regression) | `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `Invoke-Pester -Path tests` | "Up to date: 34 generated files."; 73 passed, 0 failed (Windows) | Passed. The generated files match the sources |
| Performance | Not applicable | Text change | Not performed |

## Findings

None. No regression found in the files that the fixes touched.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `roles/contract.md:50` | The fallback ends with "The report text does not count in the 15 lines." The 15-line rule at `:25` and the fallback now agree | Fixed |
| ANALYSIS-002 | `roles/qa.md:15`, `:22`; `templates/qa-report.md:24` | A finding's screenshot is `qa-<nnn>-<scenario>.png`, with the report number, and needs no reservation. The template says "Link each screenshot that you take." and no longer says to omit links | Fixed |
| ANALYSIS-003 | `docs/how-to.md:82` | The new sentence is in the first item, with its source ("reported by the user; versions not recorded"). The list has two items, and "The first two" names them | Fixed |
| ANALYSIS-004 | `docs/how-to.md:35-37` | Two sentences: the PM writes `brief.md` at the plan stage, gate A, and a pointer to "Assignment and reservation". No field list, no "15 lines" | Fixed |
| ANALYSIS-005 | `roles/workflow.md:16`; `templates/brief.md:3` | The workflow keeps "write from the template, about 30 lines, update when the plan changes" and has no content list. The template keeps only "Every assignment names this file. Where an assignment differs from the brief, the assignment wins." Each item of the spec's brief list is a template heading or line | Fixed |
| ANALYSIS-006 | `roles/contract.md:25`, `:54` | "Return" says "Follow 'Plain words'. End with this block." The contract uses "handoff" only | Fixed |
| ANALYSIS-007 | `roles/contract.md:19`; `roles/workflow.md:10`; `roles/pm.md:48` | The contract says "Write handoffs, reports and findings", without commit messages. The workflow line names the ledger, OpenSpec artifacts and commit messages, without reports to the user; `pm.md` keeps "Use plain words" | Fixed |
| ANALYSIS-008 | `roles/developer.md:10`; `roles/qa.md:10`; `roles/code-analyzer.md:12` | Each intro says "Your assignment and the change brief it names give ...". The generated agent files match (`-Verify` passed) | Fixed |
| ANALYSIS-009 | `roles/pm.md:27` | Stage 5 says "the running app where there is one, and the screenshots when the profile's 'Tests' section asks for them" | Fixed |
| ANALYSIS-010 | `roles/qa.md:22`; `templates/profile.md:76`; `templates/qa-report.md:24` | The rule is in `roles/qa.md:22`, without the folder and names. The profile item says only what to write; the QA template gives only the link form | Fixed |

## Assessment and limitations

ANALYSIS-001 to ANALYSIS-010 are fixed as Analysis 1 proposed. The fixes add no contradiction and no new copy of a rule. The build is current, and all 73 Pester tests pass on Windows.

Not covered: ANALYSIS-011 (deferred, F-1). The generated `plugin/` and `codex/` files were checked only through `build.ps1 -Verify`. No run with a real assignment was tried. The orchestrator owns closing the findings and the ledger status.
