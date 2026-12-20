# Analysis report: addons / 003

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-20 10:19 UTC
- Change root / assignment: `openspec/changes/addons` / milestone review of task groups 2 and 3 and of the final target; recheck of ANALYSIS-010, ANALYSIS-021, ANALYSIS-022, ANALYSIS-023
- Task and requirement references: tasks 2.1-2.4 and 3.1-3.3 ([tasks.md](../tasks.md)); design decisions 1-7 ([design.md](../design.md)); spec deltas in [specs/](../specs/)
- Scope and relevant neighboring paths: `roles/bug-hunter.md`, `templates/bug-hunt-report.md`, `addons/`, `scripts/build.ps1`, `scripts/crew.ps1`, `tests/`, `docs/how-to.md`, and the whole diff from `f3af746` (`roles/`, `templates/`, `README.md`, the docs). Generated copies in `plugin/` and `codex/` checked through the build's verify mode.
- Baseline commit: `f3af746`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f3af746 -Paths roles templates addons scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md README.md plugin codex` -> `head=f3af746 baseline=f3af746 files=53 diff=acaf44eb133b untracked=12/eba9481430f7`
- Before/after identity: the same command before and after the analysis gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md) (ANALYSIS-010), [analysis-002.md](analysis-002.md) (ANALYSIS-021, 022, 023)

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Script diff | `git diff f3af746 -- scripts/build.ps1 scripts/crew.ps1` | `build.ps1`: one `$CopyTable` row, one generated folder, and the wildcard loop now accepts a wildcard folder. `crew.ps1`: new tables, `Read-AddonMeta`, `Test-Addons`, old-key messages in `Test-Keys` | Read in full. The build change replaces one mechanism; it adds none |
| Front matter readers | Compare `crew.ps1:209-235` (`Read-AddonMeta`) with `build.ps1:71-93` (`Read-Document`) | The same line regex and the same required, unknown and name checks. The build also refuses a repeated key; `crew.ps1` keeps the last value. `crew.ps1` ships as `bin/crew.ps1`; `build.ps1` does not ship, so one shared reader needs a new kit file | Accepted as a copy across a shipped and a repository-only script. The repeated-key difference is too small for a finding |
| Settings key checks | Read `crew.ps1:78-85`, `:191-197`, `:283-286` | `review` is in `$EntryKeys`, is skipped in the generic loop at `:193`, and gets its own object and key check at `:285-286`. `commits`, also one object, goes through the generic loop | ANALYSIS-032 |
| Name checks | Read `crew.ps1:244`, `:676-679`, `:694-709`; trial below | The add-on name check is inside `Test-Addons`, which runs only when the settings parse. The role, skill and template name checks are in `Invoke-Check` | ANALYSIS-031 |
| Name check without a profile | Disposable trial in a temporary folder outside the repository: `.agents/addons/azure/addon.md` and `.claude/agents/qa.md`, no profile; `pwsh -NoProfile -File scripts/crew.ps1 check <trial>` | Reported: no profile; `.claude/agents/qa.md` uses a Crew role name. Not reported: `.agents/addons/azure` uses a Crew add-on name | Measured. ANALYSIS-031 |
| Add-on rules against the workflow and the contract | Read `addons/*/addon.md` against `roles/workflow.md:63`, `:73`, `:102` and `roles/contract.md` "Committable content hygiene" | `addons/bug-hunter/addon.md:12`, `:13`, `:14` and `addons/azure/addon.md:16` restate base rules | ANALYSIS-033, ANALYSIS-034 |
| Bug hunter against QA and the analyzer | `Select-String` of shared role sentences in `roles/*.md` | Four reviewer rules are in `roles/bug-hunter.md`, `roles/code-analyzer.md` and (three of them) `roles/qa.md`. The bug hunter's scope overlaps QA's "Errors, invalid input, parsers and environment" heuristic | ANALYSIS-035, ANALYSIS-036 |
| Fixed lists of specialists and templates | `grep` of "developer, QA, code analyzer" and of the report templates in `roles/`, `README.md` | `roles/workflow.md:3`, `:73`; `README.md:14-20` | ANALYSIS-037 |
| Tests | Read `tests/Build.Tests.ps1`, `tests/Install.Tests.ps1`, `tests/Check.Tests.ps1` diffs against the existing tests | Three verify-after-edit Build tests on one compare; two install tests on one recursive copy; two Check tests on an empty `groups` | ANALYSIS-038 |
| Bug hunt report template | Compare with `templates/analysis-report.md` | Same frame; Trigger, Effect, Prevention and a Notes section replace Observation and Proposed improvement | Matches task 2.2. Not a finding |
| Crew add-on list | `grep` of `bug-hunter` and `azure` in `README.md`, `templates/`, `docs/`, `roles/` | Crew's add-on names only in `docs/how-to.md`; `templates/profile.md:125` names "Azure" only as an example section | ANALYSIS-011 still holds after group 2 |
| Generated files | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 42 generated files.` | Passed |
| Pester | Not run | QA runs it on the same target | Not performed |
| Performance | Inspection | `crew check` reads a few small files. The build adds two copies | Not applicable |

## Findings

### ANALYSIS-031: The add-on name check is in a second place, and it does not run without a profile

- Severity: suggestion
- Related task / requirement: 3.2; design decision 5 ("a project add-on with a Crew add-on name or the `crew` prefix")
- Locations: `scripts/crew.ps1:244` (`Test-Shadow 'addon'` inside `Test-Addons`), `scripts/crew.ps1:679` (`Test-Addons` runs only when the settings parse), `scripts/crew.ps1:694`, `:704`, `:708` (the other `Test-Shadow` calls in `Invoke-Check`)
- Observation: Roles, skills and templates get their name check in `Invoke-Check`, with or without a profile. The test "reports a shadowed role even when there is no profile" covers that. Add-ons get their name check inside `Test-Addons`, so a repository with no profile or a json block that does not parse gets no add-on name check. The trial in "Analysis performed" shows it: `qa.md` is reported, `.agents/addons/azure` is not.
- Proposed improvement and benefit: Move line 244 to `Invoke-Check`, next to the skill and template checks: `foreach ($dir in Get-Folders '.agents/addons') { Test-Shadow 'addon' $dir.Name ".agents/addons/$($dir.Name)" }`. All name checks are then in one place and act the same. About 1 line moved.
- Behavior-preservation risks: None. The message is the same. With a profile, the output is the same.
- Evidence type: measured result (trial) and source observation
- Verification / measurement plan: Run the trial again: the output names `.agents/addons/azure`. The test "reports a project add-on with a Crew add-on name or the crew prefix" still passes.
- Relationship: none

### ANALYSIS-032: The `review` object gets its own key check, while `commits` uses the generic one

- Severity: suggestion
- Related task / requirement: 3.2; design decision 5
- Locations: `scripts/crew.ps1:78-85` (`$EntryKeys` holds `review`), `:193` (the generic loop skips `review`), `:285-286` (an own object check and `Test-Keys` call in `Test-Addons`); `scripts/crew.ps1:159`, `:190`, `:676-677` (`$script:ProfileHeadings` and `$script:Settings` carry results out of `Read-Profile`); `:256` and `:290` (the same "list of strings" expression twice)
- Observation: The generic loop at `:191-197` already checks a single object: `commits` is one object, and `@($settings['commits'])` gives one entry. `review` is the same shape, but the loop skips it and `Test-Addons` repeats the object and key checks. That is two mechanisms for one job. In addition, `Read-Profile` returns the registered names and passes the settings and headings through two script variables, which `Invoke-Check` must reset. The list check for `addons`, `review.groups` and `review.final` is one long expression written twice.
- Proposed improvement and benefit: Remove `$key -eq 'review' -or` from `:193`. In `Test-Addons`, keep only `if ($review -isnot [System.Collections.IDictionary]) { return }`, since `Read-Profile` already reported it. Optional, in the same edit: let `Read-Profile` return one object (names, settings, headings) instead of the two script variables, and put the list check in a small helper. Removes about 3 lines and one special case.
- Behavior-preservation risks: The messages for `review` change from "The setting 'review' ..." to "An entry of 'review' ...", the words used for `commits`. The test "reports an unknown reviewer, a final without qa, a bad fixRounds and an unknown review key" matches the old words and needs the new ones.
- Evidence type: source observation
- Verification / measurement plan: `Invoke-Pester -Path tests/Check.Tests.ps1` passes after the test update; `grep -n "'review'" scripts/crew.ps1` shows no special case in `Read-Profile`.
- Relationship: none

### ANALYSIS-033: The bug hunter add-on restates three rules of the workflow and the role

- Severity: suggestion
- Related task / requirement: 2.3 ("neither file restates a rule of the contract or the workflow"); design decision 6
- Locations: `addons/bug-hunter/addon.md:12` against `roles/workflow.md:63`; `addons/bug-hunter/addon.md:14` against `roles/workflow.md:102`; `addons/bug-hunter/addon.md:13` ("give it the bug hunt report template") against `roles/bug-hunter.md:13`
- Observation: Line 12, "Start the bug hunter only where the `review` setting names it", is the workflow's rule "Start the role that an add-on turns on only when that add-on is on, and only where the `review` setting names it". Line 14, "The bug hunter rechecks its own findings", is the workflow's "The role that reported a finding rechecks its fix, whatever the `review` setting says". The template is already named in the bug hunter's own role text, so the PM need not give it. The parts that only this add-on can say are: the final target is the cheapest place, the `BUG-` prefix, and the triage of notes.
- Proposed improvement and benefit: Reduce the rules to three bullets: "The final target is the cheapest place for the bug hunter in the `review` setting." "Reserve `BUG-` finding IDs for it." "A note in its report is not a finding. Triage a note as no action, unless the user asks for one." Meets task 2.3's acceptance, and a later change of the workflow rule needs no add-on edit. Removes about 2 lines.
- Behavior-preservation risks: None. The workflow rules apply to every add-on role.
- Evidence type: source observation
- Verification / measurement plan: Read `addons/bug-hunter/addon.md`; no bullet matches a sentence of `roles/workflow.md` or `roles/bug-hunter.md`. `build.ps1 -Verify` passes after the build.
- Relationship: none

### ANALYSIS-034: The Azure add-on restates the contract's hygiene rule

- Severity: suggestion
- Related task / requirement: 2.3 ("neither file restates a rule of the contract or the workflow"); design decision 7 ("under the role contract's hygiene rules")
- Locations: `addons/azure/addon.md:16` ("A committed file quotes only a short excerpt with no secrets and no personal data."); `roles/contract.md`, "Committable content hygiene"
- Observation: "No secrets and no personal data" in a committed file is the contract's hygiene rule, which every reader of the add-on already has. The new rules are: raw output stays in a temporary folder outside the repository, and a committed file quotes only a short excerpt.
- Proposed improvement and benefit: "A committed file quotes only a short excerpt, under the hygiene rules of the role contract." Meets task 2.3's acceptance, as the design words it.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Read `addons/azure/addon.md:16`.
- Relationship: none

### ANALYSIS-035: Four reviewer rules are copied into each reviewer role, and a project's reviewer gets none of them

- Severity: suggestion
- Related task / requirement: 2.1; design decision 6
- Locations: `roles/bug-hunter.md:27-30`, `roles/code-analyzer.md:33-37`, `roles/qa.md:24` and `:27-29`
- Observation: These rules are in the bug hunter and the analyzer, and three of them are in QA too: write a report even with no findings; in a recheck verify only the assigned IDs plus regression; record client, version, mode and the resolved model ID; recheck in a new report, earlier reports are immutable, use relative links, do not close a finding yourself. The bug hunter adds the third copy. A role that the profile registers as a reviewer reads only the contract, so it gets none of these rules. The contract already has one section for roles that write a report ("Report write fallback").
- Proposed improvement and benefit: Add a short section "Reviewers" to `roles/contract.md` with the four rules, and remove them from the three roles. Each role keeps its own additions (QA's light review and screenshots; the bug hunter's "run the trigger again"). About 10 lines removed, 4 added, and a project's reviewer gets the rules.
- Behavior-preservation risks: Crew's roles get the same rules, because the contract follows each role's text. The `Do not report phrasing ...` rule stays in QA and the analyzer only. The wording of QA's rule differs a little ("Do not close ledger findings yourself"); pick one wording.
- Evidence type: source observation
- Verification / measurement plan: `grep -n "Record client, version, mode" roles/*.md` finds only `roles/contract.md`. `build.ps1 -Verify` passes after the build. The test "gives the Claude Code agent and the Codex role the same instructions" passes.
- Relationship: none. A group 1 path (`roles/contract.md`, `roles/qa.md`) and a group 2 path; the PM may defer it to a later change.

### ANALYSIS-036: No boundary between the bug hunter and QA's heuristic checks

- Severity: suggestion
- Related task / requirement: 2.1; design decision 6; goal "Not every product needs countless reviews and reworks" (proposal)
- Locations: `roles/bug-hunter.md:17` ("unusual input, state or timing, and failures of files, processes or other programs"); `roles/qa.md:40-44` ("Errors, invalid input, parsers and environment"), `roles/qa.md:33` ("on unhappy paths, or in the environment")
- Observation: With `final: ["qa", "bug-hunter"]`, both roles check invalid input, parser edge cases and missing external programs on the same target. Neither text says what the other covers. The cost is two agents on one job, and duplicate findings for the PM to link.
- Proposed improvement and benefit: One sentence in `roles/bug-hunter.md:17`: "QA checks the agreed scenarios and the common error, input, parser and environment cases. Look for breaks beyond them: combinations, order and timing, and failures in the middle of a step." Fewer duplicates, and a clear reason to turn the add-on on.
- Behavior-preservation risks: The bug hunter may skip a simple invalid-input break when QA is not in the same review. QA is always in `final`, so the final target keeps the coverage.
- Evidence type: source observation
- Verification / measurement plan: Read `roles/bug-hunter.md:17`. `build.ps1 -Verify` passes after the build.
- Relationship: none

### ANALYSIS-037: Fixed lists of three specialists and two report templates leave out the bug hunter

- Severity: suggestion
- Related task / requirement: 2.1, 2.2; regression across groups of the fix of ANALYSIS-010
- Locations: `roles/workflow.md:3` ("Specialists (developer, QA, code analyzer) do not read it"); `roles/workflow.md:73` ("Reviewers use `{{crew}}/templates/qa-report.md` and `{{crew}}/templates/analysis-report.md`"); `README.md:14-18` and `:20` (the roles list, and "Templates ... the QA report, the analysis report and the ledger")
- Observation: Group 2 adds a fourth Crew specialist and a third report template, but `roles/workflow.md` was not in group 2's paths. Line 73 now gives the PM a template list that the bug hunter does not use, which is why `addons/bug-hunter/addon.md:13` had to name the template again (ANALYSIS-033).
- Proposed improvement and benefit: Line 3: "Specialists do not read it". Line 73: "Each reviewer uses the report template that its role names, and you use `{{crew}}/templates/ledger.md`." README: name the bug hunter as the role of the `bug-hunter` add-on, or say "the report templates". The lists then stay true when a role is added.
- Behavior-preservation risks: None. Each role file names its template.
- Evidence type: source observation
- Verification / measurement plan: `grep -n "developer, QA, code analyzer\|qa-report.md\` and" roles/workflow.md` finds no hit.
- Relationship: ANALYSIS-010

### ANALYSIS-038: New tests check a behavior that other tests already check

- Severity: suggestion
- Related task / requirement: 3.1, 3.3
- Locations: `tests/Build.Tests.ps1:153` ("fails verify after a generated add-on file is edited, and removes one whose source is gone") against `:68` ("fails verify after a generated file is edited"), `:164` (the same for a template) and `:189` ("removes a stale generated file"); `tests/Install.Tests.ps1:57` against `:48`; `tests/Check.Tests.ps1:241` against `:156` and `:74`
- Observation: The build compares every generated file in one loop, whatever row made it. So the add-on edit and the stale add-on folder take the same path as the tests at `:68` and `:189`; the new code (the folder wildcard) is covered by the copy test at `:138`. The install copies all of `codex/crew/` recursively, which `:48` already shows with `bin/tool.ps1`; `:57` also depends on the repository's generated `codex/crew/addons`. In `tests/Check.Tests.ps1:241`, the empty `groups` list is also in `:156`, and a missing `review` is the clean case of `:74`; its own parts are `fixRounds: 5` and `"review": {}`, which its name does not say.
- Proposed improvement and benefit: Remove the Build test at `:153` (and the template one at `:164`, from before this change); keep the copy test at `:138`. Tasks 3.1 and 3.3 name these tests in their "Verify" lines, so the PM decides whether a run of `build.ps1 -Verify` after a hand edit, and the copy test, meet them. Rename `:241` to "accepts fixRounds 5 and an empty review object". About 20 lines and two build runs removed.
- Behavior-preservation risks: None for the code. Coverage of the generic compare stays in `:68` and `:189`.
- Evidence type: source observation
- Verification / measurement plan: `Invoke-Pester -Path tests` passes with fewer tests.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-010 | `roles/pm-output-style.md:3`; `plugin/output-styles/pm.md` | The front-matter `description` reads "delegates to the specialist agents". The generated output style has the same line, and `build.ps1 -Verify` passes. Lines 3 and 21 of the workflow and the how-to loop hold as in Analysis 2 | Holds. The bug hunter brings a new fixed list in `roles/workflow.md:3` and `:73`: ANALYSIS-037 |
| ANALYSIS-021 | `roles/workflow.md:21`, `:52` | `Select-String "light review" roles/workflow.md` finds line 21 ("Name a light review here") as the only rule to name it. Line 52 defines the light review and does not repeat the rule | Holds |
| ANALYSIS-022 | `templates/profile.md:126` | No "must name" in `templates/`. The bullet says "The workflow gives the limits and the roles that a list can hold" and keeps the small-product example with `qa` | Holds |
| ANALYSIS-023 | `templates/profile.md:5`, `docs/profile-example.md:5` | In the template, "This covers the sections ..." follows "It never removes or relaxes a rule of Crew", and the exception sentence comes after it. In the example, "Where it contradicts Crew" follows the profile sentence, and the exception is last | Holds |

## Assessment and limitations

The add-ons, the bug hunter and the script changes follow design decisions 3, 5, 6 and 7. The build change makes the existing wildcard loop more general and adds no second copy mechanism. The kit's add-on names come from the folder, as decision 5 asks. There are no critical findings and no warnings. ANALYSIS-033 and ANALYSIS-034 break task 2.3's own acceptance ("neither file restates a rule of the contract or the workflow"). The other six findings are simplifications that the severity gate defers unless the PM decides otherwise. ANALYSIS-035 touches a group 1 path.

Outside this role's focus, for QA: `crew check` does not check that an add-on's `role` is a Crew role or a registered role, so a project add-on with an unknown `role` makes that name a valid reviewer in `review`. Design decision 5 does not list that error.

Not performed: Pester (QA runs it on the same target), the macOS paths (not available). The one trial ran in a temporary folder outside the repository and was deleted. No repository file other than this report was written.
