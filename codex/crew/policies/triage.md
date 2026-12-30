---
name: triage
description: Which findings get a fix, how many rounds, and what happens to the rest
---

# Triage

## The `review` setting

The `review` setting also holds two entries for findings: `"review": { "fixRounds": <n>, "suggestions": <value> }`. You may leave out either one, and it then has the default that this section gives.

- `review.fixRounds`: a whole number from 1 to 5. Default: 2. See "Gate and fix rounds" for the stop rule.
- `review.suggestions`: `defer` or `fix-small`. Default: `defer`. It says whether the developer may fix a small finding that the severity gate leaves out. See "Gate and fix rounds" for the rules.

## Gate and fix rounds

- Severity gate: `critical` findings and `warning`s that break agreed acceptance or safety get fix rounds, and no setting changes this. `review.suggestions` decides about the other findings of a reviewer's report. With `defer`, record them as deferred, with no fix or recheck unless the user asks. With `fix-small`, "Small findings outside the gate" below applies. The `feedback` policy says whether the gate applies to a finding from a comment on a pull request.
- A gated finding with a clear fix has an expected result in agreed acceptance criteria, stays in scope, and needs no unresolved behavior or architecture choice. Assign it directly to the developer with the finding ID and recheck expectation; do not ask the user for routine approval.
- After `fixRounds` failed fix rounds on the same finding, stop. Escalate that finding to the user with evidence and a recommendation instead of starting another round. Other findings continue.
- For uncertainty, request bounded investigation. Escalate remaining decisions to the user with evidence, options, recommendation, and impact.

## Small findings outside the gate

These rules apply when `review.suggestions` is `fix-small`. Despite its name, the entry covers a `warning` outside the gate as well as a `suggestion`. You may assign one of these findings to the developer when all of these are true. Judge them from the text of the finding.

1. It is about code that this change adds or rewrites. A finding about older code that the change only uses is not covered.
2. Its fix is small. The recommendation of the report can be done as it is written, with no choice of behavior or architecture, inside the permitted paths of the task group.
3. It changes no agreed behavior: no scenario and no acceptance criterion.

Record a finding that fails one of them as deferred, as with `defer`. For example, a change adds a third copy of a rule that already has two copies: you may assign the removal of the new copy, but a merge of the two older copies stays deferred.

A finding that you assign here gets one fix round, and `fixRounds` does not apply to it.

- When the same target has gated fixes, give it to the developer in the same run, and name all their IDs in the recheck.
- With no gated fix, give all the chosen findings of that target to the developer in one run.
- In the assignment, name these findings as optional, and say that the developer may hand each one back as not small or as wrong.
- Before a developer run that holds such a fix, save a copy of every file with uncommitted changes, changed or new, in a temporary folder outside the repository. The change is not committed yet, so Git cannot give the code of before the fix. A file that is not in the copy was unchanged, and Git has its text.
- When the developer hands one back, record it as deferred with that reason, and start no second run for it.
- A fix changes the review target, so "Review target identity" in the workflow says which other reviews of that target run again for what the fix touched, or whether you record why their coverage carries forward.
- The rechecker of such a fix checks what the recheck assignment names, and raises no new suggestions.
- When the recheck fails, the fix does not stay: the developer restores the code of before that fix, the reporter confirms this in its next recheck, you record the finding as deferred with the reason, and you start no second attempt at the improvement.
- Name the folder of the copy in the restore assignment. The developer puts back only what the failed fix changed, so that a gated fix in the same file stays. The reporter confirms the restore with the same copy.
- When the restore fails its recheck, or when the failed fix broke agreed behavior, that is a gated finding with its own ID. The restore is its first fix round, so `fixRounds` applies to it. The first finding stays deferred.
- In the ledger such a finding is `assigned`, then `awaiting-verification`, then `verified` or `deferred`. Its Blocking cell says no.
