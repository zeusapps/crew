# Analysis report: lighter-context / 003

## Review target

- Reviewer / role: Crew code analyzer / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, native subagent, auto mode / `claude-opus-5-5`
- Date: 2026-12-19T22:58:20Z
- Change root / assignment: `openspec/changes/lighter-context` / Analysis 3 (milestone: groups 2 and 3, and the final target)
- Task and requirement references: tasks 2.1, 2.2, 3.1, 3.2; [roles spec](../specs/roles/spec.md) "Roles have a turn limit where the client allows one"; [local-extras spec](../specs/local-extras/spec.md); [design](../design.md) decisions 5 and 6
- Scope and relevant neighboring paths: `scripts/build.ps1`, the front matter of `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md`, `tests/Build.Tests.ps1`, `docs/how-to.md`, `roles/pm.md`; neighbors `roles/workflow.md`, `docs/ledger.md`, `scripts/crew.ps1` (ledger checks), `skills/`, the generated copies under `plugin/` and `codex/`. For the final target: only what groups 2 and 3 changed in group 1's text, and contradictions between the three groups.
- Baseline commit: `5d4ac1b`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 5d4ac1b -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md plugin codex` -> `head=5d4ac1b baseline=5d4ac1b files=36 diff=35cd7df0c944 untracked=3/e66d682f1fb2`
- Before/after identity: the same command after the analysis gave the same summary line. No unexpected mutation.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md), [analysis-002.md](analysis-002.md). No recheck in this assignment. ANALYSIS-011 is deferred and is not raised again.

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Build | Inspection of `scripts/build.ps1` lines 69-93, 145-155 | `claude-max-turns` is an optional key; `Format-FrontMatter` writes `maxTurns: 100` unquoted | Correct output. ANALYSIS-035 |
| Generated files | `pwsh -File scripts/build.ps1 -Verify`; search of `plugin/agents/*.md` and `codex/agents/*.toml` | `Up to date: 34 generated files.`; `maxTurns` 150/100/100 in the three agent files; no turn key in the TOML files | Passed |
| Tests | `Invoke-Pester -Path tests` (Pester 6.3.0, Windows) | 74 passed, 0 failed | Passed. ANALYSIS-036 on the copied values |
| Local extras | Inspection of `roles/pm.md` lines 46-56 against each scenario of the local-extras spec | Each requirement has matching text; the generated copies `plugin/output-styles/pm.md` and `codex/crew/roles/pm.md` hold it | Covered. ANALYSIS-032, ANALYSIS-033, ANALYSIS-034 |
| Task 3.2 search | `git grep -l crew-extras` and the untracked files | Only `roles/pm.md`, `docs/how-to.md`, the generated copies, `docs/roadmap.md` and this change | Passed |
| Ledger names | `docs/ledger.md` line 85; `scripts/crew.ps1` ledger checks | The format already shows `qa (Name)`; `crew check` does not read the Role cell values | No conflict |
| How-to | Inspection of `docs/how-to.md` lines 52-67 and 89-95, and the base version through `git show 5d4ac1b:docs/how-to.md` | The new Codex item went between the two items that the intro sentence describes | ANALYSIS-031 |
| Cross-group | Comparison of group 1 text (contract "Plain words", workflow line 10, pm.md "Reporting to the user") with group 3 text | Two lists of the PM's plain-words records; "Use plain words" at each gate against a voice at gates | ANALYSIS-032, ANALYSIS-034 |
| Performance | Not applicable | Text and a build key only | Not performed |

## Findings

### ANALYSIS-031: The intro of "Known client restrictions" is now wrong

- Severity: suggestion
- Related task / requirement: 2.2, 1.3; roles spec "Roles have a turn limit where the client allows one"
- Locations: `docs/how-to.md` lines 91-95 at the reviewed identity
- Observation: Line 91 says "The first two were observed in another project that uses these roles." In the base, the list had exactly those two items. Task 2.2 added the Codex 0.179.0 item as the second item. That item is a check of documentation and source made for Crew on 2026-12-19, not an observation in another project. Task 1.3 also added to the first item a failure "reported by the user", which is not from another project. A reader who rechecks the list after an upgrade gets a wrong source for two items.
- Proposed improvement and benefit: Put the source in each item and remove the count from line 91, or move the Codex turn-limit item after the Codex CLI 0.164.0 item and change "The first two" to name the two items. Each item then says where its evidence comes from.
- Behavior-preservation risks: None. Text only; run the build for the generated copies.
- Evidence type: source observation
- Verification / measurement plan: Read lines 89-95 after the fix; `build.ps1 -Verify` passes.
- Relationship: none

### ANALYSIS-032: "Use plain words" at each gate contradicts a voice at gates

- Severity: suggestion
- Related task / requirement: 3.1; local-extras spec, scenario "A voice at a gate"
- Locations: `roles/pm.md` line 48, line 50 and line 56
- Observation: The scenario says that at gate B "the PM may report in its voice, but it asks for the approval of the push and the merge in plain words". Line 48 uses "plain words" as the opposite of a voice ("With no file, use plain words everywhere"). Line 56, "Reporting to the user", says "At each gate, ... Use plain words". Read together, line 56 forbids the voice in the whole gate report, and line 50 allows it everywhere in the chat except the approval question. A PM with a voice file gets two rules for the same message.
- Proposed improvement and benefit: In line 56, keep the rule that finding IDs, hashes and report paths stay in the ledger, and say that the approval question is in plain words; the voice rule then stays in "Local extras" only. One rule for each part of a gate report.
- Behavior-preservation risks: With no voice file, the behavior stays the same, because line 48 still says plain words everywhere.
- Evidence type: source observation
- Verification / measurement plan: Check the text against both local-extras scenarios.
- Relationship: none

### ANALYSIS-033: `roles/pm.md` names `docs/ledger.md` as a bare path

- Severity: suggestion
- Related task / requirement: 3.1; local-extras spec "Role names from the machine"
- Locations: `roles/pm.md` line 51; compare `roles/workflow.md` lines 71 and 92 (`{{crew}}/docs/ledger.md`)
- Observation: Line 51 says "in the ledger's Role cells as `docs/ledger.md` describes". In a project, `docs/ledger.md` is not the kit's file: it can be missing or be a different file. `roles/pm.md` cannot use `{{crew}}`, because its text goes into the output style (`scripts/build.ps1` lines 136-138). The other kit references in `roles/pm.md` use names, for example "see the workflow". The workflow gives the full path `{{crew}}/docs/ledger.md`.
- Proposed improvement and benefit: Write "as the ledger format describes" (the workflow names its path). The PM then does not look for the format in the project.
- Behavior-preservation risks: None.
- Evidence type: source observation
- Verification / measurement plan: Search `roles/pm.md` for paths that start with `docs/`; build and `-Verify`.
- Relationship: none

### ANALYSIS-034: Two lists say which PM records stay in plain words

- Severity: suggestion
- Related task / requirement: 1.5, 3.1; design decision 1 ("so the rule has one place")
- Locations: `roles/workflow.md` line 10; `roles/pm.md` line 50; `docs/how-to.md` line 67
- Observation: Group 1 put the list in the workflow: "the ledger, OpenSpec artifacts, commit messages". Group 3 wrote a second list in `roles/pm.md`: "The ledger, reports, OpenSpec files, commit messages and pull request descriptions". The two lists differ: only the PM role names pull request descriptions and reports. The how-to gives a third list. When one list changes, the others can stay out of date, and the PM reads two of them.
- Proposed improvement and benefit: Keep one full list in the workflow (add pull request descriptions and the reports that the PM saves). In `roles/pm.md`, write "Your written records stay in plain words, as the workflow says; so does a question that asks for approval." One place for the rule, as design decision 1 asks. Size: one line in each file.
- Behavior-preservation risks: The local-extras spec names the records itself; the workflow list must keep all of them.
- Evidence type: source observation
- Verification / measurement plan: Search `roles/` for "plain words"; each list of records is in one file only.
- Relationship: none

### ANALYSIS-035: The build accepts a role with no turn limit

- Severity: suggestion
- Related task / requirement: 2.1; roles spec "Each Crew specialist role SHALL declare a turn limit in its source"
- Locations: `scripts/build.ps1` line 145 (optional keys) and line 153 (`if ($meta.Contains('claude-max-turns'))`)
- Observation: The spec says each Crew specialist role declares a turn limit. The build reads only Crew's own `roles/*.md`, and all three roles declare one. But the key is optional, so a role without it builds with no `maxTurns` and no error. The `if` is a branch for a case that the spec does not allow.
- Proposed improvement and benefit: Move `claude-max-turns` to the required keys and set `$front['maxTurns']` without the `if`. One branch less, and the build enforces the spec for a fourth role. `Read-Document` already gives a clear error for a missing required key.
- Behavior-preservation risks: None for the three current roles. A new role must declare the key.
- Evidence type: source observation
- Verification / measurement plan: Build and `-Verify`; Pester passes. Optional trial: remove the key from a copy of a role source and check that the build fails with "required key 'claude-max-turns' is missing".
- Relationship: none

### ANALYSIS-036: The turn-limit values are copied into the how-to

- Severity: suggestion
- Related task / requirement: 2.2
- Locations: `docs/how-to.md` line 58; sources `roles/developer.md` line 5, `roles/qa.md` line 5, `roles/code-analyzer.md` line 6; `tests/Build.Tests.ps1` lines 154-161
- Observation: Line 58 gives the values 150, 100 and 100 and says they are "about five times the largest run so far". No check ties the how-to to the role sources, so a change of a value leaves the how-to wrong. The paragraph before it does not copy the model names; it points to the front matter. The ratio is also not exact: the design gives 27 tool calls as the largest run, and 100 is about 3.7 times that. The Build test also copies the values; that copy fails loudly on a change, so it is acceptable.
- Proposed improvement and benefit: Write that the limit is in the `claude-max-turns` field of each role source and that it stops only a run that does not end, with no numbers and no ratio. The values then have one place in the documents.
- Behavior-preservation risks: None. Text only.
- Evidence type: source observation
- Verification / measurement plan: Search `docs/` for `150`; build and `-Verify`.
- Relationship: none

## Re-verification

Not assigned.

## Assessment and limitations

Groups 2 and 3 do what tasks 2.1-2.2 and 3.1-3.2 ask. The build writes `maxTurns` into the three Claude Code agent files and nothing into the Codex files. `build.ps1 -Verify` passes, and all 74 Pester tests pass on Windows. Every scenario of the local-extras spec has matching text in `roles/pm.md`, and both clients get it through the output style and `codex/crew/roles/pm.md`. The `crew-extras` search finds only the expected files. `crew check` does not read Role cell values, so `developer (Pat)` in the ledger does not break it.

All six findings are suggestions. None blocks the milestone. ANALYSIS-031 and ANALYSIS-034 come from an interaction between group 1 text and group 2 or 3 text; I found no other contradiction between the three groups.

Notes, no finding: the Codex fallback "The PM watches a Codex run and stops it by hand" (`docs/how-to.md` line 94) is only in the how-to, not in the workflow. Whether a Codex orchestrator can stop a subagent itself was not checked. The behavior of Claude Code when a subagent reaches `maxTurns` was not tried at run time.

No measurement was performed. Unexpected writes: none. The orchestrator owns triage.
