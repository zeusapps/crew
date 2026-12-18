# Ledger: extract-core-kit

Only the PM writes this file. It follows the [ledger format](../../../../docs/ledger.md) where Switchyard's findings template allows (design decision 9).

## Now

- Updated (UTC): 2026-12-18 22:06
- Stage: 6. Close. Gate B approved; push, merge and archive follow this entry
- Target: the closing commit on branch `change/extract-core-kit`
- Waiting for the user: nothing
- Next: step 2 of the roadmap, planned in a new change, stopping at gate A

## Current orchestrator

- Client / version: Claude Code 2.1.353
- Session identity: `c36e93a4-6712-4dfc-96bf-27b1e2981878`
- Since (UTC): 2026-12-18 20:25
- Previous owner: none

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-18 20:20 | Gate A: "commit and start", after the summary of the revised plan | The plan revisions are committed as `de5883e`. Areas 1 to 6 may start |
| 2026-12-18 21:00 | The profile's settings block is JSON, not YAML | Design decision 5 and tasks 2.2 and 2.3 are changed. Tasks 2.2, 2.3 and 4.3 to 4.5 may start |
| 2026-12-18 21:04 | The PM may copy the user's Codex sign-in file into the temporary home of the probe, and deletes it afterwards | Probe 4.2 may run |
| 2026-12-18 22:04 | QA-024: the PM may put the built `crew-pm` skill into the user's real `~/.agents/skills` for one Codex probe | Probe 4.2 is completed |
| 2026-12-18 22:06 | Gate B: "then you can merge and push" | Push the branch, merge into `main`, push `main`, archive the change |

## Runs

Specialists are general-purpose agents of the client that follow Switchyard's role files at `07aa7ec`, because this repository has no role definitions until this change is done (design decision 9).

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 1: tasks 1.1-1.3 | `de5883e` | 2026-12-18 20:26 | 2026-12-18 20:31 | handed off | `roles/`, `templates/`; handoff in History | none |
| Build 2 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 2: task 2.1, and the restriction rule in `roles/workflow.md` | `de5883e` + Build 1 | 2026-12-18 20:31 | 2026-12-18 20:33 | handed off | `roles/`; handoff in History | none |
| Build 3 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 3: tasks 3.1 and 3.2 | `de5883e` + Build 2 | 2026-12-18 20:36 | 2026-12-18 20:39 | handed off | `scripts/`, `tests/`, `skills/`, `plugin/`, `codex/`, `.claude-plugin/`, `roles/pm-output-style.md`; handoff in History | none |
| Build 4 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 4: task 4.1 | `de5883e` + Build 3 | 2026-12-18 20:42 | 2026-12-18 20:44 | handed off | `scripts/install.ps1`, `tests/Install.Tests.ps1`; handoff in History | none |
| Build 5 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 5: tasks 5.2 and 5.3 | `de5883e` + Build 3 | 2026-12-18 20:42 | 2026-12-18 20:44 | handed off | `docs/how-to.md`, `docs/openspec-upgrade.md`; handoff in History | none |
| Build 6 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 2: tasks 2.2 and 2.3 | `de5883e` + Build 5 | 2026-12-18 21:03 | 2026-12-18 21:07 | handed off | `templates/profile.md`, `docs/profile-example.md`, generated copies; handoff in History | none |
| QA 1 | qa | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Milestone, areas 1 and 2 | `de5883e` + identity | 2026-12-18 21:08 | 2026-12-18 21:11 | handed off | [qa-001.md](qa-001.md) | QA-001-020 (used: 001-007) |
| Analysis 1 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5 | none | Milestone, areas 1 and 2 | `de5883e` + identity | 2026-12-18 21:08 | 2026-12-18 21:15 | handed off | [analysis-001.md](analysis-001.md) | ANALYSIS-001-020 (used: 001-015) |
| Build 7 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Fix round 1 for areas 1 and 2: QA-001 to QA-005, ANALYSIS-001, 002, 005, 006, 009, 011, 012, 015 | `de5883e` + reviewed identity | 2026-12-18 21:17 | 2026-12-18 21:22 | handed off | `roles/`, `templates/`, `docs/profile-example.md`, one row in `scripts/build.ps1`, `tests/Build.Tests.ps1`, generated copies; handoff in History | none |
| Analysis 2 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5 | none | Recheck of fix round 1: QA-001 to QA-005, ANALYSIS-001, 002, 005, 006, 009, 011, 012, 015, and regression | `de5883e` + identity after Build 7 | 2026-12-18 21:23 | 2026-12-18 21:27 | handed off | [analysis-002.md](analysis-002.md) | ANALYSIS-021-030 (used: 021) |
| Build 8 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 4: tasks 4.3 and 4.4 | `de5883e` + Build 7 | 2026-12-18 21:23 | 2026-12-18 21:29 | handed off | `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `openspec-version.txt`, `scripts/build.ps1`, `tests/Build.Tests.ps1`, generated copies; handoff in History | none |
| Build 9 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Area 5: task 5.1; fix of ANALYSIS-021 | `de5883e` + Build 8 | 2026-12-18 21:32 | 2026-12-18 21:40 | handed off | `README.md`, `roles/code-analyzer.md`, generated copies; handoff in History | none |
| QA 2 | qa | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Milestone, areas 3 to 5 | `de5883e` + identity | 2026-12-18 21:41 | 2026-12-18 21:48 | handed off | [qa-002.md](qa-002.md) | QA-021-040 (used: 021-025) |
| Analysis 3 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5 | none | Milestone, areas 3 to 5; recheck of ANALYSIS-021 | `de5883e` + identity | 2026-12-18 21:41 | 2026-12-18 21:50 | handed off | [analysis-003.md](analysis-003.md) | ANALYSIS-031-050 (used: 031-040) |
| Build 10 | developer | Claude Code 2.1.353 / claude-sonnet-5-5 | none | Fix round 2: QA-022, QA-023, ANALYSIS-031 to 037, 039, 040 | `de5883e` + reviewed identity | 2026-12-18 21:51 | 2026-12-18 21:54 | handed off | `scripts/`, `tests/`, `docs/how-to.md`, `README.md`, `plugin/.claude-plugin/plugin.json`, generated copies; handoff in History | none |
| Analysis 4 | code-analyzer | Claude Code 2.1.353 / claude-opus-5-5 | none | Recheck of fix round 2: QA-022, QA-023, ANALYSIS-031 to 037, 039, 040, and regression | `de5883e` + identity after Build 10 | 2026-12-18 21:55 | 2026-12-18 22:00 | handed off | [analysis-004.md](analysis-004.md) | ANALYSIS-051-060 (used: 051) |

## Findings

Open 0 · deferred 6 · verified 27 · dismissed 2 · duplicate 4

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QA-006 | [QA 1](qa-001.md) | 2.3 | suggestion | No | deferred | step 5 (pilot) | not needed |
| ANALYSIS-007 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No | deferred | step 3 | not needed |
| ANALYSIS-008 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | No | deferred | step 3 | not needed |
| ANALYSIS-010 | [Analysis 1](analysis-001.md) | 1.2 | suggestion | No | deferred | step 3 | not needed |
| ANALYSIS-013 | [Analysis 1](analysis-001.md) | 2.3 | suggestion | No | deferred | step 5 (pilot) | not needed |
| ANALYSIS-051 | [Analysis 4](analysis-004.md) | 4.4 | suggestion | No | deferred | step 4a | not needed |
| QA-024 | [QA 2](qa-002.md) | 4.2 | suggestion | Yes for task 4.2: the `crew-pm` skill is not confirmed where the install writes it | verified | PM | PM trial, History 22:06 |
| QA-022 | [QA 2](qa-002.md) | 5.1, 5.2 | suggestion | No, but fixed in the next round: the documents name kit files that the kits do not hold | verified | Build 10 | [Analysis 4](analysis-004.md) |
| QA-023 | [QA 2](qa-002.md) | openspec-versions spec: no OpenSpec in a repository | suggestion | No, but fixed in the next round: a misleading warning | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-031 | [Analysis 3](analysis-003.md) | 3.1, 4.3 | suggestion | No, but fixed in this round: lists in `crew.ps1` can drift from the kit without a failing test | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-032 | [Analysis 3](analysis-003.md) | 4.3, 4.4 | suggestion | No, but fixed in this round: five tests fail when the pin moves in step 4a | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-033 | [Analysis 3](analysis-003.md) | 4.1 | suggestion | No, but fixed in this round: a missing build folder would empty `~/.crew` | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-034 | [Analysis 3](analysis-003.md) | 3.1 | suggestion | No, but fixed in this round: unused code | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-035 | [Analysis 3](analysis-003.md) | distribution spec: scripts run on Windows and macOS | suggestion | No, but fixed in this round: `-Verify` would fail on macOS | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-036 | [Analysis 3](analysis-003.md) | 4.3 | suggestion | No, but fixed in this round: a check that no spec asks for | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-037 | [Analysis 3](analysis-003.md) | 4.4 | suggestion | No, but fixed in this round: wrong advice for a version that is not a number | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-039 | [Analysis 3](analysis-003.md) | 3.2 | suggestion | No, but fixed in this round: a fixed plugin version stops updates | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-040 | [Analysis 3](analysis-003.md) | 5.1 | suggestion | No, but fixed in this round: the README command needs Pester 5 | verified | Build 10 | [Analysis 4](analysis-004.md) |
| ANALYSIS-021 | [Analysis 2](analysis-002.md) | regression of the fix of ANALYSIS-005 | suggestion | No, but fixed in the next round: two bullets of the analyzer role ran together | verified | Build 9 | [Analysis 3](analysis-003.md) |
| QA-001 | [QA 1](qa-001.md) | profile spec: projects extend and never relax | warning | Yes: the PM has no rule to follow Crew when a profile contradicts it | verified | Build 7 | [Analysis 2](analysis-002.md) |
| QA-002 | [QA 1](qa-001.md) | profile spec: a registered project role | warning | Yes: the workflow does not use a project role's finding prefix and review tier | verified | Build 7 | [Analysis 2](analysis-002.md) |
| QA-003 | [QA 1](qa-001.md) | profile spec: settings; design decision 5 | suggestion | No, but fixed in this round: a setting needs a reader | verified | Build 7 | [Analysis 2](analysis-002.md) |
| QA-004 | [QA 1](qa-001.md) | 2.1 | suggestion | No, but fixed in this round: the Return row names the wrong file | verified | Build 7 | [Analysis 2](analysis-002.md) |
| QA-005 | [QA 1](qa-001.md) | 1.1 | suggestion | No, but fixed in this round: a check of the source role is lost | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-001 | [Analysis 1](analysis-001.md) | 1.2; design decision 1 | warning | Yes: the workflow points to kit files that are not shipped | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-002 | [Analysis 1](analysis-001.md) | distribution spec: same instructions in both clients | warning | Yes: PM rules in the output style do not reach Codex | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-005 | [Analysis 1](analysis-001.md) | 1.1, 1.2 | warning | Yes: two meanings of a light review | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-006 | [Analysis 1](analysis-001.md) | roles spec: one role contract | suggestion | No, but fixed in this round: two contract sentences are wrong for a project's role | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-009 | [Analysis 1](analysis-001.md) | 2.1 | suggestion | No, but fixed in this round: task 2.1 asks for each contract rule once | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-011 | [Analysis 1](analysis-001.md) | roles spec: no project facts | suggestion | No, but fixed in this round: a leftover of the source project | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-012 | [Analysis 1](analysis-001.md) | roles spec: no project facts | suggestion | No, but fixed in this round: examples of one product | verified | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-015 | [Analysis 1](analysis-001.md) | design decision 2 | suggestion | No, but fixed in this round: the style names agents that Claude Code shows under other names | verified | Build 7 | [Analysis 2](analysis-002.md) |
| QA-007 | [QA 1](qa-001.md) | 1.2 | suggestion | No | dismissed | PM | not needed |
| ANALYSIS-003 | [Analysis 1](analysis-001.md) | profile spec | warning | See QA-001 | duplicate of QA-001 | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-004 | [Analysis 1](analysis-001.md) | profile spec | warning | See QA-002 | duplicate of QA-002 | Build 7 | [Analysis 2](analysis-002.md) |
| ANALYSIS-014 | [Analysis 1](analysis-001.md) | 1.1 | suggestion | See QA-005 | duplicate of QA-005 | Build 7 | [Analysis 2](analysis-002.md) |
| QA-025 | [QA 2](qa-002.md) | distribution spec: Claude Code plugin, Codex roles | suggestion | No | verified | PM | PM: spec changed |
| QA-021 | [QA 2](qa-002.md) | crew-check spec: kinds of problems | suggestion | No | dismissed | PM | not needed |
| ANALYSIS-038 | [Analysis 3](analysis-003.md) | 5.2 | suggestion | See QA-022 | duplicate of QA-022 | Build 10 | [Analysis 4](analysis-004.md) |

## History

### 2026-12-18 20:25 · PM decisions before Build 1

- Role front matter uses flat keys, and kit paths in role and workflow text use the `{{crew}}` placeholder. Reason: PowerShell 7 has no YAML reader, and the generated agents cannot follow relative links. Recorded in design decision 1.
- Sources for the developer: Switchyard's files at `07aa7ec`, extracted with `git archive` to a temporary folder outside this repository. WorkLog's QA role and QA report template are read in place at `dfc4b0c`.
- Open for area 2: the profile's YAML block needs a reader. PowerShell 7 has none built in, and the `powershell-yaml` module is not installed on this machine.
- Open for area 3: this machine has Pester 3.4.0. The tests need Pester 5.

### 2026-12-18 20:31 · Build 1 hand-back

- Tasks 1.1 to 1.3 written: five files in `roles/` and three in `templates/`. Identity: `head=de5883e baseline=de5883e files=8 diff=e3b0c44298fc untracked=8/f79d1a755660`.
- The PM repeated the search of the `roles` spec and the search for links and paths: no match. All files have LF endings. `roles/pm.md` has no kit path.
- The developer wrote the rule for client restrictions without Switchyard's `AGENTS.md`, which was not in its sources. Build 2 replaces it with the rule from that file.
- Residue patterns for QA: the role points to the profile's "Tests" section. Task 2.2 gives them a place there.
- Switchyard's CI check name became "the project's CI run". Accepted.
- WorkLog's rules on reading limits, disposable data and the severity of residue were left out, because task 1.3 takes only the six heuristics. Accepted.
- The task checkboxes stay open until QA 1 covers the target.

### 2026-12-18 20:31 · Area 2 is split

- Build 2 gets task 2.1 only. Tasks 2.2 and 2.3 need the format of the settings block, which waits for the user.

### 2026-12-18 20:34 · Build 2 hand-back

- Task 2.1 written: `roles/contract.md`, and the three specialist roles now refer to it. The rule for client restrictions in `roles/workflow.md` has the wording of Switchyard's `AGENTS.md`. Identity: `head=de5883e baseline=de5883e files=9 diff=e3b0c44298fc untracked=9/13a0b8e85483`.
- The PM read the contract and the developer role, and repeated the searches: no match, LF endings in all files.
- The contract's example of a home path is written with placeholders, so that the hygiene search does not match the kit's own text. Accepted.

### 2026-12-18 20:35 · Corrections and the order of work

- Correction: the times in this ledger before this entry were estimates that ran up to 17 minutes ahead of the clock. The PM replaced them with times taken from the clock and the runs' durations.
- Area 3 starts before the review of areas 1 and 2, because it does not depend on the profile and the profile waits for the user. The reviews keep the grouping of `tasks.md`.
- The PM runs the probe of task 3.3 itself, because it starts client sessions, and a specialist does not start agents.
- The generated Codex files that the install copies to `~/.crew/` go to `codex/crew/`. The PM output style's own text gets a source file, `roles/pm-output-style.md`. Both are recorded in design decision 1.
- Pester 5 is installed for the current user, as the proposal names it as a new dependency.

### 2026-12-18 20:40 · Build 3 hand-back

- Tasks 3.1 and 3.2 written: `scripts/build.ps1`, `scripts/review-identity.ps1`, `tests/Build.Tests.ps1`, three skill sources in `skills/`, `roles/pm-output-style.md`, the two manifests, and 22 generated files in `plugin/` and `codex/`. Identity: `head=de5883e baseline=de5883e files=31 diff=e3b0c44298fc untracked=31/53d57d259aa1`.
- The PM repeated the checks on Windows: Pester 6.3.0, 11 passed and 0 failed; `build.ps1 -Verify` exits with 0; `claude plugin validate ./plugin` passes with warnings.
- The warnings are about a listing in a public plugin directory: no icon, no license file, no author. Publishing is a non-goal of this change, so they stay.
- macOS: not run.

### 2026-12-18 20:41 · Probe of task 3.3 (by the PM)

Claude Code 2.1.353 on Windows, sessions without a terminal (`claude -p`), the built plugin loaded with `--plugin-dir`, in a new temporary repository whose `.claude/settings.json` holds `"outputStyle": "crew:PM"`.

- Agents: the session lists `crew:code-analyzer`, `crew:developer` and `crew:qa`. Passed. The list came from the session's own answer, because `/agents` needs a terminal.
- A started `crew:developer` agent gave the heading "Developer", the return block role `developer` and the model `claude-sonnet-5-5`, while the main session ran another model. So the role text, the contract and the model reach the agent. Passed, by the agent's own statement.
- Output style: with no tool and no skill used, the session said that it is the PM and named gate A and gate B. Passed.
- `${CLAUDE_PLUGIN_ROOT}` in the `pm` skill: the session quoted the contract's path as an absolute path inside the plugin folder. Passed.
- Not tried: a session in a terminal, the `effort` value of the code analyzer, and macOS.

### 2026-12-18 20:42 · Work that does not wait for the user

- Build 4 gets task 4.1 and Build 5 gets tasks 5.2 and 5.3. They write different files and run at the same time. Tasks 4.3 to 4.5 need the format of the settings block, and task 5.1 needs the install script.

### 2026-12-18 20:45 · Build 5 hand-back

- Tasks 5.2 and 5.3 written: `docs/how-to.md` and `docs/openspec-upgrade.md`. Identity: `head=de5883e baseline=de5883e files=2 diff=e3b0c44298fc untracked=2/9d9cfa367d13`.
- The PM repeated the search for project facts and links: no match. The heading "Known client restrictions" is present, and both restrictions of the source are kept with their versions.
- `docs/openspec-upgrade.md` names `openspec-version.txt` and `crew check`, which tasks 4.3 and 4.4 make. The review of areas 3 to 5 checks the page against them.
- The build's copy table does not hold `docs/how-to.md` yet. The assignment for tasks 4.3 and 4.4 adds it with `scripts/crew.ps1` and `openspec-version.txt`.

### 2026-12-18 20:47 · Build 4 hand-back

- Task 4.1 written: `scripts/install.ps1` and `tests/Install.Tests.ps1`. Identity: `head=de5883e baseline=de5883e files=2 diff=e3b0c44298fc untracked=2/b43f8dc06645`.
- The PM ran all tests on Windows with Pester 6.3.0: 17 passed, 0 failed (11 for the build, 6 for the install). An install from the real `codex/` folder into a temporary home put 3 roles, 1 skill and 7 kit files in the expected places. The temporary home is removed.
- The script also removes an old file inside an installed `crew-` skill folder, not only a whole folder. Accepted: the `crew` prefix is reserved.
- Probe 4.2 is not run. A Codex session whose home is a temporary folder has no sign-in there. The PM does not copy the user's Codex credentials without the user's word.

### 2026-12-18 21:02 · The user's answers

- The settings block is JSON. The PM defined its six keys in design decision 5, with `commits.ciCheck` for the name of the CI run, which Build 1 took out of the workflow.
- The user asked where the Codex probe runs, and has not yet said how it signs in. Probe 4.2 still waits.

### 2026-12-18 21:08 · Build 6 hand-back

- Tasks 2.2 and 2.3 written: `templates/profile.md` and `docs/profile-example.md`, and the build copied the template into both clients' folders (24 generated files). Identity for `roles`, `templates` and `docs/profile-example.md`: `head=de5883e baseline=de5883e files=12 diff=e3b0c44298fc untracked=12/17af68b393a2`.
- The PM repeated the search for project facts over `roles`, `templates`, `plugin`, `codex` and `skills`: no match. `build.ps1 -Verify` exits with 0.
- The values of `reviewTier` are `milestone`, `fix` and `harness or docs`, from the workflow. `crew check` accepts these.
- The example's checks for macOS are the developer's choice, because Switchyard's sources name none. The pilot step confirms them.
- The example says that no residue patterns are set yet. The pilot step sets them.

### 2026-12-18 21:13 · Probe of task 4.2 (by the PM)

Codex 0.178.0 on Windows, `codex exec`, default model `gpt-6.3-astra`. `scripts/install.ps1 -TargetHome` wrote the built files into a temporary home. `CODEX_HOME`, `HOME` and `USERPROFILE` pointed there. The user's sign-in file was copied there with the user's approval and is deleted with the folder. The real home has no `.codex/agents` and no `.crew` folder after the probe.

- Roles: the session lists `crew-code-analyzer`, `crew-developer` and `crew-qa` beside Codex's own roles. Passed.
- Model and effort: the session shows `gpt-6.1-sol` and `high` for `crew-code-analyzer`. Passed.
- Role text: a started `crew-developer` gave the heading "Developer" and the contract's path as `~/.crew/roles/contract.md`. Passed.
- Beside a project's role: in a trusted repository with its own `.codex/agents/developer.toml`, the session lists `developer` and `crew-developer`, and the project's `developer` answered with its own instructions. Passed. The trust entry in `config.toml` needs the repository's path with backslashes. A path with forward slashes did not make the repository trusted.
- Skill: **not confirmed at its real place.** On Windows, Codex took the user skills folder from the real home (`.agents/skills` there), not from `HOME` or `USERPROFILE`. So the skill in the temporary home was not seen. A copy of the built `crew-pm` skill in `<CODEX_HOME>/skills/` was listed, so Codex accepts the built skill file. The roadmap records that a hand-written skill in the real `~/.agents/skills` was available.
- The first run did not end in five minutes, because `codex exec` waits for its input to close. The later runs closed the input.
- Not tried: macOS, and a session in a terminal.

### 2026-12-18 21:14 · QA 1 triage

Report: [qa-001.md](qa-001.md). The identity is the same before and after. No critical finding, 2 warnings, 5 suggestions. QA did not run Pester, because the tests write temporary files.

- QA-001: fix. `roles/pm.md` gets the rule: a profile adds to Crew's rules, and where it contradicts one, the PM follows Crew and tells the user.
- QA-002: fix. The workflow says that a registered role's finding IDs use its `findingPrefix` and that its reviews follow its `reviewTier`.
- QA-003: fix in the same round. The workflow names `commits.ciCheck` and `commits.defaultBranch`.
- QA-004: fix in the same round. The Return row names the role contract, and the workflow points to the contract for the identity command and the ban on commits.
- QA-005: fix in the same round. The template's interface tests cover every test of an interface, and the example names both commands.
- QA-006: deferred to step 5. The pilot confirms the checks for macOS and where QA's functional checks are listed. Switchyard's `docs/development.md` was not in the sources of this change.
- QA-007: dismissed. The PM moved the rule on client restrictions into the workflow on purpose (see the Build 1 hand-back), because the kit cannot point to a project's `AGENTS.md`. The example profile keeps the project's own parity policy.

### 2026-12-18 21:17 · Analysis 1 triage, and fix round 1

Report: [analysis-001.md](analysis-001.md). The identity is the same before and after. No critical finding, 5 warnings, 10 suggestions. Sizes it measured, in words: developer 909, QA 1619, code analyzer 1097, PM output style 911, workflow 2065.

- ANALYSIS-001: fix. The build ships `docs/how-to.md` to both clients. The workflow names the PM role in words. The Return row is QA-004.
- ANALYSIS-002: fix. The rules under "How you work" move from the output style to `roles/pm.md`, so that Codex gets them. The style keeps only what belongs to Claude Code.
- ANALYSIS-003: duplicate of QA-001. ANALYSIS-004: duplicate of QA-002. ANALYSIS-014: duplicate of QA-005.
- ANALYSIS-005: fix. A light review has one meaning, the one of the workflow's tier.
- ANALYSIS-006: fix in the same round. The contract's first paragraph also fits a role that reads the contract from its path, and an assignment to a project's role gives the kit's folder.
- ANALYSIS-009: fix in the same round, because task 2.1 asks for each contract rule once.
- ANALYSIS-011 and ANALYSIS-012: fix in the same round. They are leftovers of the two source projects, and the `roles` spec forbids project facts.
- ANALYSIS-015: fix in the same round. The output style is for Claude Code only, so it names `crew:developer`, `crew:qa` and `crew:code-analyzer`.
- ANALYSIS-007, ANALYSIS-008 and ANALYSIS-010: deferred to step 3 (lighter context), which shortens the role text. They repeat text and lose no rule.
- ANALYSIS-013: deferred to step 5. The pilot writes Switchyard's real profile.
- Build 7 gets all fixes, of QA 1 too. Recheck: one report by the code analyzer, because every fix is a change of instruction text and most findings are its own. It also rechecks QA-001 to QA-005.

### 2026-12-18 21:23 · Build 7 hand-back

- Fix round 1 written for QA-001 to QA-005 and ANALYSIS-001, 002, 005, 006, 009, 011, 012 and 015. The duplicates ANALYSIS-003, 004 and 014 follow their canonical findings. Identity: `head=de5883e baseline=de5883e files=12 diff=e3b0c44298fc untracked=12/34adfe4be6c9`.
- The PM repeated the checks on Windows: `build.ps1 -Verify` exits with 0 (26 generated files), Pester 17 passed and 0 failed, no project fact and no `{{crew}}` in the outputs. The output style now holds only the session's purpose, the agent names with `crew:` and the skill instruction.
- The developer changed the fixture of `tests/Build.Tests.ps1` to copy `docs/how-to.md`. That edit was allowed by the assignment.
- New gap, found by the developer: `$GeneratedFolders` in `scripts/build.ps1` has no `plugin/docs` and no `codex/crew/docs`, so the build would not remove a stale file there. Given to Build 8, which changes the same table.
- The PM session's model changed from Claude Fable 5.2 to Claude Opus 5.5 at this point, by the user's choice. The client and the session are the same.

### 2026-12-18 21:27 · Analysis 2 triage

Report: [analysis-002.md](analysis-002.md). The identity is the same before and after.

- QA-001 to QA-005, ANALYSIS-001, 002, 005, 006, 009, 011, 012 and 015: verified by the code analyzer, an independent role. Set to `verified`. The duplicates ANALYSIS-003, 004 and 014 follow their canonical findings.
- ANALYSIS-021: new, caused by the fix of ANALYSIS-005. A lost line break joins two bullets of `roles/code-analyzer.md`. No rule is lost. Fix in Build 9, after Build 8 has finished with the build. The review of areas 3 to 5 rechecks it.
- The analyzer noted that the outputs table of design decision 1 did not list `docs/how-to.md`. The PM added it and `openspec-version.txt`.

### 2026-12-18 21:30 · Build 8 hand-back

- Tasks 4.3 and 4.4 written: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `openspec-version.txt`, two copy rows and `plugin/docs` in `scripts/build.ps1`. Identity: `head=de5883e baseline=de5883e files=8 diff=e3b0c44298fc untracked=8/65a64570e4b7`.
- The PM repeated the checks on Windows: Pester 6.3.0, 37 passed and 0 failed; `build.ps1 -Verify` exits with 0 (30 generated files); the kit copy `plugin/bin/crew.ps1 check .` gives the one expected error, no profile, and exit code 1.
- The pin is copied without the generated mark, because the spec asks for a file that holds only the version. Accepted and recorded in design decision 7.
- `plugin/openspec-version.txt` is outside the generated folders, so the build would not remove it. Accepted: the pin is never removed.
- Crew's names are one table in the script, because the two clients' kit folders hold different files. Accepted.

### 2026-12-18 21:31 · Task 4.5 (by the PM)

Switchyard at `07aa7ec`, copied with `git archive` to a temporary folder. The copy has no `.git`. `plugin/bin/crew.ps1 check <copy>`, Windows:

- error: no profile;
- error: `.claude/agents/` and `.codex/agents/` `developer`, `qa` and `code-analyzer` (6 lines): names of Crew's roles;
- error: `.agents/templates/` `analysis-report`, `findings` and `qa-report` (3 lines): names of Crew's templates;
- no version warning: the CLI, the pin and both clients' skills are 1.13.1. Exit code 1.
- A SHA-256 of all 1056 files before and after is the same. The copy is removed.

The three template errors are right by the requirement "Kinds of problems", and the scenario "Switchyard before the pilot" did not name them. The PM added them to the scenario. No behavior changed. The unregistered-role errors are not shown, because there is no profile to register them in.

### 2026-12-18 21:32 · Tasks ticked

- 3.3, 4.2 and 4.5 are the PM's own trials, with evidence in this History. Ticked.
- The other tasks stay open until the review of their area verifies them.

### 2026-12-18 21:41 · Build 9 hand-back

- Task 5.1 written: `README.md`. Fix of ANALYSIS-021 in `roles/code-analyzer.md`. Identity: `head=de5883e baseline=de5883e files=2 diff=37ef7d309864 untracked=1/29729001086a`.
- The developer ran the README's commands that change nothing: `claude plugin validate .`, `--help` of the plugin commands, the install into a temporary home (3 roles, 1 skill, 11 kit files), `crew.ps1 check .`, the build and the tests. The commands that change the user's setup (`claude plugin marketplace add`, `install`, `update`) were checked with `--help` only.
- The PM repeated: `build.ps1 -Verify` exits with 0, the README has no project name, and the two bullets of the analyzer role are apart.
- QA 2 and Analysis 3 review areas 3 to 5 together. Analysis 3 also rechecks ANALYSIS-021.

### 2026-12-18 21:48 · QA 2 triage

Report: [qa-002.md](qa-002.md). The identity is the same before and after. No critical finding and no warning, 5 suggestions. 37 tests passed, and QA's own trials on the build, the install and `crew check` behaved as the specs say.

- QA-021: dismissed. `crew check` accepts a trailing comma in the JSON block, because PowerShell's reader allows it. Crew is the only reader of the block, so nothing breaks.
- QA-022: fix in the next round. `docs/how-to.md` names role files that the kits do not hold, and the README does not say where the kit folder of the Claude Code plugin is.
- QA-023: fix in the next round. OpenSpec skills without a `generatedBy` line must not be reported as "no OpenSpec skills".
- QA-024: task 4.2 is unticked. The roles were confirmed where the install writes them, and the `crew-pm` skill was not, because Codex on Windows reads user skills from the real home. The PM asks the user whether to confirm it in the real home now, or at the pilot.
- QA-025: the PM changed the `distribution` spec: each role has its model, and its effort where the role sets one, as design decision 3 says. Verified by the PM as a change of a planning file.

### 2026-12-18 21:51 · Analysis 3 triage, and fix round 2

Report: [analysis-003.md](analysis-003.md). The identity is the same before and after. No critical finding and no warning, 10 suggestions. 37 tests passed.

- ANALYSIS-021: verified by the code analyzer.
- ANALYSIS-031 to 037, 039 and 040: fix in this round. Each is small, and together they remove unused code, a check that no spec asks for, a way to empty `~/.crew` by mistake, a failure on macOS, and tests that break when the pin moves. ANALYSIS-039 asks the developer to confirm the plugin's version rule in the client documentation first.
- ANALYSIS-038: duplicate of QA-022.
- Build 10 gets these and QA-022 and QA-023. Recheck: one report by the code analyzer (Analysis 4), which also runs QA-023's fixture.

### 2026-12-18 21:55 · Build 10 hand-back

- Fix round 2 written for QA-022, QA-023 and ANALYSIS-031 to 037, 039 and 040. Identity: `head=de5883e baseline=de5883e files=48 diff=c8caca92f56f untracked=47/6291f0f422a8`.
- ANALYSIS-039: the Claude Code documentation says that a fixed `version` keeps users on their cached copy until the string changes, and that leaving it out makes users follow the commits. The developer removed `version` from `plugin.json`. The marketplace file had none.
- The PM repeated: `build.ps1 -Verify` exits with 0, Pester 6.3.0 gives 42 passed and 0 failed.

### 2026-12-18 22:01 · Analysis 4 triage

Report: [analysis-004.md](analysis-004.md). The identity is the same before and after.

- QA-022, QA-023 and ANALYSIS-031 to 037, 039 and 040: verified by the code analyzer, with fixtures and changed copies in a temporary folder. ANALYSIS-038 follows QA-022.
- ANALYSIS-051: deferred to step 4a. With the pin at 1.13.1 the version test cannot tell a text comparison from a number comparison. The script compares numbers, and the test catches a text comparison again once step 4a moves the pin.

### 2026-12-18 22:01 · Acceptance

- Hygiene: the PM searched all 69 files of the commit for the account name, the computer name, home-folder paths, email addresses and secret patterns. The only matches are the kit's own instruction text and the patterns that the QA reports list. No CRLF line endings. QA 2 had passed the same check on its target.
- Tasks ticked after independent review: 1.1 to 1.3 and 2.1 to 2.3 (QA 1, Analysis 1 and 2), 3.1, 3.2, 4.1, 4.3, 4.4 and 5.1 to 5.3 (QA 2, Analysis 3 and 4). 3.3 and 4.5 are the PM's trials.
- Open: task 4.2, because the `crew-pm` skill was not confirmed at its install place (QA-024, waiting for the user). Task 6.1: the roadmap shows step 1 as built and waiting for gate B, with the trial results in its open questions. It shows "Done" after the merge.
- Not verified: macOS; a Claude Code session in a terminal (`/agents` itself); the code analyzer's effort in Claude Code; `claude plugin marketplace add`, `install` and `update` (checked with `--help` only).

## Completion

- Current reports: [QA 1](qa-001.md) and [Analysis 1](analysis-001.md) for areas 1 and 2, rechecked by [Analysis 2](analysis-002.md); [QA 2](qa-002.md) and [Analysis 3](analysis-003.md) for areas 3 to 5, rechecked by [Analysis 4](analysis-004.md).
- Acceptance: every spec scenario has an executed check, except the ones under "Not verified" in the entry above. Tests: Pester 6.3.0 on Windows, 42 passed, 0 failed. `build.ps1 -Verify` exits with 0.
- Findings: open 0, deferred 6, verified 27, dismissed 2, duplicate 4.
- Follow-ups: QA-006 and ANALYSIS-013 to step 5; ANALYSIS-007, 008 and 010 to step 3; ANALYSIS-051 to step 4a.
- Commits: `54e750e` (the change) and the closing commit, on branch `change/extract-core-kit`, merged into `main` after gate B. The repository has no CI run, so there is no run ID.
- OpenSpec tasks: 19 of 19 done. 4.2 after the trial of 22:06; 6.1 with the roadmap update in the closing commit.

### 2026-12-18 22:06 · QA-024: probe of the skill at its install place (by the PM)

Codex 0.178.0 on Windows, `codex exec` in a new temporary repository, the user's real home. With the user's approval, the built `codex/skills/crew-pm` folder was copied to `~/.agents/skills/crew-pm`, where `install.ps1` writes it. The real skills folder held one other skill, which was not touched.

- Codex listed `crew-pm` with the folder `~/.agents/skills/crew-pm/`. Passed. Task 4.2 is complete.
- The `crew-pm` folder was removed after the session. The skills folder holds what it held before.
- QA-024: verified by this trial.

### 2026-12-18 22:06 · Close

- Gate B approved by the user. The repository has no CI, so the merge waits for no run.
- Task 6.1: the roadmap shows step 1 done and records the trial results under its open questions.
- The change is archived in the same commit.
