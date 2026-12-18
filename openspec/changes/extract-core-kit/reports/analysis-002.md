# Analysis report: extract-core-kit / analysis-002

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, subagent, auto permission mode / `claude-opus-5-5`
- Date: 2026-12-18T21:26Z
- Change root / assignment: `openspec/changes/extract-core-kit` / Analysis 2, fix tier, recheck of fix round 1 (Build 7) for areas 1 and 2
- Task and requirement references: tasks 1.1, 1.2, 1.3, 2.1, 2.2, 2.3; [roles spec](../specs/roles/spec.md), [profile spec](../specs/profile/spec.md), [design](../design.md) decisions 1 and 2; PM decisions in [findings.md](findings.md) ("QA 1 triage", "Analysis 1 triage, and fix round 1", "Build 7 hand-back")
- Scope and relevant neighboring paths: `roles/` (7 files), `templates/` (4 files), `docs/profile-example.md`. Also checked: the generated `plugin/output-styles/pm.md`, `plugin/skills/pm/SKILL.md`, `codex/skills/crew-pm/SKILL.md`, `plugin/roles/workflow.md`, `codex/crew/roles/workflow.md`, `codex/crew/roles/pm.md`, `plugin/docs/how-to.md`, `codex/crew/docs/how-to.md`, `plugin/agents/code-analyzer.md`, `codex/agents/crew-code-analyzer.toml`
- Baseline commit: `de5883e`
- Implementation identity (before): `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline de5883e -Paths roles templates docs/profile-example.md`

  ```text
  HEAD: de5883ebe4d4157c4343c255ddd873e3705d140c
  Baseline: de5883ebe4d4157c4343c255ddd873e3705d140c
  Paths: docs/profile-example.md roles templates
  Manifest: 12 untracked files (? docs/profile-example.md, ? roles/{code-analyzer,contract,developer,pm-output-style,pm,qa,workflow}.md, ? templates/{analysis-report,findings,profile,qa-report}.md)
  Tracked diff SHA-256: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  Untracked file SHA-256:
    6ea4c6e05b244f17000c352c7cdf6ccfc2adfac81b44ec93f5c0b00f4656cadf  docs/profile-example.md
    37dfe49d46c3dfedc9e055ced1d38acf94707e14eea0f5bc398240c33826726a  roles/code-analyzer.md
    63adb1f6e8e573ad56373ccf30cbafe5244fe63b0967e3a6fe9e2512d734b0b0  roles/contract.md
    e770d539d81bfa332bf40bbfa11c4a9f5266d8514c3417878152adfa3aaae881  roles/developer.md
    b3411980095334f61f82f9f4dbf54e0da05a425a5c1cbd9372c1467c00f5b054  roles/pm-output-style.md
    29b18cded0aa72b91269106abd99d792f8441bc34f507434ca9c751a11c16dcd  roles/pm.md
    31410ba99abe23fa0849f71ca10661f4f959d1e5e437d8bdad944d53cba175d2  roles/qa.md
    b4382765a0bf1d800608ceccf75c2066a6db00aa2930317f18412398eb587c12  roles/workflow.md
    1d4a00955860b1e70b42897cc4567c238f0a92a337e0c588d554a3d2baa6c5fb  templates/analysis-report.md
    39877b1807306559b4fa6df1c7cab0c35b0a634d8437b64043d5efbc1cf3685c  templates/findings.md
    a9fea9f2c6a862aa1a2a530467da6547d238d1df21f252747869a2e637d84891  templates/profile.md
    32bf01a2d3ca5d1824d36ac76e8fb5740491460fb60d09c760ece83f8402bdf8  templates/qa-report.md
  Summary: head=de5883e baseline=de5883e files=12 diff=e3b0c44298fc untracked=12/34adfe4be6c9
  ```

- Before/after identity: the same command after the analysis printed `Summary: head=de5883e baseline=de5883e files=12 diff=e3b0c44298fc untracked=12/34adfe4be6c9`. Before, after and the Build 7 hand-off line match. No unexpected mutation.
- Prior reports / rechecked findings: [qa-001.md](qa-001.md) (QA-001 to QA-005), [analysis-001.md](analysis-001.md) (ANALYSIS-001, 002, 005, 006, 009, 011, 012, 015; duplicates ANALYSIS-003, 004, 014 follow QA-001, 002, 005). The text before the fixes is not in Git; the "before" is the quoted lines and locations of those two reports.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Each assigned fix | Read the 12 target files in full and compared each fix with the PM's decision in the ledger and the finding's quoted "before" | See "Re-verification" | 13 verified |
| Regression 1: PM rules moved to `roles/pm.md` (ANALYSIS-002) | Checked the six "How you work" rules that `analysis-001.md` lists against `roles/pm.md` and the generated `codex/crew/roles/pm.md` | Launching specialists is normal (`pm.md:7`); no code change however small (`pm.md:7`); "continue" runs to the next gate (`pm.md:33`); check claims against evidence (`pm.md:13`); question gets an answer, idea a roadmap place (`pm.md:12`); decide routine matters (`pm.md:33`). The PM's artifacts (old style line 13, second sentence) are in `pm.md:7` and `workflow.md:8` | Passed: no PM rule lost. `codex/crew/roles/pm.md:9` holds "however small" |
| Regression 2: rules removed from roles and workflow (QA-004, ANALYSIS-009) | Matched each removed sentence to `roles/contract.md` | Shell access never widens writes = `contract.md:7`; OS sandbox statement = `contract.md:8`; no commit, push, branch = `contract.md:12`; identity before and after = `contract.md:20`; developer's identity at hand-off = `contract.md:19`; finding IDs = `contract.md:24`. Role-only rules kept: developer "Report a stable handoff" (`developer.md:17`); QA hygiene search (`qa.md:22`); reviewer recheck rules (`qa.md:24-26`, `code-analyzer.md:33-35`) | Passed: every removed rule is in the contract; no role-only rule removed. One formatting defect from the same edit: ANALYSIS-021 |
| Regression 3: no kit path in the PM role | Search `roles/pm.md` and `roles/pm-output-style.md` for `{{crew}}`, `CLAUDE_PLUGIN_ROOT`, `~/.crew`, `/bin/`, `/templates/`, `/roles/` | 0 matches | Passed |
| Regression 4: project facts | Case-insensitive search of `roles/`, `templates/`, `skills/`, `plugin/`, `codex/` for `Switchyard`, `WorkLog`, `Bell Tower`, `dotnet`, `npm`, `ui/`, `ZeusApps` | 0 matches (this includes the new `plugin/docs/how-to.md` and `codex/crew/docs/how-to.md`) | Passed |
| Regression 5: build | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 26 generated files.`, exit 0 | Passed (Windows), first run |
| Shipped kit paths (ANALYSIS-001) | Listed `plugin/docs/` and `codex/crew/docs/`; `git diff --no-index docs/how-to.md plugin/docs/how-to.md`; searched the generated workflows for unresolved `{{crew}}` | Both copies exist (7940 bytes, identical); the only difference from the source is the generated-file header; both hold "Known client restrictions" (lines 52 and 74); generated workflows name `docs/how-to.md` at lines 60 and 82 with resolved roots; no `{{crew}}` in `plugin/` or `codex/` | Passed |
| Performance | Not applicable | Instruction text only | Not applicable |

## Findings

### ANALYSIS-021: A fix joined two reviewer bullets in the code analyzer role

- Severity: suggestion
- Related task / requirement: ANALYSIS-005 and ANALYSIS-009 fixes; task 1.1
- Locations: `roles/code-analyzer.md:34` at the reviewed identity; generated `plugin/agents/code-analyzer.md:33` and `codex/agents/crew-code-analyzer.toml:31`
- Observation: the deletion of the old second sentence of the recheck bullet (ANALYSIS-005) also deleted the line break after it. The line now reads "... and raise no new suggestions.- Record client, version, mode, and the resolved model ID in the report." The rule "Record client, version, mode, and the resolved model ID" is no longer its own bullet; it reads as the tail of the recheck bullet, so a first-round analysis can take it as a recheck-only rule. The rule text is not lost. In Analysis 1 it was a separate bullet (`analysis-001.md`, ANALYSIS-007 lists it as one of four bullets at `code-analyzer.md:35-38`).
- Proposed improvement and benefit: put a line break before "- Record client" in `roles/code-analyzer.md:34`, then run the build. One character; restores the bullet.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: `roles/code-analyzer.md` has "- Record client, version, mode, and the resolved model ID in the report." at the start of its own line; `build.ps1 -Verify` exits with 0.
- Relationship: caused by the fix of ANALYSIS-005

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| QA-001 (and duplicate ANALYSIS-003) | `untracked=12/34adfe4be6c9` | `roles/pm.md:14` "Profile": the profile adds to Crew's rules and never removes or relaxes one; on a contradiction by a profile or a project's role, follow Crew, tell the user, propose a fix. Present in the generated `plugin/output-styles/pm.md:24` and in `codex/crew/roles/pm.md`, which `codex/skills/crew-pm/SKILL.md:11` loads. Matches the profile spec requirement "Projects extend and never relax" and the PM decision. `templates/profile.md:5` and `docs/profile-example.md:5` keep the author guidance | verified |
| QA-002 (and duplicate ANALYSIS-004) | `untracked=12/34adfe4be6c9` | `roles/workflow.md:37`: a registered role gets finding IDs with its `findingPrefix`, reserved like the others, and runs at the tier its `reviewTier` names. `templates/findings.md:18` now reads "<unused range for each role's finding prefix>" (was "unused QA or ANALYSIS range"). Matches the spec scenario "reserves finding IDs with that prefix" and the PM decision | verified |
| QA-003 | `untracked=12/34adfe4be6c9` | `roles/workflow.md:92` names the profile's `commits.defaultBranch` (in "Settings and extensions") for the branch check and the merge target, and `commits.ciCheck` for the CI run. Matches the PM decision | verified |
| QA-004 | `untracked=12/34adfe4be6c9` | Return row `roles/workflow.md:28`: "The fixed block of the role contract, plus report paths". `workflow.md:42` runs "the identity command of the role contract (`{{crew}}/roles/contract.md`)" instead of restating it; the sandbox statement is gone from the workflow (search "sandbox": 0 matches in `workflow.md`); `workflow.md:92` "Only you commit; the role contract sets the Git limits of specialists." The Review target field (`workflow.md:24`) still names the script as the source of the output the PM records; that is the PM's own step, not a restated specialist rule | verified |
| QA-005 (and duplicate ANALYSIS-014) | `untracked=12/34adfe4be6c9` | `templates/profile.md:22`: "Interface tests: every test of an interface, unit tests and browser tests ... The developer runs all of them when an interface changes", with a two-command example at lines 31-33. `docs/profile-example.md:18-20` lists unit and browser tests under "Interface tests" and says the developer runs both when `ui/` changes. `roles/developer.md:25` runs "every test of an interface (the profile's "Interface tests" entry)" | verified |
| ANALYSIS-001 | `untracked=12/34adfe4be6c9` | `workflow.md:3` names "the PM role" in words (no `roles/pm.md` path). `docs/how-to.md` is shipped: `plugin/docs/how-to.md` and `codex/crew/docs/how-to.md` exist, match the source except the generated header, and hold "Known client restrictions"; the links at `workflow.md:58` and `:80` resolve to them in both generated workflows. Return row: see QA-004 | verified |
| ANALYSIS-002 | `untracked=12/34adfe4be6c9` | `roles/pm-output-style.md` now holds only the session's purpose, the `crew:` agent names and the skill instruction (lines 6, 8). The six "How you work" rules are in `roles/pm.md` (see Regression 1), so `codex/crew/roles/pm.md` carries them; `codex/crew/roles/pm.md:9` has "however small" | verified |
| ANALYSIS-005 | `untracked=12/34adfe4be6c9` | Search for "docs-only" and "config-only" in `roles/` and `templates/`: 0 matches. `qa.md:24` "In a light review (the tier that your assignment names, defined in the workflow)", `qa.md:30` and `qa-report.md:28` refer to the tier; the only definition is `workflow.md:36`. The analyzer sentence is removed. Side effect: ANALYSIS-021 | verified |
| ANALYSIS-006 | `untracked=12/34adfe4be6c9` | `contract.md:3`: "For Crew's own roles, this contract follows it in the same instructions. A project's role reads it from the path in its assignment, together with the path of the kit's folder, where the scripts and templates named here are." `workflow.md:22` gives a project role both the contract path and the kit folder `{{crew}}`. Matches the PM decision. The `${CLAUDE_PLUGIN_ROOT}` shell-variable hypothesis of Analysis 1 stays unprobed; the kit-folder path makes it moot | verified |
| ANALYSIS-009 | `untracked=12/34adfe4be6c9` | `code-analyzer.md:27` ends at "developer implementation." (no "shell tools" sentence); no identity bullet in `code-analyzer.md` or `qa.md`; no "Use finding IDs as the role contract says" in either; `developer.md:17` is "Report a stable handoff." Each removed rule is in the contract (Regression 2) | verified |
| ANALYSIS-011 | `untracked=12/34adfe4be6c9` | One vocabulary: `templates/qa-report.md:22`, `:32` "automated test / manual trial / live observation"; `qa.md:20` refers to "the evidence type of the QA report template" with the same three terms; `workflow.md:62` "automated tests, manual trials, and live observations"; `workflow.md:96` "manual or other-platform trials". Search "window" in `roles/` and `templates/`: matches only the profile template's invented example (`profile.md:43-44`). `pm.md:5` is rewritten to "Your client gives you this role together with the workflow and its templates, which come from the same kit.", which holds for both clients | verified |
| ANALYSIS-012 | `untracked=12/34adfe4be6c9` | `qa.md:35-41`: the WorkLog parentheses are gone (filters, identifiers, From/Through, Markdown labels); remaining examples are generic ("a range that ends before it starts", "git or the project's runtime"). Each bullet's rule is kept | verified |
| ANALYSIS-015 | `untracked=12/34adfe4be6c9` | `roles/pm-output-style.md:6` and generated `plugin/output-styles/pm.md:7` name `crew:developer`, `crew:qa`, `crew:code-analyzer`, matching design decision 2. Per the PM decision only the Claude Code style changes; `codex/skills/crew-pm/SKILL.md` names no agent (outside the decision) | verified |

## Assessment and limitations

All 13 assigned fixes match the PM's decisions; the three duplicates follow their canonical findings. The five regression checks pass: no PM rule lost in the move, every removed specialist and workflow rule is in the contract, no kit path in the PM role, no project fact in the kit or its outputs, and `build.ps1 -Verify` exits with 0 (26 generated files). One new finding caused by a fix: ANALYSIS-021 (suggestion), a lost line break that joins two bullets in the code analyzer role.

Notes for the orchestrator, not findings: design decision 1's outputs table (`design.md:34-37`) does not list the newly shipped `docs/how-to.md` in either client's folder; that is a planning file. The Codex PM learns the `crew-` agent names only from the client's role list, as Analysis 1 noted; the PM decision kept this out of the fix.

Not performed: no client probe; Pester not run (outside the target, and its fixtures write files). All checks ran on Windows. No unexpected writes; this report is the only file written. The orchestrator owns triage and ledger status.
