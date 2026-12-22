# Analysis report: switchyard-fixes / 001

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code / 2.1.356 (from the ledger; not read from the client) / subagent, auto mode / claude-opus-5-6
- Date: 2026-12-22 20:20 UTC
- Change root / assignment: `openspec/changes/switchyard-fixes` / Analysis 1, final review
- Task and requirement references: tasks 1.1 to 3.2 of [tasks.md](../tasks.md); the deltas for [roles](../specs/roles/spec.md), [ledger](../specs/ledger/spec.md) and [profile](../specs/profile/spec.md)
- Scope and relevant neighboring paths: `roles/`, `templates/`, `docs/ledger.md`, `docs/profile-example.md`, `plugin/`, `codex/`
- Baseline commit: `6dc48c2`
- Implementation identity: HEAD `e229a34a8dfae5aa258d107f9e8e99b8e48a2d77`; 26 modified files, no untracked file; tracked diff SHA-256 `eaa6b3fa19e78726473d916d8a707c1e9f0ab24355ce6e6cec15c1094b1a5783`. Summary: `head=e229a34 baseline=6dc48c2 files=26 diff=eaa6b3fa19e7 untracked=0/e3b0c44298fc`
- Before/after identity: equal. The summary line and the diff hash are the same before and after. No unexpected edit.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." | Passed |
| Build tests | `Invoke-Pester -Path tests/Build.Tests.ps1` | 19 passed, 0 failed | Passed. No `testResults.xml` was left |
| Full Pester suite | none | QA runs it | Not performed, by assignment |
| Contradictions | Read all changed source files in full, and compared each new rule with the older text | ANALYSIS-001 to ANALYSIS-004 | Source inspection. No agent run was watched |
| Repeated rules | Compared each rule in the files that one reader gets | ANALYSIS-006 | Source inspection |
| Ownership of `pm.md` and `workflow.md` | Compared the new sections with the first paragraph of each file | What to work on and when to stop is in `pm.md`. Assignment, checks, worktrees and commits are in `workflow.md` | The split holds, except stage 5 (ANALYSIS-001) |
| Both clients | Read both PM skills and searched the agent files | The PM in each client reads `pm.md` and `workflow.md`. All 4 Claude Code agent files and all 4 Codex role files have "Checks and windows" | Passed by inspection. No Codex run |
| Entry names | Search for "Slow suite", "Visible checks", "Interface tests" | The template, the example and the roles use the same three names | Passed |
| A profile with neither entry | Traced the rules for such a profile | Slow suite: no change. Visible checks: the behavior changes | ANALYSIS-002 |
| Size | `wc -w` at `6dc48c2` and at the target | See the next table | Measured in words, not in tokens |

| File | Words before | Words after | Reader |
| --- | --- | --- | --- |
| `roles/pm.md` | 1269 | 1562 | PM, each session |
| `roles/workflow.md` | 3464 | 4097 | PM, each session |
| `roles/contract.md` | 885 | 972 | Each specialist, each run |
| `roles/developer.md` | 341 | 374 | Developer, each run |
| `roles/qa.md` | 1059 | 1126 | QA, each run |
| `docs/ledger.md` | 1580 | 1774 | PM, when needed |
| `templates/profile.md` | 1747 | 1962 | The author of a profile |

The PM's text grew by 926 words (20%). A specialist's text grew by 87 to 154 words.

## Findings

### ANALYSIS-001: Stage 5 tells the PM to look at the running app, and the headless rule forbids it for a desktop app

- Severity: warning
- Related task / requirement: 1.1, 1.2; "Tests and checks run headless", "Visible checks need the user's word"
- Locations: `roles/pm.md:31`; `roles/workflow.md:45-46`
- Observation: Stage 5 is finished only when "the PM has looked at the result: the running app where there is one". The new rule says that the PM opens no visible window, "also when you look at the running app". It also says that only QA runs visible checks. So the PM has no permitted way to look at an app that has only a real window. The PM must break one rule, or it cannot finish stage 5. Switchyard and the template's own example are desktop apps.
- Proposed improvement and benefit: Change the condition in stage 5, which owns it: "the running app where it can run with no window, and QA's evidence where it cannot". Then remove "This holds also when you look at the running app." from `roles/workflow.md:45`. The size stays about the same.
- Behavior-preservation risks: The PM relies on QA's evidence for a real window. The user's own trial at gate B stays.
- Evidence type: source observation
- Verification / measurement plan: Read stage 5 and "Headless and visible checks" together for a desktop app. One path must satisfy both.
- Relationship: none

### ANALYSIS-002: A window check that an older profile lists elsewhere can no longer run, and the PM may not ask

- Severity: warning
- Related task / requirement: 1.1, 3.1; "Visible checks need the user's word"; design, "a project that uses none of the new options sees no change"
- Locations: `roles/workflow.md:46`; `roles/contract.md:13`
- Observation: The workflow defines a visible check as one that the "Visible checks" entry lists. For all others it says "do not run them and do not ask". The contract then forbids the window. Switchyard's profile at `1e48e47` has its smoke test and its real-window check under "Tests", and lists them in `platforms` as checks that must run. For that profile, these checks were run before and now have no permitted path. The first run can also open the window without a question, because nothing marks the check as visible. The design accepts a report and a move of the entry. It does not say that a required check stops until then.
- Proposed improvement and benefit: Define the check by what it does: "A visible check must open a window. The profile lists it under "Visible checks". When a profile lists one in another place, treat it in the same way and propose to move it." This adds about 20 words. The requirement behind it is that existing profiles stay valid.
- Behavior-preservation risks: The PM must see from the profile's text that a check opens a window. For both Switchyard checks the text says so. A window that nobody expected stays under the existing rule.
- Evidence type: source observation, with the profile read by `git show`
- Verification / measurement plan: Trace the smoke test of Switchyard's profile at `1e48e47` through the rules. The PM must ask, and QA must run it after a yes.
- Relationship: none. For the slow suite, a profile with no entry behaves as before.

### ANALYSIS-003: The exception for commits on the base branch is too narrow for the PM's own records

- Severity: warning
- Related task / requirement: 1.1; "No uncommitted PM records in the main checkout"
- Locations: `roles/workflow.md:159` ("Only a closing record ... goes there"), `roles/workflow.md:161`; `roles/pm.md:12`, `roles/pm.md:33`
- Observation: The new text requires that no record is uncommitted at a stop. It permits only "a closing record that you write after the merge" on the base branch. Two normal records have no permitted place:
  - A wish of the user when no change is open. `roles/pm.md:12` says to write it in the roadmap "as soon as they say it". There is no change branch then. Commit `6dc48c2` of this repository is a roadmap commit on `main`.
  - The archive after the merge. It moves the change folder and also edits `openspec/specs/`. The list of records in line 161 does not name the main specs. Commit `2b31366` is an archive commit on `main` with four such files.

  A PM that follows the words exactly either leaves these files uncommitted, which is the gap that this change closes, or breaks the base branch rule.
- Proposed improvement and benefit: Replace the sentence with: "With `commits.flow` `merge`, records that have no open change branch go there: a roadmap note between changes, a closing record, and the archive with its main specs." The second half of the old sentence can go (see ANALYSIS-006), so the net growth is about 10 words.
- Behavior-preservation risks: Implementation files must stay off the base branch. The word "records" keeps that. The `pull-request` flow stays the known limit that the ledger records.
- Evidence type: source observation, and Git history of this repository
- Verification / measurement plan: Trace both cases from the text to a permitted commit.
- Relationship: none

### ANALYSIS-004: The template's example puts a check of the real app under "Tests"

- Severity: warning
- Related task / requirement: 3.1; "Test commands are headless", scenario "A smoke test of the real window"
- Locations: `templates/profile.md:91`, against `templates/profile.md:13`, `:24`, `:40` and `:84`
- Observation: Recipe Shelf is a desktop app with a real window. Its example check for QA is "add a recipe, close the app, open it again, and find the recipe". That opens the window. The text above it says that visible checks belong in "Commands". Authors copy this example, and WorkLog is the next one. A profile made from it gives QA a check that the contract forbids and that the PM may not ask for (ANALYSIS-002).
- Proposed improvement and benefit: Move this check to "Visible checks" in the example, or make it headless, for example "add a recipe through the local server with no window, start it again, and find the recipe". The size stays the same.
- Behavior-preservation risks: `tests/Check.Tests.ps1` reads the headings and the settings of the template. This edit changes neither.
- Evidence type: source observation. The example app is invented, so "opens the window" is read from its description.
- Verification / measurement plan: Read the example against lines 24 and 84. Run the template test of `tests/Check.Tests.ps1`.
- Relationship: same cause as ANALYSIS-002, but a separate file and fix

### ANALYSIS-005: The slow suite runs on every review target, also when the change cannot affect it

- Severity: suggestion
- Related task / requirement: 1.1; "The slow suite runs once per review target"
- Locations: `roles/workflow.md:38`
- Observation: The PM names the suite in each assignment of its role. Only the recheck has a condition ("when the fix can affect it"). With the default `review` setting, QA reviews each group and the finished change, and each one is a target. A change with four groups can thus run a suite of 10 minutes five times. A change with no interface work also runs it. Visible checks have a condition for the kind of change, and the slow suite has none.
- Proposed improvement and benefit: Use one condition for all targets, in place of the last sentence: "Name it only for a target that can affect it, a recheck included." This is shorter than the current text. For a change with groups, the PM can also keep the suite for the final target.
- Behavior-preservation risks: The PM can judge the effect wrongly. The delta says "once per review target", so the PM must decide if this needs a change of the delta.
- Evidence type: source observation. The run count is arithmetic, not a measurement.
- Verification / measurement plan: Count the slow suite rows in the ledger of the next Switchyard change.
- Relationship: none

### ANALYSIS-006: About 150 words repeat a rule that the same reader already has

- Severity: suggestion
- Related task / requirement: 1.1, 1.2, 3.1; the check of task 1.1, "no rule is written twice except the short form"
- Locations: the table below
- Observation: Each text below repeats a rule that its reader gets from another place.

| Location | Text that can go | Words | Where the rule stays |
| --- | --- | --- | --- |
| `roles/workflow.md:46` | "all together, one after the other, once for each review target," | 11 | `roles/qa.md:24`; QA does the run |
| `roles/workflow.md:48` | The whole bullet | 21 | `roles/qa.md:22` for the mark; `roles/pm.md:75` ("what is not verified") for gate B |
| `roles/workflow.md:49` | "The user's own trial at gate B is not a check of an agent." | 14 | The rules name only agents |
| `roles/workflow.md:37` | "This covers the slow suite too." | 6 | Line 38: only one role runs it |
| `roles/workflow.md:89` | "A change that does not need the earlier one starts from the base branch." | 14 | Line 88, and "One exception" |
| `roles/workflow.md:159` | "commit it before you stop, and push it only with the user's approval" | 13 | Line 161, and "Push and publication need separate user authorization" |
| `roles/qa.md:24` | "only when your assignment says that the user allowed them", and the last sentence | 24 | `roles/contract.md:13`, in the same prompt; `roles/qa.md:22` |
| `roles/pm.md:61` | The last sentence, a pointer | 17 | `roles/workflow.md:89`, which the PM also reads in full |
| `roles/pm.md:63` | The last sentence | 13 | `docs/ledger.md:70` |
| `templates/profile.md:23` | "A suite that is too slow for each developer run." and "The developer does not run the whole suite." | 18 | Line 22, and `roles/developer.md:27` |

- Proposed improvement and benefit: Remove these texts. That is 151 words, of which 133 are in text that an agent reads in each session or run. Then there is one place to change for each rule.
- Behavior-preservation risks: Low. If `roles/workflow.md:47` is edited in the same pass, let it say that the assignment also names the permission in unattended work. QA runs a visible check only when its assignment says that the user allowed it, and line 47 asks for this only after a question. If line 37 loses its sentence and a profile names a role other than QA for the slow suite, QA's tests and that suite can run at the same time in one checkout. Keep the sentence if that case matters.
- Evidence type: measured word count; source observation for the rest
- Verification / measurement plan: Run the build and `build.ps1 -Verify`. Map each scenario of the `roles` delta to a sentence again.
- Relationship: none

### ANALYSIS-007: "Record the user's exact words in the ledger" does not say which ledger

- Severity: suggestion
- Related task / requirement: 1.2, 2.1; ledger delta, scenario "A plan approved overnight"
- Locations: `roles/pm.md:54`
- Observation: The user can name two changes, and each change has its own ledger. When the user speaks, the second change often has no folder. The delta wants the user's words in User decisions of the change whose plan was approved. The text can be read as one ledger only. After an interruption, a session that resumes the second change would then find an approval with no source.
- Proposed improvement and benefit: Write "in the ledger of each named change". This adds 4 words.
- Behavior-preservation risks: none
- Evidence type: source observation
- Verification / measurement plan: Read the sentence against the ledger delta.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| none | | | First analysis of this change |

## Assessment and limitations

- The structure is sound. Each new subject has one owner, both clients get each rule, and the generated files are current. The new sections `When the user is away` and `The loop` agree with each other.
- Four warnings are rules that contradict each other or have no permitted path. Each fix is one or two sentences. ANALYSIS-001, 002 and 004 are one theme: the headless rule was added, and three older texts about the running app were not brought into line.
- With ANALYSIS-006, the four fixes can land with less text than the target has now.
- The code analyzer judged by reading. No agent run, no Codex run and no visible check was performed. There is no performance measurement; the count in ANALYSIS-005 is arithmetic.
- Crew has no `.agents/profile.md`, so there was no "Scope of robustness" section to rate against. The brief and the design were used.
- Decision for the PM: whether ANALYSIS-001 to 004 break agreed acceptance and get a fix round, and whether ANALYSIS-005 needs a change of the delta.
- Writes: only this report. No unexpected edit was seen.
