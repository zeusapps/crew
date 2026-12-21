# Analysis report: pilot-fixes / Analysis 3 (recheck after fix round 2)

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code (version not visible to the subagent) / auto mode / `claude-opus-5-5`
- Date: 2026-12-21 08:41 UTC
- Change root / assignment: `openspec/changes/pilot-fixes` / Analysis 3, recheck
- Task and requirement references: task 3.1 (`ledger` "A migration writes its History entry", `crew-check` "Base branch problems"); task 2.1 and design decision 7 (profile template and example)
- Scope and relevant neighboring paths: `git diff fb56c02` (Build 6): `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `templates/profile.md`, `docs/profile-example.md`, and the generated copies under `plugin/` and `codex/`.
- Baseline commit: `debd80b`
- Implementation identity (before): `head=fb56c02 baseline=debd80b files=28 diff=27374d79b212 untracked=0/e3b0c44298fc` (matches the expected line)
- Before/after identity: after the analysis the same command gave the same summary line. No unexpected change.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md): ANALYSIS-001, ANALYSIS-004, ANALYSIS-006

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Fix diff | `git diff fb56c02 -- scripts/crew.ps1 tests/Migrate.Tests.ps1 templates/profile.md docs/profile-example.md` | Read each hunk | See Re-verification and ANALYSIS-041 |
| `-Now` leftovers | Searched the repository, without `openspec/`, for `-Now`, `$Now` and `PARAMETER Now` | No match | No leftover |
| Build output | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | "Up to date: 54 generated files." exit 0 | The generated copies match their sources, the joined line included |
| Targeted tests | `Invoke-Pester -Path tests/Check.Tests.ps1, tests/Migrate.Tests.ps1 -FullNameFilter '*base branch*','*History*'`, run from the session scratchpad | 5 passed, 0 failed (101 not run by the filter): the four base branch tests and "writes its own first History entry ..." | The full suite is QA's. No `testResults.xml` left. |
| Regression in touched lines | Read `templates/profile.md:90-98` and its generated copies | Line 97 joins two bullets: see ANALYSIS-041 | One regression |

## Findings

### ANALYSIS-041: The fix joined two "Safety" bullets of the profile template into one line

- Severity: warning
- Related task / requirement: 2.1; the fix for ANALYSIS-004
- Locations: `templates/profile.md:97`; generated copies `plugin/templates/profile.md:97` and `codex/crew/templates/profile.md:97`
- Observation: the fix deleted the parenthetical and the line break after it. Line 97 now reads `- The app works offline. No feature may need a network.- Never push, and never contact a remote other than package registries and documentation.` Markdown shows one bullet with the text "network.- Never push". The "Never push" rule is no longer its own bullet. An author who copies the "Safety" example into a profile gets the joined line, and every specialist reads that section.
- Proposed improvement and benefit: put a line break after "No feature may need a network." in `templates/profile.md`, then run `scripts/build.ps1` to update the two copies. The example then shows two separate rules again, as before the fix.
- Behavior-preservation risks: none. Only the template text changes.
- Evidence type: source observation
- Verification / measurement plan: `Select-String -Path templates/profile.md -Pattern 'works offline'` shows the line alone; `build.ps1 -Verify`.
- Relationship: regression of the ANALYSIS-004 fix

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `head=fb56c02` + working tree, `diff=27374d79b212` | The parameter, its help block and the `if ($Now)` branch are gone from `scripts/crew.ps1`; the stamp is always the UTC time (`scripts/crew.ps1:849`). The test "uses the given time ..." is gone. No `-Now` remains outside `openspec/`. The kept test "writes its own first History entry ..." still checks the heading format, and it passed. | verified |
| ANALYSIS-004 | same | The first "Product rules" bullet of `docs/profile-example.md` is deleted. The parenthetical in the template's "Safety" example is deleted. The "Product rules" intro (`templates/profile.md:51`) still says where specialist rules go. The fix joined two bullets (ANALYSIS-041). | verified, with regression ANALYSIS-041 |
| ANALYSIS-006 | same | `Test-BaseBranch` is now at `scripts/crew.ps1:275-288`, next to `Test-Addons`, out of "Ledger helpers". The `if (-not $Profile)` guard is gone. The call is `if ($profile) { Test-Addons $kit $profile; Test-BaseBranch $profile }` (`:910`). The `Get-Command git` guard stays, which my finding left optional. The four base branch tests passed. | verified |

## Assessment and limitations

- All three rechecked findings are fixed. The fix for ANALYSIS-004 adds one regression in the lines that it touched: ANALYSIS-041, a lost line break in the profile template and its two generated copies. It is a one-line fix plus a build.
- No new suggestions are raised; this is a recheck.
- Not performed: the full Pester suite (QA runs it at the same time); `build.ps1` without `-Verify` (it writes).
- Writes: only this report. Pester ran from the session scratchpad; no `testResults.xml` was left.
- The orchestrator owns triage and ledger status.
