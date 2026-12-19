# Analysis report: lighter-context / 005

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, general-purpose subagent that follows `plugin/agents/code-analyzer.md`, auto mode / `claude-opus-5-5`
- Date: 2026-12-19T23:26:50Z
- Change root / assignment: `openspec/changes/lighter-context` / Analysis 5 (fix tier: recheck)
- Task and requirement references: task 1.5; follow-up F-1 in the [ledger](ledger.md); the ledger's History entry "Build 3 hand-back"
- Scope and relevant neighboring paths: ANALYSIS-011 from [analysis-001.md](analysis-001.md); the new identity line of `templates/brief.md`; regression in `roles/workflow.md`, `templates/brief.md` and their generated copies under `plugin/` and `codex/`; `roles/contract.md` ("Review identity") as the neighboring rule
- Baseline commit: `a989cc0` (the acceptance commit that the earlier reviews covered)
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline a989cc0 -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md plugin codex` -> `head=a989cc0 baseline=a989cc0 files=6 diff=98d01cafcf76 untracked=0/e3b0c44298fc`. Manifest: `M` for `roles/workflow.md`, `templates/brief.md` and their four generated copies.
- Before/after identity: the same command after the analysis gave the same summary line. No unexpected mutation.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md); ANALYSIS-011

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Fix diff | `git diff a989cc0 -- roles templates plugin codex` | Two lines changed in `roles/workflow.md` (lines 25 and 46), two lines added in `templates/brief.md` (line 28). The generated copies have the same change with the kit path of each client | See Re-verification |
| One place for the rule | `git grep`-style search for `review-identity`, `summary line` and `identity command` in `roles`, `templates`, `docs`, `skills` | The rule "give the command and its summary line" is in `roles/workflow.md` lines 25 and 46. Line 46 also copies two other rules; see ANALYSIS-061 | One regression |
| Template line in a project | Temporary Git repository outside the Crew repository, with one changed and one new file. Ran `pwsh -NoProfile -File <kit folder>/bin/review-identity.ps1 -Baseline HEAD -Paths src` with `<kit folder>` set to `plugin` and to `codex/crew` | Both gave `Summary: head=... files=2 ... untracked=1/...`. `plugin/bin/` and `codex/crew/bin/` both hold `review-identity.ps1` | Passed. The folder was deleted |
| Generated files | `pwsh -File scripts/build.ps1 -Verify` | `Up to date: 34 generated files.` | Passed |
| Tests | `Invoke-Pester -Path tests` (Windows) | 74 passed, 0 failed | Passed |
| Performance | Not applicable | Text only | Not performed |

## Findings

### ANALYSIS-061: The fix adds two copies of rules to "Review target identity"

- Severity: suggestion
- Related task / requirement: 1.1, 1.5 (each rule in one place)
- Locations: `roles/workflow.md:46` (and the generated copies `plugin/roles/workflow.md:48`, `codex/crew/roles/workflow.md:48`)
- Observation: Build 6 added two sentences to line 46. "Take the paths from the brief." repeats the table cell on line 25, "The paths come from the brief". "Each reviewer runs the command itself before and after." repeats `roles/contract.md` line 32, "A reviewer records it before and after its review", which every reviewer already has in its instructions. Line 46 also keeps "Check that each reviewer's report records matching before and after identities", which says the same to the PM. The other sentence, "Give the command and its summary line in the assignment, not the full output.", replaces "Record its output in the assignment"; that table-and-section pair existed before this fix, so it is not a regression.
- Proposed improvement and benefit: Remove the two added sentences from line 46. The rule stays in the table cell and in the contract. About 16 words shorter.
- Behavior-preservation risks: None. The PM still reads the paths rule in the table, and reviewers still get the before-and-after rule from the contract.
- Evidence type: source observation
- Verification / measurement plan: Read line 46 and the contract's "Review identity"; run `build.ps1 -Verify` and Pester.
- Relationship: same kind as ANALYSIS-004 to 007 and 010

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-011 | `a989cc0` + `files=6 diff=98d01cafcf76` | `roles/workflow.md` line 25 now asks for "The identity command (baseline and paths) and its summary line", and line 46 says "Give the command and its summary line in the assignment, not the full output." No text asks for the full output in an assignment any more. The report templates still ask reviewers to record the full output in their own reports, which is correct: the reviewer runs the command. | Fixed as proposed. ANALYSIS-061 is a regression in the same line |
| Brief identity line (Build 3 gap) | same | `templates/brief.md` line 28 gives `<pwsh -NoProfile -File <kit folder>/bin/review-identity.ps1 -Baseline <commit> -Paths <paths>>`. The build copies templates unchanged, so the placeholder `<kit folder>` is correct where `{{crew}}` would not be replaced. The trial above shows that the command works in another repository from both kit folders. The workflow's "Take the paths from the brief" now has a line in the brief to point to. | Works |

Regression: the generated copies match their sources (`-Verify`). The new text does not contradict the contract's "Review identity" or its return block, the brief template's other sections, or the workflow's brief rules. Apart from ANALYSIS-061, no regression.

## Assessment and limitations

ANALYSIS-011 is fixed and the brief template's identity line works in a project with either kit folder. One regression: ANALYSIS-061, two copied sentences in `roles/workflow.md` line 46. `build.ps1 -Verify` passes and all 74 Pester tests pass on Windows. macOS was not run. No real PM run used the new template line.

No measurement was performed. Unexpected writes: none. The orchestrator owns triage and closes the findings.
