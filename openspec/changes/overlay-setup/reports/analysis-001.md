# Analysis report: overlay-setup / 1

## Review target

- Reviewer / role: code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 (from `claude --version`), native subagent, auto mode, `claude-opus-5-6`
- Date: 2026-12-30 16:31 UTC
- Change root / assignment: `openspec/changes/overlay-setup` / Analysis 1
- Task and requirement references: tasks 1.1-1.4 and 2.1-2.2 of [tasks.md](../tasks.md); [design.md](../design.md) decisions 1-7; [overlay-mode delta](../specs/overlay-mode/spec.md); [crew-check delta](../specs/crew-check/spec.md)
- Scope and relevant neighboring paths: the diff of `scripts/crew.ps1`, `tests/Overlay.Tests.ps1`, `tests/Check.Tests.ps1`, `docs/how-to.md`. Neighbors: the rest of `Invoke-OverlayCore`, `Invoke-Git`, `Test-BaseBranch`, `templates/profile.md`. The generated copies were not reviewed line by line.
- Baseline commit: `236a524`
- Implementation identity: `head=cea1bb5 baseline=236a524 files=8 diff=90e83ff9126d untracked=0/e3b0c44298fc`. Manifest, all M: `codex/crew/bin/crew.ps1`, `codex/crew/docs/how-to.md`, `docs/how-to.md`, `plugin/bin/crew.ps1`, `plugin/docs/how-to.md`, `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`
- Before/after identity: the same summary line and the same manifest after the analysis. No unexpected difference.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Architecture, decisions 1-6 | Inspection of the diff | `Get-AgentSetting` serves both commands. `Set-DefaultBranch` serves the fill and the comparison. `Invoke-Git -AllowFail` reads `origin/HEAD`. The settings file is written once. | Follows the design. No drift. |
| Duplication and complexity in the script | Inspection | One reading of the `agent` key, one regular expression for the base branch | No finding |
| Harm: branch names | `crew overlay` in scratch repositories, with `origin/HEAD` set locally | Right values for `a$1&b'c`, `dev+x@y`, and for a Cyrillic name when the console is UTF-8. A wrong value for the Cyrillic name with code page 437. | ANALYSIS-002 |
| Harm: local settings file | `crew overlay` over seven contents of the file, and two of them again with the script of `236a524` | `[1,2]` and `null` stop the command. `[{"model":"opus"}]`, `"text"` and `5` do not. | ANALYSIS-001 |
| Harm: new profile | Inspection | The file is written only when it does not exist. Each write has the full text. | No finding |
| Tests | Inspection, and `Invoke-Pester` on `tests/Overlay.Tests.ps1` alone | 25 passed, 0 failed, 175 s. The home folder is a temporary one, and no remote exists. | ANALYSIS-003 |
| Performance | Times of the same test run | One `crew overlay` run takes about 4 to 5 s, nearly all of it outside the new code. The new code adds one local Git call, for a new profile only. | No finding in the command. The time was measured while QA may have used the same machine. |
| How-to | Inspection against both requirements | The text agrees with the requirements, and names no project in the new lines | No finding |

## Findings

### ANALYSIS-001: A local settings file that is not a JSON object can pass the stop, and the new line then says something false

- Severity: suggestion
- Related task / requirement: 1.1; "crew overlay turns off an agent of the user's own settings"; the help text ("It stops with an error, before it writes anything, when ... `.claude/settings.local.json` is not a JSON object")
- Locations: `scripts/crew.ps1` lines 1354-1355 (the test), 1417-1422 (the new code)
- Observation: `$settings -isnot [pscustomobject]` does not find every content that is not an object. The pipe unrolls a list with one entry, and PowerShell wraps a text or a number so that it passes as `[pscustomobject]`. Results with a user's file that has `"agent": "lead"`:
  - `[{"model":"opus"}]`: exit 0. The list is replaced by one object.
  - `5`: exit 0. The file becomes an object with a `value` key.
  - `"text"`: exit 0. The file stays `"text"`, but the output says that `.claude/settings.local.json` now has `"agent": ""`. That is false.
- The weak test is older than this change: the script of `236a524` also exits with 0 for the first and the third content. The false line is new.
- Proposed improvement and benefit: read with `ConvertFrom-Json -InputObject $raw -NoEnumerate`, as `Get-AgentSetting` does, and test against `[System.Management.Automation.PSCustomObject]`. This changes two expressions and adds no branch. The stop then does what the help says.
- Behavior-preservation risks: low. A trial of the two expressions accepted `{"a":1}` and `{}`, and refused `[{"model":"opus"}]`, `"text"`, `5`, `[1,2]` and `null`. The catch for invalid JSON must stay.
- Evidence type: measured result
- Verification / measurement plan: extend the existing test "a local settings file that is not valid JSON stops it without writes" with `[{"model":"opus"}]` and `"text"`. A stop run takes about 2 s.
- Relationship: none

### ANALYSIS-002: A default branch with letters outside ASCII is written wrong when the console is not UTF-8

- Severity: suggestion
- Related task / requirement: 1.2; "crew overlay fills the base branch of a new profile"
- Locations: `scripts/crew.ps1` lines 1272-1276 (`Get-DefaultBranch`), 603-608 (`Invoke-Git`)
- Observation: PowerShell decodes Git's output with the code page of the console. With code page 437, a Cyrillic branch name went into the new profile as unreadable characters. `crew check` then warned that the branch does not exist. With a UTF-8 console the name was right. A Windows console often has an older code page by default.
- The cause is in the older helper `Invoke-Git`, so it also applies to a repository path with such letters. Names in ASCII are not affected, also with `$`, `&`, `'`, `+` and `@`.
- Proposed improvement and benefit: accept it, or defer it. The case is rare, `crew check` shows it, and one edit of the profile repairs it. If it is fixed, fix it in `Invoke-Git` for every caller: set `[Console]::OutputEncoding` to UTF-8 around the call and restore it after. Do not add a special case to `Get-DefaultBranch`.
- Behavior-preservation risks: a changed console encoding that is not restored stays in the user's terminal after the command.
- Evidence type: measured result
- Verification / measurement plan: set `[Console]::OutputEncoding` to code page 437 in the parent process, run `crew overlay` on a repository whose `origin/HEAD` has such a name, and compare the profile.
- Relationship: none

### ANALYSIS-003: Four extra runs in the new tests check again what other tests already show

- Severity: suggestion
- Related task / requirement: 1.1, 1.2
- Locations: `tests/Overlay.Tests.ps1` lines 395-398, 409-412, 423-426, 501-504; the check command at 364-366 and 466
- Observation: three of the `agent` tests end with a second setup that proves that the empty value is written when nothing stops it. The first test of the block (line 371) already proves this. The last test on the profile ends with a run that proves that a new profile is filled, which the test at line 458 already proves. Each extra run takes about 4 s, so the four take about 17 s of the 175 s. In addition, line 466 repeats by hand the command of the helper `Invoke-Check` (line 364), because the helper is inside the other `Describe`.
- Proposed improvement and benefit: remove the four extra runs, about 14 lines. Move `Invoke-Check` to the `BeforeAll` at the top of the file and use it in both blocks. Each test then shows its own scenario only.
- Behavior-preservation risks: small. The extra runs show that the "no key" result comes from the one file that differs, and not from a broken setup. The first test uses the same setup, so a broken setup still fails there. Keep them if this local proof is worth the time.
- Evidence type: source observation; the times come from one run and are approximate
- Verification / measurement plan: run `tests/Overlay.Tests.ps1` after the edit. As a check of strength, remove `$agent.Own` from line 1418: the test of the repository's own settings must fail.
- Relationship: none

## Re-verification

None. This is the first round.

## Assessment and limitations

- The change follows design decisions 1 to 7. It adds about 45 lines to the script and reuses the existing helpers. I found no leftover, no second mechanism and no branch for an older format in the new code.
- No finding blocks the change. ANALYSIS-001 is worth its two small edits. ANALYSIS-002 can be accepted or deferred. ANALYSIS-003 is a choice between test time and local proof.
- Observed and not raised: a local settings key that differs from `agent` only in its case, for example `Agent`, is replaced by `agent`. I know of no Claude Code setting with that name. The older line for `outputStyle` behaves in the same way.
- Not done: the full Pester suite and the build check (QA runs them), macOS, and a real Claude Code session with an empty `agent`.
- Unexpected writes: none. The scratch data was in a temporary folder outside the repository, with temporary home and OpenSpec folders, and is deleted.
