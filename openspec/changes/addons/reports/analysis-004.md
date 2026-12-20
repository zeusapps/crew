# Analysis report: addons / 004

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-20 10:32 UTC
- Change root / assignment: `openspec/changes/addons` / fix-tier recheck of ANALYSIS-031 to ANALYSIS-038 and of task 3.4 (`scripts/install.ps1` refuses an unknown parameter)
- Task and requirement references: tasks 2.1, 2.3, 3.1-3.4 ([tasks.md](../tasks.md)); design decisions 5-7 ([design.md](../design.md)); [specs/crew-check/spec.md](../specs/crew-check/spec.md)
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `scripts/install.ps1`, `addons/`, `roles/contract.md`, `roles/qa.md`, `roles/code-analyzer.md`, `roles/bug-hunter.md`, `roles/workflow.md`, `README.md`, `tests/`. Generated copies in `plugin/` and `codex/` checked through the build's verify mode.
- Baseline commit: `f3af746`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f3af746 -Paths roles templates addons scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md README.md plugin codex` -> `head=f3af746 baseline=f3af746 files=55 diff=84e2a87a161a untracked=12/906e5f9bb143`
- Before/after identity: the same command before and after the analysis gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: [analysis-003.md](analysis-003.md) (ANALYSIS-031 to ANALYSIS-038)

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Add-on name check | Read `scripts/crew.ps1:241-310`, `:676-710`; disposable trial outside the repository: `.agents/addons/azure/addon.md` and `.claude/agents/qa.md`, no profile; `pwsh -NoProfile -File scripts/crew.ps1 check <trial>` | Reported: no profile; `.claude/agents/qa.md` uses a Crew role name; `.agents/addons/azure: The name 'azure' is the name of a Crew addon` | Measured. ANALYSIS-031 holds |
| Settings key checks | Read `scripts/crew.ps1:77-84`, `:139-204`, `:236-238`, `:285-287`; trials of three `review` shapes on `docs/profile-example.md` | `review` goes through the generic loop. `Read-Profile` returns one object; no script variables are left. `Test-StringList` is one helper. A list of one object, `"review": [{ "final": ["code-analyzer"] }]`, gets no shape error and no review checks | ANALYSIS-032 holds; regression ANALYSIS-051 |
| Add-on files | Read `addons/bug-hunter/addon.md`, `addons/azure/addon.md` against `roles/workflow.md:63`, `:102`, `roles/bug-hunter.md:13`, the contract's hygiene section | Three bullets in the bug hunter add-on; the workflow rules it no longer restates are still at `:63` and `:102`; the Azure bullet points to the contract | ANALYSIS-033, ANALYSIS-034 hold |
| Reviewer rules | `git diff f3af746 -- roles/qa.md roles/code-analyzer.md roles/contract.md`; read `roles/bug-hunter.md`; `Select-String` of the four rules in `roles/*.md`; `Select-String '^## Reviewers'` in `plugin/agents/*.md`, `codex/agents/*.toml` | See ANALYSIS-035 below | Holds |
| Bug hunter and QA | Read `roles/bug-hunter.md:17` | The boundary sentence is there | ANALYSIS-036 holds |
| Fixed lists | `Select-String` of "developer, QA, code analyzer", the report templates and "Specialists" in `roles/`; read `README.md:3-20` | See ANALYSIS-037 below | Holds |
| Tests | Read the `It` names in the three test files and the changed tests | See ANALYSIS-038 below | Holds |
| Task 3.4 | `git diff f3af746 -- scripts/install.ps1`; read `tests/Install.Tests.ps1:101-108`; mutation trial: copy of `scripts/`, `tests/`, `codex/` to a temporary folder outside the repository, `[CmdletBinding()]` removed from the copy's `install.ps1`, the test run with `Filter.FullName = '*refuses a parameter*'`; then the same run with the copy restored | Mutated: `[-] refuses a parameter that it does not know, and writes nothing`, "Expected 0 to be different from the actual value" at `$LASTEXITCODE | Should -Not -Be 0`. Unmutated: passed 1, failed 0. The test passes `-TargetHome` with a test home, so the mutated script wrote only into the test home | Measured. The test catches the regression. Trial folder deleted |
| Generated files | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 42 generated files.` Exit 0. `git diff --no-index` of `addons` against `plugin/addons` and `codex/crew/addons`: no difference | Passed |
| Pester | `Invoke-Pester -Path tests` | `Tests Passed: 89, Failed: 0, Skipped: 0, Inconclusive: 0, NotRun: 0` (Build 17, Check 41, Install 9, Migrate 22; 146.91 s) | Passed |
| Performance | Inspection | No change to the work of any script | Not applicable |

## Findings

### ANALYSIS-051: A `review` setting written as a list of objects skips the review checks

- Severity: suggestion
- Related task / requirement: 3.2; design decision 5; [specs/crew-check/spec.md](../specs/crew-check/spec.md) ("an error ... for a `review.final` that does not name `qa`"); regression of the fix of ANALYSIS-032
- Locations: `scripts/crew.ps1:192` (`foreach ($entry in @($settings[$key]))`), `scripts/crew.ps1:287` (`if ($review -isnot [System.Collections.IDictionary]) { return }`)
- Observation: The fix moved the `review` shape check to the generic loop, as ANALYSIS-032 proposed. The generic loop wraps the value in `@()`, so it accepts a list of objects for a key that holds one object. `Test-Addons` then returns at `:287` with no message. Before the fix, the own object check in `Test-Addons` reported this. Trials on `docs/profile-example.md`: `"review": 5` gives "An entry of 'review' must be an object"; `"review": { "final": ["code-analyzer"] }` gives "The 'review.final' entry must name 'qa'"; `"review": [{ "final": ["code-analyzer"] }]` gives no error for `final`. `commits` has the same gap from before this change. ANALYSIS-032's claim "Read-Profile already reported it" is true only for a value that is not a list.
- Proposed improvement and benefit: Line 192: do not unroll a key that holds one object, for example `$entries = if ($key -in 'commits', 'review') { , $settings[$key] } else { @($settings[$key]) }`, and loop over `$entries`. A list then gets "An entry of 'review' must be an object", and `commits` gets the same check. One line changed.
- Behavior-preservation risks: None for a valid profile. A profile with `commits` as a list now fails the check; the template and the example use an object.
- Evidence type: measured result (trial) and source observation
- Verification / measurement plan: Repeat the trial with `"review": [{ "final": ["code-analyzer"] }]`: the output reports that an entry of `review` must be an object. Optional: one more case in the test "reports an unknown reviewer, a final without qa, a bad fixRounds and an unknown review key". `Invoke-Pester -Path tests/Check.Tests.ps1` passes.
- Relationship: regression of the fix of ANALYSIS-032

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-031 | `scripts/crew.ps1:710` | `Test-Shadow 'addon'` is now in `Invoke-Check`, next to the skill and template checks, and no longer in `Test-Addons`. The trial without a profile reports `.agents/addons/azure`. The new test "reports a project add-on with a Crew name even when there is no profile" (`tests/Check.Tests.ps1:109`) covers it | Holds |
| ANALYSIS-032 | `scripts/crew.ps1:83`, `:189-196`, `:203`, `:236-238`, `:285-287`, `:677-679` | `review` is in `$EntryKeys`, and the generic loop no longer skips it. `Test-Addons` keeps only the silent return at `:287`. `Read-Profile` returns one object with `Names`, `Settings` and `Headings`; `Select-String 'script:Settings\|ProfileHeadings'` finds nothing. `Test-StringList` replaces the two copies of the list check. The test at `tests/Check.Tests.ps1:234` matches "An entry of 'review' has the key 'color'" | Holds. One regression: ANALYSIS-051 |
| ANALYSIS-033 | `addons/bug-hunter/addon.md:12-14` | Three bullets: the final target is the cheapest place, the `BUG-` prefix, the triage of notes. No bullet matches a sentence of `roles/workflow.md` or `roles/bug-hunter.md`. The two workflow rules that the add-on no longer restates are at `roles/workflow.md:63` and `:102`, and they apply to every add-on role | Holds |
| ANALYSIS-034 | `addons/azure/addon.md:16` | "Raw output stays in a temporary folder outside the repository. A committed file quotes only a short excerpt, under the hygiene rules of the role contract." | Holds |
| ANALYSIS-035 | `roles/contract.md:52-59`; `roles/qa.md:24-28`; `roles/code-analyzer.md:33-35`; `roles/bug-hunter.md:27-28` | The contract has a "Reviewers" section with the four rules. `Select-String` finds "Record client, version, mode" and "even when there are no findings" only in `roles/contract.md`. Rule by rule, against `f3af746` for QA and the analyzer and against analysis 3 for the bug hunter: the report with no findings, the recheck of assigned IDs plus regression, the record of client and model, and the new report with immutable history, relative links, revision references and "do not close a finding" are all in the contract. No role lost a rule. Own additions kept: the analyzer and QA keep "raise no new suggestions" and "Do not report phrasing ..."; QA keeps the light review and "Earlier screenshots are immutable history too" with the link example; the bug hunter keeps "raise no new findings, and run the trigger again". The QA wording "Do not close ledger findings yourself" became the contract's "Do not close a finding yourself", one wording as analysis 3 asked. Each generated agent in `plugin/agents/` and `codex/agents/` has the "## Reviewers" section, and `build.ps1 -Verify` passes | Holds |
| ANALYSIS-036 | `roles/bug-hunter.md:17` | "QA checks the agreed scenarios and the common error, input, parser and environment cases; look for breaks beyond them: combinations, order and timing, and failures in the middle of a step." | Holds |
| ANALYSIS-037 | `roles/workflow.md:3`, `:73`; `README.md:3`, `:20` | Line 3: "Specialists do not read it". Line 73: "Each reviewer uses the report template that its role names, and you use `{{crew}}/templates/ledger.md`." No hit for "developer, QA, code analyzer" or for the two report templates in `roles/workflow.md`. README line 3 names the bug hunter as optional, and line 20 says "the report templates of the reviewers". The README roles list (`:14-18`) still names the base roles only; the proposal allowed either form | Holds |
| ANALYSIS-038 | `tests/Build.Tests.ps1`; `tests/Check.Tests.ps1:247`; `tests/Install.Tests.ps1:57` | As the PM decided: the Build test "fails verify after a generated add-on file is edited, and removes one whose source is gone" is gone; the template test (now `:153`) stays; the copy test (`:138`) covers the add-on copies. The Check test is renamed "accepts fixRounds 5 and an empty review object". The Install test of task 3.3 stays | Holds |
| Task 3.4 | `scripts/install.ps1:19`; `tests/Install.Tests.ps1:101` | `[CmdletBinding()]` before `param`. The test passes an unknown `-TestHome` with a test home and checks a non-zero exit, the parameter name in the message, an empty test home and an unchanged case folder. The mutation trial without `[CmdletBinding()]` fails the test; the unmutated copy passes it | Holds |

## Assessment and limitations

The fixes of ANALYSIS-031 to ANALYSIS-038 hold, and task 3.4 is met: the new Install test fails when `[CmdletBinding()]` is removed. One regression: ANALYSIS-051, a suggestion. It is small, and the workflow still says that no setting removes the final QA review, so the PM keeps QA in the final review whatever `crew check` says.

Outside this role's focus, for QA: the Build test "copies each add-on file into both client folders, as its source with the kit folder filled in" (`tests/Build.Tests.ps1:138`) expects `{{crew}}` to be filled in, while task 3.1 says "unchanged". Neither add-on file holds `{{crew}}` today, so the copies are equal to their sources.

Not performed: the macOS paths (not available). The trials ran in temporary folders outside the repository and were deleted. No repository file other than this report was written.
