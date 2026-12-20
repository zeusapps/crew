# Analysis report: models-setting / Analysis 1 (final review)

## Review target

- Reviewer / role: code analyzer (subagent of the PM session) / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code (version not observed by the analyzer; the ledger records 2.1.353 for the orchestrator) / auto mode / `claude-opus-5-5`
- Date: 2026-12-20 (UTC)
- Change root / assignment: `openspec/changes/models-setting` / Analysis 1, final review of the whole change
- Task and requirement references: tasks 1.1 and 2.1; [model-settings](../specs/model-settings/spec.md) "The models setting", "The PM applies the models setting in Claude Code", "Codex keeps the role defaults"; [crew-check](../specs/crew-check/spec.md) "Model setting problems"; [design](../design.md) decisions 1 to 4
- Scope and relevant neighboring paths: `scripts/crew.ps1` (`Read-Profile`, `Test-Keys`, `Test-Addons`), `tests/Check.Tests.ps1`, `roles/workflow.md`, `roles/pm.md`, `roles/*.md` front matter, `templates/brief.md`, `templates/profile.md`, `docs/how-to.md`, `docs/profile-example.md`, the generated copies under `plugin/` and `codex/`
- Baseline commit: `214261f`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 214261f -Paths roles templates docs/how-to.md docs/profile-example.md scripts tests plugin codex` -> `Summary: head=214261f baseline=214261f files=20 diff=f7b3ba0d3c51 untracked=0/e3b0c44298fc` (diff SHA-256 `f7b3ba0d3c511af72eed34c6c2421d603097d1c3f8b78e3343997e496d26a829`). It is the same as the assignment.
- Before/after identity: after the analysis, the same summary line. No unexpected mutation.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Build | `pwsh -File scripts/build.ps1 -Verify` in a scratch copy | "Up to date: 54 generated files." | passed |
| Tests | `Invoke-Pester -Path tests` in a scratch copy, one run | 124 passed, 0 failed | passed. No `testResults.xml` at the repository root. |
| Value shapes | A probe script made fixture repositories in a temporary folder and ran `crew check` on them | `models`: `null`, list, string, number -> "must be one object". Role value: number, `true`, list, `null` -> "must be a model name or an object". `{}` -> "has no 'model'". Nested object or list as `model` or `effort` -> "not known". Duplicate JSON key -> the last value wins, no problem reported (the JSON parser's behavior, not this change). | Correct: each bad shape gives an error. Two messages are misleading (see ANALYSIS-005). |
| Case of keys and values | The same probe | `"QA"`, `"Overrides"` -> "not a role that is on". `"Sonnet"`, `"High"` -> "not known". `{ "Model": ... }` -> unknown key and "has no 'model'". | Correct: all comparisons are case-sensitive, and the parsed hashtables are case-sensitive. The tests do not cover this (ANALYSIS-004). |
| Registered role named `overrides` | The same probe, with `roles: [{ "name": "overrides", ... }]` | `{ "overrides": "sonnet" }` -> "The 'models.overrides' entry must be one of: ask, allowed, never." | The key always means the `overrides` value (ANALYSIS-006). |
| Bug hunter | The same probe and the tests | add-on off -> "Add 'bug-hunter' to 'addons'". On -> no problems with `{ "model": "opus", "effort": "xhigh" }`. `addons` not a list -> two errors (the `addons` error, and the bug hunter is not on). `azure` (an add-on without a role) -> not a role. | Correct. |
| Mutation trials | 22 single-line mutations of `scripts/crew.ps1` in a scratch copy outside the repository. Each ran the 7 `models` tests (`-FullNameFilter '*model*','*effort*','*role that is not on*','*overrides*'`). | 15 killed. 7 survived: M05 model name case, M06 effort case, M07 inner key case, M09 `model` that is not a string, M10 `effort` that is not a string, M14 `overrides` key case, M15 role key case. | The tests catch the main defects. They do not catch case or type defects (ANALYSIS-004). The copy was restored and its hash matched the repository file. |
| Rules: decision 2 in one place | Read `roles/workflow.md`, `roles/pm.md` and the docs | Brief rule at `roles/workflow.md:65` and `:72`. Override rule at `:64` and, without a condition, at `:116` ("Model selection") and `docs/how-to.md:96`. | ANALYSIS-002 |
| Rules vs. the start tool | Compared `roles/workflow.md:63-64` with the start tool's own parameter text in this session (effort: "Set this ONLY when the user, or instructions ... explicitly ask ..., never on your own judgment"; model: "Name a costlier model than your own only when the user, or instructions ... ask for that model") | With `allowed` (the default), the PM may pick another effort or a costlier model on its own judgment | ANALYSIS-001 |
| Defaults vs. role files | `roles/workflow.md:62` vs. `claude-model` / `claude-effort` in `roles/developer.md`, `qa.md`, `code-analyzer.md`, `bug-hunter.md` | The values agree today. No test connects them. The line does not say "Claude Code", and the Codex defaults are different. | ANALYSIS-003 |
| Docs, spec deltas and code | Compared the values, keys, default, error texts and Codex rule in the spec deltas, the design, `crew.ps1`, the templates and the docs | The model and effort lists match the start tool's enums (`haiku`, `sonnet`, `opus`, `fable`; `low` to `max`). The spec scenarios match the tests. `docs/profile-example.md` passes `crew check` (`tests/Check.Tests.ps1:676`). | They agree. The exceptions are in ANALYSIS-001 and ANALYSIS-002. |
| Performance | `Measure-Command` on the 7 filtered tests | 38 s for 23 `crew check` processes (about 1.6 s each) | Measured. See the note in ANALYSIS-004. |

## Findings

### ANALYSIS-001: With `overrides: allowed`, the rules let the PM choose an effort or a costlier model on its own judgment, and the Claude Code start tool forbids this

- Severity: warning
- Related task / requirement: 1.1; model-settings "The PM applies the models setting in Claude Code"; design decision 2
- Locations: `roles/workflow.md:63-64` and `:116` at `214261f` + `diff=f7b3ba0d3c51`; `docs/how-to.md:96`; `specs/model-settings/spec.md` (the requirement sentence "with `allowed` the PM records its reason")
- Observation: Line 64 says: "Any other model or effort for a run is an override. With `overrides: allowed`, you may make it and you record the reason." `allowed` is the default. The start tool sets an effort only when the user or instructions "explicitly ask ... never on your own judgment". It names a model costlier than the orchestrator's own only when the user or instructions ask for that model. The setting's own values are such an instruction, and line 63 says so. But an override under `allowed` is the PM's own judgment, so the PM gets two rules that contradict each other. Also, line 63 says "The start tool needs an effort only when ...". The tool's rule is that the PM passes an effort only when asked, so "needs" gives the wrong meaning. The model half of the tool's rule (a costlier model) is not named. The "Model selection" text was there before this change. This change makes `allowed` a named default, so the conflict is now part of the new setting.
- Proposed improvement and benefit: In "The `models` setting", say that in Claude Code an override that sets an effort, or a model costlier than the PM's own, needs the user's answer first (as with `ask`), whatever `overrides` says. `allowed` then covers the other overrides, for example a cheaper model. Change line 63 to: "The start tool takes an effort, or a model costlier than yours, only when the user or the instructions ask for it. The setting's values are such an instruction." Make the same change in the spec delta's requirement sentence. Another fix, which the user must decide: make `ask` the default. Then the setting's default is no longer "today's rule".
- Behavior-preservation risks: The PM asks the user more often for upgrades when `overrides` is missing or `allowed`. `crew check` does not change.
- Evidence type: source observation (the rule text, and the start tool's parameter text that this session observed)
- Verification / measurement plan: Read again the subsection, "Model selection" and the spec delta. No sentence may let the PM pass an effort, or a costlier model, without the user's or the setting's ask. Run `openspec validate models-setting --strict` and `build.ps1 -Verify`.
- Relationship: none. The ledger's Build 1 note is about the defaults (ANALYSIS-003), not this.

### ANALYSIS-002: Two rules of decision 2 are in more than one place, and one copy has no condition

- Severity: suggestion
- Related task / requirement: 1.1 ("each rule of design decision 2 is in exactly one place in `roles/`")
- Locations: `roles/workflow.md:65` and `:72` (the brief records the models); `roles/workflow.md:64` and `:116` (how to override); `docs/how-to.md:96`
- Observation: The brief rule is in the new subsection (`:65`) and again in the Add-ons list (`:72`, "Put the review settings and the models of the change ... in the brief"). "Model selection" (`:116`) still gives the override procedure: "To override one assignment where the client honors it, pass the per-invocation model setting and record the model and rationale in the Override reason cell". It does not refer to `overrides`. Under `never` or `ask`, a reader of only this section gets the wrong rule. `docs/how-to.md:96` says the same thing ("To use a stronger model ... passes the per-invocation model setting and records the reason in the ledger").
- Proposed improvement and benefit: Remove "and the models of the change" from `:72`, or remove `:65`. Keep one copy. In "Model selection", replace the override sentence with a reference: "An override follows `overrides` in "The `models` setting". Codex pinned roles do not honor it ...". In `docs/how-to.md:96`, add "when the profile's `overrides` allows it". One rule in each place, and no copy without the condition.
- Behavior-preservation risks: none. The rules stay the same.
- Evidence type: source observation
- Verification / measurement plan: `Select-String roles/*.md -Pattern 'in the brief|Override reason'` shows one copy of each rule. Run `build.ps1 -Verify`.
- Relationship: The same text area as ANALYSIS-001. Make both edits in one pass.

### ANALYSIS-003: The role defaults in the workflow copy the role files and do not say "Claude Code"

- Severity: suggestion
- Related task / requirement: 1.1; design decision 4 ("the defaults written once")
- Locations: `roles/workflow.md:62`; `roles/developer.md:4`, `roles/qa.md:4`, `roles/code-analyzer.md:4-5`, `roles/bug-hunter.md:4-5` (`claude-model`, `claude-effort`)
- Observation: Line 62 says "developer and QA run on `sonnet`. The code analyzer and the bug hunter run on `opus` with effort `high`." These are the Claude Code values from the role files' front matter. They agree today. No build step or test connects the two, so a change to a role file leaves the workflow out of date. The line does not name the client. The Codex defaults are different (`gpt-6-luna`, `gpt-6.1-sol`), and the Codex PM reads the same workflow. The design asked for the copy, so this is not drift from the plan. The ledger's Build 1 note asks about it.
- Proposed improvement and benefit: Start the bullet with "Role defaults in Claude Code:". If the PM accepts the copy, keep it. The other choice is to write "the `claude-model` and `claude-effort` of each role file" and not give the values. That removes the copy, but the user then cannot read the defaults in one place.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: Read the bullet again. Run `build.ps1 -Verify`.
- Relationship: The ledger's History, Build 1 note.

### ANALYSIS-004: The tests do not catch case and type defects in the `models` checks (7 of 22 mutants survive)

- Severity: suggestion
- Related task / requirement: 2.1; crew-check "Model setting problems"
- Locations: `tests/Check.Tests.ps1:303-371`; `scripts/crew.ps1:333-366`
- Observation: The code is correct today: every case-sensitive comparison and type check works in the probe. But each of these mutations passes all 7 tests: `-cnotcontains` -> `-notcontains` for the model (M05), the effort (M06) and the role key (M15); `-cnotin` -> `-notin` for the inner keys (M07); `-ceq` -> `-eq` for `overrides` (M14); removal of the `-isnot [string]` check of `model` (M09) and of `effort` (M10) in the object form. Only `"Ask"` for the `overrides` value tests case. With M09, `{ "model": ["sonnet"] }` passes the check.
- Proposed improvement and benefit: Add the inputs to tests that exist, with no new `crew check` processes. For example, add one profile to the "unknown model" test: `{ "QA": "sonnet", "Overrides": "ask", "developer": "Sonnet", "qa": { "Model": "sonnet" }, "code-analyzer": { "model": ["sonnet"], "effort": "High" }, "importer": { "model": "opus", "effort": ["high"] } }`. Assert one error for each entry. All 7 mutants then fail a test. Performance note (measured): the 7 tests take 38 s for 23 processes. The four accepted profiles in the first test can share one profile, except `{}`. The four role values in "a role value that is not a model name" can share one profile, because the check reports every entry. This saves about 6 processes (about 10 s, estimated from 1.6 s for each process).
- Behavior-preservation risks: none. These are test changes only.
- Evidence type: measured result (mutation trials, timing)
- Verification / measurement plan: Run the mutation trial again: in a scratch copy, apply M05, M06, M07, M09, M10, M14 and M15 one at a time, and run the filtered tests. Each must fail. Then run the full suite once.
- Relationship: none

### ANALYSIS-005: The role-object checks repeat `Test-Keys` and the model check, and two messages are misleading

- Severity: suggestion
- Related task / requirement: 2.1; design decision 3
- Locations: `scripts/crew.ps1:342-362` (the string form and the object form); `scripts/crew.ps1:156-164` (`Test-Keys`)
- Observation: Two mechanisms do one job. (1) The inner-key loop (`:347-351`) gives the same text that `Test-Keys $value @('model','effort') "The value of '$key' in 'models'"` gives: "... has the key 'color', which Crew does not define. Remove it. Allowed: model, effort." (2) The string form and the object form each check the model name with their own message. Also, for a value that is not a string, the message prints the value. `{ "model": ["sonnet"] }` gives "The model 'sonnet' of 'qa' in 'models' is not known. Use one of: haiku, sonnet, ...", which contradicts itself. An object gives "The model 'System.Management.Automation.OrderedHashtable' ...".
- Proposed improvement and benefit: Change the string form into the object form first: `if ($value -is [string]) { $value = @{ model = $value } }`. Then there is one path: `Test-Keys` for the inner keys, one model check and one effort check. For a value that is not a string, say "must be one of: ..." and do not print the value. This removes about 8 lines and fixes the two messages.
- Behavior-preservation risks: `Test-Keys` also gives the old-key text for `optionalRoles` and `reviewTier`. Inside a role value this has no effect. The message texts that the tests assert stay the same. The `[ordered]`/case-sensitive lookup must stay case-sensitive. Use `[ordered]@{}` or a case-sensitive dictionary for the converted value, or check it with the M07 trial.
- Evidence type: source observation; probe output
- Verification / measurement plan: Run the 7 filtered tests, the full suite once, the mutation trials of ANALYSIS-004, and `build.ps1 -Verify`.
- Relationship: Do it in the same pass as ANALYSIS-004.

### ANALYSIS-006: A registered role named `overrides` cannot get a model, and the check does not say why

- Severity: suggestion
- Related task / requirement: 2.1; model-settings "The models setting" ("Each key SHALL be `overrides` or a role")
- Locations: `scripts/crew.ps1:331` (`$key -ceq 'overrides'`); `scripts/crew.ps1:52` (`$CrewNames.role`)
- Observation: With a registered role `overrides`, the key `overrides` always means the `overrides` value. `{ "overrides": "sonnet" }` gives "The 'models.overrides' entry must be one of: ask, allowed, never." The registration is accepted without a problem.
- Proposed improvement and benefit: The single user is not likely to use this name, so doing nothing is acceptable. If the PM wants to close the gap, add `'overrides'` to `$CrewNames.role`. Then `Test-Shadow 'role'` (`:890`) refuses the name at registration. That is a one-word change and needs one test line.
- Behavior-preservation risks: A project that already registered a role named `overrides` gets a new error. None is known.
- Evidence type: probe output
- Verification / measurement plan: Probe with a registered role `overrides`. Expect the shadow error. Run the Check tests.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| none | | | |

## Assessment and limitations

- The `models` checks are correct for every shape and case that I tried. The tests catch 15 of 22 mutations, and all the main defects. The 7 that survive are case and type defects (ANALYSIS-004). The build is up to date, and the suite passes 124/124 in one run.
- The docs, the spec deltas and the code agree on the keys, the values, the `allowed` default and the Codex rule. The exceptions are the override text in "Model selection" and `docs/how-to.md:96` (ANALYSIS-002).
- ANALYSIS-001 is the one finding that I recommend the PM fix before gate B. It is a conflict between rules in the main client. It may need the user's decision: an upgrade under `allowed` needs the user's answer, or the default becomes `ask`.
- Not done: a run of a real subagent start with the setting's model and effort. I did not test the spec scenarios for the PM's behavior. They are rules for an agent, and only a real session can check them.
- Writes: this report only. Scratch copies, probe fixtures and mutation runs were in the session's temporary folder, outside every repository. No background process is left running.
