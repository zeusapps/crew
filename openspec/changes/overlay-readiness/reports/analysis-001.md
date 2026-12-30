# Analysis report: overlay-readiness / Analysis 1

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / native subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 (UTC); the second identity was recorded at 10:59
- Change root / assignment: `openspec/changes/overlay-readiness` / Analysis 1
- Task and requirement references: [tasks](../tasks.md) 2.1 to 4.2, [design](../design.md) decisions 1 to 9, the [spec deltas](../specs/)
- Scope and relevant neighboring paths: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`, `roles/`, `skills/pm.shared.md`, `templates/profile.md`, `docs/how-to.md`, `README.md`. For the generated copies: only that the build makes them
- Baseline commit: `47badd2`
- Implementation identity (before): diff SHA-256 `5ec74e07693dfd65c482c080969968862e576ff0a779b004c3ccde83c94a16ba`, no untracked files. `Summary: head=310a1cf baseline=47badd2 files=33 diff=5ec74e07693d untracked=0/e3b0c44298fc`
- Before/after identity: the summary line after the analysis is the same. No unexpected change
- Prior reports / rechecked findings: none

## Analysis performed

All commands ran on Windows with PowerShell 7.6.11 and no window. Trials used temporary folders outside the repository, which are deleted.

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Generated copies | `pwsh -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files", exit 0 | Passed. The copies come from the build |
| Architecture, decision 1 | Read `Get-ProjectAddonRoot` and its callers | One function gives the folder to the checks. One message text chooses the place again | ANALYSIS-002 |
| Architecture, decisions 2 to 9 | Read the diff against the design; searched the sources for the profile path and the add-on folder | The four role files give no fixed path. The other places name both locations | No drift, except the text of ANALYSIS-001 |
| The `agent` warning | Trial: `crew check` on a scratch repository with `agent` in `.claude/settings.json` | The warning says "Remove the setting" | ANALYSIS-001 |
| The template warning | Trial: `crew check` with the template of `47badd2` as the profile, then with the current template | 0 warnings, then 1 warning | ANALYSIS-005 |
| The OpenSpec stop | Trial: `crew overlay` with `-OpenSpecVersion 99.0.0` in an isolated home | It stopped with both versions and the install command, exit 1, and wrote nothing | Works. Used for ANALYSIS-003 |
| The printed install command | Trial: passed `@fission-ai/openspec@1.13.1` without quotes from `pwsh` to `node` | The argument arrived unchanged | Works in PowerShell. The install itself was not run |
| Tests and the real home folder | Read every place in `tests/` that runs `crew.ps1` or sets a home variable | Every `crew check` run is in `tests/Check.Tests.ps1`, which sets the home variables first | No test reads or writes the real settings. The restore has a defect: ANALYSIS-004 |
| Performance | Read only, not measured | Each check reads at most three small settings files once, and reads the profile and the template once more. The same run starts Git and can start the OpenSpec CLI | Hypothesis: the added cost is too small to notice. No measurement is needed |
| macOS | Read only | Paths use `Join-Path`; `$HOME` follows `HOME`; the new fake CLI has a shell branch | No problem found. Nothing was run on macOS |
| Clients | Read the sources and the build result | Claude Code and Codex get the same text and the same script | No gap found. No client session was run |

## Findings

### ANALYSIS-001: The `agent` warning gives other advice than the how-to

- Severity: warning
- Related task / requirement: 2.3, 4.1, design decision 6
- Locations: `scripts/crew.ps1:267`; `docs/how-to.md:33` and `:132`
- Observation: The message ends with "Remove the setting if this session should be the PM." The how-to says to add `"agent": ""` to `.claude/settings.local.json`. The two differ where it matters. In overlay mode, `.claude/settings.json` can be a tracked file of the team, so the message tells the user to edit a team file. For `~/.claude/settings.json`, a removal changes every repository of the user.
- Proposed improvement and benefit: Replace the last sentence with the advice of the how-to, for example: "To turn it off for this checkout, add `"agent": ""` to .claude/settings.local.json." When the local file itself has the value, the same sentence is still correct. The user then gets one instruction, and it is safe in a team repository.
- Behavior-preservation risks: None for the logic. No spec scenario fixes this sentence. The test matches the text up to "may then not be the PM", so it still passes.
- Evidence type: source observation, and the message seen in a trial
- Verification / measurement plan: Read the message, and run the `agent` tests of `tests/Check.Tests.ps1`.
- Relationship: none

### ANALYSIS-002: The text for the add-on folder chooses the place a second time

- Severity: suggestion
- Related task / requirement: 2.1, design decision 1
- Locations: `scripts/crew.ps1:412`
- Observation: `$projectShown` tests the overlay again and holds a second copy of `.agents/addons/`, with a platform separator for the other case. `Get-ProjectAddonRoot` already chose the folder, and `Get-Relative` already shows a repository path as relative and an overlay path in full.
- Proposed improvement and benefit: `$projectShown = "$(Get-Relative $projectDir)/"`. One branch less, and the choice is in one place, as decision 1 says.
- Behavior-preservation risks: The text without an overlay is the same. On Windows, the overlay path in this one message ends with `/` in place of `\`. No test checks that character.
- Evidence type: source observation
- Verification / measurement plan: Run the add-on tests of `tests/Check.Tests.ps1`.
- Relationship: none

### ANALYSIS-003: The test of a newer OpenSpec builds a fake command that it does not need

- Severity: suggestion
- Related task / requirement: 2.4
- Locations: `tests/Overlay.Tests.ps1:278-287`; `scripts/crew.ps1:233-236` and `:1297`
- Observation: The test writes a fake `openspec` with one branch for Windows and one for macOS, and changes `PATH`. The script has the parameter `-OpenSpecVersion` for this purpose, and `crew overlay` reads it through `Get-OpenSpecVersionResult`. `Invoke-Overlay` of the same test file accepts extra arguments.
- Proposed improvement and benefit: `$r = Invoke-Overlay $c.Repo $c.Root @('-OpenSpecVersion', $newer)`. It removes about nine lines and a branch that has not run on macOS.
- Behavior-preservation risks: The test no longer reads a version from a command. Every other overlay test that succeeds still does. The parameter needs an installed `openspec`, which those tests need too.
- Evidence type: source observation. A trial with the parameter gave the expected stop and no writes
- Verification / measurement plan: Run `tests/Overlay.Tests.ps1`.
- Relationship: none

### ANALYSIS-004: The tests leave `HOME` empty, and Git then loses its global configuration

- Severity: suggestion
- Related task / requirement: 2.3
- Locations: `tests/Check.Tests.ps1:14`, `:112`; the same pattern at `:882-887`, `:986` and `tests/Overlay.Tests.ps1:82`
- Observation: Windows normally has no `HOME` variable. The restore passes the saved `$null` to `[Environment]::SetEnvironmentVariable`. PowerShell turns it into an empty text, and .NET 10 then sets an empty variable and does not delete it. In a trial of this restore, `git config --global --list` ended with exit code 128, and Git no longer found the user's name. This stays until the PowerShell session that ran `Invoke-Pester` ends. The real files are not changed. The pattern was there before this change; the change adds two copies of it.
- Proposed improvement and benefit: Restore with a removal when the saved value is `$null`, as `Invoke-OpenSpecCli` does in `scripts/crew.ps1:585-586`. A session that ran the tests can then commit again.
  The new block "a settings file that sets agent" also saves and changes the home a second time, although the file already has a temporary home. It can write its file in that home and delete it in `AfterEach`. This removes one of the copies and about six lines.
- Behavior-preservation risks: Tests only. The block must delete its settings file after each test, so that the home is empty for the next one.
- Evidence type: observed in a trial of the same statements, not in a full test run
- Verification / measurement plan: In a session with no `HOME`, run `tests/Check.Tests.ps1`, and then check that `Test-Path Env:HOME` is false.
- Relationship: none

### ANALYSIS-005: An unfilled profile from an older kit gets no warning

- Severity: suggestion
- Related task / requirement: 2.2, 4.1, design decision 3
- Locations: `scripts/crew.ps1:245-251`; `docs/how-to.md:127`
- Observation: The check compares the profile with the template of the installed kit. When the template changes, an unfilled profile that an older kit wrote no longer matches. This change edits the template itself. In a trial, the template of `47badd2` as the profile gave no warning, and the current template gave one. An overlay that was made before this change and was never filled is in this state. The how-to says only that a partly filled profile is not seen.
- Proposed improvement and benefit: Add one sentence to step 3 of "Overlay mode": a profile that an older version of the kit wrote gets no warning either. Do not add a list of older templates to the script: that is more code than the risk is worth.
- Behavior-preservation risks: None, text only. The spec asks for a comparison with the kit's template, and the code does that.
- Evidence type: observed in a trial
- Verification / measurement plan: Read the sentence.
- Relationship: The roadmap line about a base branch in a new profile (task 5.1) is a second case of the same limit

### ANALYSIS-006: The template check has a guard for a file that the kit always holds

- Severity: suggestion
- Related task / requirement: 2.2
- Locations: `scripts/crew.ps1:247`
- Observation: `Test-TemplateProfile` returns with no message when `templates/profile.md` is missing from the kit. The build puts this file in every kit, and the one test that makes its own kit copies the `templates` folder. For the ledger template, `Get-KitTemplateLines` stops with an error in the same case.
- Proposed improvement and benefit: Remove the line. A broken kit then gives an error and does not skip the check silently. One line less.
- Behavior-preservation risks: With a kit that lacks the file, the check ends with exit code 2. Today it already does so for a missing ledger template.
- Evidence type: source observation
- Verification / measurement plan: Run `tests/Check.Tests.ps1`.
- Relationship: none

## Re-verification

None. This is the first analysis.

## Assessment and limitations

The structure follows design decisions 1 to 9. The new checks follow the patterns of the script: small `Test-...` functions, `Add-Problem`, and `Get-Relative` for the shown path. No finding is critical. ANALYSIS-001 is the one that I recommend to fix now: it is one sentence, and it keeps users from editing a team's file. It breaks no spec scenario.

The developer's choices:

- **`CLAUDE_CONFIG_DIR` is not read:** accept. The design names `~/.claude/settings.json`, and support for the variable would add code with no requirement behind it. A user who sets the variable can get a wrong or a missing warning.
- **A null or blank `agent` counts as empty:** accept. An empty text was tried in the client. A null value and a value of spaces were not.
- **Final newlines are left out of the comparison:** accept. An editor often adds or removes one, and the profile is still the template.
- **An empty temporary home for all tests of `tests/Check.Tests.ps1`:** accept. Without it, every test that expects "no problems" would depend on the user's settings. ANALYSIS-004 covers the restore.

The rules and documents: each changed rule has one owner in `roles/`. The how-to explains the `agent` setting in three places (the loop, overlay mode, client restrictions), as task 4.1 asks. The three agree with each other. The only contradiction is with the message of the script, ANALYSIS-001.

Not done: the Pester tests (QA runs the suite), any run on macOS, any Codex session, the install commands of the README, and any performance measurement. No write outside this report was made in the repository. No decision is needed beyond the triage.
