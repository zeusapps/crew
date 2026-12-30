# Analysis report: overlay-setup / 2

## Review target

- Reviewer / role: code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 (from `claude --version`), native subagent, auto mode, `claude-opus-5-6`
- Date: 2026-12-30 16:49 UTC
- Change root / assignment: `openspec/changes/overlay-setup` / Analysis 2, a recheck
- Task and requirement references: task 1.1 of [tasks.md](../tasks.md); the help text of `crew overlay` on a local settings file that is not a JSON object
- Scope and relevant neighboring paths: the fix of ANALYSIS-001 in `scripts/crew.ps1` lines 1349-1358 and `tests/Overlay.Tests.ps1` lines 249-269. Neighbors: the other uses of `$settings` in `Invoke-OverlayCore`, lines 1406-1423.
- Baseline commit: `236a524`
- Implementation identity: `head=cea1bb5 baseline=236a524 files=8 diff=d6be5a5d54b7 untracked=0/e3b0c44298fc`. Manifest, all M: `codex/crew/bin/crew.ps1`, `codex/crew/docs/how-to.md`, `docs/how-to.md`, `plugin/bin/crew.ps1`, `plugin/docs/how-to.md`, `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`
- Before/after identity: the same summary line and the same manifest after the analysis. No unexpected difference.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md), ANALYSIS-001

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Size of the fix | In a scratch clone, the fix was taken out of the script, its two generated copies and the test file, and the identity was recorded | `diff=90e83ff9126d`, the target of the first review | The fix is the only difference: two expressions and one comment in the script, and one test case |
| Contents that are not an object | `crew overlay` in scratch repositories, with a user's file that names an agent | See "Re-verification" | Each one stops |
| Contents that are an object | The same, with `{}` and `{"a":1,"b":[1],"c":{"d":null}}` | Exit 0. The other keys keep their values, the list with one entry and the `null` included. | No regression |
| Strength of the new test | The new test case against the script without the fix | 4 failed of 4, each with exit code 0 in place of 1 | The test finds the defect |
| Tests | `Invoke-Pester` on `tests/Overlay.Tests.ps1` alone | 29 passed, 0 failed, 156 s | The full suite was not run here; QA runs it |
| Generated copies | Comparison of `scripts/crew.ps1` with the two copies | Only the header line and the last line end differ | The copies have the fix |
| The `permissions` value | `crew overlay` over seven values of the key | See "The `permissions` value" | No finding |

## Findings

**No findings.** No ID from ANALYSIS-021 to ANALYSIS-030 was used.

### The `permissions` value

The test at line 1409 uses `[pscustomobject]`, as the old test of the whole file did. It does not have the same defect. A value that is read from a key is not unrolled and not wrapped, so the test gives the right answer.

- A list of texts, a list with one object, a text, a number and `null` are all seen as "not an object". The command replaces them with an object that holds `additionalDirectories`. The branch is written to do this.
- An object stays, and its `allow` list stays. A single text in `additionalDirectories` becomes a list with that text and the overlay folder.
- The replaced value is lost with no message. The script of `236a524` does the same for a list of texts. Claude Code expects an object for this key, so only a value of the wrong form is lost. No output line says something false.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `diff=d6be5a5d54b7` | `[{"model":"opus"}]`, `[1]`, `[1,2]`, `"text"`, `5` and `null`, and in addition `true` and `[]`: exit 1 and the "is not a JSON object" error as the only output line. The file keeps its bytes, no overlay folder exists, and `crew.overlay` is not set. `{ not json` still stops with the "is not valid JSON" error. The new test case covers a list with one object, a list with one number, a bare text and a number, and fails without the fix. | verified |

## Assessment and limitations

- The fix does what ANALYSIS-001 proposed. It adds no branch, and the rest of the function reads `$settings` as before.
- Observed and not raised: a local settings file of zero bytes stops the command with exit code 2 and a PowerShell message about a null value, from `$raw.Trim()` at line 1353. Nothing is written. The script of `236a524` does the same, so it is older than this change and not a regression of the fix.
- Observed and not raised: `"additionalDirectories": null` becomes a list with `null` and the overlay folder. The input already has the wrong form. This code is not changed.
- Not done: the full Pester suite and the build check (QA runs them), macOS, and a real Claude Code session.
- Unexpected writes: none. The scratch data was in a temporary folder outside the repository, with temporary home and OpenSpec folders, and is deleted.
