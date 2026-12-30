# Tasks

Three developer assignments, one after the other, because the rules name the entries that group 1 checks, and the how-to explains the rules. QA and the code analyzer review the finished change. Only QA runs the full Pester suite. The PM does group 4.

## 1. The check

- [x] 1.1 In `scripts/crew.ps1`, add `pullRequestSkill` and `pullRequestApproval` to the keys of `commits`, with the errors of design decision 8, and update the help text. Add a test for each scenario of "Commit flow problems" to `tests/Check.Tests.ps1`. Run the build. Verify: the new tests pass, the existing tests of `commits` pass unchanged, and `pwsh -File scripts/build.ps1 -Verify` passes.

## 2. The rules

- [x] 2.1 In `roles/workflow.md`, "Commits": replace the host commands of the `pull-request` flow with the skill of decision 1 and the default `gh`; add the limits of decision 2, standing approval with its conditions and limits (decisions 3 and 4), comments on an open pull request (decision 5) and the check of the pull request's text (decision 6); make the commit check apply before each push. Give the pull request rules their own heading if the paragraph gets too long to read. In "Layers, review settings and add-ons", change the examples of the base and the list of settings (decision 7). Verify: each scenario of the `profile` and `roles` deltas maps to one sentence, and no sentence names `az repos`.
- [x] 2.2 In `roles/pm.md`, change gate B and stage 6 of the loop table, the paragraph on what "continue" allows, "When the user is away" (standing approval does not apply to a plan that the PM approved), and "Reporting to the user" (the report after a pull request that standing approval opened). Verify: the text agrees with task 2.1, points to the workflow for the conditions, and does not list them a second time.
- [x] 2.3 In `templates/profile.md`, describe the two entries in the text of the `commits` key, with their defaults. In `docs/ledger.md`, add the `PR-` prefix that the PM gives to a comment, with the comment's link as its source; the User decisions row that starts with `Standing approval:`; and the Stage line after a push on standing approval. Verify: the Stage line of the new text passes the Stage check of `crew check`, and the template text names both entries.
- [x] 2.4 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, and the new rules are in `plugin/output-styles/pm.md`, `plugin/roles/workflow.md` and the copies under `codex/`.

## 3. The documents

- [x] 3.1 In `docs/how-to.md`, add a section on pull requests in a team repository: the two entries and an example of the `commits` block; what a pull request skill must do and what it gives back; that the skill may open a draft, which the user then marks ready; that work after the merge goes in an add-on for the PM; when standing approval applies, in one sentence with a pointer to the workflow; what the PM does with comments. Change the picture of the loop or its text where it says that the user always approves the push. Run the build. Verify: `build.ps1 -Verify` passes, the section agrees with `roles/workflow.md`, and it repeats no rule as a rule.

## 4. The roadmap (PM)

- [x] 4.1 In `docs/roadmap.md`: change "Base, settings and add-ons" as design decision 7 says, with a dated note that paraphrases the user's decision of 2026-12-30; add the two entries to the "Settings" row of what a project may add; mark this change as built in the block of the read of 2026-12-30 and in step 6. Verify: the roadmap agrees with `roles/workflow.md`, and it quotes no words of the user. At the close, after the user's approval at gate B, the PM changes the status in both places to done, with the date and the approval; that edit is a closing record and not part of this task.
