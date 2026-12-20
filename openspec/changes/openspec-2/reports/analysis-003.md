# Analysis report: openspec-2 / 003

## Review target

- Reviewer / role: code analyzer subagent / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353 / auto mode / `claude-opus-5-5`
- Date: 2026-12-20 UTC
- Change root / assignment: `openspec/changes/openspec-2` / analysis 003, final review of the whole change (tasks 1.1-3.2 and ANALYSIS-021)
- Task and requirement references: tasks 1.1-3.2; ANALYSIS-021; [specs/distribution/spec.md](../specs/distribution/spec.md) ("The opsx plugin"); [specs/openspec-versions/spec.md](../specs/openspec-versions/spec.md) ("Version comparison", "OpenSpec skills stay in the project", "Crew's workflow skills are present"); [design.md](../design.md) decisions 1, 3, 4
- Scope and relevant neighboring paths: `scripts/build.ps1` (focus: `$OpsxTable`, the opsx loop, `$GeneratedFolders`), `opsx/`, `.claude-plugin/marketplace.json`, `scripts/crew.ps1` (focus: `Test-InsideRepository`), `tests/Build.Tests.ps1`, `tests/Check.Tests.ps1`, `docs/how-to.md`, `docs/openspec-upgrade.md`, `README.md`, the spec deltas and the design; the installed OpenSpec 2.4.1 package (read only); the Claude Code documentation on commands and skills (through Context7)
- Baseline commit: `4f71ccc`
- Implementation identity: `Summary: head=4f71ccc baseline=4f71ccc files=80 diff=3b56ae9b08fd untracked=21/3f411a7b7134` (the brief's command with `opsx` added; matches the assignment)
- Before/after identity: after the analysis the same command gives the same summary line. No unexpected change. No `testResults.xml` at the repository root.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md), [analysis-002.md](analysis-002.md), [handoff-build-4.md](handoff-build-4.md). ANALYSIS-021 is checked below as part of the final review.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| complexity | `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `Invoke-Pester -Path tests` at the repository root | `Up to date: 54 generated files.` Pester: 113 passed, 0 failed, 0 skipped (the linked-skill-folder test ran). | passed |
| architecture | opsx table and loop (`scripts/build.ps1` lines 50-65, 197-203) | One table of 12 rows; names and skills match design decision 4 and the spec. Front matter: `description`, and `argument-hint` quoted by `Format-FrontMatter` (a bare `[...]` would be a YAML list). The mark names `scripts/build.ps1`, which is the real source. | passed |
| architecture | Stray file trial in a scratch copy of the sources (outside the repository) | Added `opsx/commands/mine.md` and `opsx/commands/sub/x.md`: `-Verify` exits 1 and names both ("no source makes it any more"); the build removes both files and the empty `sub` folder and keeps `opsx/.claude-plugin/plugin.json`. A row removed from `$OpsxTable`: `-Verify` names `opsx/commands/onboard.md`. `opsx/commands` deleted: the build makes the 11 files again. | passed; `opsx/commands` behaves like every other generated folder |
| architecture | Command text (`opsx/commands/*.md`) against the Claude Code documentation | `$ARGUMENTS` is in the body, so Claude Code puts the words inline and does not add an `ARGUMENTS:` line. Empty arguments give "with the user's words: " and the skill then asks. The 12 `openspec-*` skills have no `disable-model-invocation`, so the session can run them through the Skill tool. Commands are merged into skills: Claude can invoke a command on its own unless it has `disable-model-invocation: true`. | text works as the spec says; see ANALYSIS-042. Not tried in a live session (the plugin may not be installed) |
| architecture | Manifests | `opsx/.claude-plugin/plugin.json` has `name` and `description`, like `plugin/.claude-plugin/plugin.json`. `.claude-plugin/marketplace.json` has a second entry `opsx` with source `./opsx`; the marketplace name is `crew`, so `opsx@crew` in the README and how-to is right. The working copy of `marketplace.json` has CRLF line ends; `.gitattributes` (`eol=lf`) makes Git store LF, and the index has LF. | passed; no effect after commit |
| architecture | `Test-InsideRepository` (`scripts/crew.ps1` lines 365-375), 18 path forms, function taken from the script, repository `D:\Code\ZeusApps.Crew` | Inside: backslash and forward-slash absolute paths, other case, `..` that resolves inside, relative paths, a path with no `path`. Outside: `~`, `~/...`, `~user/x`, a sibling folder with the same prefix (`ZeusApps.Crew2`), `..` that resolves outside, the repository itself, another drive, a UNC path. Counted inside although outside: `../outside/x` (relative). Drive-relative forms (`\Code\...`, `D:relative`) resolve against the .NET current folder. | passed for every form the CLI writes; see ANALYSIS-043 |
| architecture | What the CLI writes in `changes[].path` (`dist/core/update-plan.js`, `toDisplayPath`) | A path in the project is written project-relative, POSIX, never starting with `..`. Else a path below `USERPROFILE` or `HOME` is written `~/...`. Else the absolute POSIX path, which is then outside both. So the CLI never writes an absolute path inside the project, and never a relative path with `..`. | source observation; see ANALYSIS-043 |
| architecture | POSIX and case for `Test-InsideRepository` | `IsPathRooted('/home/...')` is true on POSIX; the comparison ignores case, which on a case-sensitive system could count a path in a folder that differs only in case. The CLI does not write such a path (above). | no defect; macOS not available |
| architecture | ANALYSIS-021 tests (`tests/Check.Tests.ps1` lines 450-473) | A home-folder add alone gives no warning; an absolute path outside gives none; with a repository change the warning names only the repository path; an absolute path inside counts. Telemetry restore (475-492) and the single "not installed" warning (494-507) now have tests. | passed |
| architecture | `crew check .` on Crew's repository, real CLI | Only `error: .agents/profile.md: There is no profile...`, which is expected for Crew. No OpenSpec warning. | passed |
| architecture | Spec deltas, design and documents against the code | "The opsx plugin" and decision 4 match the build. "Version comparison" (requirement text), design decision 3 and `docs/openspec-upgrade.md` line 5 still say a warning comes when the dry run lists a change; after ANALYSIS-021 only a change in the repository counts. The profile warning and the `failures` warning of ANALYSIS-004 have no line in a spec. | see ANALYSIS-041 |
| architecture | The user's decision: skills stay in each project | Grep for `global`, `--scope`, `~/.claude`, `skillsScope`, `home folder` in `docs/how-to.md`, `docs/openspec-upgrade.md`, `README.md`, `roles/`, `skills/`, `templates/`, `scripts/`, `opsx/`, `openspec/config.yaml`. Only text that keeps skills in the project, the `skillsScope: project` line and its warning. The command text says "not installed in this repository". The design's rejected alternative (user-level commands) is not built. | no contradiction found |
| duplication | Skill names in more than one place | `$OpsxTable` (12, build), `$WorkflowSkills` (6, check), the Build test's own list of 12. Different jobs; the test list is an independent check. | no finding |
| complexity | Build test coverage of the opsx mark (`tests/Build.Tests.ps1` lines 128-141) | The mark test reads only `plugin/` and `codex/`. The opsx test (lines 51-66) checks the description, the skill, `$ARGUMENTS` and "not installed", not the mark. | see ANALYSIS-044 |
| platform | macOS / Linux | not available on this machine | not performed |

## Findings

### ANALYSIS-041: The spec, the design and the upgrade document still say that any listed change gives a warning

- Severity: warning
- Related task / requirement: 2.2, 2.3, ANALYSIS-021; `openspec-versions` "Version comparison"
- Locations: `openspec/changes/openspec-2/specs/openspec-versions/spec.md` line 27; `openspec/changes/openspec-2/design.md` line 37 ("warns when `changes` is not empty"); `docs/openspec-upgrade.md` line 5 ("warns when the result lists a change"); `scripts/crew.ps1` lines 442-453
- Observation: After ANALYSIS-021, `crew check` counts only changes in the repository: a home-folder `add` alone gives no warning (test at `tests/Check.Tests.ps1` line 450). The requirement text says it "SHALL warn when the result lists a change". Its scenario "Skills behind the CLI" already says "lists changes in the repository", so the requirement and its scenario disagree. The archive copies the requirement text into `openspec/specs/`. Also, two warnings from fix round 1 have no requirement line: the profile warning when the dry run would delete a workflow skill, and the warning for `failures`.
- Proposed improvement and benefit: In the requirement, write "SHALL warn when the result lists a change in the repository". If the PM wants the other two warnings in the spec, add one sentence: "When the dry run would delete one of Crew's workflow skills, the warning SHALL name the profile setting." Change design decision 3 and `docs/openspec-upgrade.md` line 5 in the same way. Planning files are the PM's; the document is the developer's. About 3 lines in all.
- Behavior-preservation risks: none; text only. `openspec validate openspec-2 --strict` must still pass (the requirement stays under 500 characters).
- Evidence type: source observation
- Verification / measurement plan: read the three places against `scripts/crew.ps1` lines 442-453; `openspec validate openspec-2 --strict`.
- Relationship: follows ANALYSIS-021 and ANALYSIS-004

### ANALYSIS-042: Claude can invoke the 12 opsx commands on its own, next to the skills they call

- Severity: suggestion
- Related task / requirement: 3.1; `distribution` "The opsx plugin"
- Locations: `scripts/build.ps1` lines 199-200; `opsx/commands/*.md` front matter
- Observation: Claude Code documentation (skills page, "Custom commands have been merged into skills"): Claude can invoke a command without the user typing it, unless the file has `disable-model-invocation: true`, which "removes the skill from Claude's context entirely". So with the plugin on, each session lists 12 more entries, such as `opsx:apply` "Work through the tasks of a change", next to `openspec-apply-change`. Claude may pick the wrapper, which then tells it to run the skill: one more step, and 12 more entries in the context of every session. The plugin's purpose is a prefix that the user types.
- Proposed improvement and benefit: In the opsx loop, add `disable-model-invocation = 'true'` to `$front`, and assert the line in the Build test. 2 lines. The user can still type `/opsx:<name>`; the `openspec-*` skills that the command names stay invocable.
- Behavior-preservation risks: Claude no longer runs `/opsx:...` by itself; it runs the `openspec-*` skill directly, as it does without the plugin.
- Evidence type: source observation (documentation); not tried in a live session, because the plugin is not installed or loaded in this review
- Verification / measurement plan: Build test asserts `(?m)^disable-model-invocation: true$` in each command; a manual session with `--plugin-dir <repository>/opsx` shows `/opsx:propose` in the `/` menu and runs `openspec-propose`.
- Relationship: none

### ANALYSIS-043: `Test-InsideRepository` handles path forms that the CLI never writes

- Severity: suggestion
- Related task / requirement: ANALYSIS-021; "Version comparison"
- Locations: `scripts/crew.ps1` lines 369-373; `tests/Check.Tests.ps1` lines 468-473 ('counts an absolute path inside the repository')
- Observation: The CLI's `toDisplayPath` (`dist/core/update-plan.js`) writes a project file as a relative POSIX path that never starts with `..`, a home file as `~/...`, and any other file as an absolute path that is outside both. So an absolute path is always outside the repository, and the branch that compares an absolute path with the repository (5 lines: `GetFullPath`, two `StartsWith` with a separator, case-insensitive) is only reached for outside paths. It also has two edges that no input reaches: a relative `../x` counts as inside, and a drive-relative path resolves against the .NET current folder, not the PowerShell location.
- Proposed improvement and benefit: Replace lines 368-374 with one rule: a path counts when it is not rooted, has no drive letter and does not start with `~`. Remove the test at lines 468-473, or turn it into "an absolute path never counts". About 5 script lines and 6 test lines fewer, and one rule that matches the CLI.
- Behavior-preservation risks: if a later CLI writes absolute paths inside the project, the check would miss those changes. The pin and `docs/openspec-upgrade.md` step 4 make each new version a reviewed change, where this can be checked again. Keep it as is if the PM prefers the defensive form.
- Evidence type: source observation (CLI 2.4.1 package); measured trial of 18 path forms
- Verification / measurement plan: the home-folder tests at lines 450-466 still pass; a dry run on a stale copy still warns.
- Relationship: ANALYSIS-021

### ANALYSIS-044: No test checks the generated mark of the opsx commands

- Severity: suggestion
- Related task / requirement: 3.1; main spec `distribution`: generated files "SHALL say that they are generated and name their source"
- Locations: `tests/Build.Tests.ps1` lines 128-131 (the mark test reads `plugin` and `codex` only), lines 51-66 (the opsx test)
- Observation: If the opsx loop lost `Get-Mark`, no test would fail: the mark test does not read `opsx/`, and the opsx test checks the description, the skill, `$ARGUMENTS` and "not installed".
- Proposed improvement and benefit: add `(Join-Path $script:Tree 'opsx')` to the folder list of the mark test. `opsx/.claude-plugin/plugin.json` is already left out by the name filter. One line.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: in a scratch copy, remove `Get-Mark` from the opsx loop; the mark test must fail.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-021 | `files=80 diff=3b56ae9b08fd untracked=21/3f411a7b7134` | `Test-InsideRepository` drops `~/...` and absolute outside paths (18-form trial); the tests at `tests/Check.Tests.ps1` lines 450-473 pass in the full run (113/113). Spec and document text: ANALYSIS-041. | verified for the code; text follow-up in ANALYSIS-041 |

## Assessment and limitations

- Result: the change does what the plan says. The opsx generation is one table, `-Verify` covers `opsx/commands` (hand edits, stray files, removed rows), and the build removes stray files there like in every generated folder. The command text runs the skill and stops when it is missing; `$ARGUMENTS` has no risk found. ANALYSIS-021 works for every path form that the CLI writes. Nothing contradicts the decision that skills stay in each project.
- Findings: one warning (ANALYSIS-041, text that disagrees with the code after ANALYSIS-021) and three small suggestions (ANALYSIS-042 to ANALYSIS-044).
- Not performed: a live Claude Code session with the opsx plugin (the limits forbid installing or enabling a plugin); macOS and Linux (not available).
- Unexpected writes: none. The identity before and after is the same. The scratch copy was outside the repository and is deleted.
- Decisions needed: ANALYSIS-042, whether Claude may invoke the opsx commands by itself; ANALYSIS-043, the simple rule or the defensive form.
