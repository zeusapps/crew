# Analysis report: extract-core-kit / analysis-004

## Review target

- Reviewer / role: Analysis 4 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, subagent, auto permission mode / `claude-opus-5-5`
- Date: 2026-12-18T22:00Z
- Change root / assignment: `openspec/changes/extract-core-kit` / Analysis 4, fix tier: recheck of fix round 2 (Build 10) and regression
- Task and requirement references: tasks 3.1, 3.2, 4.1, 4.3, 4.4, 5.1, 5.2; [distribution spec](../specs/distribution/spec.md), [crew-check spec](../specs/crew-check/spec.md), [openspec-versions spec](../specs/openspec-versions/spec.md), [design](../design.md); PM decisions in [findings.md](findings.md), History "QA 2 triage", "Analysis 3 triage, and fix round 2" and "Build 10 hand-back"
- Scope and relevant neighboring paths: `scripts/`, `tests/`, `plugin/`, `codex/`, `.claude-plugin/`, `docs/how-to.md`, `README.md`. Also read: `templates/profile.md` (line 3), `templates/analysis-report.md`
- Baseline commit: `de5883e`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline de5883e -Paths scripts tests skills plugin codex .claude-plugin roles/pm-output-style.md roles/code-analyzer.md docs/how-to.md docs/openspec-upgrade.md README.md openspec-version.txt` printed `Summary: head=de5883e baseline=de5883e files=48 diff=c8caca92f56f untracked=47/6291f0f422a8`, the same as the assigned identity
- Before/after identity: the same command after the analysis printed the same summary line. `git status --short` lists the same paths as before. No unexpected mutation
- Prior reports / rechecked findings: [qa-002.md](qa-002.md) (QA-022, QA-023), [analysis-003.md](analysis-003.md) (ANALYSIS-031 to 037, 039, 040; ANALYSIS-038 is a duplicate of QA-022)

## Analysis performed

All checks ran on Windows with PowerShell 7 and Pester 6.3.0. Temporary fixtures and repository copies were made in `<temp>` and deleted afterwards.

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Build and tests | `pwsh -NoProfile -File scripts/build.ps1 -Verify`; `pwsh -NoProfile -Command "Invoke-Pester -Path tests -Output Normal"` | `Up to date: 30 generated files.`, exit 0. Pester: Build 12, Check 23, Install 7; 42 passed, 0 failed | Passed |
| QA-023 reproduction | Fixture in `<temp>` with only `.claude/skills/openspec-explore/SKILL.md` (front matter `name: openspec-explore`, no `generatedBy`); `scripts/crew.ps1 check <fixture> -OpenSpecVersion 1.13.1` | `warning: .claude/skills/openspec-explore/SKILL.md: The skill's OpenSpec version is unknown: its 'generatedBy' value is missing or is not a version like 1.13.1. Run openspec update in the repository.` No "no OpenSpec skills" line. Besides it only the expected "no profile" error | Passed |
| Version rule (ANALYSIS-037) | Same fixture with `generatedBy: "1.13.1-beta"`, then `"1.9.0"` | `1.13.1-beta`: no version line (counts as 1.13.1). `1.9.0`: "OpenSpec versions differ ... claude skills: 1.9.0. Update the repository's skills after Crew is on 1.13.1." | Passed |
| Pin moved (ANALYSIS-032) | Copy of `scripts`, `tests`, `roles`, `templates`, `docs/profile-example.md`, `openspec-version.txt` in `<temp>`; pin set to `2.4.1`; Check tests run unchanged | 23 passed, 0 failed | Passed |
| Drift tests (ANALYSIS-031) | In copies: `## Safety` renamed to `## Safety rules` in `templates/profile.md`; a new `templates/bug-report.md`; a new `roles/bug-hunter.md` | Each mutation fails its test: "passes the headings and keys of the profile template and the example"; "treats every role and template that the build makes as a shadowed name" (twice) | Passed |
| Text-order guard (ANALYSIS-032 risk) | In copies: `Compare-Version` replaced by `[string]::CompareOrdinal($A, $B)`; version tests run with pin `1.13.1` and with pin `2.4.1` | Pin 1.13.1: all 4 version tests pass with text order. Pin 2.4.1: "compares versions as versions, not as text" fails | ANALYSIS-051 |
| Install (regression 2) | `scripts/install.ps1 -TargetHome <temp>/home` into an empty home; then foreign `mine.toml`, `other/SKILL.md`, old `crew-x.toml`, `.crew/old/f.txt`; second run | Run 1: 3 agents, 1 skill, 11 kit files, exit 0. Run 2: exit 0; `mine.toml` and `other/` kept; `crew-x.toml` and `.crew/old/f.txt` removed | Passed |
| `crew check` on this repository (regression 3) | `scripts/crew.ps1 check .` and `plugin/bin/crew.ps1 check .` | Both: only `error: .agents/profile.md: There is no profile...`, exit 1 | Passed |
| Plugin (regression 4) | `claude plugin validate ./plugin`, `claude plugin validate .`, `claude --plugin-dir ./plugin --version` | Both validations: "Validation passed with warnings", exit 0. New expected warning: "No version specified". The plugin provides `crew:pm`, three agents and `crew:PM`. `--version` prints `2.1.353 (Claude Code)`, exit 0 | Passed |
| Docs (regression 5) | Read `README.md` and `docs/how-to.md`; listed `plugin/` and `codex/` | Every named file exists: `docs/roadmap.md`, `docs/ledger.md`, `docs/openspec-upgrade.md`, `templates/profile.md`, `scripts/*.ps1`, `plugin/bin/crew.ps1`. Kit files named in the how-to table: `roles/workflow.md`, `roles/contract.md`, three templates and `docs/how-to.md` are in both `plugin/` and `codex/crew/`; `roles/pm.md` is in `codex/crew/roles/` (named for Codex only); agents are `plugin/agents/<role>.md` and `codex/agents/crew-<role>.toml` | Passed |
| Lost or contradicted rules | Searched the specs and `design.md` for a heading-order rule and for the plugin version; read `templates/profile.md:3` | No spec or design text asks for section order; the template keeps "keep the headings and their order" as advice, as ANALYSIS-036 proposed. No spec text needs a plugin `version` | No finding |

## Findings

### ANALYSIS-051: The version test no longer distinguishes version order from text order at the current pin

- Severity: suggestion
- Related task / requirement: 4.4; openspec-versions spec "Version comparison"; regression of the fix of ANALYSIS-032
- Locations: `tests/Check.Tests.ps1:172-180`
- Observation: ANALYSIS-032 named a behavior-preservation risk: "the text-order case must still fail when versions compare as text". After the fix the test uses `0.0.9`, `99.0.0` and `10.0.0`, each compared with the pin `1.13.1`. For all three, text order and version order agree. The CLI value `9.0.0` in the third case is not compared with the skill, so the comment "As text "10.0.0" sorts before "9.0.0"" describes no comparison the script makes. Measured: with `Compare-Version` replaced by `[string]::CompareOrdinal` in a copy, all four version tests pass at pin `1.13.1`. At pin `2.4.1` the third case does fail, so the guard comes back only after the pin moves. Today `crew.ps1:162-164` uses `[version]` only (ANALYSIS-037), so the script is correct; only the regression guard is missing.
- Proposed improvement and benefit: in the test, choose the skill version from a short list (for example `1.9.0`, `10.0.0`) by taking the first one whose `[string]::CompareOrdinal` sign against `$script:Pin` differs from its `[version]` sign, and assert the expected advice for that order. Fix the comment. About 4 lines. Alternative: drop the third case and rename the test, if the PM accepts no guard against text order.
- Behavior-preservation risks: none; tests only.
- Evidence type: measured result (mutation run in a temporary copy)
- Verification / measurement plan: the test passes on the real script; with `CompareOrdinal` in a copy it fails at pin `1.13.1` and at pin `2.4.1`.
- Relationship: caused by the fix of ANALYSIS-032; ANALYSIS-037

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| QA-022 | `untracked=47/6291f0f422a8` | `docs/how-to.md:7-11` names only files that are in the kits: Codex `roles/pm.md` in `codex/crew/roles/`, specialists as `agents/<role>.md` in the plugin and `~/.codex/agents/crew-<role>.toml`, and the sources `roles/<role>.md` only "in Crew's repository". `:50` says "the front matter of each specialist's agent file". `README.md:66-69` gives the kit folder for Codex and `--plugin-dir`, and for an installed plugin runs `scripts/crew.ps1` from a local copy; that copy finds its pin at the repository root. Generated copies follow (`build.ps1 -Verify` exit 0). Covers ANALYSIS-038 | verified |
| QA-023 | same | Fixture run above: one "version is unknown" warning for the skill without `generatedBy`, no "no OpenSpec skills" warning. `crew.ps1:176-196` counts such a skill as unknown. Test "warns that the version is unknown for an OpenSpec skill without generatedBy" passes | verified |
| ANALYSIS-031 | same | Two tests added (`Check.Tests.ps1:214-236`); each fails on a renamed template heading, a new template and a new role (mutation runs above). No change to `crew.ps1` tables | verified |
| ANALYSIS-032 | same | Tests read the pin (`Check.Tests.ps1:6-10`) and pass unchanged at pin `2.4.1`. The duplicate equal-version test is gone; `:73` is named "... with equal versions". The text-order case lost its power at the current pin: see ANALYSIS-051 | verified |
| ANALYSIS-033 | same | `install.ps1:62-66` stops with "No built '<folder>' folder ... Run scripts/build.ps1 first." before any sync; the `else @()` branches are gone (`:76`, `:80`). Test `Install.Tests.ps1:102-114` removes `codex/skills` and then `codex/crew` and asserts exit 1 and an unchanged home; it passes | verified |
| ANALYSIS-034 | same | `Use-Client` is gone; the copy table has no `Codex` column (`build.ps1:28-38`) and the loop writes Codex always and Claude Code when `Claude` (`:199-200`). `-Verify` exit 0, so the outputs are unchanged | verified |
| ANALYSIS-035 | same | `build.ps1:219` scans without `-Force`. Test "ignores a hidden file that the system puts into a generated folder" (`.DS_Store` with the hidden attribute on Windows) passes. macOS: not run | verified |
| ANALYSIS-036 | same | The order branch is gone from `crew.ps1` `Read-Profile` (`:110-114`). Test "does not report the order of the profile sections" passes | verified |
| ANALYSIS-037 | same | `crew.ps1:162-164` is one `[version]` comparison; `:185` passes `generatedBy` through `Get-Version`. `1.13.1-beta` gives no warning, `1.9.0` gives the "update the repository" advice | verified |
| ANALYSIS-039 | same | `plugin/.claude-plugin/plugin.json` has no `version`; the marketplace entry has none. `claude plugin validate ./plugin` passes (warning "No version specified"); `claude --plugin-dir ./plugin --version` prints a version | verified |
| ANALYSIS-040 | same | `README.md:79` says "you need Pester 5 or later" and gives `Install-Module Pester -Scope CurrentUser -Force -SkipPublisherCheck`. Tests pass with Pester 6.3.0 | verified |

## Assessment and limitations

All eleven assigned findings are verified; ANALYSIS-038 follows QA-022. The five regression checks pass: build verify, 42 tests, the install into a temporary home with foreign files kept, `crew check` on this repository with only the "no profile" error, the plugin validation and load without `version`, and the README and how-to name only files that exist and are in both kits. One new suggestion, ANALYSIS-051, is a regression of the ANALYSIS-032 fix in the tests only; the script is correct.

Not performed: macOS; an install from a build whose `codex/crew` folder exists but is empty (the client refused the removal step of that fixture, and the case is outside the assigned findings); any client session that does work. Writes: this report, and temporary fixtures, a test home and repository copies in `<temp>`, all deleted. The orchestrator owns triage and ledger status.
