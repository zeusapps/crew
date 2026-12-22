# Tasks

Three developer assignments, one after the other. QA and the code analyzer review the finished change. Only QA runs the full Pester suite.

## 1. The rules of the roles

- [ ] 1.1 In `roles/workflow.md`, write: the approval of required checks in "Planning and authorization" (design decision 2); the slow suite in the assignment of the role that runs it (decision 1); the visible checks and the headless rule for the PM (decision 8); the start of a change from an earlier named one in "Base branch and worktrees" (decision 4); the commit of records at each stop in "Commits" (decision 6). Write the short form of decision 2 and the headless rule (decision 8) in `roles/contract.md`, one sentence on the slow suite in `roles/developer.md` and in `roles/qa.md`, and one on visible checks in `roles/qa.md`. Run the build. Verify: `build.ps1 -Verify` passes; each scenario of the `roles` delta for these subjects maps to a sentence, and no rule is written twice except the short form.
- [ ] 1.2 In `roles/pm.md`, add the section "When the user is away" (decision 3) with the list at gate B, and refer to it from "The loop" and from stage 5 or gate B. Run the build. Verify: `build.ps1 -Verify` passes; each scenario of the three requirements on unattended work and gate B maps to a sentence; "The loop" and the new section do not contradict each other.

## 2. The ledger

- [ ] 2.1 In `docs/ledger.md`, "User decisions", write the rule for "In the user's place:" with an example row (decision 5). Run the build. Verify: `build.ps1 -Verify` passes; the first line of `templates/ledger.md` is still `Ledger format: 1`; both scenarios of the `ledger` delta hold by reading.

## 3. The profile template and the example

- [ ] 3.1 In `templates/profile.md`, add the optional "Slow suite" entry with an example, and move the browser tests of the recipe example to it (decision 1). Ask for headless test commands, and add the optional "Visible checks" entry with an example (decision 8). Keep the platform checks in the settings block in step with the names. Run the build. Verify: every scenario of the `profile` delta holds by reading; `build.ps1 -Verify` passes.
- [ ] 3.2 Make `docs/profile-example.md` again from Switchyard's `.agents/profile.md` at `1e48e47` (decision 7). Read that repository only with `git show`. Verify: the test "passes the headings and keys of the profile template and the example" in `tests/Check.Tests.ps1` passes; a search finds no local path, account name or email address in the file.

## 4. Close

- [ ] 4.1 Update `docs/roadmap.md` (the PM): mark the four small changes from Switchyard's adoption done, with the date and the user's approval, and name this change in the status of step 7. Verify: each item of that list says done, and step 7 still says that WorkLog is left.

## Workflow follow-up

- Archive the change after the user approves it.
- In Switchyard, as its own later change: use the "Slow suite" name, move the smoke test and the real-window checks to "Visible checks", and remove the local rule for required checks from `AGENTS.md`.
