# Analysis report: lighter-context / Analysis 1

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-19 22:33 UTC
- Change root / assignment: `openspec/changes/lighter-context` / Analysis 1 (milestone), group 1
- Task and requirement references: tasks 1.1-1.7; `specs/roles/spec.md` (brief, hand-backs, git safety, code areas, screenshots, report fallback)
- Scope and relevant neighboring paths: `roles/`, `templates/`, `scripts/crew.ps1`, `tests/`, `docs/how-to.md`, `docs/profile-example.md`, `docs/ledger.md`, generated `plugin/` and `codex/`
- Baseline commit: `5d4ac1b`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 5d4ac1b -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md plugin codex` -> `head=5d4ac1b baseline=5d4ac1b files=32 diff=793c9195ceae untracked=3/e326d65f5648`
- Before/after identity: the same summary line after the analysis. No unexpected change.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Contradictions | Read the diff of all sources against `5d4ac1b`; read `roles/contract.md`, `roles/workflow.md`, `roles/pm.md`, `roles/qa.md`, `roles/developer.md`, `roles/code-analyzer.md`, `docs/how-to.md`, the templates | ANALYSIS-001, -002, -006, -009 | 4 findings |
| Copies of one rule | Search of `roles/`, `templates/`, `docs/` for the brief, hand-back, screenshot and plain-words rules | ANALYSIS-004, -005, -006, -007, -010 | 5 findings |
| Fields that no one supplies | Compared the workflow's assignment table, `templates/brief.md`, the role intros and this change's `brief.md` | ANALYSIS-002, -008 | The kit folder: this change's brief adds a "Kit folder" line that the template lacks. Not a finding: Claude Code replaces `${CLAUDE_PLUGIN_ROOT}` in agent bodies (`docs/how-to.md:90`) and Codex gets `{{crew}}` from the build, so only Crew's own repository, which does not load the plugin, needs it |
| Context size | Word counts at `5d4ac1b` and now | `roles/contract.md` 590 -> 776; `roles/workflow.md` 2179 -> 2350; `docs/how-to.md` 1309 -> 1441; `plugin/agents/developer.md` 939 -> 1125; `plugin/agents/qa.md` 1619 -> 1868; new `templates/brief.md` 196 | Each agent file grows by about 190-250 words. The saving is in each assignment, not in the fixed text. ANALYSIS-004 to -007, -010 and -011 remove about 150-200 words |
| Old text documents | Search for `docs/how-to.md` "Known client restrictions" order | ANALYSIS-003 | 1 finding |
| Git safety | Search of `roles/` and `scripts/` for `git stash`, `reset`, `checkout`, `restore`, `clean`, `switch`, `rebase`, `worktree` | Only `roles/contract.md:14`. No role or script tells a specialist to run one. The workflow lets the PM create the second worktree, which agrees with the contract | No finding |
| Build and tests | `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `Invoke-Pester -Path tests` | "Up to date: 34 generated files."; 73 passed, 0 failed (Windows) | Passed. `Check.Tests.ps1:214` loops over the `templates/` folder, so it covers `brief` |
| Performance | Not applicable | Text change | Not performed |

## Findings

### ANALYSIS-001: The report-write fallback breaks the 15-line hand-back

- Severity: warning
- Related task / requirement: 1.1, 1.3; "Hand-backs are short and in plain words", "Every failed report write has a fallback"
- Locations: `roles/contract.md:25`, `roles/contract.md:50`, `roles/contract.md:54`
- Observation: "Plain words" says "A hand-back has at most 15 lines, the return block included", and "Return" says "at most 15 lines in all". "Report write fallback" says "Return the full report text in your final response". A report is far longer than 15 lines. A role that follows one rule breaks the other, and a role that obeys the limit can cut the report it must return.
- Proposed improvement and benefit: Add one exception in one place, for example at the end of "Report write fallback": "The report text does not count in the 15 lines." The two SHALL rules then agree.
- Behavior-preservation risks: None. The fallback stays as it is.
- Evidence type: source observation
- Verification / measurement plan: Read the contract. Each rule must hold together with the other.
- Relationship: none

### ANALYSIS-002: A screenshot for a finding has no reserved name and the template says to omit its link

- Severity: suggestion
- Related task / requirement: 1.6; "Screenshots follow the profile"
- Locations: `roles/qa.md:10`, `roles/qa.md:15`, `roles/qa.md:22`, `templates/qa-report.md:24`
- Observation: When the profile says `none`, `roles/qa.md:22` lets QA "take a screenshot only when a finding needs one as evidence". But QA may save screenshots only "with reserved names" (`roles/qa.md:15`), and a PM that reads `none` has no reason to reserve a name. Also `templates/qa-report.md:24` says "when it asks for none, omit the links", so the screenshot of a finding gets no link.
- Proposed improvement and benefit: In the template, say "omit the links, except for a screenshot that a finding needs". In the workflow or in `roles/qa.md`, make the report number the reserved prefix (as the layout already shows, `qa-001-<scenario>.png`), so a screenshot for a finding always has a name.
- Behavior-preservation risks: None for projects that ask for screenshots.
- Evidence type: source observation
- Verification / measurement plan: Walk through the scenario "A project with no screenshots" with the QA role and the template.
- Relationship: none

### ANALYSIS-003: "Known client restrictions": "the first two" now points to the wrong items

- Severity: suggestion
- Related task / requirement: 1.3
- Locations: `docs/how-to.md:80`, `docs/how-to.md:83`
- Observation: Line 80 says "The first two were observed in another project". The new item is now second, so the Codex 0.164.0 item drops out of "the first two". The new item also has no client, version or mode, which the workflow's evidence rule for a restriction asks for (`roles/workflow.md`, "Accept a client restriction only with evidence ...").
- Proposed improvement and benefit: Put the new sentence into the first item, after the refusal message, and name its source: for example "It also fails at times with no refusal message (reported by the user; versions not recorded)." The list order stays correct and the list is one item shorter.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the section.
- Relationship: none

### ANALYSIS-004: The how-to repeats the workflow's rules, and its copy already differs

- Severity: suggestion
- Related task / requirement: 1.7
- Locations: `docs/how-to.md:3`, `docs/how-to.md:35-37`
- Observation: Line 3 says "The rules are in the kit's role and workflow files, and this page does not repeat them." The new section lists the brief's contents, what each assignment gives, and the 15-line hand-back: copies of `roles/workflow.md:16-29` and `roles/contract.md:25`. The copy already differs: it says an assignment gives "only the task IDs, the review target, the reserved IDs and report paths, and the limits of that run", but the workflow table also asks for acceptance, the model, the return block and, for a project's role, the contract path.
- Proposed improvement and benefit: Keep two sentences: the PM writes `brief.md` at the plan stage and you see it at gate A; the fields are in "Assignment and reservation" of `roles/workflow.md`. About 70 words fewer, and no second list to keep in step.
- Behavior-preservation risks: None. The workflow keeps the rule.
- Evidence type: source observation
- Verification / measurement plan: Search `docs/how-to.md` for "15 lines" and for the field list.
- Relationship: none

### ANALYSIS-005: The brief's rules are in three places, and every specialist reads the PM's part

- Severity: suggestion
- Related task / requirement: 1.4, 1.5
- Locations: `roles/workflow.md:16`, `templates/brief.md:3`, `openspec/changes/lighter-context/brief.md:3`
- Observation: `roles/workflow.md:16` lists the brief's contents, which the template's headings already define, and says "Update it when the plan changes". `templates/brief.md:3` says the same ("The PM writes this file at stage 1 ... updates it when the plan changes ... Keep it to about 30 lines"). That line is copied into each brief, as in this change's brief, so every specialist reads instructions for the PM in each run.
- Proposed improvement and benefit: In the workflow, keep "Write `brief.md` from the template before the first assignment, keep it to about 30 lines, and update it when the plan changes." Drop the content list. In the template, keep only what a specialist needs: "Every assignment names this file. Where an assignment differs from the brief, the assignment wins."
- Behavior-preservation risks: The spec's list of brief contents must stay checkable; the template headings hold it.
- Evidence type: source observation
- Verification / measurement plan: Check each item of the spec's brief list against the template headings.
- Relationship: ANALYSIS-004 (same rule, another copy)

### ANALYSIS-006: "Return" repeats "Plain words" and still sends details to the handoff

- Severity: suggestion
- Related task / requirement: 1.1
- Locations: `roles/contract.md:25`, `roles/contract.md:54`
- Observation: Line 54 repeats line 25 ("Start with the result", "at most 15 lines"). Task 1.1 asks that the contract hold the rules once. Line 54 also says "Keep details in the handoff or the report", but line 25 says "Put details in the report, or in the files you changed", because the hand-back is short. The contract now uses two words, "handoff" and "hand-back", for one thing, which its own rule "Use the same word for the same thing" forbids.
- Proposed improvement and benefit: Make line 54 "Follow 'Plain words'. End with this block." Use one word, "hand-back" or "handoff", in the contract.
- Behavior-preservation risks: Other files use "handoff" (`roles/developer.md:17`, `roles/pm.md:24`, `roles/workflow.md:36`). If the contract keeps "hand-back", those stay as they are and mean the same thing only if the contract says so; "handoff" everywhere is the smaller edit.
- Evidence type: source observation
- Verification / measurement plan: Search the contract for "15 lines" and "handoff".
- Relationship: none

### ANALYSIS-007: "Commit messages" in the contract is for no specialist; the PM's plain-words rule is in two files

- Severity: suggestion
- Related task / requirement: 1.1, 1.5
- Locations: `roles/contract.md:12`, `roles/contract.md:19`, `roles/workflow.md:10`, `roles/pm.md:48`
- Observation: `roles/contract.md:19` tells specialists to write "commit messages" in plain words, but `roles/contract.md:12` says they never commit. The PM's commit messages are already in `roles/workflow.md:10`. That line also names "reports to the user", which `roles/pm.md:48` already covers with "Use plain words".
- Proposed improvement and benefit: Drop "and commit messages" from the contract. Drop "reports to the user" from the workflow line, or the sentence in `pm.md`.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the three lines.
- Relationship: none

### ANALYSIS-008: The specialists' role text does not name the brief

- Severity: suggestion
- Related task / requirement: 1.5; "Roles name the active skill and the profile"
- Locations: `roles/developer.md:10`, `roles/qa.md:10`, `roles/code-analyzer.md:12`
- Observation: Each intro still says "Your assignment names the change root, ... permitted paths", but these now come from the brief. No specialist file says that a brief exists or that the assignment wins over it. A specialist that gets a short assignment can think that it is incomplete, and a PM that reads the role text can keep restating these fields in each assignment, which works against the change's goal.
- Proposed improvement and benefit: Change each intro to "Your assignment and the change brief it names give ...". One short phrase in three files.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the three intros and the generated agent files after the build.
- Relationship: none

### ANALYSIS-009: Stage 5 now always asks for the running app

- Severity: suggestion
- Related task / requirement: 1.6
- Locations: `roles/pm.md:27`
- Observation: Before: "has looked at the running app or its screenshots". Now: "has looked at the running app, and at the screenshots when ...". Screenshots no longer replace the running app. A project with no app, such as Crew, or a system that the PM cannot use (this machine has no macOS), cannot meet the condition literally. The design (decision 3) does not ask for this change.
- Proposed improvement and benefit: "has looked at the result: the running app where there is one, and the screenshots when the profile's 'Tests' section asks for them".
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read the stage row against the spec scenario for screenshots.
- Relationship: none

### ANALYSIS-010: The screenshot rule is in four files

- Severity: suggestion
- Related task / requirement: 1.6
- Locations: `roles/qa.md:15`, `roles/qa.md:22`, `templates/profile.md:76`, `templates/qa-report.md:24`
- Observation: `roles/qa.md:22` repeats the folder and the reserved names of `roles/qa.md:15`. `templates/profile.md:76` repeats QA's rule for `none` ("QA then takes a screenshot only when a finding needs one as evidence"), and each project's profile copies that template. `templates/qa-report.md:24` restates the profile rule again (and differs, ANALYSIS-002).
- Proposed improvement and benefit: Keep the rule in `roles/qa.md:22` only, without the folder and names. The profile item says only what to write; the template says only the link form.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Search `roles/` and `templates/` for "screenshot".
- Relationship: ANALYSIS-002

### ANALYSIS-011: The assignment asks for the full identity output

- Severity: suggestion
- Related task / requirement: 1.5 (short assignments)
- Locations: `roles/workflow.md:25`, `roles/workflow.md:46`
- Observation: The table asks for "the output of `review-identity.ps1`", and line 46 says "Record its output in the assignment". The output has one hash line for each file (32 here). The contract asks the developer only for the summary line, and each reviewer runs the command itself before and after. This assignment gave the command and the summary line, which was enough.
- Proposed improvement and benefit: Ask for the command and its summary line. The assignment stays inside a screen.
- Behavior-preservation risks: The reviewer compares its own full output with the summary line; a hash mismatch still shows in the summary.
- Evidence type: source observation
- Verification / measurement plan: Read the two lines.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| none | | | |

## Assessment and limitations

Group 1 does what tasks 1.1-1.7 ask. The build is current and all 73 Pester tests pass on Windows. The git-safety list and the code-area rules are each in one place and agree with the workflow.

One real contradiction needs a fix: ANALYSIS-001, the fallback report against the 15-line limit. The other findings are copies of rules and small gaps. Fixing ANALYSIS-004 to -007, -010 and -011 makes the fixed text about 150-200 words shorter, which serves the goal of the change.

Not covered: the generated `plugin/` and `codex/` files were checked only through `build.ps1 -Verify`. No run with a real assignment was tried. The orchestrator owns triage and ledger status.
