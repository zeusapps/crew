# Tasks

Four developer assignments, one after the other. QA and the code analyzer review the finished change. Only QA runs the full Pester suite (design decision 4).

## 1. The PM's rules

- [ ] 1.1 In `roles/pm.md` and `roles/workflow.md`, write the next step without a standing roadmap, the base branch and the profile check, worktrees as a normal case, the OpenSpec skills by name, and the commit check before the push, as design decisions 1, 2, 3 and 6 say, and the `roles` requirements of this change. Each rule is in one place: what to work on and when to stop in `roles/pm.md`; assignment, worktrees and commits in `roles/workflow.md`. Run the build. Verify: `build.ps1 -Verify` passes; each scenario of the `roles` delta maps to one sentence.
- [ ] 1.2 In `roles/workflow.md` "Assignment and reservation", write the agent limit with the client's limit (decision 5) and the full test suite of reviewers (decision 4). Run the build. Verify: `build.ps1 -Verify` passes.

## 2. The templates

- [ ] 2.1 In `templates/profile.md`, ask for the follow-up list and the effort roadmaps in "Product rules", say what the PM does with no standing roadmap, say which sections specialists read, move the code example to "Safety" (decision 7), and say that `commits.defaultBranch` is where changes start and merge, with a `develop` example (decision 1). Update `docs/profile-example.md` to match. In `templates/brief.md`, add a "Worktree" line (decision 2) and say that the base commit is on the base branch. Run the build. Verify: `build.ps1 -Verify` passes; the `profile` delta's scenarios hold by reading.

## 3. The ledger and the checks

- [ ] 3.1 In `templates/ledger.md` and `docs/ledger.md`, write the Stage line rule (decision 8). In `scripts/crew.ps1`, make `crew migrate` write its History entry (decision 8), and add the Stage line warning and the base branch warning to `crew check` (decisions 8 and 9); update the help text. Add a test for each scenario of the `ledger` and `crew-check` deltas to `tests/Migrate.Tests.ps1` and `tests/Check.Tests.ps1`. Run the build. Verify: the new tests and the full Pester suite pass in one run; `build.ps1 -Verify` passes; delete any `testResults.xml` that the run leaves.

## 4. The setup documents

- [ ] 4.1 In `README.md` "First session in a repository" and `docs/how-to.md` "Start and activate", give the exact Codex line for `AGENTS.md`, say that Codex answers as itself until the first repository work, and replace the `/agents` check with the two questions for both clients. In "Known client restrictions", add the Codex subagent limit with its setting and source (decision 5) and the removal of `/agents` in Claude Code 2.1.353. Verify: the `distribution` delta's scenarios hold by reading; no other file mentions `/agents` as a check (`rg "/agents" -g "*.md"`, excluding the archive).

## 5. Close

- [ ] 5.1 Update `docs/roadmap.md`: mark the pilot's small changes done with the date and the user's approval, change the "Work distribution" text for the agent limit, and add to step 6 that worktrees and a base branch other than `main` are the normal case on the work machine. Verify: each item of the list says done.
