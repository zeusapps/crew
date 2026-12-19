# Analysis report: adopt-ledger-format / analysis-002

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / general-purpose agent following `plugin/agents/code-analyzer.md`, auto mode / claude-opus-5-5, effort high
- Date: 2026-12-19 UTC
- Change root / assignment: `openspec/changes/adopt-ledger-format` / Analysis 2: milestone review of area 3, and rechecks of ANALYSIS-002 and ANALYSIS-003 (fix round 1)
- Task and requirement references: tasks 3.1-3.4 of [tasks.md](../tasks.md); [ledger spec](../specs/ledger/spec.md) "Older ledgers are migrated once", "Format version", "No other ledger name" (as corrected by the PM); [crew-check spec](../specs/crew-check/spec.md); [design.md](../design.md) decisions 2-6
- Scope and relevant neighboring paths: `scripts/crew.ps1` (`migrate`, the ledger warning in `check`, the reserved names), `tests/Migrate.Tests.ps1`, `tests/Check.Tests.ps1`; for the rechecks `templates/ledger.md`, `docs/ledger.md`, `roles/workflow.md`, `roles/pm.md`; read-only look at the open `findings.md` ledgers of the Bell Tower, Git.6, Git.6a and WorkLog repositories
- Baseline commit: `751716a`
- Implementation identity: `pwsh -NoProfile -File plugin/bin/review-identity.ps1 -Baseline 751716a -Paths templates scripts tests docs roles skills README.md plugin codex` gave HEAD `751716abd5915f6dbdf03b44d5e0a24a7a704856`, 32 manifest entries (6 untracked, 3 deleted, 23 modified), tracked diff SHA-256 `d749fb050c86fc2fa2aa491c159733c325105b9f7e1b39d7c85df5a1191cfa29`, untracked `tests/Migrate.Tests.ps1` `b69b6307...`, `templates/ledger.md` `271463d9...`, generated templates `3d146b5c...`, generated `docs/ledger.md` copies `e8fe0fdb...`. Summary: `head=751716a baseline=751716a files=32 diff=d749fb050c86 untracked=6/78f60a1c9030`. It matches the assignment.
- Before/after identity: after the analysis the same command gave `head=751716a baseline=751716a files=32 diff=d749fb050c86 untracked=6/78f60a1c9030`. No difference.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md); ANALYSIS-002, ANALYSIS-003

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Checks | `Invoke-Pester -Path tests/Migrate.Tests.ps1, tests/Check.Tests.ps1`; `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `pwsh -NoProfile -File scripts/crew.ps1 check .` | 50 passed, 0 failed; `Up to date: 32 generated files.`; check on this repository gives only the known "no profile" error and no ledger warning (this change's ledger is current) | Passed. `tests/Build.Tests.ps1` not run here (QA covers it) |
| Drift from decisions 2-6 | Read `scripts/crew.ps1:250-536` against the decision 3 table, decision 4 (no Git), decision 6 (check), and the spec requirement | Mapping, `not recorded`, "Before format 1", listed sections, no Git command, archived refusal, read-only check, reserved name `ledger`: all as designed | No drift in behavior. One gap in the state table (ANALYSIS-021). Decision 3's "chain" wording vs the code's shape: ANALYSIS-022 |
| Real data | Read-only: column headers, run states and finding statuses of the 4 open `findings.md` ledgers in other repositories; `git ls-files --eol` on two of them | All 4 headers equal the step 1 template. Run states: `Assigned`, `Received`, `Stopped`, `reserved`, `returned (partial)`, `assigned; ...`, `accepted; ...`. Statuses: only known values. WorkLog: `i/lf w/mixed`, `core.autocrlf=true`; Git.6a and Crew: `i/lf`, `eol=lf` | `assigned` is not mapped (ANALYSIS-021). Unknown statuses: none occur. LF output matches every index seen |
| Developer choices | Scratch fixtures in the session temp folder: backticked and bold states, a backticked status, an empty `ledger.md` | `` `reserved` `` and `**running**` become `not recorded` and are listed; `` `assigned` `` counts as open and is listed; an empty `ledger.md` gives the "knows no older format" error and changes nothing | Choices hold; see the judgement under Assessment and the notes |
| Duplication: migrate vs check | Compared `scripts/crew.ps1:378-391` with `:524-536` | One rule ("first line equals the template's first line"), written twice, with the same redundant `TrimEnd` | ANALYSIS-024 |
| Duplication: status tables | `scripts/crew.ps1:61-65` and `:483` | Two tables of finding statuses for one job | ANALYSIS-023 |
| Tests checking the same behavior twice | `tests/Check.Tests.ps1:214-226`, `:291-296` | The loop over `templates/*.md` already asserts `ledger` is reserved | ANALYSIS-025 |
| Duplication after ANALYSIS-001's fix | Read `docs/ledger.md`, `templates/ledger.md`, `roles/workflow.md`, `roles/pm.md`; grep for `never removed`, `may still be active`, `resume order`, `summary` | The resume order and the takeover question are in `roles/pm.md:18` and again in the now-shipped `docs/ledger.md:28-37`, which differ | ANALYSIS-026. Other repeated statements agree (notes) |
| "No other ledger name" | Grep `findings\.md|handoff\.md` over `*.md` | Hits only in `docs/roadmap.md` (excluded), `openspec/` and archived reports | Passes the corrected scenario |
| Complexity / performance | Inspection | `Invoke-Migrate` is one 150-line function: guards, then the format 0 conversion. Linear passes over small files | Acceptable for one older format; see ANALYSIS-022. No performance concern |

## Findings

### ANALYSIS-021: Run state `assigned` becomes `not recorded`, so resume skips a run that may be active

- Severity: warning
- Related task / requirement: 3.1, 3.4; design decision 3 ("State `reserved` or `running` becomes `running`, so that the resume rule checks the run"); goal "A kit update never makes a session lose the state of a change in progress"; `ledger` spec "An interrupted run"
- Locations: `scripts/crew.ps1:60` (`$Format0States`), `:448` (first word decides); `design.md:45`
- Observation: the state table knows only the step 1 template's words (`reserved`, `running`, `returned`). Three of the four open older ledgers on this machine use `Assigned` or `assigned` for a run that was handed out and has not come back. Trigger: Git.6a `show-file-icons`, an open change, has one run, `| Build 1 | Developer | ... | Assigned |`. `crew migrate` writes it as `not recorded`. The resume order reads only `running` runs, so the next session does not check that run's outputs and identity. The output lists the state ("taken as 'not recorded' ... for example: Assigned"), but nothing in the resume order points the PM back to it. Git.6 `stage-and-commit` has one `Assigned` row too, and WorkLog has about ten `assigned; ...` rows. Task 3.4's trial did not include Git.6a.
- Proposed improvement and benefit: add `assigned = 'running'` to `$Format0States` (one entry) and the word to the design 3 table. It follows the design's own reasoning for `reserved`: when in doubt, the resume check runs. Cost: some old WorkLog rows become `running` and the PM closes them on resume, which is the intended safe direction. Add `Assigned` to one fixture row in `tests/Migrate.Tests.ps1`.
- Behavior-preservation risks: the Runs summary line changes counts; the test at `tests/Migrate.Tests.ps1:137-143` needs the fixture row.
- Evidence type: source observation, with a read-only look at real ledgers
- Verification / measurement plan: migrate a copy of Git.6a's `findings.md` in a temporary folder; its Build 1 row has outcome `running`. Pester passes.
- Relationship: none

### ANALYSIS-022: Decision 3 says "a chain"; the format 0 step writes the current template

- Severity: suggestion
- Related task / requirement: 3.1; design decision 3 ("A later format gets its own step in the script (0 → 1, 1 → 2), run in a chain")
- Locations: `scripts/crew.ps1:378-381` (reads the current template and its number), `:420-500` (fills sections by the current headings), `:50-58` (maps keyed by current column names); `design.md:53`
- Observation: the format 0 code does not produce format 1; it produces whatever the kit's template is. When format 2 ships, a "0 → 1 → 2" chain would need the format 1 skeleton, which the kit no longer has. What the code really supports is "each older format converts straight to the current one", with its maps updated when the format changes. That is the simpler model, and the code is ready for it: a format 1 ledger already reaches the "knows no older format" branch (`:392-396`), which is exactly where a format 1 converter goes. One silent edge: if format 2 renames a column, the format 0 column that fed it is still in `$Format0RunColumns.Values`, so it is neither filled nor listed. The tests guard this: `tests/Migrate.Tests.ps1:110-115` and `:137-151` pin the headings and the exact row shape, so any such format change fails them.
- Proposed improvement and benefit: no code now. Reword decision 3's last sentence to the model that the code has: "A later format adds one converter from each older format to the current one; the tests pin each converter's output." That removes a plan that would need a format 1 copy kept in the script. When format 2 comes, split `Invoke-Migrate` into the guards plus one function per older format, chosen by the first line (or by `findings.md` for format 0).
- Behavior-preservation risks: none; text only.
- Evidence type: source observation
- Verification / measurement plan: `design.md` decision 3 and `docs/ledger.md` "Migration" say the same model.
- Relationship: none

### ANALYSIS-023: Two tables of finding statuses in `migrate`

- Severity: suggestion
- Related task / requirement: 3.1
- Locations: `scripts/crew.ps1:61-65` (`$FindingGroups`: status to group 0-2), `:483` (`switch`: status to count slot 0-4)
- Observation: the order and the counts line each have their own status table. They agree today. Trigger: adding or renaming a status (for example a format 2 status) in one table and not the other gives a row sorted as closed but counted as open, or the reverse, with no error.
- Proposed improvement and benefit: one table `status -> slot` (`reported`, `assigned`, `awaiting-verification`, `awaiting-user-decision` = 0; `deferred` = 1; `verified` = 2; `dismissed` = 3; `duplicate` = 4), and `group = [Math]::Min(slot, 2)`. Removes the `switch` line and one copy of the status list.
- Behavior-preservation risks: unknown statuses must stay slot 0 and stay listed.
- Evidence type: source observation
- Verification / measurement plan: `tests/Migrate.Tests.ps1` "maps the findings, open first, with the counts" passes unchanged.
- Relationship: none

### ANALYSIS-024: "Is the ledger current" is written twice

- Severity: suggestion
- Related task / requirement: 3.1, 3.3; `ledger` spec "A current ledger" (the PM, `crew check` and `crew migrate` treat it the same)
- Locations: `scripts/crew.ps1:378-379` and `:387-388` (migrate), `:525` and `:531-532` (check); `:255` and `:262` (the reads already drop `\r`)
- Observation: both subcommands read the template's first line and compare it with the ledger's first line, each with its own copy of `TrimEnd("`r")`. The `TrimEnd` calls do nothing: `Get-KitTemplateLines` already turns CRLF into LF, and `Get-FirstLine` splits on `\r?\n`. Today the two copies agree. Trigger: the format 1 converter of ANALYSIS-022 needs the ledger's first line a third time, and the spec requires the three readers to agree.
- Proposed improvement and benefit: one helper, for example `Get-LedgerState($reports)` returning the first line and whether it is current, used by both; drop the three `TrimEnd` calls. About 4 lines less, and one place for the rule.
- Behavior-preservation risks: migrate also checks that the template's first line looks like `Ledger format: <n>` (`:380`); keep that in migrate.
- Evidence type: source observation
- Verification / measurement plan: Migrate and Check tests pass unchanged.
- Relationship: none

### ANALYSIS-025: The test for the reserved name `ledger` repeats the loop test

- Severity: suggestion
- Related task / requirement: 3.3
- Locations: `tests/Check.Tests.ps1:291-296`; `tests/Check.Tests.ps1:214-226`
- Observation: the loop test writes a project template for every `templates/*.md` of the kit, which includes `ledger.md`, and asserts each is reported as a Crew template. The separate test asserts the same error for `ledger.md` alone. The loop test is also the one that failed while `findings` was still reserved, so it is the guard.
- Proposed improvement and benefit: remove the 6-line test. One Pester process less (each test spawns `pwsh`).
- Behavior-preservation risks: none; the exit code 1 for a shadowed template is asserted by "reports a template that uses a Crew name" (`:116-121`).
- Evidence type: source observation
- Verification / measurement plan: Check tests pass; renaming `templates/ledger.md` in a scratch copy still fails the loop test.
- Relationship: none

### ANALYSIS-026: The resume order has two homes again, now that `docs/ledger.md` ships

- Severity: suggestion
- Related task / requirement: 2.1, 2.2 ("Keep each rule in one place"); `ledger` spec "Resume from the ledger", "An interrupted run", "Another active session"; follow-on of the fixes for ANALYSIS-001 and ANALYSIS-003
- Locations: `roles/pm.md:18`; `docs/ledger.md:28-37`; `roles/workflow.md:45`, `:90` (both point to "The loop" of the PM role)
- Observation: the workflow names "The loop" as the one home of the resume order and the takeover question. `docs/ledger.md`, which the build now ships and the workflow names as the rules of each section (`roles/workflow.md:67`), has its own "Resuming" list with the same order and the same question. They differ: only `docs/ledger.md:34` says to check a `running` run's outputs and the target identity, which the spec scenario "An interrupted run" requires; `roles/pm.md:18` says only "Record the real outcome". And `docs/ledger.md:35` says "Open findings in the summary", the old section name; in a migrated ledger the only "Summary" is the old table inside "Before format 1". Trigger: every resume. A PM that follows its role text skips the identity check; one that follows the format document may read the old table.
- Proposed improvement and benefit: put "check its outputs and the target identity" into `roles/pm.md:18`, and replace `docs/ledger.md:28-37` with one sentence that points to the PM role's loop (or keep the list there and point to it from the PM role; either way, one copy). Fixes "summary" by removing the line.
- Behavior-preservation risks: `README.md` links `docs/ledger.md` for users; a pointer still answers "how does a session resume". `docs/how-to.md:61-62` is user help and can stay.
- Evidence type: source observation
- Verification / measurement plan: grep `may still be active` over `roles/`, `docs/ledger.md`, `templates/`: one hit. `roles/pm.md` names the identity check.
- Relationship: follows ANALYSIS-001 (shipping the document) and ANALYSIS-003 (one home for the order)

### Notes (no trigger found)

- Old text in a fenced block, fence longer than any backtick run (`scripts/crew.ps1:355-360`): right. A backtick run shorter than the fence cannot close it, a `~~~` line cannot close a backtick fence, and `Update-Fence` (`:265-271`) uses the same rule, so a later converter can split a migrated ledger's sections safely. The test at `tests/Migrate.Tests.ps1:183-191` covers a nested four-backtick fence.
- Line endings to LF: right for every repository seen (WorkLog `core.autocrlf=true`, index LF, working copy mixed; Crew and Git.6a `eol=lf`). A repository that stores CRLF in its index would lose Git's rename detection; none was found.
- Column mapping by heading: right. All four real headers equal the step 1 template. Extra columns and rows with a different cell count are listed.
- First word decides a run state: right for plain words. Markup such as `` `reserved` `` or `**running**` gives `not recorded` (listed). None of the real ledgers uses markup in the State cell, so no change is needed now. If wanted, take the first run of letters instead (`if ($value -match '[A-Za-z]+')`).
- Unknown finding status counts as open: right, it is the safe direction. No real ledger has an unknown status.
- A non-current `ledger.md` with no older ledger is an error: right, and it is the place a format 1 converter will go. An empty `ledger.md` reaches it too; `Get-FirstLine`'s comment (`:258`) says it returns `$null` for an empty file, but it returns an empty string. The behavior is right; the comment is wrong.
- A current `ledger.md` next to a `findings.md` gives "current, nothing changed" and leaves `findings.md` unread (`:387-391`, test `:202-211`). This happens only if a session on the old kit writes `findings.md` after the migration, for example when Claude Code and Codex run different kit versions on one change. A matter for the update instructions, not the script.
- `Read-Profile` (`:131-140`) toggles a fence on any line that starts with three backticks; `Update-Fence` does it properly. Two fence parsers in one script. A profile with nested fences is unlikely; step 1 code.
- `tests/Migrate.Tests.ps1` and `tests/Check.Tests.ps1` each define the same `Write-File` and `Get-TreeHash`. A shared helper file would remove one copy.
- The workflow runs `{{crew}}/bin/crew.ps1 migrate` without `pwsh` (`roles/workflow.md:89`); design decision 5 writes `pwsh ...`. The script has no shebang, so on macOS a shell call without `pwsh` fails. `review-identity.ps1` is named the same way, so an agent will likely add `pwsh` by habit.
- After ANALYSIS-001's fix these statements repeat and agree: "Only the PM writes the ledger" (`templates/ledger.md:5`, `docs/ledger.md:21`, `roles/workflow.md:67`); the status and severity lists (`roles/workflow.md:69`, `docs/ledger.md:106-107`, `templates/ledger.md:40`, and `scripts/crew.ps1:61-65`); the outcome list (`docs/ledger.md:81-90`, `templates/ledger.md:32`). The rewrite rule now lives only in `docs/ledger.md:22`.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-002 | `files=32 diff=d749fb050c86 untracked=6/78f60a1c9030` | `templates/ledger.md:5` reads "PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit." It restates no rule. Grep `never removed` over `roles/`, `templates/`, `docs/`, `skills/`: one hit, `docs/ledger.md:22`, which includes moving a finding's row and the redaction exception, as the spec requires. The generated templates equal the source (`build.ps1 -Verify` passes). `docs/ledger.md` now ships (`plugin/docs/ledger.md`, `codex/crew/docs/ledger.md`), so the pointer resolves. | verified |
| ANALYSIS-003 | same | Grep `marker first` over `roles/`: no hit. `roles/workflow.md:90` reads "The resume order and the takeover question are in "The loop" of the PM role", and `:45` points to the same place. In `roles/`, the takeover question is only in `roles/pm.md:18`, which has the spec order: Now, Current orchestrator, `running` runs, open findings. The fix kept the question in the PM role rather than the workflow, as Analysis 1 proposed; either gives one home. Regression: the shipped `docs/ledger.md:28-37` holds a second copy that differs (ANALYSIS-026). | verified (regression raised as ANALYSIS-026) |

## Assessment and limitations

Area 3 follows design decisions 2 to 6, and its tests pass (50 of 50). The developer's choices hold up against the real ledgers: the fenced old text, LF line endings, mapping by heading, counting unknown statuses as open, and refusing a non-current `ledger.md` with no older ledger. One warning: the state table leaves out `assigned`, which three of the four real open ledgers use. In Git.6a `show-file-icons` it marks the only run, so after migration resume would not check that run (ANALYSIS-021, one table entry). The design is ready for format 2 without building anything now. Its "chain" wording does not match the code, which converts each older format straight to the current one, and the code's model is the simpler one to keep (ANALYSIS-022). Three small removals: one status table (ANALYSIS-023), one copy of the "current" rule (ANALYSIS-024), and one repeated test (ANALYSIS-025). The rechecks pass. Shipping `docs/ledger.md` brought back a second resume order that differs from the PM role (ANALYSIS-026).

I did not run `tests/Build.Tests.ps1` or try macOS. I read the other repositories' ledgers only, and ran `migrate` only on hand-made fixtures in the session temp folder. No unexpected writes: the identity before and after is the same.
