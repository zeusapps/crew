# Analysis report: pull-request-delivery / Analysis 1

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 11:40 UTC
- Change root / assignment: `openspec/changes/pull-request-delivery` / Analysis 1, final review together with the three task groups
- Task and requirement references: tasks 1.1, 2.1 to 2.4, 3.1 of [tasks.md](../tasks.md); [design.md](../design.md), decisions 1 to 9; the deltas [crew-check](../specs/crew-check/spec.md), [profile](../specs/profile/spec.md) and [roles](../specs/roles/spec.md)
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `docs/ledger.md`, `docs/how-to.md`. Neighbors read: `templates/ledger.md`, `addons/azure/addon.md`, `openspec/specs/`
- Baseline commit: `3664dba`
- Implementation identity: `head=cd7ee69 baseline=3664dba files=19 diff=fa33d513602b untracked=0/e3b0c44298fc`. Full diff SHA-256: `fa33d513602b2b418e332003544bc132b5239148b032a91fc4246bbc37a69f83`. All 19 files are `M`, none is untracked
- Before/after identity: the same summary line and the same full hash before and after the analysis. No unexpected difference
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Script: duplication and complexity | Read `Test-CommitValue`, `Test-Flow`, `Read-Profile`, `Test-Addons` | `Test-CommitValue` is the old check of `commits.flow` made general. The two keys are in `$EntryKeys`. The allowed values are a table entry like `$FlowValues` | Good reuse. One small copy: ANALYSIS-012 |
| Script: behavior | Trial of `crew check` on a temporary repository outside this one, with temporary home variables. Six `commits` blocks: valid; values that are not text; wrong case; a wrong `flow`; `flow` as a list; both entries wrong with no `flow` | The valid block gives no problem for `commits`. Each wrong block gives the errors of design decision 8 | Passed. One awkward message: ANALYSIS-012 |
| Script: macOS | Reading | The new code uses no path, no process and no platform call | No problem found. Not run on macOS |
| Tests | Reading. Pester was not run: QA owns it | Each scenario of the `crew-check` delta has a test, and each test checks the message | One repeated test: ANALYSIS-013 |
| Rules: old text against new text | Compared the old `pull-request` text of `3664dba` with the new section | Link, Stage line, wait, close on merge, ask to archive, red run as a finding: all kept. `az repos` is gone, as decision 1 asks | No rule lost. "Never merge or approve" moved into a list about the skill: ANALYSIS-003 |
| Rules: contradictions and gaps | Followed the rules for concrete cases through the five files | See the findings | 3 contradictions, 7 gaps or steps that do not work as written |
| Rules: one place for each rule | Searched the five files for each rule of the new section | See ANALYSIS-003 and ANALYSIS-005 | The how-to and the template explain and point. No finding for them |
| Design decisions 1 to 9 | Compared each decision with the sources | All nine are built | No drift. Some findings come from the design itself; each one says so |
| Generated copies | `pwsh -File scripts/build.ps1 -Verify` | `Up to date: 54 generated files`, exit code 0 | Passed |
| Performance | None | The change adds no loop over files and no process start in the script | Not applicable |

## Findings

ANALYSIS-001, -002 and -003 are contradictions between rules, which the acceptance of this review excludes. The other ten are suggestions.

### ANALYSIS-001: The severity gate stops the fix that the new comment rule sends to the developer

- Severity: warning
- Related task / requirement: 2.1; `roles`, "Comments on an open pull request are findings", scenario "A reviewer asks for a small change"
- Locations: `roles/workflow.md:137`, `:196`, `:197`
- Observation: line 197 sends a clear fix inside the scope to the developer. Line 196 tells the PM to set a severity at triage. Line 137 says that only `critical` findings and some `warning`s get a fix round, and that every `suggestion` is deferred with no fix unless the user asks. Concrete case: a reviewer asks for a rename in new code. That is a `suggestion`. Line 137 defers it, and the scenario says that the developer fixes it as `PR-001`. The words "as a gated finding does" do not say which rule wins. Line 56 also names the severity gate as base, which nothing changes.
- Proposed improvement and benefit: say in line 197 that the severity gate does not apply to a `PR-` finding: a clear fix inside the scope goes to the developer whatever its severity. Add "except a `PR-` finding" with a pointer in line 137. A comment then never disappears into the deferred list.
- Behavior-preservation risks: none for the findings of reviewers. Small comments now cost a developer run and a QA recheck, which design decision 5 accepts.
- Evidence type: source observation
- Verification / measurement plan: follow the rename scenario through lines 137, 196 and 197, and get one answer.
- Relationship: none

### ANALYSIS-002: The PM role and the workflow disagree on standing approval while the user is away

- Severity: warning
- Related task / requirement: 2.2; `profile`, "Conditions of standing approval"
- Locations: `roles/pm.md:62`; `roles/workflow.md:179-184`
- Observation: `pm.md` says that for a named change "everything else still waits for the user: a push, a merge or a pull request". The next sentence excludes only a plan that the PM approved. Concrete case: the user approves the plan at gate A in person, then names the change for unattended work. The profile has `standing`, and the PM makes no choice in the user's place. All five conditions of the workflow hold, so the PM opens the pull request. The first sentence of `pm.md` says that it waits.
- Proposed improvement and benefit: change the start of the list to "a push, a merge or a pull request that standing approval does not cover". The sentence that follows then agrees with it.
- Behavior-preservation risks: with `ask`, and for a plan that the PM approved, nothing changes. If the user wants every unattended change to wait, add that as a condition in the workflow instead. The design does not have it.
- Evidence type: source observation
- Verification / measurement plan: follow the concrete case through both files, and get one answer.
- Relationship: none

### ANALYSIS-003: The limits are in two lists, and they disagree on a forced push

- Severity: warning
- Related task / requirement: 2.1; design decisions 2, 4 and 5; `profile`, "The limits of the pull request skill" and "What standing approval never covers"
- Locations: `roles/workflow.md:174`, `:185`, `:199`, `:200`
- Observation:
  - Line 174 forbids a forced push with no exception. The same list gives the exception "without the user's word" for a comment, and "without the user's approval" for an archive. Line 199 says that a fix that needs a forced push waits for the user, so the user can allow it. After the user says yes, line 174 still says no.
  - The merge, the approval of the pull request, the forced push, the push to another branch, the archive and the release are in line 174 and again in line 185. The forced push is there a third time in line 199.
  - Line 200, second sentence, repeats the later push of line 185.
  - The old text said "Never merge or approve it" for the whole flow. Now the sentence stands under "Whatever the skill's text says". For a profile with no skill, only an example in line 56 says it.
- Proposed improvement and benefit: keep one list of limits for the whole flow, with or without a skill and with either approval value. Give the forced push its exception there ("without the user's word"). Then line 174 says only that a skill's text does not widen the limits. Line 185 says only what standing approval covers, and that it covers nothing else. Line 199 keeps "The fix is a new commit on the change branch". This removes about 50 words.
- Behavior-preservation risks: both requirements of the `profile` delta must still map to a sentence. The delta and the design have the same difference on the forced push, so the PM should correct "SHALL NOT ... force a push" in the delta too, or decide that a forced push is never allowed.
- Evidence type: source observation
- Verification / measurement plan: search the section for "forced", "force a push" and "merge or approve". Each has one place, and the scenario "A fix that needs a rewrite of pushed commits" has one answer.
- Relationship: none

### ANALYSIS-004: No rule for a pull request that is closed and not merged

- Severity: suggestion
- Related task / requirement: 2.1; design decision 1
- Locations: `roles/workflow.md:171`, `:191`, `:195`
- Observation: line 171 names three states: open, merged and closed. The rules cover open (line 195) and merged (line 191). Concrete case: the team closes the pull request without a merge. The change does not close, the Stage line still says that it waits for the pull request, and no sentence gives the next step.
- Proposed improvement and benefit: add one sentence to line 191: "When the pull request is closed and not merged, ask the user how to go on." The three states are then complete.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: each state of line 171 has one next step.
- Relationship: none

### ANALYSIS-005: Small repeats of a rule between the workflow, the PM role and the ledger format

- Severity: suggestion
- Related task / requirement: 2.1, 2.2, 2.3
- Locations: `roles/workflow.md:190`, `:196`; `docs/ledger.md:24`, `:40`, `:81`; `roles/pm.md:77`, `:79`
- Observation:
  - The rule that the comment's link is the source of a `PR-` finding is in `workflow.md:196` and `ledger.md:24`.
  - The rule that the row starts with `Standing approval:` is in `workflow.md:190` and `ledger.md:81`. For the Stage line, the same sentence of the workflow points to the ledger format, which is the better form.
  - `ledger.md:40` says that the line goes from `5. Accept` to the line of an open pull request. The sentence before it already gives that line for every open pull request.
  - `pm.md:79` repeats the content of a gate report and the sentence on screenshots from line 77.
- Proposed improvement and benefit: let the ledger format own the two formats, and point to it from the workflow. Remove the sentence of `ledger.md:40`. Shorten `pm.md:79` to "give the report of gate B without the question, and add the link and the deferred findings". This removes about 70 words.
- Behavior-preservation risks: the copies agree today, so nothing changes now. Task 2.3 asks for the Stage sentence by name. If it stays, it does no harm.
- Evidence type: source observation
- Verification / measurement plan: search for `Standing approval:` and `PR-` in the two files. One file gives the format.
- Relationship: none

### ANALYSIS-006: Records that the PM writes after the pull request opens may never reach the base branch

- Severity: suggestion
- Related task / requirement: 2.1; the paragraph on records in "Commits"
- Locations: `roles/workflow.md:163`, `:185`, `:190`, `:191`
- Observation: this is outside overlay mode only. After the pull request opens, the PM writes the link, the Stage line and the `Standing approval:` row in the ledger, and commits them on the change branch. The team merges the pushed commits, which do not hold that record commit. Line 163 then puts the archive on a new branch from the base branch, where the ledger lacks these entries. With `standing`, line 185 also allows a push of the record commit. That push makes a new pushed commit, which line 190 records again, and it starts the CI run again. The gap was there before this change; standing approval and the comment rounds make it larger.
- Proposed improvement and benefit: add one sentence: a commit that holds only records is not pushed on its own while the pull request is open. It goes with the next fix, or the PM brings it to the archive branch.
- Behavior-preservation risks: none in overlay mode, where the ledger is in the store.
- Evidence type: source observation
- Verification / measurement plan: follow one pull request with no comment from the opening to the archive, and find the final ledger on the archive branch.
- Relationship: none

### ANALYSIS-007: Condition 4 can never hold when a platform check runs only in the CI run

- Severity: suggestion
- Related task / requirement: 2.1, 3.1; design decision 4, condition 4
- Locations: `roles/workflow.md:183`; `docs/how-to.md:176`
- Observation: condition 4 names "a platform check that did not run". Concrete case: the profile lists macOS with its tests under `platforms`, and only the CI run has a Mac. That run starts after the push. The check is always "not performed" before the first push, so the PM always stops at gate B. The setting `standing` then has no effect, and no document says so. The rule follows the design, so this is not drift.
- Proposed improvement and benefit: decide which one is meant. Either say in the how-to that such a project always stops at gate B, or let condition 4 leave out a check that the profile runs only in CI, because the PM reads that result on the pull request.
- Behavior-preservation risks: the second option lets the team see code before a platform check ran. That is a decision for the user.
- Evidence type: source observation
- Verification / measurement plan: follow a profile with a platform that only CI has.
- Relationship: none

### ANALYSIS-008: A conflict with the base branch has no ID, no rechecker and no way to be fixed

- Severity: suggestion
- Related task / requirement: 2.1, 2.3; design decision 5
- Locations: `roles/workflow.md:196`, `:198`, `:199`, `:143`; `docs/ledger.md:24`
- Observation: line 196 makes a conflict a finding. `PR-` is for a comment only, and every other prefix belongs to a role, so the finding has no ID. Line 143 gives the recheck to the role that reported the finding, which here is the PM. Line 198 names QA only for a finding that a person reported. The fix needs a merge of the base branch into the change branch, because line 199 forbids a rewrite. The developer may not commit, and the PM may not edit an implementation file. No sentence says who starts the merge and who finishes it. A red CI run has the same gap for the ID and the recheck, and had it before this change.
- Proposed improvement and benefit: give `PR-` to every finding that comes from the pull request: a comment, a failed check, a conflict. QA then rechecks them all. Add one sentence: the PM starts the merge of the base branch without a commit, the developer resolves the files, and the PM commits. The choice "comments only" of the developer follows the design's words, but it leaves this hole.
- Behavior-preservation risks: with the `merge` flow, a red run still has no prefix.
- Evidence type: source observation
- Verification / measurement plan: follow a conflict from the finding to the push. Each step has an owner.
- Relationship: none

### ANALYSIS-009: The host's part lacks two operations that the rules allow

- Severity: suggestion
- Related task / requirement: 2.1, 3.1; design decisions 1, 5 and 6
- Locations: `roles/workflow.md:171`, `:172`, `:174`, `:189`; `docs/how-to.md:162-168`
- Observation: line 189 speaks of a change to the title or description of an open pull request. Line 174 allows a comment with the user's word. The host's part in line 171 has neither operation, and with a skill the PM runs no host command itself (line 172). Concrete case: a fix changes what the description says. The PM cannot update the description, because the skill that the how-to asks for has no such operation.
- Proposed improvement and benefit: add "changing its title or description" and "posting an answer that the user approved" to line 171 and to the how-to's list. The other choice is to say that the user does both on the host.
- Behavior-preservation risks: the limits do not change. The PM still posts nothing without the user's word.
- Evidence type: source observation
- Verification / measurement plan: each host operation that the section names is in the definition of the host's part.
- Relationship: none

### ANALYSIS-010: The result of the checks does not exist yet when the PM must record it

- Severity: suggestion
- Related task / requirement: 2.1, 2.3; design decision 1
- Locations: `roles/workflow.md:190`, `:161`; `docs/how-to.md:168`; `templates/ledger.md:62`; `docs/ledger.md:149`
- Observation: line 190 tells the PM to record the result of the checks after it opens the pull request, and line 191 tells it then to wait. The checks start with the push, so at that moment they run. No sentence says to wait for them or to record "running". Line 161 already asks for the commit and the CI run in the Completion section, so a part of line 190 repeats it. The link has no place in the Completion fields of the ledger format or the template.
- Proposed improvement and benefit: in line 190, record the link and the pushed commit when the pull request opens, and the result of the checks when a later read gives it. Add the pull request link to the Completion fields.
- Behavior-preservation risks: a new field in `templates/ledger.md` must not change the first line, which is the format version.
- Evidence type: source observation
- Verification / measurement plan: follow line 190 for a pull request with a CI run of 20 minutes.
- Relationship: none

### ANALYSIS-011: No rule says whether the PM goes on while a pull request waits

- Severity: suggestion
- Related task / requirement: 2.1, 2.2; `roles`, scenario "Nothing new on the pull request"
- Locations: `roles/workflow.md:195`; `roles/pm.md:20`, `:37`
- Observation: `pm.md:20` takes the next step from the open changes first, and line 37 plans the next step "after closing". Concrete case: a pull request waits two days for the team, and the user says "continue". The PM reads it, says that nothing is new and starts no run. By the text, the change is still open, so the PM does not plan the next step. In a team repository this is the usual state.
- Proposed improvement and benefit: add one sentence: a change that only waits for its pull request does not hold up the next step, which starts from the base branch.
- Behavior-preservation risks: two open changes at the same time. "Base branch and worktrees" already covers their branches.
- Evidence type: source observation
- Verification / measurement plan: follow "continue" with one waiting change and one open roadmap step.
- Relationship: none

### ANALYSIS-012: A second copy of the name reader, and one message that does not read well

- Severity: suggestion
- Related task / requirement: 1.1
- Locations: `scripts/crew.ps1:415-420`, `:341-346`
- Observation: `Test-Flow` reads the names of `skills` with the same loop that `Read-Profile` uses for `roles`. A value that is not text gives this message in the trial: "commits.pullRequestSkill is not a text, which is not the name of a skill in the profile's skills list."
- Proposed improvement and benefit: one small function that returns the names of a settings list, used in both places (about 4 lines less). Word the message as "commits.pullRequestSkill must be the name of a skill in the profile's skills list, but it is <value>".
- Behavior-preservation risks: the test matches `commits\.pullRequestSkill is .*Register the skill`, so its pattern must change with the message.
- Evidence type: observed in the trial (message) and source observation (copy)
- Verification / measurement plan: the tests of `commits` and of `roles` pass.
- Relationship: none

### ANALYSIS-013: A third test of the same typing error in `commits.flow`

- Severity: suggestion
- Related task / requirement: 1.1; `crew-check`, scenario "A typing error"
- Locations: `tests/Check.Tests.ps1:844-848`, `:1167-1176`, `:1178-1186`
- Observation: the new test checks `"flow": "pullrequest"` and its message. The test at line 1167 checks the same value and message in overlay mode. The test at line 1178 checks the same value without overlay mode, although its name says that it accepts both flow values.
- Proposed improvement and benefit: keep the new test, which has the exact message, and take `pullrequest` out of the loop at line 1179. One start of `pwsh` less, and the older test then does what its name says.
- Behavior-preservation risks: none. The case stays covered in both modes.
- Evidence type: source observation
- Verification / measurement plan: the two test groups pass.
- Relationship: none

## Re-verification

Not applicable. This is the first review of the change, and no finding was assigned for a recheck.

## Assessment and limitations

The change follows the design. The script part is small and reuses what was there. The rules lost nothing of the old `pull-request` text. Three contradictions should be fixed before gate B: ANALYSIS-001, -002 and -003. All three are changes of a few sentences.

The choices of the developer:

- **Exact case, and an error for a value that is not text:** right. Both match the existing check of `commits.flow` and the other settings.
- **Two errors with a wrong `flow`:** acceptable. The `crew-check` delta asks for the error whenever `flow` is not `pull-request`. One correction of `flow` removes both.
- **A choice in the user's place blocks standing approval:** right. It follows from condition 3, and gate B in the PM role asks the user to keep or change such a choice.
- **"Push the change to another branch than the change branch":** right. It keeps the record branches of "Commits" possible.
- **`PR-` for comments only:** follows the design, but leaves the gap of ANALYSIS-008.

Decisions needed from the user, if the PM takes these findings up: whether a forced push is possible with the user's word (ANALYSIS-003), and what condition 4 means for a check that only CI can run (ANALYSIS-007).

Not performed: Pester (QA runs it), any run on macOS, any run in Codex, and any contact with a host. No pull request has run under Crew, so every case about the rules comes from reading. The only write in the repository is this report. The trial data was in a temporary folder and is deleted.
