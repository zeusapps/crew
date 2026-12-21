# Analysis report: overlay-mode / Analysis 1 (final review)

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-21 10:00 UTC
- Change root / assignment: `openspec/changes/overlay-mode`, Analysis 1, the final review
- Task and requirement references: tasks 1.1, 2.1, 3.1; [proposal](../proposal.md), [design](../design.md), [specs](../specs/)
- Scope and relevant neighboring paths: `git diff f5ae8cd -- roles templates docs/how-to.md README.md scripts tests` and `tests/Overlay.Tests.ps1`. Neighbors read: `docs/openspec-upgrade.md`, `scripts/build.ps1` (the copy list).
- Baseline commit: `f5ae8cd`
- Implementation identity (before): `Summary: head=456ee1d baseline=f5ae8cd files=21 diff=13f6a7395e70 untracked=1/2c468ddd0a7e` (untracked `tests/Overlay.Tests.ps1`, SHA-256 `6b85e9c1...0d1d`)
- Before/after identity: after the analysis, the same summary line. No unexpected change. No `testResults.xml` at the root. `~/agent-work` does not exist.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Duplication | Read the `crew.ps1` diff and compared the new code with the existing helpers | `scripts/crew.ps1` lines 960-1002 and 1128-1259 | ANALYSIS-001, ANALYSIS-002, ANALYSIS-003 |
| Placement | Read `scripts/build.ps1` lines 38-39 (explicit copy list) and the helper sections of `crew.ps1` | A separate script needs a new build entry and shared helpers (`Get-Version`, `ConvertFrom-DryRun`, `Test-OpenSpecName`, `$WorkflowSkills`, `Invoke-Git`) by dot-sourcing or copies | Keep one file. Move only the shared helpers (ANALYSIS-002) |
| Architecture | Checked each overlay branch in the check code | `crew.ps1` lines 564-565 have an overlay branch; lines 591, 594 and 603 do not | ANALYSIS-004 |
| Rules in one place | Searched `roles/`, `templates/`, `docs/how-to.md`, `docs/ledger.md`, `README.md` for detection, `--store`, worktrees, `--add-dir`, the pull-request flow and the profile exception | Detection, `--store`, records in the store: only `roles/workflow.md` lines 84-91. Pull-request flow: `roles/workflow.md` line 148, `roles/pm.md` lines 32-33 and `templates/profile.md` line 134, the same split as the `merge` flow before. Profile exception: `roles/workflow.md` line 80. Worktree rerun and `--add-dir`: `roles/workflow.md` lines 90-91 and `docs/how-to.md` lines 117-118 (user steps that point to the rules) | Acceptable. One rule is in no place: ANALYSIS-005 |
| Developer choices | Read `Invoke-OverlayCore` and `docs/openspec-upgrade.md` | See "Assessment" | No finding for the three stops or the how-to question |
| Skills profile (question 4) | Isolated probe: `XDG_CONFIG_HOME`, `XDG_DATA_HOME`, `HOME`, `USERPROFILE`, `CODEX_HOME` in a temporary folder. `openspec init --help`, `openspec config --help`, `openspec config profile --help`, `openspec config list [--json]`, `openspec config set`, then `openspec init <temp> --tools 'claude,codex' --scope project --force --no-animation` with the core profile and with a custom profile | Core profile: 7 skills, no `openspec-verify-change` (`openspec-update-change` is in core). Custom with `explore,propose,apply,verify,archive,update`: 8 skills including verify. `init --profile` takes only `core` or `custom`, and `custom` reads the workflows of the global configuration. The store's `openspec/config.yaml` has no profile or workflow key. Init took 2.4-4.1 s. The temporary home stayed empty | ANALYSIS-006 |
| Test isolation | Read both test files; probe of a child `pwsh` with `USERPROFILE` and `HOME` set to a temporary folder | `[Environment]::GetFolderPath('UserProfile')` gave the real profile folder; `$HOME` gave the temporary folder | ANALYSIS-007. All tests pass `-OverlayRoot`, so no test reached the real home today |
| Test run time | `Invoke-Pester` on `tests/Overlay.Tests.ps1` (12 tests); one filtered test of `tests/Check.Tests.ps1` (`*a clean overlay reports no problem*`). Test results file off | Overlay file: 12 passed in 129.7 s (QA ran the full suite at the same time). One check overlay test: 9.0 s; it runs `crew overlay` twice | ANALYSIS-008 |
| Performance of `crew overlay` | Timing from the tests | One first run is 8-13 s: `pwsh` start, `openspec --version`, `store list`, `store setup`, `init`. Once for each worktree | Acceptable. No finding |

## Findings

### ANALYSIS-001: The overlay's file lists and exclude lines are built twice

- Severity: suggestion
- Related task / requirement: 1.1, 2.1; "The client files of a checkout", "Check in overlay mode"
- Locations: `scripts/crew.ps1` lines 983-1001 (`Test-Overlay`) and 1157-1160, 1230-1253 (`Invoke-OverlayCore`)
- Observation: The literals `/.claude/settings.local.json` and `/AGENTS.override.md`, the loop over `'.claude/skills', '.agents/skills'` with `Test-OpenSpecName`, the `git rev-parse --git-path info/exclude` call and the "missing lines" filter are written in both functions. The tracked-file checks use 4 `git ls-files` calls in `Test-Overlay` and 3 in `Invoke-OverlayCore`; one call with all paths gives the same result. If one copy changes (for example a new client file), the check and the setup disagree: the check then warns on every clean overlay, or misses a line.
- Proposed improvement and benefit: One `$OverlayClientFiles = @('.claude/settings.local.json', 'AGENTS.override.md')`, one `Get-OverlayExcludeLines($StoreRoot)` that gives the wanted lines (client files plus one line for each store skill folder), and one `Get-ExcludePath`. Each function then compares or appends. One `git ls-files` call for each function. About 15 lines less, and one rule for the exclude lines.
- Behavior-preservation risks: `Invoke-OverlayCore` takes the skill lines from the copies that it made; `Test-Overlay` takes them from the store. These are the same folders after a run. Keep the order of the appended lines.
- Evidence type: source observation
- Verification / measurement plan: `Invoke-Pester -Path tests/Overlay.Tests.ps1` and the `crew check: overlay mode` block of `tests/Check.Tests.ps1`.
- Relationship: none

### ANALYSIS-002: Shared helpers are in the overlay section, and some duplicate older helpers

- Severity: suggestion
- Related task / requirement: 1.1, 2.1
- Locations: `scripts/crew.ps1` lines 1072-1112 (`Invoke-Git`, `Invoke-OpenSpecCli`, `Get-CliMessage`, `Test-SamePath`), 481-503 (`Get-DryRun`), 518-532 (`ConvertFrom-DryRun`, `Get-DryRunMessage`), 537-538 (`Test-Versions` reads the CLI version), 1007-1011 and 1129-1131 (pin read), 327 (`Test-BaseBranch` calls `git` directly)
- Observation:
  - `Invoke-Git` is under the heading "crew overlay", but `Invoke-Check` and `Test-Overlay` use it. `Test-BaseBranch` still calls `& git` directly: two ways for one job.
  - `Invoke-OpenSpecCli` repeats the telemetry save and restore of `Get-DryRun`.
  - `Get-CliMessage` adds nothing to `Get-DryRunMessage`: that function already falls back to the first line of text, so the wrapper differs only for empty text (`''` against `$null`).
  - `ConvertFrom-DryRun` now also parses `openspec store list --json` (line 1188), so its name is wrong.
  - The pin file is read in two places, with different error text. The installed CLI version is read in two places: `Test-Versions` without the telemetry switch, the overlay with it.
- Proposed improvement and benefit: Keep one file (a second script needs a new build entry and shared helpers, which is more mechanism). Move `Invoke-Git`, `Invoke-OpenSpecCli` and `Test-SamePath` to the shared helpers near `Get-Version`. Make `Get-DryRun` call `Invoke-OpenSpecCli`. Remove `Get-CliMessage` and rename `Get-DryRunMessage` to `Get-CliMessage`, and `ConvertFrom-DryRun` to `ConvertFrom-CliJson`. Add one `Get-Pin` and one `Get-InstalledOpenSpec` (it honors `-OpenSpecVersion`). Use `Invoke-Git` in `Test-BaseBranch`. About 20 lines less, and one way to call each CLI.
- Behavior-preservation risks: `Get-DryRun` discards stderr today (`2>$null`); `Invoke-OpenSpecCli` merges it. `ConvertFrom-DryRun` starts at the first `{`, so stderr text before the JSON is safe, but a `{` in a stderr warning would break the parse: keep `2>$null` for the dry run, or give `Invoke-OpenSpecCli` a switch. The pin's error text changes.
- Evidence type: source observation
- Verification / measurement plan: `Invoke-Pester -Path tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`, `tests/Migrate.Tests.ps1`; `pwsh -File scripts/build.ps1 -Verify`.
- Relationship: none

### ANALYSIS-003: Two ways to stop with exit code 1

- Severity: suggestion
- Related task / requirement: 1.1
- Locations: `scripts/crew.ps1` lines 1116-1126 (`Invoke-Overlay`, `Stop-Overlay`), 767-798 (`Invoke-Migrate`)
- Observation: `migrate` writes its error and returns 1 (`& $fail '...'; return 1`, prefix `crew migrate:`). `overlay` throws a message with the text prefix `overlay:`, catches it, cuts 8 characters and writes `error:`. Any other exception text that starts with `overlay:` is caught in the same way. The three subcommands print three different prefixes (`crew:`, `crew migrate:`, `error:`).
- Proposed improvement and benefit: Use the pattern of `migrate` (write the message, `return 1`) and the prefix `crew overlay:`. That removes `Invoke-Overlay` as a wrapper and the string test. If the throw is kept for the nested calls, throw a dedicated exception type in place of a text prefix.
- Behavior-preservation risks: The tests match `error:` (`tests/Overlay.Tests.ps1` line 200). Change the test with the prefix.
- Evidence type: source observation
- Verification / measurement plan: the `nothing reaches the team's history` block of `tests/Overlay.Tests.ps1`.
- Relationship: none

### ANALYSIS-004: The check's OpenSpec advice is the repository advice in overlay mode

- Severity: warning
- Related task / requirement: 2.1; "Check in overlay mode", design decision 8
- Locations: `scripts/crew.ps1` lines 591, 594, 603 (and the overlay branch at 564-565); `docs/openspec-upgrade.md` line 19 (step 7)
- Observation: In overlay mode, `Test-Versions` reads the store. One message has an overlay branch (lines 564-565). The others still say "run openspec update in the repository", and the missing-skill warning names `.claude/skills` relative to the checkout, not the store. In overlay mode the fix is `crew overlay` (it runs `openspec init` in the store and refreshes the copies). Build 1 found that `openspec update` takes no store, and the repository has no `openspec/`. `docs/openspec-upgrade.md` step 7 also says only "run `openspec update` there". The overlay-mode branches are spread over single messages, so each new message must remember them.
- Proposed improvement and benefit: Compute the fix text and the skills folder once at the start of `Test-Versions` (for example `$update = if ($script:StoreRoot) { 'run crew overlay in this checkout' } else { 'run openspec update in the repository' }` and `$skillsShown = Get-Relative (Join-Path (Get-SpecRoot) ...)`), and use them in lines 564, 591, 594 and 603. Add "or `crew overlay <checkout>` in overlay mode" to step 7 of `docs/openspec-upgrade.md`. Same number of lines; correct advice.
- Behavior-preservation risks: Messages outside overlay mode stay word for word; the Check tests match some of them.
- Evidence type: source observation
- Verification / measurement plan: A check test in overlay mode with a store that lacks `openspec-verify-change` (that state comes from the default profile, see ANALYSIS-006): the warning names the store folder and says `crew overlay`.
- Relationship: ANALYSIS-006 shows how a store reaches this state.

### ANALYSIS-005: The Stage line while the pull request is open is in no rule

- Severity: warning
- Related task / requirement: 3.1; `profile` spec, scenario "Waiting for the team"; design decision 7
- Locations: `roles/workflow.md` line 148 ("Commits"), `roles/pm.md` lines 32-33, `docs/ledger.md`
- Observation: Design decision 7 says "The Stage line is `Gate B` until the push, then `6. Close` with 'waiting for the pull request'", and the spec scenario needs it. No role, template or ledger document states it. Each PM would then write its own text, and the stage check in `crew check` accepts any `6. ` line. The pull-request flow itself is split over the same three places as the `merge` flow before: that is acceptable.
- Proposed improvement and benefit: Add one sentence to the `pull-request` part of "Commits" in `roles/workflow.md`: "Until the team merges it, the ledger's Stage line is `6. Close: waiting for the pull request <link>`." One place, no new mechanism.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: Search `roles/` and `docs/ledger.md` for "waiting for the pull request" after the fix; `pwsh -File scripts/build.ps1 -Verify`.
- Relationship: QA may report the same scenario gap; the orchestrator keeps one.

### ANALYSIS-006: With OpenSpec's default profile, `crew overlay` makes a store without `openspec-verify-change`

- Severity: warning
- Related task / requirement: 1.1; "OpenSpec skills in overlay mode" ("copy Crew's workflow skills"); ledger History, Build 2
- Locations: `scripts/crew.ps1` lines 1209-1210 (`openspec init` in the store), 94 (`$WorkflowSkills`); `tests/Check.Tests.ps1` (`New-OverlayCase`, the `Write-OpenSpecSkills` workaround and the second `crew overlay` run); `docs/openspec-upgrade.md` line 7
- Observation: Measured in an isolated configuration: with the core profile, `openspec init --tools 'claude,codex' --scope project` writes 7 skills and no `openspec-verify-change`. With a custom profile with Crew's six workflows, it writes 8, verify included. OpenSpec 2.4.1 has no `init` option to choose workflows: `--profile` takes only `core` or `custom`, and `custom` reads the workflows from the global configuration. The store's `openspec/config.yaml` has no profile key. So `crew overlay` succeeds on a core-profile machine, the checkout has no verify skill, and `crew check` then warns with the wrong fix (ANALYSIS-004). `docs/openspec-upgrade.md` already makes the custom profile with the six workflows a machine requirement.
- Proposed improvement and benefit: Keep the machine's profile as the one source, the requirement that the upgrade document already states. After `openspec init` and before the Git configuration and client files, test the store for each name of `$WorkflowSkills` (no extra CLI call). If one is missing, stop with: "This machine's OpenSpec profile lacks the workflow for '<names>'. Run `openspec config profile`, choose custom with explore, propose, apply, verify, archive and update, then run crew overlay again." That is about 4 lines. In the tests, write a custom-profile `config.json` (profile `custom` and Crew's six workflows) into the isolated `XDG_CONFIG_HOME` in `BeforeAll`. Then remove the `Write-OpenSpecSkills` workaround and the second `crew overlay` run from `New-OverlayCase`. Not recommended: a private `XDG_CONFIG_HOME` only for the `init` call. It gives exactly Crew's skills, but the check's dry run (`openspec update --dry-run` on the store) still uses the machine's profile. A core-profile machine would then get a permanent "profile lacks the workflow" warning on a clean overlay, unless the check also gets the private configuration: two mechanisms.
- Behavior-preservation risks: This stop comes after the store is created. The overlay folder and the store then exist, but the checkout is unchanged, and a second run after the profile fix completes. Say so in the help text, which today lists the stops before any write.
- Evidence type: measured result (isolated probe of the CLI help and two `init` runs in a temporary folder)
- Verification / measurement plan: An overlay test with the core profile in the isolated configuration: exit 1, the message names `openspec-verify-change`, the checkout has no `AGENTS.override.md`. The check overlay tests pass with a single `crew overlay` run.
- Relationship: ledger History, Build 2 note; feeds ANALYSIS-004.

### ANALYSIS-007: The default overlay root ignores the home variables, and `-OverlayRoot` exists only for tests

- Severity: suggestion
- Related task / requirement: 1.1; design decision 9
- Locations: `scripts/crew.ps1` lines 1261-1265 (`Resolve-OverlayRoot`), 41-43, 71-72, 80 (help and parameter); `tests/Overlay.Tests.ps1` lines 12-23, 53-56
- Observation: `[Environment]::GetFolderPath('UserProfile')` ignores `USERPROFILE` on Windows. A child `pwsh` with `USERPROFILE` and `HOME` set to a temporary folder gave the real profile folder from `GetFolderPath`, and the temporary folder from `$HOME`. So the tests' home isolation does not cover the default root: a test without `-OverlayRoot` would write into the real `~/agent-work`. Today every test passes `-OverlayRoot`, so nothing leaked. The design says that `-OverlayRoot` is for tests.
- Proposed improvement and benefit: Use `Join-Path $HOME 'agent-work'`. `$HOME` follows `USERPROFILE` on Windows and `HOME` on macOS. Then the tests' existing home isolation covers the default, and `-OverlayRoot` can go: its help lines, the parameter and `Resolve-OverlayRoot` (about 8 lines). The tests drop the argument and find the overlay under the isolated home. If `-OverlayRoot` stays, still change the default to `$HOME`, so that a forgotten argument stays in the temporary folder.
- Behavior-preservation risks: On a normal machine, `$HOME` and `GetFolderPath('UserProfile')` give the same folder. The brief and the help text name `-OverlayRoot`; update them with the code.
- Evidence type: measured result (the child `pwsh` probe)
- Verification / measurement plan: `tests/Overlay.Tests.ps1` with no `-OverlayRoot`, and a check after the run that the real `~/agent-work` does not exist.
- Relationship: none

### ANALYSIS-008: The overlay tests take about 3 minutes; half of the `crew overlay` runs repeat a setup

- Severity: suggestion
- Related task / requirement: 1.1, 2.1
- Locations: `tests/Overlay.Tests.ps1` (12 tests); `tests/Check.Tests.ps1`, the block `crew check: overlay mode` (`New-OverlayCase`, and its environment block, which copies `tests/Overlay.Tests.ps1` lines 11-24)
- Observation: Measured: `tests/Overlay.Tests.ps1` ran in 129.7 s (12 tests, 3.6-19.6 s each, while QA's full suite ran at the same time). One check overlay test ran in 9.0 s. `New-OverlayCase` runs `crew overlay` twice for each of 6 tests: the second run exists only for the verify workaround of ANALYSIS-006. Each `crew overlay` run starts `pwsh` and 4 OpenSpec processes. The environment isolation block is copied in both files.
- Proposed improvement and benefit: (1) The fix of ANALYSIS-006 removes the second run in `New-OverlayCase`, about 3-4 s for each of 6 tests. (2) In the check block, make one overlay case in `BeforeAll` for the tests that only read (clean overlay, worktree, ledger), and restore the profile text after the tests that change it. (3) Optional: merge the `-Name` test into the first-run test. Expected: the two blocks take about half the time. No new framework.
- Behavior-preservation risks: Shared cases couple tests; restore every file that a test changes.
- Evidence type: measured result (the two run times); the saving is a performance hypothesis
- Verification / measurement plan: Time the two blocks before and after with `Invoke-Pester -Configuration` and `Run.PassThru` (`Duration`), on a machine with no other suite running.
- Relationship: ANALYSIS-006

## Re-verification

Not applicable: first analysis of this change.

## Assessment and limitations

- Question 1, placement: The overlay code belongs in `scripts/crew.ps1`. The build copies named files (`scripts/build.ps1` lines 38-39). A second script would need a new entry and copies or dot-sourcing of 5 shared helpers. Keep one file, and move the shared helpers out of the overlay section (ANALYSIS-002). The overlay-aware check is placed well: one detection point in `Invoke-Check`, `Get-SpecRoot` and `$script:ProfileShown` in place of the literals. The duplicates are in ANALYSIS-001 and ANALYSIS-002. The missing advice branches are in ANALYSIS-004.
- Question 2, one place: Detection, `--store`, records in the store and the profile exception are each in one place in `roles/workflow.md`. The how-to only gives the user's steps and points to the rules. The pull-request flow follows the existing split of the `merge` flow. The gap is the Stage line while waiting (ANALYSIS-005).
- Question 3, the developers' choices:
  - The stop for an OpenSpec version other than the pin is right, and simple. `docs/openspec-upgrade.md` says "No repository moves before Crew's pin moves". `crew overlay` itself generates the skills, so a warning would move the overlay's skills off the pin without notice.
  - The stop for an untracked `AGENTS.override.md` that is not Crew's is one line, and it prevents an overwrite of the user's own file. Codex would read that file in place of `AGENTS.md`. Keep it.
  - The stop for invalid JSON is one `try`. Without it, the same input would stop with exit code 2 and the raw .NET message, also before any write. The object test is needed because the code adds members. Keep both.
  - The how-to question "which store do you use?" tests the one new thing that overlay mode adds, the detection by the PM. The subagent question tests the plugin install, which overlay mode does not change and the install section already checks. Keep it.
- Question 4, skills: see ANALYSIS-006. No `init` option and no store-local setting chooses the workflows in OpenSpec 2.4.1. The simplest correct design is a stop after `init`, against `$WorkflowSkills`, with the `openspec config profile` advice.
- Question 5, tests: The isolation is complete for every path that the tests use. The default root is not covered by the home variables (ANALYSIS-007). Run time: ANALYSIS-008.
- Not in my scope, for QA: `openspec init --force` "discards affected global skill edits without prompting" (its help text). In my isolated probe with an empty home, it wrote nothing in the home folder. I did not test a home with global OpenSpec skills.
- Checks run: `Invoke-Pester` on `tests/Overlay.Tests.ps1` (12 passed) and one filtered test of `tests/Check.Tests.ps1` (passed). The full suite was not run (QA owns it). No `testResults.xml` was left. The isolated probe folder was deleted after use. I wrote nothing outside this report and the temporary folder.
