# Tasks

Each group is one developer assignment, and the groups run one after the other: all three change role sources, and groups 1 and 3 both change `roles/pm.md` and `docs/how-to.md`. QA and the code analyzer review group 1 as one milestone. Groups 2 and 3 are small, so they are reviewed together with the final target, as the last milestone.

## 1. Role and workflow text

- [x] 1.1 In `roles/contract.md`, add the section "Plain words" (design decision 1): the ASD-STE100 core rules and the hand-back of at most 15 lines that starts with its result, the return block included. Verify: the contract holds the rules once, and no other role file restates them.
- [x] 1.2 In `roles/contract.md`, add the list of git commands that specialists never run in the shared checkout, with `git show <commit>:<path>` as the way to read a base version. Verify: the list has the nine commands of the `roles` spec delta.
- [x] 1.3 In `roles/contract.md`, `roles/workflow.md` and `docs/how-to.md`, make the report-write fallback cover every failed write (design decision 4). Verify: the contract says "for any reason", the workflow's header names the failure, and "Known client restrictions" says that the failure also happens with no clear cause.
- [x] 1.4 Add `templates/brief.md` (design decision 2). Add `brief` to the Crew template names in `scripts/crew.ps1`. Verify: the Check loop test covers `brief`, all Pester tests pass, and `build.ps1 -Verify` passes.
- [x] 1.5 In `roles/workflow.md` and `roles/pm.md`: the PM writes the brief at stage 1; the assignment table gives the brief's path and lists what each assignment still gives; the PM's own records follow "Plain words" of the contract; the rules for splitting by code area and for at most four agents at the same time. Verify: each rule is in one file only, and the `roles` spec delta's scenarios for the brief and for code areas can be checked against the text.
- [x] 1.6 Screenshots as the profile says (design decision 3): add the "Screenshots" item to the "Tests" section of `templates/profile.md` and `docs/profile-example.md`; make `roles/qa.md`, `templates/qa-report.md` and the PM's stage 5 and gate B text follow it. Verify: each scenario of "Screenshots follow the profile" can be checked against the text, and the template and the example still pass `crew check`.
- [x] 1.7 Update `docs/how-to.md` for the brief and the shorter assignments. Run the build. Verify: all Pester tests pass, `build.ps1 -Verify` passes, and a search of `roles/` and `templates/` for product names finds none.

## 2. Turn limits

- [x] 2.1 Add `claude-max-turns` to the three role sources (developer 150, QA 100, code analyzer 100) and write it as `maxTurns` in the build (design decision 5). Verify: a Build test checks `maxTurns` in each Claude Code agent file, and the Codex files do not change apart from their source hash.
- [x] 2.2 In `docs/how-to.md`, add the turn limits to "Models" and the missing Codex turn limit to "Known client restrictions", with its evidence. Run the build. Verify: all Pester tests pass and `build.ps1 -Verify` passes.

## 3. Local extras

- [x] 3.1 In `roles/pm.md`, add the rules of the `local-extras` spec (design decision 6): read `~/crew-extras/voice.md` and `~/crew-extras/names.md` when they exist; the voice only in the chat; gate questions in plain words; names in the chat and in the ledger's Role cells. Verify: the text covers each scenario of the spec.
- [x] 3.2 In `docs/how-to.md`, describe the two files with a short example that uses no real name or voice. Run the build. Verify: all Pester tests pass, `build.ps1 -Verify` passes, and a search of the repository for `crew-extras` finds only `roles/pm.md`, `docs/how-to.md`, the generated copies, the roadmap and this change.

## 4. Close

- [x] 4.1 Update `docs/roadmap.md`: mark step 3 done with the date and the user's approval. Verify: the Status table shows step 3 done, and the open questions of step 3 are answered.
