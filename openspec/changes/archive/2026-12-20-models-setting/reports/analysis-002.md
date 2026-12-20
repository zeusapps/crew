# Analysis report: models-setting / Analysis 2 (recheck of ANALYSIS-001 to ANALYSIS-005)

## Review target

- Reviewer / role: code analyzer (subagent of the PM session) / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code (version not observed by the analyzer; the ledger records 2.1.353 for the orchestrator) / auto mode / `claude-opus-5-5`
- Date: 2026-12-20 (UTC)
- Change root / assignment: `openspec/changes/models-setting` / Analysis 2, recheck of ANALYSIS-001 to ANALYSIS-005 after Build 3 ([handoff](handoff-build-3.md))
- Task and requirement references: tasks 1.1 and 2.1; [model-settings](../specs/model-settings/spec.md); [crew-check](../specs/crew-check/spec.md); [design](../design.md) decisions 1 to 3
- Scope and relevant neighboring paths: the changed lines of `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `roles/workflow.md`, `roles/pm.md`, `templates/brief.md`, `templates/profile.md`, `docs/how-to.md`, `docs/profile-example.md`; a text search of all of `roles/`, `templates/`, `docs/` and the help of `crew.ps1`
- Baseline commit: `214261f`
- Implementation identity: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 214261f -Paths roles templates docs/how-to.md docs/profile-example.md scripts tests plugin codex` -> `Summary: head=214261f baseline=214261f files=20 diff=a9f65987992b untracked=0/e3b0c44298fc` (diff SHA-256 `a9f65987992b3732e2b5af6ef7ac2e5b03f56d2e91ddecf29143148e5356fe1d`). It is the same as the assignment.
- Before/after identity: after the analysis, the same summary line. No unexpected mutation.
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md): ANALYSIS-001 to ANALYSIS-005

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Build | `pwsh -File scripts/build.ps1 -Verify` in a scratch copy outside the repository | "Up to date: 54 generated files." | passed |
| Tests | `Invoke-Pester -Path tests` in the scratch copy, one run | 125 passed, 0 failed, 0 skipped (269 s) | passed. No `testResults.xml` at the repository root. |
| Mutation trials | 24 single-point mutations of `scripts/crew.ps1`, each in its own scratch copy outside the repository. Each ran the 8 `models` tests (`-FullName '*model*','*effort*','*overrides*','*role that is not on*'`). | 22 killed. 2 survived: M03 (the `-isnot [string]` check of the `overrides` value removed) and M12 (the `continue` after "not a role that is on" removed). All 7 survivors of Analysis 1 (M05, M06, M07, M09, M10, M14, M15) are killed. M07 now mutates the shared `Test-Keys` (`-cnotcontains` -> `-notcontains`); its removal (M07b) is killed too. | ANALYSIS-004 verified. The 2 survivors are notes, not findings (see "Assessment"). |
| M10 claim in the handoff | Probe: `@('low','medium','high','xhigh','max') -cnotcontains @('high')` | `False`: a one-item list `["high"]` passes the list check without the type check | M10 is not an equivalent mutant, as the handoff says. The test input `"effort": ["high"]` kills it. |
| Text: no override on the PM's own judgment, no `allowed` | `Grep` for `allowed`, `override`, `own judgment`, `Override reason`, `per-invocation`, `stronger`, `costlier`, `upgrade` in `roles/`, `templates/`, `docs/`, `scripts/crew.ps1` | `roles/workflow.md:64` is the only override rule. `roles/workflow.md:116` and `docs/how-to.md:96` refer to it, with the condition. The help of `crew.ps1` (`:13-14`) names "overrides value" and no value list. `docs/roadmap.md:33` still says "whether the PM may pick a stronger model for a hard task (`ask`, `allowed` or `never`)". | Rules and templates: clean. `docs/roadmap.md`: one stale line (ANALYSIS-021). |
| Decision 2 in one place | Read `roles/workflow.md:58-66`, `:72`, `:116`, `roles/pm.md:14` | Pass the setting's values: `:62-63`. Override rule: `:64` only. Brief: `:65`; `:72` refers to it. Codex: `:66`. "Model selection" (`:116`) refers to the subsection for the defaults, the rules and the override. | Each rule is in one place. |
| Spec deltas, design, code | Compared `overrides` values, default and error texts | Spec deltas, design decision 1, `$OverrideValues`, the tests, the profile template and the how-to say `ask` or `never`, default `ask`. Design decision 3 (`design.md:41`) still says "an `overrides` value other than the three". | ANALYSIS-021 |
| Performance | Count of `crew check` processes in the 8 `models` tests | 18 processes (was 23 in 7 tests) | 5 fewer processes, as ANALYSIS-004 proposed. |

## Findings

### ANALYSIS-021: Two PM-owned texts still give three `overrides` values

- Severity: suggestion
- Related task / requirement: 3.1; design decisions 1 and 3; model-settings "The models setting"
- Locations: `docs/roadmap.md:33` at `214261f` (not changed in this change); `openspec/changes/models-setting/design.md:41` (working tree)
- Observation: The user chose `ask` and `never` only (User decisions, 2026-12-20 18:43). `docs/roadmap.md:33` still says "whether the PM may pick a stronger model for a hard task (`ask`, `allowed` or `never`)". Design decision 3 still says "an `overrides` value other than the three", while decision 1 and the crew-check spec delta say `ask` and `never`. No rule, template or code reads these texts, so behavior does not change. A reader of the roadmap or the design gets the removed value.
- Proposed improvement and benefit: In task 3.1, write the roadmap item with `ask` (the default) or `never`, and "another model" for "a stronger model". In design decision 3, write "an `overrides` value other than `ask` and `never`". Both are PM-owned files.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: `Select-String docs/roadmap.md, openspec/changes/models-setting/design.md -Pattern 'allowed|the three'` gives only the history sentence of design decision 1 (`design.md:29`). Run `openspec validate models-setting --strict`.
- Relationship: ANALYSIS-001 (the removed value)

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `214261f` + `diff=a9f65987992b` | `roles/workflow.md:63`: "The start tool takes an effort, or a model costlier than yours, only when the user or the instructions ask for it. The setting is such an instruction, and only for its own values." `:64`: "You never make one on your own judgment, for any role, also when the profile has no `models` setting." `ask` (default) asks the user first; `never` makes none. `docs/how-to.md:96` says the same. The spec delta's requirement sentence and its three scenarios agree. `$OverrideValues = @('ask', 'never')`; the test "also the removed value allowed" checks `"allowed"`, `1` and `"Ask"`. Mutant M18 (`allowed` added back) is killed. No text in `roles/`, `templates/` or the help of `crew.ps1` names `allowed`. | verified. The stale roadmap and design text is ANALYSIS-021. |
| ANALYSIS-002 | same | The override rule is only at `roles/workflow.md:64`. "Model selection" (`:116`): "An override follows `overrides` in "The `models` setting"". The brief rule is at `:65`; the add-on bullet (`:72`) refers to it: "(the models go there too, see "The `models` setting")". `docs/how-to.md:96` refers to `overrides` and gives both values. No copy without the condition. | verified |
| ANALYSIS-003 | same | `roles/workflow.md:62` starts "Role defaults in Claude Code (the `claude-model` and `claude-effort` of the role files)". The values (`sonnet`; `opus`, `high`) still match the front matter of `roles/developer.md`, `qa.md`, `code-analyzer.md`, `bug-hunter.md`. | verified |
| ANALYSIS-004 | same | `tests/Check.Tests.ps1:303-388`. The new test "compares keys and values with the case, and reports a model or effort that is not text" kills M05, M06, M07, M09, M10, M14 and M15 (each fails only that test). 18 `crew check` processes in place of 23. Full suite 125/125. | verified |
| ANALYSIS-005 | same | `scripts/crew.ps1:342` makes a string value an object (`[ordered]@{ model = $value }`). `:347` uses `Test-Keys` for the inner keys. One model check (`:348-353`) and one effort check (`:354-357`). A value that is not text gives "The model of '<role>' in 'models' must be a text, one of: ..." and does not print the value; the test asserts this and that "The model 'sonnet' of 'code-analyzer'" is absent (M19, M20 killed). Inner-key case is still case-sensitive: `Test-Keys` uses `-cnotcontains`, and M07 and M22 are killed. | verified |

## Assessment and limitations

- ANALYSIS-001 to ANALYSIS-005 are verified. The build is up to date, and the suite passes 125/125 in one run.
- One new finding, ANALYSIS-021 (suggestion): stale `allowed` / "three" text in the roadmap and the design. Both are PM-owned. The roadmap line can be fixed in task 3.1.
- Notes, not findings (a recheck raises no new suggestions). Two mutants survive. Neither is in the fix of this round:
  - M03: without the `-isnot [string]` check of the `overrides` value, `"overrides": ["ask"]` passes, because `@('ask','never') -cnotcontains @('ask')` is `False`. The code is correct today. One more input, `'["ask"]'`, in the `overrides` test would kill it, at the cost of one process.
  - M12: without the `continue` after "not a role that is on", a role that is not on also gets the checks of its value. The result is more errors, not fewer.
- The handoff says M10 is an equivalent mutant. It is not (see the probe above), and the tests kill it.
- Not done: a real subagent start with the setting's model and effort. The PM scenarios are rules for an agent, and only a real session can check them.
- Writes: this report only. The scratch copies, mutation runs and scripts were in the session's temporary folder, outside every repository, and I deleted them. No background process is left running.
