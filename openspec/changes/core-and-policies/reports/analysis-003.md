# Analysis report: core-and-policies / Analysis 3

Recheck of fix round 2. ANALYSIS-016 and ANALYSIS-017 pass. No new findings.

## Review target

- Reviewer / role: code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent run in auto mode / `claude-opus-5-6`
- Date: 2026-12-30 18:32 (UTC)
- Change root / assignment: `openspec/changes/core-and-policies` / Analysis 3
- Task and requirement references: tasks 1.3 and 4.2; [ledger.md](ledger.md), entries of Fix 2
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `docs/how-to.md`, their generated copies in `plugin/` and `codex/`, and `roles/workflow.md`
- Baseline commit: `50ad97c`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 50ad97c -Paths scripts tests roles skills templates addons policies docs/how-to.md docs/ledger.md README.md plugin codex` gives `Summary: head=fbde39e baseline=50ad97c files=56 diff=db97b78dab24 untracked=18/a7f3c4f93409`
- Before/after identity: the same summary line before and after. No unexpected difference
- Prior reports / rechecked findings: [analysis-002.md](analysis-002.md): ANALYSIS-016, ANALYSIS-017

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Help text of `crew check` | Read `scripts/crew.ps1:239-247,375-385,535-565,663-690`. Five trials in a scratch repository with an empty home folder | Table "Trials" | The sentence is true |
| Name of the test | Read `tests/Check.Tests.ps1:423-436` and ran only this test | 1 passed, 0 failed, 124 not run | The name is true |
| How-to | Compared `docs/how-to.md:136` with `roles/workflow.md:181` | Re-verification | The two rules agree |
| Extent of Fix 2 | Rebuilt the target from before Fix 2 and compared the two | "What Fix 2 changed" | Only the three texts and their copies |
| Leftovers | `git grep` for "JSON shape", "checks of the shape" and "implementation file of an open change" in the review scope | No hit | No old claim is left in the review scope |
| Generated files | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 66 generated files." | Passed |

### Trials

| Trial | Result |
| --- | --- |
| All six policies replaced, `review.groups` and `review.final` are texts | Two errors: each must be a list of role names |
| All six replaced, an unknown key at the top level, in `review` and in `commits` | Three errors, one for each key |
| All six replaced, a wrong type in each of the other five settings | No error |
| All six replaced, a list with a role that is not a reviewer, and an empty `review.final` | No error |
| No policy replaced, a wrong type in all seven settings | An error for each setting, and the two errors for the missing `pull-request` flow |

### What Fix 2 changed

1. A scratch clone at `fbde39e` with the current files of the review scope gave the current summary line, `diff=db97b78dab24`. So the clone is a true copy of the target.
2. QA 2 had left a scratch copy of the target from before Fix 2. I put its versions of seven files into the clone: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `docs/how-to.md`, and the generated copies of the script and the how-to.
3. The clone then gave `diff=01111674025c untracked=18/a7f3c4f93409`, the target that Analysis 2 checked. So these seven files are the whole difference, and the old versions are the right ones.
4. A line comparison of the seven files shows one changed place in each:
   - the script and its two copies: the one help sentence, one line before and two lines now;
   - the test file: the name of one test, on one line;
   - the how-to and its two copies: the one sentence.
5. The PowerShell parser gives the same code tokens for the old and the new `scripts/crew.ps1` when comments and line ends are left out. So no behavior changed.

## Findings

**No findings.**

## Re-verification

Corrected target of each row: `diff=db97b78dab24 untracked=18/a7f3c4f93409`.

| Finding ID | Independent evidence | Outcome |
| --- | --- | --- |
| ANALYSIS-016 | The list check at `scripts/crew.ps1:668` comes before the test for a replaced policy at line 671. `Test-Keys` at lines 375 and 382 does not ask which policy is in force. The trials confirm both. The test's name now claims only that the check of `review.groups` stays, and the test checks exactly that at lines 432-435. Its first half gives six wrong values under replaced policies and expects no error | passed |
| ANALYSIS-017 | The how-to says "the PM commits no implementation file and no open change on the base branch". The workflow says "Never commit an implementation file or an open change on the base branch". Both halves of the rule are there | passed |

## Assessment and limitations

- Recommended: accept both fixes.
- Not performed: the full Pester suite, which QA runs, and macOS.
- Writes: this report only. The scratch folders were outside the repository. The real settings of the clients were not read.
- Decision needed from the PM: none.
