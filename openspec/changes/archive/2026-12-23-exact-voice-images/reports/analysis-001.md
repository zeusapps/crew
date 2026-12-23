# Analysis report: exact-voice-images / Analysis 1

Result: three suggestions, no critical finding and no warning. The rule is in the correct file and contradicts no other rule of `roles/`.

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code / 2.1.357 / subagent / claude-opus-5-6
- Date: 2026-12-23 (UTC)
- Change root / assignment: `openspec/changes/exact-voice-images` / Analysis 1, final review
- Task and requirement references: tasks 1.1, 1.2 and 2.1 of [tasks.md](../tasks.md); "An image that explains is exact" of the [local-extras delta](../specs/local-extras/spec.md); decisions 1 to 6 of [design.md](../design.md)
- Scope and relevant neighboring paths: `roles/pm.md`, `docs/how-to.md`, `docs/roadmap.md`, their generated copies, and `openspec/specs/local-extras/spec.md`
- Baseline commit: `0058b16`
- Implementation identity: `head=d79870d baseline=0058b16 files=6 diff=f9f2896bcd74 untracked=0/e3b0c44298fc`. It is the expected line. All six files have the state `M`: `roles/pm.md`, `docs/how-to.md`, and their copies in `plugin/` and `codex/`. The diff SHA-256 is `f9f2896bcd7416b88e387c8cf4f2c59afa793e200baa83b5a218a06813cf0ec1`.
- Before/after identity: the same command after the analysis gave the same summary line. No unexpected change. `docs/roadmap.md` is outside the identity, as the ledger says.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 54 generated files.` | Passed |
| Planning files | `openspec validate exact-voice-images --strict` | `Change 'exact-voice-images' is valid` | Passed |
| Duplication | Search for `voice`, `image` and `crew-extras` in `roles`, `docs`, `openspec/specs`, `tests`, `scripts` and `templates` | The rule is in one role file. The how-to points to it. The roadmap holds it as a shared decision, as it does for the other voice rules | No finding |
| Contradiction | The new bullet against the rest of `roles/pm.md` and the main `local-extras` spec | It agrees with "Voice" and with the gate rules | No finding in `roles/`. ANALYSIS-001 in the how-to |
| Simplification | The bullet read sentence by sentence | 6 sentences | ANALYSIS-002 |
| Clear rule | The bullet against each scenario and decisions 1 and 2 | Each scenario maps to a sentence | ANALYSIS-002 and ANALYSIS-003 |
| Performance | Not applicable | Instruction text | Not performed |

## Findings

### ANALYSIS-001: The how-to's example voice does what the new advice warns against

- Severity: suggestion
- Related task / requirement: 1.2; design decision 3
- Locations: `docs/how-to.md:106` and `docs/how-to.md:113`, and the two generated copies
- Observation: line 106 gives `Short and dry. Light jokes are fine.` as the example of a voice file. It is a list of adjectives with no concrete world. Line 113 says that such a list gives generic images. The example also does not say when the voice is silent, which line 114 asks for. Line 106 is older than this change. The new advice makes it a bad example.
- Proposed improvement and benefit: replace the example on line 106 with an invented one that follows the advice, for example `A ship's cook. Short and dry, with images from the galley. Silent with bad news.` The reader then copies a good example. The section gets no new line.
- Behavior-preservation risks: none found. No test names this line. The example must be invented, not taken from a machine's voice file.
- Evidence type: source observation
- Verification / measurement plan: run the build and `build.ps1 -Verify`. Read lines 104 to 117 together.
- Relationship: none

### ANALYSIS-002: The scope of the "Images" bullet is a separate definition in the middle of the rule

- Severity: suggestion
- Related task / requirement: 1.1; design decisions 1 and 2
- Locations: `roles/pm.md:71`; `specs/local-extras/spec.md` of the change, the requirement text
- Observation: sentence 2 defines "explanation", but sentence 1 uses the verb "explains", and the definition stands between the two halves of the rule (true details, then the cost). The reader must work out that the definition limits sentence 1. The delta does not hold this limit at all. After the archive, only `design.md` says that other images of the voice stay free.
- Proposed improvement and benefit: put the scope in the condition and remove the definition. For example: "**Images:** the voice may explain what a thing is, how two things differ, or why something happened with an image or a comparison. Then make every detail of the image true of the thing, and include its cost or limit when it has one. When you find no exact image, explain in plain words. At a gate, use at most one such image, for a choice that the user must weigh, and none in the approval question." This has 4 sentences in place of 6, and the scope comes first. If the PM wants the limit in the spec too, add the same three cases to the requirement.
- Behavior-preservation risks: low. Keep the three cases, the fallback, the limit of one image at a gate, and the approval question with no image. The scenarios need all of them.
- Evidence type: source observation
- Verification / measurement plan: map each scenario to a sentence again, run the build and `build.ps1 -Verify`. A change to the delta also needs `openspec validate --strict`.
- Relationship: none

### ANALYSIS-003: No role text says that the rule wins over the voice file

- Severity: suggestion
- Related task / requirement: 1.1; "Impact" of [proposal.md](../proposal.md)
- Locations: `roles/pm.md:14` and `roles/pm.md:66-73`
- Observation: the proposal says that the kit's rule wins over a voice file that asks for loose jokes in explanations, as for every local extra. The conflict rule on line 14 names a profile, an add-on and a project's role. It does not name a local extra. "Local extras" does not say it either. A PM with such a voice file has two instructions and no stated order.
- Proposed improvement and benefit: add one short sentence to the introduction of "Local extras", for example "The rules below win over both files." It covers the voice, the images and the names. The text grows by one sentence, and the proposal's "Impact" is the requirement behind it.
- Behavior-preservation risks: none found. The sentence states what the proposal already assumes.
- Evidence type: source observation. No wrong behavior was observed.
- Verification / measurement plan: read the section, run the build and `build.ps1 -Verify`.
- Relationship: none

## Considered, with no finding

- "Put no image in the approval question" is close to the "Voice" bullet, which asks for plain words there. Keep it. The delta requires it, and a comparison can be written in plain words.
- The how-to sentence "An exact image holds the cost of the thing" repeats a part of the rule. It introduces the example of decision 4 and gives no instruction. Keep it.
- The roadmap bullet does not say that the approval question has no image. The next bullet there, on gates in plain words, covers the question. The text agrees with `roles/pm.md`.
- The rule is in the correct file. Only the PM has a voice, so the contract and the workflow do not need it.

## Re-verification

None. This assignment has no rechecks.

## Assessment and limitations

- The change meets its requirement as written. The three suggestions are optional and small. ANALYSIS-002 removes text, ANALYSIS-001 replaces one line, and ANALYSIS-003 adds one sentence.
- Not performed: the Pester suite, which QA runs, and a trial of a PM session with a voice file. How a PM follows the bullet is judged from the text only.
- No file in `~/crew-extras/` was read. This report is the only file that this run wrote.
