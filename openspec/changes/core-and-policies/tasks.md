# Tasks

Four developer assignments, one after the other, because groups 2 and 3 change the same file and group 4 explains what they made. QA and the code analyzer review the finished change. Only QA runs the full Pester suite. The PM does group 5. The change is built in its own worktree, because sessions on this machine read the kit from the main checkout.

## 1. The build and the check

- [x] 1.1 Add the source folder `policies/` with the six files `team.md`, `triage.md`, `approvals.md`, `delivery.md`, `feedback.md` and `close.md`. For now each holds only its front matter (`name`, `description`) and its heading, in the shape that the design gives. In `scripts/build.ps1`, add the row that copies `policies/*.md` to `policies` for both clients with no generated mark, and add `plugin/policies` to the generated folders (design decision 10). Add a test for each scenario of the `distribution` delta to `tests/Build.Tests.ps1`, except the scenario of the reading list in both `pm` skills, which task 3.3 covers. Verify: the new tests pass, and `pwsh -File scripts/build.ps1 -Verify` passes after the build.
- [x] 1.2 In `scripts/crew.ps1`: accept the `policies` setting; take Crew's policy names from the kit's `policies/` folder; find the project's policy folder beside the profile, in the overlay in overlay mode; report the problems of the three new requirements of the `crew-check` delta; apply the error for a `final` list without QA only when the project does not replace `team` (design decision 9); update the help text. Add a test for each new scenario to `tests/Check.Tests.ps1`, and to `tests/Overlay.Tests.ps1` where a scenario needs `crew overlay`. Verify: the new tests pass, and the existing tests of both files pass unchanged.
- [x] 1.3 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, both kit folders hold the six policy files, and `crew check` in a scratch repository reports each new problem line with a message that says what to do.

## 2. The core section, and the team and triage policies

- [x] 2.1 In `roles/workflow.md`, replace the three bullets on layers with the section "Core, policies and the project", with the content that the design lists for it: the three parts, the table of the six policies, the place of each policy's file, the single source and the question to the user, the six core limits, and the naming of a policy. Reword the opening paragraph as "The move" says. Verify: each scenario of the requirements "Crew's rules have three parts", "Each policy answers the questions of its part", "One source for each policy", "The PM asks where a policy gives no answer", "The core binds every policy" and "Approval comes from the user or from a policy in force" maps to one sentence of the section.
- [x] 2.2 Fill `policies/team.md` and `policies/triage.md` with the text that "The move" gives them, and take that text out of `roles/workflow.md`. Keep the words; a pointer to a section that moved names the policy. Verify: every sentence of the moved text is in one of the two files or still in the workflow, none is in two places, and the hand-back lists each sentence that changed, with its reason.
- [x] 2.3 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, and `tests/Build.Tests.ps1` passes.

## 3. The approvals, delivery, feedback and close policies, the PM role and the skill

- [x] 3.1 Fill `policies/approvals.md`, `policies/delivery.md`, `policies/feedback.md` and `policies/close.md` with the text that "The move" gives them from `roles/workflow.md` and `roles/pm.md`, and take that text out of the two files. Give each limit of the pull request flow to its owner (design decision 5), and make the rewordings that "The move" names. Verify: no rule is in two policies, and each policy names another one only by its name.
- [x] 3.2 In `roles/pm.md`: reword the "Profile" bullet and the cells of the loop's table as "The move" says, and add the new sentence with core limit 6. Add the bullet on the project's own policies to "Overlay mode" of `roles/workflow.md`. Verify: the PM role names no rule that a policy owns, and the scenario of "No standing permission before the policies are read" maps to the new sentence.
- [x] 3.3 In `skills/pm.claude.md`, `skills/pm.codex.md` and `skills/pm.shared.md`: name the workflow and the six policies as the reading list, and give the rule for the place of each policy's file (design decision 7). Add the test of the reading list in both generated skills to `tests/Build.Tests.ps1`. Verify: both generated skills hold the same rule, with the paths of their client's kit folder, and the new test passes.
- [x] 3.4 Update every pointer to a section that moved, in `roles/`, `templates/`, `addons/`, `docs/ledger.md` and `docs/how-to.md`. Change only the pointer. Verify: a search for the old section names finds none that points to a place where the text no longer is.
- [x] 3.5 Run the build, and compare the sentences: each sentence of `roles/workflow.md` and `roles/pm.md` at the base commit is in exactly one of the new `roles/workflow.md`, `roles/pm.md` and the six policy files, or in the list of sentences that changed or were dropped (design decision 11). Hand back that list for groups 2 and 3 together, each sentence with its reason. Verify: the comparison finds no other difference, `pwsh -File scripts/build.ps1 -Verify` passes, and `tests/Build.Tests.ps1` passes.

## 4. The templates and the documents

- [x] 4.1 In `templates/profile.md`: describe the `policies` key (the six names, the place of the file, its front matter, and that a setting of a replaced policy has no effect unless the file names it), and reword the rules for extensions so that they say what a project may replace. In `templates/brief.md`: add the line "Policies" to "Read first". Verify: the template agrees with the `policies` capability, and `tests/Check.Tests.ps1` still passes for a profile made from the template.
- [x] 4.2 In `docs/how-to.md`: rewrite "The base, review settings and add-ons" for the three parts, with the table of the six policies and their settings. Add a section "Your own policy": when to write one, the steps (copy Crew's default, change it, list it in `policies`, run `crew check`), what the core still binds, and the cost. Add the worked example of design decision 13 in full. In `README.md`, say in one or two sentences that a project can replace a policy, with a pointer to the how-to. Verify: the steps work as written in a scratch repository with `crew check`, the example names no product and no project, and the text agrees with `roles/workflow.md`.
- [x] 4.3 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes and `tests/Build.Tests.ps1` passes.

## 5. The roadmap (PM)

- [x] 5.1 In `docs/roadmap.md`: rewrite "Closed for change, open for extension" and "Base, settings and add-ons" for the core, the policies and the project's own content, with the user's decision of 2026-12-30 as a paraphrase; add policies to "What a project may add" and to "What lives where"; mark this change as built in the block of 2026-12-30. Verify: the roadmap agrees with `roles/workflow.md`, and it quotes no words of the user. At the close, after the user's approval at gate B, the PM changes the status to done, with the date and the approval; that edit is a closing record and not part of this task.

## Workflow follow-up

- Archive the change after the user's approval.
- The repository that asked for rules on automated reviewers writes its own `feedback` policy from the how-to's example. That is work in that repository, not in Crew.
