# Analysis report: core-and-policies / Analysis 1

## Review target

- Reviewer / role: code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent run in auto mode / `claude-opus-5-6`
- Date: 2026-12-30, 17:30 to 17:36 UTC
- Change root / assignment: `openspec/changes/core-and-policies` / Analysis 1
- Task and requirement references: task groups 1 to 4 of [tasks.md](../tasks.md); [design.md](../design.md) with the corrections of [ledger.md](ledger.md); the delta specs `policies`, `crew-check`, `profile`, `review-settings`
- Scope and relevant neighboring paths: `scripts/build.ps1`, `scripts/crew.ps1`, `tests/Build.Tests.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`, `roles/workflow.md`, `roles/pm.md`, `policies/`, `skills/pm.*.md`, `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `README.md`. Neighbors: `roles/contract.md`, `roles/pm-output-style.md`, `docs/ledger.md`, `addons/`
- Baseline commit: `50ad97c`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 50ad97c -Paths scripts tests roles skills templates addons policies docs/how-to.md docs/ledger.md README.md plugin codex` gives `Summary: head=fbde39e baseline=50ad97c files=55 diff=f9aef9e36cca untracked=18/80501f2f6227`
- Before/after identity: the same summary line before and after. No unexpected difference
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Architecture: one owner for each rule | Read the workflow, the PM role, the role contract and the six policies in full, and compared them by meaning | File and line references in the findings | Three groups of rules with two owners: ANALYSIS-003, 004, 005 |
| Architecture: the core against a project's own policy | For each policy, asked what the core and the other five defaults say when only that one is replaced | As above | ANALYSIS-003 to 006, 009 |
| The six limits | Compared `roles/workflow.md:83-92` with design decision 6 and the `policies` delta | All six limits are there. Limit 3 also asks the user for a reviewer, and limit 5 also says that the policies name the actions that wait. Both additions come from the delta | No finding on the list itself |
| The PM role before any file is read | Read `roles/pm.md` and `roles/pm-output-style.md` as the only text of a session | `roles/pm.md:18` stops every action that the delta names, and the output style names the `crew:pm` skill | Enough at the start of a session. After the context is compacted: ANALYSIS-008. Old wording: ANALYSIS-012 |
| `scripts/crew.ps1` | Read the policy checks beside the add-on checks. Ran seven trials of `crew check` in scratch folders outside the repository, with a temporary home folder | Results in ANALYSIS-001, 002 and 010 | Measured results, not hypotheses |
| `scripts/build.ps1` | Read the diff | One copy row, one generated folder, comments | No finding |
| Tests | Read the diff of the three files. No test run (QA has the full run) | The home folder is a temporary one in both test files that run `crew check`. The scratch kit is in the temporary folder | No dependence on the machine found by reading. Repeats: ANALYSIS-015 |
| Size | `wc -w` on the sources, at the baseline and now | See "Size" below | ANALYSIS-013 |
| The how-to and its example | Compared with the rules for a policy and with the core | The example names policies and no paths, stays inside the six limits, and holds no rule that the `triage` policy owns. It copies one sentence of ANALYSIS-004 | ANALYSIS-004, 009, 014 |
| Performance | Read the new code | One more folder listing, and two reads of each listed policy file | Not measured, because the cost is too small to matter. No finding |

### Size

Words of what the PM reads in each session, without the skill:

| Text | Before | After |
| --- | --- | --- |
| `roles/workflow.md` | 5705 | 4193 |
| `roles/pm.md` | 1856 | 1248 |
| `policies/` | 0 | 3194 (`approvals` 1100, `triage` 827, `delivery` 611, `feedback` 324, `team` 218, `close` 114) |
| Sum | 7561 | 8635 (+1074, +14 %) |

The section "Core, policies and the project" has 708 words. The three bullets on layers that it replaces had 142. That is about half of the growth.

## Findings

Fifteen findings: 8 warnings and 7 suggestions. None is critical.

### ANALYSIS-001: A copy of the default `team` or `triage` policy gets a false warning about its own settings

- Severity: warning
- Related task / requirement: 1.3, 4.2; `crew-check` "Settings of a replaced policy"; `policies` "One source for each policy"
- Locations: `scripts/crew.ps1:490`; `policies/team.md:10-13`; `policies/triage.md:10-12`; `docs/how-to.md:114-123`
- Observation: The check looks for the full name of a setting, such as `review.groups`, in the project's file. The default `team` policy writes `groups` and `final`. The default `triage` policy writes `fixRounds`. The how-to tells a project to start from a copy. Trial: unchanged copies of all six defaults, with every option set. The check gave three warnings: `review.groups`, `review.final` and `review.fixRounds` have "no effect", and "Name ... in that file, or remove the entry". The copied text does give these settings their effect.
- Proposed improvement and benefit: Write the full names in the two defaults, for example "`review.groups`: the roles that review each finished task group". Then a copy passes the check, and all six defaults name settings in the same way. Add a test that uses the real default files as the project's files, with all options set, and expects no problem.
- Behavior-preservation risks: Small. The words of two defaults change, and no rule does. A user who follows the warning today and removes `"groups": []` gets the group reviews back with no notice.
- Evidence type: measured result
- Verification / measurement plan: Repeat the trial after the fix.
- Relationship: none

### ANALYSIS-002: The older checks of a setting still apply when the project replaces its policy, and two messages contradict each other

- Severity: warning
- Related task / requirement: 1.3; design decision 9; `policies` "Requirements about a policy describe its default"
- Locations: `scripts/crew.ps1:532-553` (`Test-Flow`); `scripts/crew.ps1:666-675`; `docs/how-to.md:123`
- Observation: This is the second note of the developer. Trials:
  - Own `delivery`, default `approvals`, `commits.flow` `pull-request` and `commits.pullRequestApproval` `standing`: a warning says that `commits.flow` has no effect, and tells the user to name it in the file or to remove it.
  - The same after the removal: an error says "Set commits.flow to 'pull-request', or remove the entry". So the second message asks for what the first one told the user to remove.
  - Own `triage` that names `review.fixRounds` and gives 0 a meaning: an error asks for 1 to 5.
  - Own `delivery` that names `commits.flow` with its own value `trunk`: an error allows only `merge` and `pull-request`.
  - The how-to says that the project's file says what a named setting does. The check does not allow that.
- Proposed improvement and benefit: Use one rule: Crew's value checks of an option apply only while Crew's default of its policy is in force. The code already has this exception for `review.final` without `qa`. Make it general with `Get-ReplacedPolicies` and `$PolicySettings`, in place of one special case. The check that `pullRequestApproval` needs the `pull-request` flow is then skipped when `delivery` is replaced. The check that a value has a usable json shape can stay.
- Behavior-preservation risks: None for a repository that replaces no policy. A typing error in a value of a replaced policy is no longer reported.
- Evidence type: measured result
- Verification / measurement plan: Repeat the trials above. Add one test for own `delivery` with standing approval and no `commits.flow`.
- Relationship: none

### ANALYSIS-003: The stop after the last fix round has two owners, `triage` and `approvals`

- Severity: warning
- Related task / requirement: 2.3, 3.1; design decision 5; `policies` "Crew's rules have three parts"
- Locations: `policies/triage.md:19-20`; `policies/approvals.md:50,54`
- Observation: `triage` says to stop after the failed rounds and to escalate the finding to the user. `approvals` says to stop and ask when a finding is still open after the rounds. Both also say that silence is not approval, and that independent work continues. The effect when a project replaces one of them:
  - Own `triage` that defers a finding after the last round: the default `approvals` still says to stop and ask. The table gives "what happens to the rest" to `triage`, so the project's rule is contradicted with no notice.
  - Own `approvals` that lets the PM go on: the default `triage` still says to stop.
- Proposed improvement and benefit: Give the rule to `triage`, as the table of the policies does. In `approvals`, replace the bullet with one pointer: "another policy in force says to ask the user". Keep the sentence on silence in `approvals` only.
- Behavior-preservation risks: With the defaults, the stop stays the same. The list "When else to stop" is also named by "When the user is away", so the pointer must keep the stop for unattended work.
- Evidence type: source observation
- Verification / measurement plan: Read the two files with each one replaced in turn.
- Relationship: none

### ANALYSIS-004: Default `feedback`, `delivery` and `approvals` hold a rule or read an option of each other

- Severity: warning
- Related task / requirement: 3.1 to 3.3; design decision 5
- Locations: `policies/feedback.md:23`; `policies/delivery.md:22`; `policies/approvals.md:11`; `docs/how-to.md:184`
- Observation: Build 4 corrected the same kind of sentence in `delivery` and `close`. Three are left:
  - `feedback`: "With `ask` in the `approvals` policy, ask before each push of a fix". The stop belongs to `approvals`, and `ask` is a value of its default only. A project's own `approvals` file may have no `ask`, so the sentence then says nothing or the wrong thing.
  - `delivery`: a record with no open change branch goes on a new branch "for a pull request that the user approves". This binds a project whose own `approvals` policy asks for no approval there.
  - `approvals`: at gate B the user approves "push and merge, or with `commits.flow` `pull-request`, push and pull request". `commits.flow` is an option of `delivery`. Under an own `delivery` policy it has no effect, so the text then always reads as push and merge.
  - The example in the how-to copies the sentence of `feedback`.
- Proposed improvement and benefit: Use the wording of the earlier corrections. In `feedback` and in the example: "Push the fix when the `approvals` policy allows it". Move "with `ask`, ask before each push of a fix" to "Approval of the push and the pull request" in `approvals`. In `delivery`: "for a pull request, when the `approvals` policy allows it". In `approvals`: the user approves "the delivery that the `delivery` policy describes: push and merge, or push and pull request".
- Behavior-preservation risks: The stop before each push of a fix must arrive in `approvals` in the same edit. Otherwise the default loses it.
- Evidence type: source observation
- Verification / measurement plan: Compare the stops of the defaults before and after the edit.
- Relationship: the same kind as the five corrections in the ledger's entries of Build 3 and Build 4

### ANALYSIS-005: The core still makes visible checks an exception that needs the user, and its pointer leads nowhere

- Severity: warning
- Related task / requirement: 2.1, 3.1; design decisions 5 and 6
- Locations: `roles/workflow.md:9`; `roles/workflow.md:43-49`; `policies/approvals.md:43`
- Observation: The core says that specialists run the required checks without asking, and that "visible checks are the exception (see "Headless and visible checks")". The bullet that said to ask the user moved from that section to `approvals`. So the pointer leads to a section with no such rule. The exception itself is a stop that is written into the core. A project whose own `approvals` policy allows visible checks without a question is contradicted by the core, and the PM must follow the core.
- Proposed improvement and benefit: Say in the core: "for a visible check, the `approvals` policy says whether to ask first". The stop then has one owner, and the pointer is right.
- Behavior-preservation risks: None with the defaults.
- Evidence type: source observation
- Verification / measurement plan: Read the two places after the edit.
- Relationship: none

### ANALYSIS-006: The core names QA as the source of evidence, which a project's `team` policy can change

- Severity: warning
- Related task / requirement: 2.1, 2.2; `review-settings`, scenario "A project's team policy names another reviewer"
- Locations: `roles/workflow.md:181` ("confirm the current QA report has a passing hygiene check"); `roles/workflow.md:12` ("independent QA evidence"); `roles/pm.md:33` ("QA's evidence where it does not")
- Observation: The delta lets a project's `team` policy give the final review to a registered role, and that role then checks the scenarios and the hygiene. In such a project there is no current QA report. The step before the change commit cannot be done as the core writes it, so the PM must stop or ignore a rule of the core. Build 2 corrected the same thing in "Completion" and left these three places.
- Proposed improvement and benefit: Name the report by its purpose: "the current report of the final review", "independent review evidence", "the reviewers' evidence". Core limit 3 already gives the content of that review.
- Behavior-preservation risks: None with the defaults, because QA is always in `final`. Line 47, that only QA runs visible checks, is another matter and can stay: it names one runner and no evidence for acceptance.
- Evidence type: source observation
- Verification / measurement plan: Search the core for `QA` after the edit, and check that each hit holds under another `team` policy.
- Relationship: none

### ANALYSIS-007: The default `close` policy starts the archive only after the team merges a pull request

- Severity: warning
- Related task / requirement: 3.2; `policies` "Each policy answers the questions of its part" and "The defaults keep the rules of before the split"
- Locations: `policies/close.md:10`; `policies/delivery.md:17,42`
- Observation: `close` says "After the team merges the pull request, archive the change when the `approvals` policy allows it". With `commits.flow` `merge`, the default, there is no pull request and the team merges nothing. The older table cell for stage 6 said that the change is merged and archived, in both flows. Now no sentence gives the start of the archive in the default flow; only "after the change is merged and archived" in "The status" implies it. The sentence also binds a project whose own `delivery` policy lets the PM merge the pull request.
- Proposed improvement and benefit: "After the change is in the base branch, archive it when the `approvals` policy allows it". These are the words of the table's row for `close`. They hold for both flows and for a project's own `delivery` policy.
- Behavior-preservation risks: None. In the `pull-request` flow, the change is in the base branch when the team has merged it.
- Evidence type: source observation
- Verification / measurement plan: Read `delivery` and `close` for each flow, and look for the step after the merge.
- Relationship: none

### ANALYSIS-008: After the context is compacted, no rule tells the PM to read the policies again

- Severity: warning
- Related task / requirement: 3.4; design decision 7 and the third row of its risk table; `policies` "No standing permission before the policies are read"
- Locations: `roles/pm.md:18`; `roles/workflow.md:92`
- Observation: Before the change, the gates and the other stops were in the output style, which stays in the session. Now they are in `approvals`, a file that the PM reads once. A long session may summarize its context. The PM has then "read the policies in this session", so core limit 6 no longer holds it back, but the text may be gone. The design covers the time before the read, and assumes that the PM has the whole policy after it.
- Proposed improvement and benefit: Add one sentence to `roles/pm.md`, for example: "When the session's context was summarized, read them again before you go on". Say the same in limit 6 with "have read, and still have,". This keeps the design and closes the gap that the move opened.
- Behavior-preservation risks: None. The cost is one more read of about 7400 words after each summary.
- Evidence type: source observation for where the text lives; hypothesis for what a client keeps after a summary. No client was tested
- Verification / measurement plan: In a scratch repository, compact a session after the read, and ask the PM what it may do at gate B.
- Relationship: none

### ANALYSIS-009: The how-to gives the six limits as all that binds a policy, and the core holds more

- Severity: suggestion
- Related task / requirement: 4.2; design decision 6
- Locations: `docs/how-to.md:125-134`; `roles/workflow.md:83-92`; `roles/workflow.md:162,163,181`
- Observation: The section "What the core still binds" lists six limits. The author of a policy will also meet these rules of the core: deferring required behavior needs the user's agreement (line 162); the role that reported a finding rechecks its fix (line 163); no implementation file goes on the base branch (line 181). The design keeps all three in the core, so this is not a wrong place. But a project that writes `delivery` for work directly on its base branch, or `approvals` for a deferral without a question, learns of the conflict only when the PM reports it. Line 162 also repeats the first item of "When else to stop" (`policies/approvals.md:49`).
- Proposed improvement and benefit: Add one sentence to the how-to that says that the other rules of the workflow and the PM role bind a policy too, and name these three. No new rule is needed.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the section after the edit.
- Relationship: ANALYSIS-014 proposes to shorten the same section

### ANALYSIS-010: Two readers of front matter that already differ

- Severity: suggestion
- Related task / requirement: 1.3; design decision 9
- Locations: `scripts/crew.ps1:401-426` (`Read-AddonMeta`); `scripts/crew.ps1:429-445` (`Test-PolicyFile`)
- Observation: This is the first note of the developer. The two functions share `Get-FrontMatterLines`. Each then has its own loop over the lines, its own check for a missing key and its own check of the name. They already differ: a trial with an unknown key `readers` and a line that is not `key: value` gave no problem for a policy, and an add-on gets an error for each. The missing report does no harm today, because nothing reads another key of a policy, and the delta does not ask for it. The cost is the second copy of the rule.
- Proposed improvement and benefit: One function that takes the required keys, the optional keys, the expected name and the word for the messages. `Test-PolicyFile` then goes away, about 15 lines, and an unknown key is reported for both kinds.
- Behavior-preservation risks: The messages of the add-on check must keep their words, because tests match them. An unknown key in a policy becomes an error, which the delta does not list.
- Evidence type: measured result for the difference; source observation for the duplication
- Verification / measurement plan: `tests/Check.Tests.ps1` alone.
- Relationship: none

### ANALYSIS-011: A copy of the default `delivery` policy carries a path that only one client can use

- Severity: suggestion
- Related task / requirement: 4.2; design decision 5 (names, not paths)
- Locations: `policies/delivery.md:41`; `docs/how-to.md:116`
- Observation: The build fills `{{crew}}` with the kit folder of each client. It is the only such place in the six policies. A project that copies the file commits either the plugin's variable or `~/.crew`. In a repository that both clients use, one of them then gets a path of the other client's kit.
- Proposed improvement and benefit: Say "as the ledger format says", as `policies/approvals.md:63` does. The workflow gives the path of the format. Then a copy of any default works for both clients.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Search `policies/` for `{{crew}}`. The build test of a new policy file keeps the replacement covered.
- Relationship: none

### ANALYSIS-012: Four places still say that the PM role holds the gates, the reviews or the findings

- Severity: suggestion
- Related task / requirement: 3.4, 3.5
- Locations: `roles/pm-output-style.md` (last paragraph: the skill "loads the delegation workflow", the role "holds the delivery loop and the user's gates"); `skills/pm.codex.md:9`; `docs/how-to.md:7`; `roles/pm.md:3` (the workflow owns the detailed rules for "reviews, findings")
- Observation: These sentences describe the state before the split. The first one matters most: it is in every Claude Code session before any file is read, and it tells the PM that the gates are already in its instructions.
- Proposed improvement and benefit: Say that the skill loads the workflow and the policies, that the role holds the loop, and that the `approvals` policy holds the stops. The opening of the session then agrees with `roles/pm.md:18`.
- Behavior-preservation risks: None. `roles/pm-output-style.md` is outside the permitted paths of the brief, so the PM must add it to the assignment.
- Evidence type: source observation
- Verification / measurement plan: Search the sources for "gates" after the edit.
- Relationship: none

### ANALYSIS-013: The text of every session grew by 14 %, and part of it repeats

- Severity: suggestion
- Related task / requirement: 2.1, 3.1; design decision 7 ("stays about the same")
- Locations: `roles/workflow.md:3,53,59,72,73,76,77`; `policies/approvals.md:19,20,22,35,66`; `roles/workflow.md:10,87,88,163`; `roles/pm.md:7`; `policies/delivery.md:17,26,28,42`
- Observation: The numbers are under "Size" above. The repeats inside what the PM reads:
  - The new section says twice that each rule has one owner (lines 3 and 53). Line 59 lists the options that the table also lists. Lines 72 and 73 say only that a file answers its row. Lines 76 and 77 give the rule on one source twice.
  - `approvals` says that a push, an archive or a release waits for the user in five places.
  - "The PM writes no product code" is in the PM role, in "Planning and authorization" and in limit 1. "Only the PM marks a finding verified" is in limit 2 and in the triage section.
  - `delivery` says four times that the team merges the pull request.
- Proposed improvement and benefit: In this change, shorten only the new section, because its text is new and no moved sentence is touched: drop lines 72 and 73, drop the list of options in line 59, and join lines 76 and 77. That removes roughly 60 to 80 words (an estimate). Leave the repeats in moved text to the later work that the design names, because a change there would make the comparison of the sentences harder.
- Behavior-preservation risks: Line 59 also lists the facts that the core reads. Keep that half.
- Evidence type: measured result for the counts; estimate for the saving
- Verification / measurement plan: `wc -w` on the eight files.
- Relationship: ANALYSIS-003 and 004 remove other repeats

### ANALYSIS-014: The how-to repeats the table of the policies and the limits of the core

- Severity: suggestion
- Related task / requirement: 4.2
- Locations: `docs/how-to.md:3` ("this page does not repeat them"); `docs/how-to.md:44-61`; `docs/how-to.md:125-134`; `roles/workflow.md:51-92`
- Observation: The page now holds the three parts, the table of six rows and the six limits in nearly the same words as the workflow. The roadmap has the table a third time. A later change to a limit must reach each copy, and no check compares them. The first paragraph of the page says that it does not repeat the rules.
- Proposed improvement and benefit: Keep the table, because an author needs it to choose a policy. Replace the six limits with a pointer to "The limits of the core" in the workflow, plus the sentence of ANALYSIS-009. That leaves one copy of the limits.
- Behavior-preservation risks: An author must open a second file.
- Evidence type: source observation
- Verification / measurement plan: Read the section after the edit.
- Relationship: ANALYSIS-009

### ANALYSIS-015: Two new tests repeat others, and no test holds the six names of the kit

- Severity: suggestion
- Related task / requirement: 1.1, 1.3; `policies`, scenario "The policy files of the kit"
- Locations: `tests/Check.Tests.ps1:284,292,361,384`; `tests/Build.Tests.ps1:180,217`
- Observation:
  - "accepts the policies setting with a valid file" is one case of "accepts each of the policies of the kit".
  - "reports no warning for a setting that the project's file names" is one case of the second half of "warns about each setting of a replaced policy".
  - The build and check tests take the names from the folder and ask only for more than zero files. If one of the six files goes missing, they pass. The six names are written only in the test of the skill text, which does not look at the files.
- Proposed improvement and benefit: Remove the two repeated tests. In the build test of the policy files, compare the list of file names with the six names. Each `crew check` test starts a new PowerShell process, so the removal also saves two starts.
- Behavior-preservation risks: Two scenarios of the delta map to the removed tests. The wider tests cover both.
- Evidence type: source observation
- Verification / measurement plan: Run the two test files after the edit. Remove one policy file in a scratch copy, and see the build test fail.
- Relationship: ANALYSIS-001 asks for a test with the real default files, which can take the place of the test at line 292

## Re-verification

None. This is the first round.

## Assessment and limitations

- The split itself is sound. The unit of replacement, the place of the files, the single source and the six limits agree with the design and the deltas. The build needed one row and one folder.
- The weak point is the border between the defaults. Build 4 corrected five sentences of one kind. ANALYSIS-003 to 007 name what is left of that kind. With all six defaults in force, only ANALYSIS-007 leaves a question open. The others show when a project replaces one policy, which is the purpose of this change.
- Recommended for this change: ANALYSIS-001 to 008. Each fix is a few words or a few lines. ANALYSIS-012 is also small and is read in every session.
- The example in the how-to follows the rules for a policy, except for the sentence that it copies from the default (ANALYSIS-004).
- `design.md` differs from the build in the places that the ledger names. As assigned, this is not a finding.
- Not performed: any Pester run, a trial in a live client session, macOS, a line-by-line read of `plugin/` and `codex/`, and a comparison of the sentences (QA has it).
- Writes: this report only. The scratch folders of the trials were outside the repository and are deleted. The real settings of the clients were not read.
- Decision needed from the PM: `roles/pm-output-style.md` is outside the permitted paths of the four groups (ANALYSIS-012).
