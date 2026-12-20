# Analysis report: openspec-2 / 004

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / auto mode / `claude-opus-5-5`
- Date: 2026-12-20 UTC
- Change root / assignment: `openspec/changes/openspec-2` / analysis 004, recheck of ANALYSIS-041, ANALYSIS-042 and ANALYSIS-044 (fix round 2)
- Task and requirement references: tasks 2.2, 2.3, 3.1; [specs/openspec-versions/spec.md](../specs/openspec-versions/spec.md) ("Version comparison", "Crew's workflow skills are present"); [specs/distribution/spec.md](../specs/distribution/spec.md) ("The opsx plugin"); [design.md](../design.md) decisions 3 and 4
- Scope and relevant neighboring paths: `scripts/crew.ps1` (`Get-DryRun`, `Test-InsideRepository`, `Test-Versions`), `scripts/build.ps1` (opsx loop), `opsx/commands/*.md`, `tests/Check.Tests.ps1`, `tests/Build.Tests.ps1`, `docs/openspec-upgrade.md`, `docs/how-to.md`, the spec deltas and the design; the Claude Code documentation (through `npx ctx7@latest`, library `/websites/code_claude`)
- Baseline commit: `4f71ccc`
- Implementation identity: `Summary: head=4f71ccc baseline=4f71ccc files=80 diff=5f4fcbb20796 untracked=21/9b2c42d4bde8` (the brief's command with `opsx` added; matches the assignment)
- Before/after identity: after the analysis the same command gives the same summary line, `files=80 diff=5f4fcbb20796 untracked=21/9b2c42d4bde8`. No unexpected change.
- Prior reports / rechecked findings: [analysis-003.md](analysis-003.md) (ANALYSIS-041, ANALYSIS-042, ANALYSIS-044), the ledger History entry "Final review and triage". `reports/handoff-build-5.md`, which the assignment names, does not exist in the change root at this identity; the ledger records Build 5 as "handed off: 3 fixed". The recheck uses the code, the documents and the ledger only.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| complexity | Full tests and build check in a scratch copy of the working tree (outside the repository, `.git` left out): `Invoke-Pester -Path tests`; `pwsh -NoProfile -File scripts/build.ps1 -Verify`. In the repository: `scripts/build.ps1 -Verify` only. | Pester: 113 passed, 0 failed, 0 skipped. `Up to date: 54 generated files.` in both places. | passed |
| architecture | `openspec validate openspec-2 --strict` | `Change 'openspec-2' is valid`. The "Version comparison" requirement text is 483 characters (limit 500). The MODIFIED block keeps both scenarios of the main spec ("Old skills in a repository", "No OpenSpec in a repository"). | passed |
| architecture | Spec "Version comparison", design decision 3, `docs/openspec-upgrade.md` line 5 and `docs/how-to.md` line 69 against `scripts/crew.ps1` lines 340-462 | All four say: only a change to a file in the repository counts; a home-folder change does not; a failed dry run gives the CLI's message; a planned delete of a workflow skill gives the profile warning, to fix before `openspec update`. Code: line 443 filters with `Test-InsideRepository`; lines 354-356 and 433-434 give the message; lines 437-441 give `failures`; lines 444-449 give the profile warning, which replaces the "behind" warning (line 450, `elseif`). Design decision 3 names "the first paths" (code: first 3) and `OPENSPEC_TELEMETRY=0` (code: line 348). | agree; one text in `scripts/crew.ps1` itself does not, see ANALYSIS-061 |
| architecture | Spec "The opsx plugin" and design decision 4 against `scripts/build.ps1` line 199 and `opsx/commands/*.md` | Each of the 12 files has `disable-model-invocation: true` as a bare YAML boolean on its own line in the front matter (`Format-FrontMatter` does not quote `true`). | agree |
| architecture | Claude Code documentation, `npx ctx7@latest docs /websites/code_claude "disable-model-invocation frontmatter ..."` | "Frontmatter fields by file": `commands/*.md` accepts "The skill fields except `name` and `paths`", and `disable-model-invocation` is a skill field. Skills page: "Stop Claude from invoking a command on its own: add `disable-model-invocation: true` to the command file's frontmatter". "Control who invokes a skill": with it, "You can invoke: Yes", "Claude can invoke: Not on its own", "Description not in context". The plugin tutorial uses the same line in a plugin skill. | valid front matter for a plugin command; not tried in a live session (the limits forbid enabling a plugin) |
| architecture | Test for each new scenario, with mutations in scratch copies outside the repository (script `mutate.ps1` in a temporary folder; each copy deleted after its run) | See the mutation table below. | passed: each of the 7 mutations fails at least one test |
| simplification | Changed files only (`scripts/build.ps1` opsx loop, `tests/Build.Tests.ps1`, `docs/openspec-upgrade.md`, `docs/how-to.md`, spec deltas, design) | No leftover, no second mechanism, no duplicate test found in the Build 5 edits. The `disable-model-invocation` assert sits in the existing opsx test; the mark test reads one more folder. | no finding |
| platform | macOS / Linux | not available on this machine | not performed |

### Mutation trials

Each trial changes one line in a fresh copy of the working tree and runs only the test file named.

| ID | Mutation | Test file | Result |
| --- | --- | --- | --- |
| M1 | `scripts/build.ps1` opsx loop: the mark `(Get-Mark @('scripts/build.ps1') 'html')` replaced with `''` (ANALYSIS-044) | `tests/Build.Tests.ps1` | 18 passed, 1 failed: 'marks each generated file and names sources that exist' |
| M2 | `scripts/build.ps1` line 199: `'disable-model-invocation' = 'true'` removed ("The session does not start a command itself") | `tests/Build.Tests.ps1` | 18 passed, 1 failed: 'makes one opsx command for each of the 12 workflow skills, ...' |
| M3 | `scripts/crew.ps1` `Test-InsideRepository` returns `$true` for every path ("A planned change in the home folder") | `tests/Check.Tests.ps1` | 61 passed, 2 failed: 'counts no dry-run change in the home folder: ...', 'names only the repository path when a home-folder add comes with a repository change' |
| M4 | `scripts/crew.ps1` line 350: exit code ignored, `$failed = $false` ("A failed dry run") | `tests/Check.Tests.ps1` | 62 passed, 1 failed: 'reports the version as unknown, with the CLI message, when the CLI exits non-zero' |
| M5 | `scripts/crew.ps1` line 433: `$why = ''`, the CLI's message dropped ("A failed dry run") | `tests/Check.Tests.ps1` | 62 passed, 1 failed: same test as M4 |
| M6 | `scripts/crew.ps1` line 448: `if ($false)`, no profile warning ("An update that would remove a workflow skill") | `tests/Check.Tests.ps1` | 62 passed, 1 failed: 'says the OpenSpec profile lacks the workflow when the dry run would delete a workflow skill' |
| M7 | `scripts/crew.ps1` line 449: the profile setting and "before you run openspec update" removed from the warning (same scenario) | `tests/Check.Tests.ps1` | 62 passed, 1 failed: same test as M6 |

## Findings

### ANALYSIS-061: The help text of `crew.ps1` still says any listed change gives a warning

- Severity: warning
- Related task / requirement: 2.2, ANALYSIS-041; `openspec-versions` "Version comparison"
- Locations: `scripts/crew.ps1` line 15; its generated copies `plugin/bin/crew.ps1` line 16 and `codex/crew/bin/crew.ps1` line 16
- Observation: The `.DESCRIPTION` of the script says: "it runs `openspec update --dry-run --json <repository>` once, and warns when the result lists a change." Since ANALYSIS-021 the script warns only for a change to a file in the repository (line 443), and the spec, the design and both documents now say so. This is the text that `Get-Help` shows to a user of the kit. ANALYSIS-041 named the spec, the design and `docs/openspec-upgrade.md`, and not this line, so Build 5 did not change it.
- Proposed improvement and benefit: change the end of line 15 to "and warns when the result lists a change to a file in the repository." Then run the build, which updates the two copies. One source line. The four texts and the help then say the same.
- Behavior-preservation risks: none; comment text only. `scripts/build.ps1 -Verify` must pass after the build.
- Evidence type: source observation
- Verification / measurement plan: read `scripts/crew.ps1` line 15 and the two copies; `pwsh -NoProfile -File scripts/build.ps1 -Verify`.
- Relationship: same defect as ANALYSIS-041, at a location that ANALYSIS-041 did not name

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-041 | `files=80 diff=5f4fcbb20796 untracked=21/9b2c42d4bde8` | Spec requirement (line 31): "warn when the result lists a change to a file in the repository" and "When the dry run fails, the warning SHALL give the CLI's message"; new scenarios "A planned change in the home folder", "A failed dry run" and "An update that would remove a workflow skill". Design decision 3: "warns when `changes` lists a file inside the repository", home-folder change does not count, profile warning, `failures`. `docs/openspec-upgrade.md` line 5 and `docs/how-to.md` line 69 say the same. All agree with `scripts/crew.ps1` lines 340-462. `openspec validate openspec-2 --strict` passes. Each new scenario has a test that fails on a broken implementation (M3-M7). | verified for the three named locations; one more location in ANALYSIS-061 |
| ANALYSIS-042 | same | `scripts/build.ps1` line 199 adds `'disable-model-invocation' = 'true'` to the front matter; the 12 files in `opsx/commands/` have the line; `build.ps1 -Verify` is up to date. The Build test asserts the line for each of the 12 commands (`tests/Build.Tests.ps1` line 65). M2 shows that the test fails without the line. Claude Code documentation: the field is valid in `commands/*.md` and stops Claude from invoking the command on its own; the user can still type it. | verified |
| ANALYSIS-044 | same | The mark test (`tests/Build.Tests.ps1` line 130) now reads `opsx` too; `plugin.json` stays out through the name filter. M1 (the opsx loop writes no mark) in a scratch copy: the mark test fails (18 passed, 1 failed). | verified |

## Assessment and limitations

- Result: ANALYSIS-041, ANALYSIS-042 and ANALYSIS-044 are verified. The spec, the design and the two documents agree with `scripts/crew.ps1`. Each new scenario of "Version comparison", "Crew's workflow skills are present" and "The opsx plugin" has a test that fails when the code is broken (7 mutations, 7 caught). `disable-model-invocation: true` is valid front matter for a Claude Code plugin command. Pester 113/113, `-Verify` 54 files up to date, strict validation passes.
- New finding: ANALYSIS-061 (warning, one line). The script's own help text still says that any listed change gives a warning. ANALYSIS-041 did not name that location.
- Not performed: a live Claude Code session with the opsx plugin (the limits forbid installing or enabling a plugin); macOS and Linux (not available).
- Missing input: `reports/handoff-build-5.md` does not exist; the recheck did not need it.
- Unexpected writes: none. No `testResults.xml` at the repository root. The scratch copies were outside the repository and are deleted. No background process is left running.
- Decisions needed: ANALYSIS-061, whether to fix the help line before the commit.
