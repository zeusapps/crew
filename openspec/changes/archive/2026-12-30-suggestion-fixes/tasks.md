# Tasks

Three developer assignments, one after the other, because the rules name the entry that group 1 checks, and the how-to explains the rules. QA and the code analyzer review the finished change. Only QA runs the full Pester suite. The PM does group 4.

## 1. The check

- [x] 1.1 In `scripts/crew.ps1`, add `suggestions` to the keys of `review`, with the error of design decision 4, and update the help text. Add a test for each new scenario of "Review setting problems" to `tests/Check.Tests.ps1`. Run the build. Verify: the new tests pass, the existing tests of `review` pass unchanged, and `pwsh -File scripts/build.ps1 -Verify` passes.

## 2. The rules

- [x] 2.1 In `roles/workflow.md`, "Layers, review settings and add-ons": add the entry `suggestions` with its default, written once. In "Finding triage and fix routing": say which findings `fix-small` covers and its three conditions (decision 2), with the example of the third copy of a rule; and give the one round and how it ends (decision 3). Verify: each scenario of the `review-settings` delta maps to one sentence, and the text for `defer` says what the workflow says today.
- [x] 2.2 In `templates/profile.md`, describe the entry in the text of the `review` key, with its default and the fact that it covers a `warning` outside the gate too. Verify: the template names both values. No reviewer role changes: `roles/qa.md` and `roles/code-analyzer.md` say that a recheck raises no new suggestions, and `roles/bug-hunter.md` says that it raises no new findings.
- [x] 2.3 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, and the new rules are in `plugin/roles/workflow.md`, in `plugin/output-styles/pm.md` when the build puts them there, and in the copies under `codex/`.

## 3. The documents

- [x] 3.1 In `docs/how-to.md`, add the entry to the part on review settings: what `fix-small` does in one sentence with a pointer to the workflow, when it is worth its cost, and the cost (one more developer run when the target has no gated fix, a recheck by each role that reported a chosen finding, another QA run when a fix in the finished change touches what QA's report covers, and two more runs after a failed recheck). Run the build. Verify: `build.ps1 -Verify` passes, the text agrees with `roles/workflow.md`, and it repeats no rule as a rule.

## 4. The roadmap (PM)

- [x] 4.1 In `docs/roadmap.md`: add `review.suggestions` to the "Settings" row of what a project may add, and to the list of settings in "Base, settings and add-ons" when that list names the review entries; mark this change as built in the block of the read of 2026-12-30. Verify: the roadmap agrees with `roles/workflow.md`, and it quotes no words of the user. At the close, after the user's approval at gate B, the PM changes the status to done, with the date and the approval; that edit is a closing record and not part of this task.
