# Analysis report: suggestion-fixes / Analysis 1

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 12:09 UTC
- Change root / assignment: `openspec/changes/suggestion-fixes` / Analysis 1, the one analysis of the finished change
- Task and requirement references: tasks 1.1, 2.1 to 2.3, 3.1 of [tasks.md](../tasks.md); [design.md](../design.md), decisions 1 to 5; the deltas [review-settings](../specs/review-settings/spec.md) and [crew-check](../specs/crew-check/spec.md)
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `roles/workflow.md`, `templates/profile.md`, `docs/how-to.md`. Neighbors read: `roles/pm.md`, `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md`, `roles/bug-hunter.md`, `roles/contract.md`, `templates/brief.md`, `templates/bug-hunt-report.md`, `docs/ledger.md`, `openspec/specs/review-settings/spec.md`
- Baseline commit: `bebe077`
- Implementation identity: `head=137956e baseline=bebe077 files=13 diff=0d76c0d54517 untracked=0/e3b0c44298fc`. Full diff SHA-256: `0d76c0d54517de207087169fdccf48501731331b3be734d990f1a534a3f3faae`
- Before/after identity: the same summary line and the same full hash before and after the analysis. No unexpected difference
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Script: duplication and complexity | Read the diff, `Test-AllowedValue`, `Test-Flow` and the `review` part of `Test-Addons` | One function serves three entries. No caller of the old name is left in `scripts/` or `tests/` | Good reuse. No finding |
| Script: messages of `commits` | Compared the old and the new message text by reading | `commits.$Key` became `$Name.$Key`, and both callers pass `commits` | The same text. No finding |
| Tests | Reading. Pester was not run: QA owns it | One test for the unknown value, one for the known values. The case `true` is not in a scenario, but it is the only test of the branch "not a text" | No repeated test. No finding |
| Rules: `defer` against the base | Compared `bebe077` with the new text of the severity gate | A `suggestion` has the same words. A `warning` outside the gate had no fix round before, and its deferral is now written | The same result for each finding. A missing entry gives `defer` by the default at line 67 |
| Rules: the default written once | Searched `roles/workflow.md` | Only line 67 gives the default | Passed |
| Rules: trace of cases | See "Traces" below | See "Traces" below | 3 warnings, 7 suggestions |
| Design decisions 1 to 5 and the deltas | Compared each with the sources | All are built | No drift. ANALYSIS-003, -005 and -006 come from the design itself |
| Generated copies | `pwsh -File scripts/build.ps1 -Verify` | `Up to date: 54 generated files.` | Passed |
| Performance | None | The script has one more call and no new loop or process | Not applicable |

### Traces

All line numbers are in `roles/workflow.md`.

| Case | Answer of the text | Result |
| --- | --- | --- |
| Meets the conditions, the target has a gated finding | One developer run, all IDs in the recheck (line 158) | One answer |
| Meets the conditions, no gated finding | One developer run for all chosen findings (line 159) | One answer |
| Meets the conditions, and the PM does not choose it | No state is given | Gap: ANALYSIS-004 |
| The developer hands it back as not small | Deferred with the reason, no second run (line 160) | One answer |
| The developer hands it back as wrong | Line 160 says deferred. Line 143 has dismissal for this | ANALYSIS-006 |
| The recheck fails | Restore, confirm, defer (line 162) | The order is clear. How to restore, and a restore that fails, are not: ANALYSIS-003, -005 |
| The failed fix broke agreed behavior | A gated finding (line 163) | Its relation to the restore run is not clear: ANALYSIS-005 |
| A comment on a pull request, with `fix-small` | The section covers only a reviewer's report (line 148). Line 227 sends the fix to the developer | One answer |
| `review.groups` empty | The target is the finished change | Works, with ANALYSIS-002 and ANALYSIS-010 |
| Unattended work with `fix-small` | Condition 2 allows no choice of behavior, so nothing needs a choice in the user's place | One answer |
| Bug hunter or a registered role | Both write a reviewer's report, and line 144 names the reporter for the recheck | One answer |
| `fixRounds` is 1, and a small fix fails | Lines 141 and 156: the special rule says that `fixRounds` does not apply | One answer |

## Findings

ANALYSIS-001 to -003 are warnings. By this review, none of them breaks agreed acceptance or safety. The others are suggestions.

### ANALYSIS-001: The text says that no setting changes the severity gate, and also that `fix-small` changes it

- Severity: warning
- Related task / requirement: 2.1; design decision 1; the brief: "The severity gate does not change"
- Locations: `roles/workflow.md:56`, `:138`, `:148`, `:156`
- Observation: line 56 names the severity gate as base, "the rules that no setting or add-on changes". Line 138 defines the gate with "only": only `critical` findings and some `warning`s get a fix round. Then it says "`fix-small` changes this for small findings". Line 156 gives "one fix round" to a finding outside the gate. `roles/pm.md` tells the PM to follow Crew when a profile contradicts a Crew rule. So a PM that reads line 56 strictly can defer everything, also with `fix-small`.
- Proposed improvement and benefit: make the gate say what always gets fix rounds, and let the entry decide the rest. Replace the first three sentences of line 138, for example: "Severity gate: `critical` findings and `warning`s that break agreed acceptance or safety get fix rounds, and no setting changes this. `review.suggestions` decides about the other findings of a reviewer's report. With `defer`, record them as deferred, with no fix or recheck unless the user asks. With `fix-small`, see "Small findings outside the gate" below." The text gets no longer. Line 148 can then drop its second definition of the covered findings.
- Behavior-preservation risks: with `defer`, the answer must stay "no fix". The sentence for `defer` keeps it. Keep the sentence on comments of a pull request.
- Evidence type: source observation
- Verification / measurement plan: read lines 56, 138 and 156 together for a gated finding, a suggestion with `defer`, and a suggestion with `fix-small`. Each has one answer.
- Relationship: none

### ANALYSIS-002: The stated recheck cost leaves out QA for a fix in the finished change

- Severity: warning
- Related task / requirement: 2.1, 3.1; design, "Context" and "Risks"; requirement "One round for a fix outside the gate"
- Locations: `docs/how-to.md:61-63`; `roles/workflow.md:111`, `:158-162`, `:234`
- Observation: the how-to says that the cost is one recheck by each role that reported a chosen finding. Take a finished change where only the code analyzer reported a small finding. The fix changes the code after the QA report. Line 111 says that a later change needs the affected checks and reviews again, and that an older report is not current approval. Line 234 asks for a current report from each role of `final`, and `final` always names QA. So QA runs again, or the PM records why its coverage carries forward. The new section says nothing about this, and a PM that follows only its steps stops after the reporter's recheck. This case is common: small findings come mostly from the analyzer, and with `groups` empty every target is the finished change.
- Proposed improvement and benefit: add to the cost in the how-to that a fix in the finished change can also need QA again, because its report must cover the final code. In the workflow section, add one pointer: "Review target identity" says which other reviews must run again. The user then sees the true cost before turning the entry on.
- Behavior-preservation risks: none. The base rule holds already; this makes it visible.
- Evidence type: source observation
- Verification / measurement plan: trace one analyzer suggestion on the finished change through lines 111, 159 and 234, and compare the number of runs with the how-to.
- Relationship: none

### ANALYSIS-003: The developer has no source for "the code of before that fix"

- Severity: warning
- Related task / requirement: 2.1; design decision 3; scenario "A fix that fails its recheck"
- Locations: `roles/workflow.md:158`, `:162`
- Observation: before the change commit, the whole change is uncommitted. `git show <commit>:<path>` gives the code of before the change, not of before the fix. The restore is a new developer run, which did not see the earlier code. One run can hold gated fixes and several small fixes in the same file (line 158), so the older code is not the older file either. Nothing asks anybody to keep a copy. The developer then rewrites the code from the report's text, and the reporter has nothing to compare it with.
- Proposed improvement and benefit: add one sentence to the section. For example: "Before that run, save a copy of the files that the small fixes touch in a temporary folder outside the repository, and name it in the assignment of a restore." The restore and its check then have a source. When the run held only fixes that are all restored, the identity summary line is again the one of the earlier target, which makes the confirmation cheap.
- Behavior-preservation risks: a copy of a whole file must not overwrite a gated fix in the same file. The text must say that only the failed fix goes back.
- Evidence type: source observation
- Verification / measurement plan: trace a run with one gated and one small fix in one file, where only the small one fails. The developer and the reporter can both see the earlier code.
- Relationship: none

### ANALYSIS-004: A finding that meets the conditions but is not assigned has no state

- Severity: suggestion
- Related task / requirement: 2.1; requirement "Small findings outside the gate can be fixed"
- Locations: `roles/workflow.md:138`, `:148`, `:154`
- Observation: line 148 says "you may assign". Line 154 defers only a finding that fails a condition. The deferral in line 138 is only for `defer`. So with `fix-small`, a finding that meets all conditions and that the PM leaves out has no answer, for example late in a usage window.
- Proposed improvement and benefit: in line 154, write "Record each finding that you do not assign as deferred, as with `defer`." This covers both cases with one sentence of the same length.
- Behavior-preservation risks: none
- Evidence type: source observation
- Verification / measurement plan: trace a finding that meets the conditions and is not chosen.
- Relationship: none

### ANALYSIS-005: The end of a failed small fix has two open points

- Severity: suggestion
- Related task / requirement: 2.1; design decision 3
- Locations: `roles/workflow.md:136`, `:162-164`, `:234`
- Observation:
  1. The reporter "confirms" the restore, but no rule says what happens when it cannot. `fixRounds` does not apply, a second attempt is forbidden, and the finding cannot be deferred while the failed code is there. The Blocking cell says no, so the list in line 234 ("no unresolved blocking finding") does not stop the change by itself.
  2. When the failed fix broke agreed behavior, line 163 makes the break a gated finding. The restore of line 162 normally removes the break. The text does not say that the restore is the fix of that gated finding, so it can read as two runs.
- Proposed improvement and benefit: replace line 163 with one sentence for both, for example: "When the failed fix broke agreed behavior, or when its restore fails, that is a gated finding, as any other; the restore is its first fix." Both cases then have the normal limit and the normal stop.
- Behavior-preservation risks: the original finding stays deferred, and the gated finding needs its own ID.
- Evidence type: source observation
- Verification / measurement plan: trace a restore that leaves a broken scenario to its end.
- Relationship: near ANALYSIS-003, which is about the source of the older code

### ANALYSIS-006: A finding that is wrong becomes deferred, although the base dismisses it

- Severity: suggestion
- Related task / requirement: 2.1; design decision 3. The delta names only "not small"
- Locations: `roles/workflow.md:143`, `:160`, `:234`
- Observation: line 160 records a finding that the developer hands back "as wrong" as deferred. Line 143 has dismissal with a rationale for a finding that is not valid. Line 234 gives each deferred finding a row in Follow-ups, and `docs/ledger.md` copies it to the project's follow-up list. So a wrong finding stays in the project's list as open work.
- Proposed improvement and benefit: in line 160, write "Record it as deferred with that reason, or as dismissed when you agree that it is wrong, and start no second run for it."
- Behavior-preservation risks: a developer must not dismiss a reviewer's finding. The words "when you agree" keep the decision with the PM.
- Evidence type: source observation
- Verification / measurement plan: trace a finding that is handed back as wrong to the Follow-ups section.
- Relationship: none

### ANALYSIS-007: The bullet on the rechecker repeats an existing rule in a file that no rechecker reads

- Severity: suggestion
- Related task / requirement: 2.1; scenario "A recheck of such a fix"
- Locations: `roles/workflow.md:161`. The same rule: `roles/workflow.md:140`, `roles/contract.md` ("Reviewers"), `roles/qa.md`, `roles/code-analyzer.md`, `roles/bug-hunter.md`
- Observation: line 161 tells the rechecker what to check and to raise no new suggestions. Line 3 says that specialists do not read this file. The contract, which every role reads, a registered role too, limits a recheck to the assigned IDs plus regression. The words "of such a fix" also suggest that a recheck of a gated fix is different, which is not so.
- Proposed improvement and benefit: remove line 161. Size: one line, and its two generated copies through the build. Line 140 and the contract already give the scenario its answer.
- Behavior-preservation risks: removing it breaks nothing.
- Evidence type: source observation
- Verification / measurement plan: map the scenario to line 140 and to the contract.
- Relationship: none

### ANALYSIS-008: The last cost bullet of the how-to names a difference that does not exist

- Severity: suggestion
- Related task / requirement: 3.1; design, "Risks"
- Locations: `docs/how-to.md:64`
- Observation: the bullet says that a project with no group reviews pays the recheck for each target that has such fixes. Every project does: the two bullets at lines 61 and 62 say so. With no group reviews there is one target, the finished change, so such a project pays at most once. The bullet reads as an extra cost for the small project, which is the reverse.
- Proposed improvement and benefit: remove the bullet, or use its place for the QA cost of ANALYSIS-002. Size: one line, and its two generated copies.
- Behavior-preservation risks: removing it breaks nothing. The design asks for such a line, so the PM changes that risk too.
- Evidence type: source observation
- Verification / measurement plan: count the rechecks of a project with `groups` empty and of one with the defaults.
- Relationship: near ANALYSIS-002

### ANALYSIS-009: The brief template does not have a place for the new entry

- Severity: suggestion
- Related task / requirement: 2.1; `roles/workflow.md:85`
- Locations: `templates/brief.md:23`
- Observation: line 85 of the workflow puts the review settings in the brief. The template names only `groups`, `final` and `fixRounds`. A PM that fills the template leaves `fix-small` out, so the user does not see it at gate A.
- Proposed improvement and benefit: add `suggestions` to that line of the template. The path is outside the permitted paths of group 2, so the PM widens them for this fix.
- Behavior-preservation risks: none. "defaults" stays valid.
- Evidence type: source observation
- Verification / measurement plan: `pwsh -File scripts/build.ps1 -Verify` after the build, and read the line.
- Relationship: none

### ANALYSIS-010: Condition 2 names one task group, but the finished change has several

- Severity: suggestion
- Related task / requirement: 2.1; requirement "Small findings outside the gate can be fixed"
- Locations: `roles/workflow.md:152`
- Observation: the condition says "inside the permitted paths of the task group". In a review of the finished change, a finding can touch two groups, for example a new copy of a rule in one group and its owner in another. The text does not say which group counts. The delta says only "inside the permitted paths".
- Proposed improvement and benefit: write "inside the permitted paths of the change's task groups". The three conditions still keep the fix small.
- Behavior-preservation risks: a fix over two groups must not run while another developer writes in one of them. The rule of one writer for each shared scope (line 35) covers this.
- Evidence type: source observation
- Verification / measurement plan: trace the example above with `groups` empty.
- Relationship: none

## Re-verification

Not applicable. This is the first analysis.

## Assessment and limitations

- The structure is good. The entry reuses one check function, the default is written once, and the new rules are in one section with pointers from the two older sentences.
- With `defer`, or with no entry, each finding gets the same answer as before. The gate for gated findings, the recheck by the reporter, the PM as the only role that marks a finding verified, and the user's stops all stay.
- Simplification: ANALYSIS-007 and -008 only remove text. ANALYSIS-001, -004, -005, -006 and -010 change existing sentences. ANALYSIS-002, -003 and -009 add at most one or two sentences each.
- Not performed: Pester, because QA owns it. No run on macOS. No measurement, because no performance question exists.
- The repository has no `.agents/profile.md`, so the brief gave the commands and the limits.
- No unexpected write was seen. The PM decides on triage.
