# Analysis report: extract-core-kit / analysis-003

## Review target

- Reviewer / role: Analysis 3 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, subagent, auto permission mode / `claude-opus-5-5`
- Date: 2026-12-18T21:48Z
- Change root / assignment: `openspec/changes/extract-core-kit` / Analysis 3, milestone tier for task groups 3, 4 and 5, and a recheck of ANALYSIS-021
- Task and requirement references: tasks 3.1, 3.2, 4.1, 4.3, 4.4, 5.1, 5.2, 5.3; [distribution spec](../specs/distribution/spec.md), [crew-check spec](../specs/crew-check/spec.md), [openspec-versions spec](../specs/openspec-versions/spec.md), [profile spec](../specs/profile/spec.md); [design](../design.md) decisions 1, 5, 6, 7 and 8; PM decisions in [findings.md](findings.md) (Build 8 hand-back)
- Scope and relevant neighboring paths: `scripts/` (`build.ps1`, `install.ps1`, `crew.ps1`, `review-identity.ps1`), `tests/`, `skills/`, `plugin/`, `codex/`, `.claude-plugin/`, `roles/pm-output-style.md`, `roles/code-analyzer.md`, `docs/how-to.md`, `docs/openspec-upgrade.md`, `README.md`, `openspec-version.txt`. Also read: `templates/profile.md`, `docs/profile-example.md`, `roles/workflow.md` headings, `.gitattributes`, `docs/roadmap.md`
- Baseline commit: `de5883e`
- Implementation identity (before): `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline de5883e -Paths scripts tests skills plugin codex .claude-plugin roles/pm-output-style.md roles/code-analyzer.md docs/how-to.md docs/openspec-upgrade.md README.md openspec-version.txt`

  ```text
  HEAD: de5883ebe4d4157c4343c255ddd873e3705d140c
  Baseline: de5883ebe4d4157c4343c255ddd873e3705d140c
  Manifest: 47 untracked files (.claude-plugin/marketplace.json; 15 files in codex/; docs/how-to.md, docs/openspec-upgrade.md; openspec-version.txt; 16 files in plugin/; roles/code-analyzer.md, roles/pm-output-style.md; 4 files in scripts/; 3 files in skills/; 3 files in tests/) and M README.md
  Tracked diff SHA-256: 37ef7d309864768b4b31dc708e7893e0e13c85403cc47737978964ba54b1352d
  Selected untracked hashes:
    f4b0bc5ba7d5add0f316858c110404498dcabb309d932d3c054870c7a88ef85f  roles/code-analyzer.md
    12ce53d7d2aa212c9494037c7a3fff947e4db0316530b462cac646c25716020a  plugin/agents/code-analyzer.md
    3c0d0cc82c712d53f7f01d0e84295e2e191e33b572b63bb5d6e08f64835ecd40  codex/agents/crew-code-analyzer.toml
    89d608c741d047fd0bbbf8f937c2e6a4e850203fc042e8c29730263561a7d804  scripts/build.ps1
    2b4dbe7b6382926b51867688f06ff77fcb7faf0707aa89d15fcd97844368c409  scripts/crew.ps1
    c5212c0c284fcb4258565b7632585c3c65f14a1e58ec1fa36a16db3549f2805c  scripts/install.ps1
  Summary: head=de5883e baseline=de5883e files=48 diff=37ef7d309864 untracked=47/1abde5156fc1
  ```

- Before/after identity: the same command after the analysis printed `Summary: head=de5883e baseline=de5883e files=48 diff=37ef7d309864 untracked=47/1abde5156fc1`. Before, after and the assigned identity match. No unexpected mutation.
- Prior reports / rechecked findings: [analysis-002.md](analysis-002.md) (ANALYSIS-021). Earlier: [qa-001.md](qa-001.md), [analysis-001.md](analysis-001.md). QA 2 runs at the same time on the same target; its findings are not known to this report.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Build and tests | `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `pwsh -NoProfile -Command "Invoke-Pester -Path tests -Output Normal"` | `Up to date: 30 generated files.`, exit 0. Pester: Build 11, Check 20, Install 6; 37 passed, 0 failed, 49.9 s | Passed (Windows) |
| Duplication between the scripts | Read `build.ps1`, `install.ps1`, `crew.ps1` in full and compared helpers | Empty-folder removal: `build.ps1:249-256` and `install.ps1:47-50` (same 4-line pipeline). Relative path with `/`: `build.ps1:228`, `crew.ps1:55-57`, `review-identity.ps1:114`. Missing folder gives an empty list: `crew.ps1:59-69`, `install.ps1:57-59, 70-78`. Front matter: `build.ps1:68-91` reads Crew's strict flat keys; `crew.ps1:229` reads only `name:` of a project's YAML agent. Different inputs, not one rule. File comparison: `build.ps1:219` (bytes); tests have three `Get-TreeHash` copies (`Build.Tests.ps1:15-21`, `Install.Tests.ps1:19-24`, `Check.Tests.ps1:54-58`) | No finding. Each copy is 1 to 4 lines. Sharing them needs a module file, and `crew.ps1` is shipped alone into `bin/`. The cost of a shared file is higher than the copies |
| Lists that must stay in step | Compared each list with its counterpart and searched the tests for a check | (a) `crew.ps1:30-34` Crew's names against `roles/*.md` and `templates/*.md`: no test. (b) `crew.ps1:37-47` headings and keys against `templates/profile.md` and design decision 5: no test; `Check.Tests.ps1:26` is a third copy of the headings. (c) `build.ps1:29-38` copy table against `$GeneratedFolders` (`build.ps1:51-52`): no test. (d) `Build.Tests.ps1:26-33` copies the sources that the copy table reads: a drift fails the first build loudly. (e) `build.ps1:48` `$NotRoles` and `$SkillTable`: a drift fails loudly (front matter error, missing file). (f) `Check.Tests.ps1` pin `1.13.1` against `openspec-version.txt` | (a), (b): ANALYSIS-031. (f): ANALYSIS-032. (c): note only (see the last section). (d), (e): no finding, the build fails |
| Simplification | Searched for unused functions, options with one value, and branches that the build never makes | `build.ps1:93-95` `Use-Client` has no caller. `build.ps1:29-38` every row has `Codex = $true`. `install.ps1:70-78` branches for a missing `codex/skills` or `codex/crew`. `crew.ps1:114-119` section order check. `crew.ps1:168-170` text fallback for versions | ANALYSIS-033, 034, 036, 037 |
| Build: repeatability | Read `build.ps1` | Sources read as UTF-8 (`File.ReadAllText` also strips a BOM), CRLF made LF (`:64`), output written as UTF-8 without BOM, LF only (`:246`), compared byte for byte (`:219`). File order (`:144`, `:185`) affects only the console list, not the content. `.gitattributes` keeps LF. Pester "changes no file on a second run" passed | Correct |
| Build: removal of stale files | Read `build.ps1:223-256` | Only files under `$GeneratedFolders` can go. `plugin/.claude-plugin/` and `.claude-plugin/` are outside them; the test at `Build.Tests.ps1:124-130` proves the manifest stays. A hand-written file put inside a generated folder is removed, which the folder rule states (`build.ps1:50`). Hidden files are included (`-Force`, `:227`) | ANALYSIS-035 for hidden files of the system |
| Install: removal rule | Read `install.ps1` | Agents: only `crew-*.toml` (`:64`). Skills: only paths that start with `crew-` (`:63`). Kit: all of `~/.crew` (`:62`). Other files are never touched; tests `Install.Tests.ps1:65-74` and `:76-85` pass. Risk: an empty source list removes every file that the rule owns (`:39-46`) | ANALYSIS-033 |
| TOML writing | Read `build.ps1:120-123, 158-165` | Basic strings escape `\` and `"` and reject control characters. The instructions go in a multi-line literal string; `'''` and control characters other than tab and LF are rejected, and the closing `'''` is on its own line, so a trailing quote in the text is safe | Correct |
| Version comparison | Read `crew.ps1:163-215`; ran `crew.ps1 check .` on this repository | Pin and CLI pass through `Get-Version` (`\d+\.\d+\.\d+`); skill versions do not (`:187-188`), so a non-numeric `generatedBy` falls to `CompareOrdinal` (`:169`). Check of this repository: only the missing profile error, no version warning | ANALYSIS-037 |
| Profile template against `crew check` | Copied `templates/profile.md`, then `docs/profile-example.md`, as `.agents/profile.md` into new folders in the system temporary folder, ran `scripts/crew.ps1 check <folder> -OpenSpecVersion 1.13.1`, removed the folders | Both: no error, one warning (no OpenSpec skills), exit 0 | Passes today; no test keeps it so (ANALYSIS-031) |
| Tests: duplicates and gaps | Read the 37 tests | `Check.Tests.ps1:160-162` repeats `:68-72`. No test for the section order error (`crew.ps1:114-119`). Machine: Check tests pass `-OpenSpecVersion`, so they do not need the OpenSpec CLI; the git test (`:192-211`) needs `git` and isolates its configuration; all tests write only to the temporary folder | ANALYSIS-032, ANALYSIS-036. Machine dependence: no finding |
| Docs against code | Read `README.md`, `docs/how-to.md`, `docs/openspec-upgrade.md`; checked each named file, section and command | `docs/how-to.md:5-12, 48` name role sources that are not in either kit. `plugin/.claude-plugin/plugin.json:3` sets a fixed `version` (Claude Code documentation, read through Context7 on 2026-12-18: a set `version` keeps a copied install on that version; a local-path marketplace loads in place and ignores it). `README.md:80` runs `Invoke-Pester` without Pester 5. All other files and sections exist: `docs/roadmap.md`, `docs/ledger.md`, the "Reports and evidence" section of `roles/workflow.md:46`. `docs/openspec-upgrade.md` names all seven steps of the requirement | ANALYSIS-038, 039, 040 |
| Cost (measured) | Byte and word count of the generated files | Claude Code PM: output style `plugin/output-styles/pm.md` 5399 bytes, 946 words, in the system prompt from the first message. Then the `crew:pm` skill 129 words plus `plugin/roles/workflow.md` 2092 words. Before the first repository work: about 3170 words. Codex PM: at start only the skill and role descriptions; the `crew-pm` skill (138 words) then reads `codex/crew/roles/pm.md` (836 words) and the workflow (2092 words): about 3070 words. Specialists at start (role plus contract): developer 938, QA 1618, code analyzer 1079 words; the contract is 606 of them | No finding. Text that can go without a rule: `roles/pm.md:5` (20 words, describes delivery and holds no rule) and the last sentence of `roles/pm-output-style.md:8` (12 words, repeats `roles/pm.md:3`). Together about 1 % of the PM's start text. Step 3 (lighter context) owns larger cuts; ANALYSIS-007, 008 and 010 are deferred there |
| Performance | Not applicable | Scripts run once per build, install or check | Not applicable |

## Findings

### ANALYSIS-031: Crew's names, the profile headings and the settings keys in `crew.ps1` have no drift test

- Severity: suggestion
- Related task / requirement: 4.3; crew-check spec "Kinds of problems" and "A clean repository"; profile spec "A profile template"; design decision 5
- Locations: `scripts/crew.ps1:30-34` (`$CrewNames`), `scripts/crew.ps1:37-47` (`$Headings`, `$SettingsKeys`, `$EntryKeys`); counterparts `roles/*.md`, `templates/*.md`, `templates/profile.md:7-120`, `docs/profile-example.md`; third copy of the headings at `tests/Check.Tests.ps1:26`
- Observation: the lists are copies of facts that live in other files. If a template is added to `templates/` and not to `$CrewNames.template`, `crew check` does not report a project template with that name. If a heading or key changes in `templates/profile.md` and not in `crew.ps1` (or the reverse), a user who copies the template gets errors at the first `crew check`. All 37 tests pass in both cases, so the drift would go into a release. Task 2.3 calls `docs/profile-example.md` "test input for `crew check`", but no test uses it. Today both files pass (checked by hand, see "Analysis performed").
- Proposed improvement and benefit: add two tests to `tests/Check.Tests.ps1`, no change to `crew.ps1` (the one table is a PM decision). (1) For each `templates/*.md` base name, write `.agents/templates/<name>.md`, and for each `roles/*.md` with a `name:` front matter plus `pm`, write `.claude/agents/<name>.md`; expect one "name of a Crew" error for each. (2) In a fixture without project roles, copy `templates/profile.md` and then `docs/profile-example.md` to `.agents/profile.md`; expect no `error:` line. About 20 lines. The fixture headings at `Check.Tests.ps1:26` can then stay as they are, because test (2) ties the script to the template.
- Behavior-preservation risks: none; tests only.
- Evidence type: source observation
- Verification / measurement plan: the two tests pass; they fail after a temporary rename of one heading in `templates/profile.md` or one new file in `templates/`.
- Relationship: none

### ANALYSIS-032: The check tests fix the pin at 1.13.1 and test equal versions twice

- Severity: suggestion
- Related task / requirement: 4.4; openspec-versions spec "Upgrade procedure"; roadmap step 4a
- Locations: `tests/Check.Tests.ps1:33`, `:49`, `:168`, `:172-175`, `:181` (the literal `1.13.1`, and `1.9.0` / `1.20.0` chosen around it); `tests/Check.Tests.ps1:160-162` against `:68-72`
- Observation: step 6 of `docs/openspec-upgrade.md` moves the pin. At roadmap step 4a (to 2.x) five tests fail: the clean fixture writes 1.13.1 skills and passes CLI 1.13.1, two regexes name 1.13.1, and `1.20.0` is then older than the pin, so "compares versions as versions" fails. The failure is loud but blocks the documented procedure with test edits that are not in it. Separately, "gives no version warning when the versions are equal" (`:160-162`) runs the same clean fixture as "reports no problem for a clean repository" (`:68-72`); "no problems" already excludes a warning. Each test starts `pwsh` (about 1.2 s).
- Proposed improvement and benefit: in `BeforeAll`, read `$script:Pin = (Get-Content (Join-Path $script:Repo 'openspec-version.txt') -Raw).Trim()` and use it as the default of `Write-OpenSpecSkills` and `Invoke-Check` and in the two regexes (escaped). For older and newer, build versions from the pin (major minus or plus one, or `0.0.1` and `999.0.0`; for the text-order case use a minor of 9 against a pin whose minor is 10 or more, or drop the case if [version] parsing is kept as the only rule, see ANALYSIS-037). Delete `:160-162` and name `:68` "reports no problem for a clean repository with equal versions", so task 4.4's "equal versions" stays covered. Moving the pin then needs no test edit.
- Behavior-preservation risks: the text-order case must still fail when versions compare as text.
- Evidence type: source observation
- Verification / measurement plan: with a temporary copy whose pin is `2.4.1` (the spec's example), the Check tests pass without edits.
- Relationship: none

### ANALYSIS-033: The install keeps branches for a build that has no skills or kit folder, and in that case it empties `~/.crew`

- Severity: suggestion
- Related task / requirement: 4.1; distribution spec "Install for Codex"
- Locations: `scripts/install.ps1:70-72`, `:76-78`, with `:62` (`$allFiles`) and `:39-46`
- Observation: the build always makes `codex/skills/crew-pm/` and `codex/crew/` when it makes `codex/agents/`. The two `if (Test-Path ...) else @()` branches serve only a broken or partial tree. In that tree `Sync-Files` gets no files, and with `$allFiles` it removes every file under `<TargetHome>/.crew` (with `$crewOnly`, every `crew-` skill). The result is a half-installed kit and exit code 0. The roles check at `:57-60` already turns the same case for `codex/agents` into a clear error, and its test (`Install.Tests.ps1:94-100`) stays valid.
- Proposed improvement and benefit: replace the two branches with `@(Get-ChildItem -LiteralPath $skillsRoot -Recurse -File -Force)` and the same for `$kitRoot`. With `$ErrorActionPreference = 'Stop'` a missing folder then stops the install before it removes anything. Removes 4 lines and the wipe.
- Behavior-preservation risks: none for a built tree. The error text for a missing `codex/crew` becomes the PowerShell "Cannot find path" message, inside the script's `install:` line.
- Evidence type: source observation
- Verification / measurement plan: Install tests pass; a fixture without `codex/crew` and a home that has `.crew/roles/contract.md` exits with 1 and keeps that file.
- Relationship: none

### ANALYSIS-034: `build.ps1` has an unused function and a table column with one value

- Severity: suggestion
- Related task / requirement: 3.1
- Locations: `scripts/build.ps1:93-95` (`Use-Client`); `scripts/build.ps1:29-38` (`Codex = $true` in all 8 rows) and `:203-208`
- Observation: `Use-Client` has no caller; `Add-Output` (`:127`) and the TOML step (`:158`) do the replacement themselves. Every copy row goes to Codex, and only `roles/pm.md` skips Claude Code, so the `Codex` column is an option that nobody uses and the `$wanted` map at `:203` exists for it.
- Proposed improvement and benefit: delete `:93-95`. Drop the `Codex` key and write the copy loop as "always Codex, Claude Code when `Claude`". About 6 lines fewer; one less thing to set when a row is added.
- Behavior-preservation risks: none; `build.ps1 -Verify` shows that the outputs do not change.
- Evidence type: source observation
- Verification / measurement plan: `build.ps1 -Verify` exits with 0 after the edit without a rebuild; Build tests pass.
- Relationship: none

### ANALYSIS-035: The stale-file scan counts hidden files that the system makes

- Severity: suggestion
- Related task / requirement: 3.1; distribution spec "Scripts run on Windows and macOS"
- Locations: `scripts/build.ps1:227` (`Get-ChildItem ... -Recurse -File -Force`)
- Observation: `-Force` includes hidden files. The build makes no hidden file in its generated folders. On macOS, Finder writes `.DS_Store` into a folder it shows (for example `plugin/agents/`); on Windows, Explorer can write `desktop.ini` or `Thumbs.db`. Such a file makes `-Verify` fail with "no source makes it any more", and a build deletes it. macOS is the next platform of the roadmap.
- Proposed improvement and benefit: remove `-Force` at `:227`. PowerShell then skips dot-files on macOS and files with the hidden attribute on Windows. One word.
- Behavior-preservation risks: a hidden stale file in a generated folder is no longer reported. The build never makes one.
- Evidence type: source observation; the macOS effect is not tried
- Verification / measurement plan: Build tests pass. On Windows, a hidden file in `plugin/agents/` (attribute set with `attrib +h`) no longer fails `-Verify`. macOS: unverified until a macOS run.
- Relationship: none

### ANALYSIS-036: `crew check` reports an error kind that no spec has, and no test covers it

- Severity: suggestion
- Related task / requirement: 4.3; crew-check spec "Kinds of problems"; profile spec "A profile template"
- Locations: `scripts/crew.ps1:114-119`; `templates/profile.md:3` ("keep the headings and their order")
- Observation: the check reports an error when all headings exist but are in another order. The spec's kinds are a missing profile and a missing required section. Roles read the profile by heading, so the order changes nothing that a role does. No test triggers this branch.
- Proposed improvement and benefit: delete `crew.ps1:114-119` (6 lines) and keep "keep the headings" in the template as advice. If the PM wants the order rule, add it to the crew-check spec and add a test instead.
- Behavior-preservation risks: a profile with moved sections no longer gets an error. No role depends on the order.
- Evidence type: source observation
- Verification / measurement plan: Check tests pass; a fixture with "Safety" before "Tests" gives no error.
- Relationship: none

### ANALYSIS-037: The version comparison has a text fallback that one normalizing call removes

- Severity: suggestion
- Related task / requirement: 4.4; openspec-versions spec "Version comparison"
- Locations: `scripts/crew.ps1:168-170` (`Compare-Version` with `try`/`catch` and `CompareOrdinal`), `scripts/crew.ps1:187-188` (skill version taken raw from `generatedBy`)
- Observation: the CLI version and the pin pass through `Get-Version` (`:163-166`), which keeps only `\d+\.\d+\.\d+`, so `[version]` never fails for them. Only the raw skill version can fail, for example `1.13.1-beta`, and then the text order decides. For `1.13.1-beta` against `1.13.1` it gives "newer than Crew's pin: update Crew first", which is wrong advice.
- Proposed improvement and benefit: store `Version = (Get-Version $Matches[1])` at `:188` and make `Compare-Version` a single `([version]$A).CompareTo([version]$B)`. A skill whose `generatedBy` has no version gets `$null`, which is then reported as a difference. Two lines fewer, and one rule for all three versions.
- Behavior-preservation risks: a prerelease skill then counts as its release version, with no warning against an equal pin. OpenSpec in use is 1.13.1 everywhere (spec), so no real input changes.
- Evidence type: source observation
- Verification / measurement plan: Check tests pass, including "compares versions as versions, not as text".
- Relationship: ANALYSIS-032 (the text-order test)

### ANALYSIS-038: The how-to names role files that are not in either kit

- Severity: suggestion
- Related task / requirement: 5.2; design decision 1 (shipped `docs/how-to.md`)
- Locations: `docs/how-to.md:5-12` (table "Where in the kit"), `docs/how-to.md:48`; shipped as `plugin/docs/how-to.md` and `codex/crew/docs/how-to.md`
- Observation: the table says `roles/developer.md`, `roles/qa.md` and `roles/code-analyzer.md` are "in the kit", and line 48 says the model defaults are in "the front matter of" those files. Neither kit has them: Claude Code has `plugin/agents/<role>.md`, Codex has `~/.codex/agents/crew-<role>.toml`, and the front matter keys there are `model`/`effort` and `model`/`model_reasoning_effort`. `roles/pm.md` is in the Codex kit only. The workflow sends the PM to this page (`roles/workflow.md` "Known client restrictions" links), so a PM that follows the table looks for files that are not there.
- Proposed improvement and benefit: rename the column to "Source in Crew's repository" and add one sentence: "The build puts the specialist roles into `agents/` of the plugin and into `~/.codex/agents/crew-<role>.toml`". At line 48, say "the front matter of each generated agent file". Two lines.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: every path in the table exists in the repository; the generated copies follow after a build; `build.ps1 -Verify` exits with 0.
- Relationship: same kind as ANALYSIS-001 (kit text that points to files that are not shipped)

### ANALYSIS-039: A fixed plugin `version` stops updates of a copied install

- Severity: suggestion
- Related task / requirement: 3.2, 5.1; distribution spec "Claude Code plugin"; design decision 1 ("Claude Code installs a plugin from the Git repository"); roadmap open question on a plugin from a GitHub repository
- Locations: `plugin/.claude-plugin/plugin.json:3` (`"version": "0.1.0"`); `README.md:57-61` (Update)
- Observation: the Claude Code documentation (plugins, "Versions and updates", read through Context7 on 2026-12-18) says that a set `version` keeps users on their cached copy until the string changes, and `claude plugin update` then prints that the plugin is at the latest version. A plugin from a local-path marketplace loads in place and ignores the field. The README installs from a local path, so today nothing breaks. For an install from the Git repository, which the design and the roadmap name, a pull of new roles reaches nobody until someone bumps `0.1.0`, and no step in the README or the build says to bump it.
- Proposed improvement and benefit: remove the `version` line from `plugin/.claude-plugin/plugin.json` (the marketplace entry has none), so a Git install follows commits. One line. Alternative: keep it and add "bump `version` in `plugin/.claude-plugin/plugin.json`" to the release steps.
- Behavior-preservation risks: none for the local-path install.
- Evidence type: source observation, with the client documentation; not tried
- Verification / measurement plan: `claude plugin validate ./plugin` still passes with the known warnings.
- Relationship: none

### ANALYSIS-040: The README's test command needs Pester 5, which it does not say

- Severity: suggestion
- Related task / requirement: 5.1 ("each command in it runs as written on Windows"); design decision 8 (Pester 5)
- Locations: `README.md:80`; tests `tests/*.Tests.ps1` (Pester 5 syntax: `BeforeAll` at file level, `Should -Be`)
- Observation: Windows ships Pester 3.4.0 in the Windows PowerShell module path, which `pwsh` also searches. On a machine without a newer Pester, `Invoke-Pester -Path tests` loads 3.4.0 and the tests fail with errors that do not name the cause. The ledger records this case for this machine (2026-12-18 20:25). The tests have no `#Requires -Modules` line.
- Proposed improvement and benefit: in `README.md:80` add "Needs Pester 5 or later: `Install-Module Pester -MinimumVersion 5.0 -Scope CurrentUser`". Optionally `#Requires -Modules @{ ModuleName = 'Pester'; ModuleVersion = '5.0' }` at the top of each test file, for a clear error. One line.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: the README names the version; on this machine (Pester 6.3.0) the tests still pass.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-021 | `untracked=47/1abde5156fc1` | `roles/code-analyzer.md:34` ends at "raise no new suggestions." and `:35` starts "- Record client, version, mode, and the resolved model ID in the report." as its own bullet. The generated copies follow: `plugin/agents/code-analyzer.md:34` and `codex/agents/crew-code-analyzer.toml:32` start with the same bullet. A search for "suggestions.- Record" in the three files: 0 matches. `build.ps1 -Verify` exits with 0. Regression: no rule text lost; the bullet list at `:32-36` has five items, as before the join. Note, not a finding: `roles/code-analyzer.md:27-28` has no blank line between the last bullet and "## Role-specific checks"; a heading interrupts a list item in CommonMark, so it renders as a heading and no rule changes | verified |

## Assessment and limitations

The scripts meet the specs on reading and on the tests: the build is repeatable and its verify mode detects edited, missing and stale outputs; the install touches only `crew-` files and `~/.crew`; `crew check` reports each kind of problem of the spec, and the TOML writing is correct. No critical finding and no warning. Ten suggestions: two drift tests (ANALYSIS-031, 032), four removals of code that serves no case here (ANALYSIS-033, 034, 036, 037, about 18 lines in all), one macOS hazard (ANALYSIS-035), and three documentation fixes (ANALYSIS-038, 039, 040). ANALYSIS-021 is verified.

Note for the orchestrator, not a finding: the copy table and `$GeneratedFolders` (`build.ps1:29-38`, `:51-52`) have no check that every output lies in a generated folder. A row that writes into a new folder works, but if that row is later removed, its old output stays and `-Verify` passes. `plugin/openspec-version.txt` is this case by PM decision. A one-line guard in `Add-Output` would close it; there is no trigger today.

Not performed: no client session, no `claude plugin validate` (the PM ran it), no macOS run, no check of the OpenSpec CLI behavior named in `docs/openspec-upgrade.md:13` (`openspec update --force`). `scripts/review-identity.ps1` was read but not analyzed in depth: it is carried over from the source project and has no test in `tests/`, which design decision 8 does not ask for. All checks ran on Windows. Writes: this report, and two temporary fixture folders in the system temporary folder, which are removed. The orchestrator owns triage and ledger status.
