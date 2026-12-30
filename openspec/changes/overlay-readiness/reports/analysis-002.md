# Analysis report: overlay-readiness / Analysis 2 (recheck)

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / native subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 (UTC); the second identity was recorded at 11:17
- Change root / assignment: `openspec/changes/overlay-readiness` / Analysis 2
- Task and requirement references: [tasks](../tasks.md) 2.3 and 4.1, [design](../design.md) decision 6, [crew-check delta](../specs/crew-check/spec.md) "A settings file that sets agent"
- Scope and relevant neighboring paths: the fix of ANALYSIS-001 in `scripts/crew.ps1:267`, its two generated copies, and `docs/how-to.md:33`, `:132` and `:167`
- Baseline commit: `47badd2`
- Implementation identity (before): diff SHA-256 `26e123fd044c6b0d3855408e555dc1dfa851898b35d04248058dc3178e917030`, no untracked files. `Summary: head=310a1cf baseline=47badd2 files=33 diff=26e123fd044c untracked=0/e3b0c44298fc`
- Before/after identity: the summary line after the recheck is the same. No unexpected change
- Prior reports / rechecked findings: [analysis-001](analysis-001.md), ANALYSIS-001

## Analysis performed

All commands ran on Windows with PowerShell 7.6.11 and no window. Trials used temporary folders outside the repository, which are deleted.

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Agreement with the how-to | Read the message and the three places | The message and `docs/how-to.md:33` and `:132` name the same key, value and file. Line 167 records the trial of the same setting | Passed |
| Effect of the advice | Trial: `crew check` with `agent` set in the home file, the project file and the local file, each before and after the advice was followed | Three times one warning that names the correct file and the agent, then no `agent` warning. Exit 0 each time | Passed |
| Extent of the fix | In a temporary clone with the current files, put the old sentence back in the three copies of the script, then ran `review-identity.ps1` | One replacement in each copy. The clone gave `diff=26e123fd044c` before, and `diff=5ec74e07693d` after, which is the identity of Analysis 1 | Passed. In the paths of the review identity, the fix is this one sentence in three files |
| Generated copies | `pwsh -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files.", exit 0 | Passed |
| Old sentence | Searched `scripts`, `plugin`, `codex`, `tests`, `docs` and `README.md` for "Remove the setting" | No match | Passed |
| Tests | Read the `agent` tests in `tests/Check.Tests.ps1` | They match the text up to "may then not be the PM", which did not change | Not run: the assignment leaves Pester to QA |

## Findings

**No findings.** The fix caused no regression. No ID of `ANALYSIS-021` to `ANALYSIS-030` was used.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `diff=26e123fd044c`, `scripts/crew.ps1:267` | See below | verified |

- **One instruction, and it agrees with the how-to:** the message ends with `To turn it off for this checkout, set "agent": "" in .claude/settings.local.json.` "Set" in the message and "add" in the how-to lead to the same file content.
- **Safe in a team repository:** the instruction no longer sends the user to `.claude/settings.json`. Overlay mode hides `.claude/settings.local.json` from Git, and `crew check` reports an error if the repository tracks it.
- **Safe for the home file:** the value in the home file stays, so other repositories do not change.
- **Right for the local file:** "set" also fits when the local file already has the key. The user then replaces the value.
- **Spec:** the message still names the file and the agent, and still says that the main session may then not be the PM.

## Assessment and limitations

The fix does what ANALYSIS-001 asked. No decision is needed.

- The trials show what `crew check` reports. No Claude Code session was run. The how-to records a client trial for a value in the project file, and says that a value in the user's own file was not tried.
- No Pester test, no macOS run and no Codex session.
- The other findings of Analysis 1 were not rechecked.
- The only write in the repository is this report.
