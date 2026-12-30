# Tasks

The PM does groups 1 and 5. Groups 2, 3 and 4 are three developer assignments, one after the other, because the rules and the documents name what group 2 builds. QA and the code analyzer review the finished change. Only QA runs the full Pester suite.

## 1. The trial of the `agent` setting (PM)

- [x] 1.1 Run the trial of design decision 6, with no window, in a scratch repository outside this one: the built plugin loaded for the session, `"outputStyle": "crew:PM"` and an `agent` that names a scratch agent, and the question "who are you?". Run it again with an empty `agent` in `.claude/settings.local.json` over a value in `.claude/settings.json`. When the client does not allow such a session, ask the user to put the question in a session of their own. Delete the scratch repository. Verify: a History entry in the ledger gives the client version, the settings of each run and each answer, and the assignment of group 4 gives the same result.

## 2. The check and the overlay command

- [x] 2.1 In `scripts/crew.ps1`, make `crew check` take the project's add-ons from `<overlay>/addons/` in overlay mode, with the same rules on names and front matter, and report an error for an `.agents/addons/` folder in the checkout (decision 1). Update the help text. Add a test for each scenario of "Add-ons in overlay mode", of "A wrong name in an overlay add-on" and of "A project add-on in overlay mode" (from a worktree too) to `tests/Check.Tests.ps1` or `tests/Overlay.Tests.ps1`. Verify: the new tests pass, and the existing add-on tests pass unchanged.
- [x] 2.2 Add the warning for a profile that is still the template (decision 3), with a test for each scenario of "A profile that is still the template". Change the tests that check a clean overlay so that their profile is filled. Verify: the tests pass.
- [x] 2.3 Add the warning for a settings file that sets `agent` (decision 6), with a test for each scenario of "A settings file that sets agent". The tests point the home variables at a temporary folder. Verify: the tests pass, and no test reads or writes the user's real settings.
- [x] 2.4 Make both stop messages of `crew overlay` for OpenSpec give the install command for the pinned version (decision 4), and update the help text. Add a test for each scenario of "crew overlay stops for another OpenSpec version". Verify: the tests pass, and the test of the newer version shows that nothing was written.
- [x] 2.5 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, and the copies of `crew.ps1` in `plugin/` and `codex/` have the new checks.

## 3. The rules

- [x] 3.1 In `roles/workflow.md`: the first paragraph says that the brief gives the profile's path; "Add-ons" names the overlay's `addons/` folder for overlay mode; "Overlay mode" gets a line for the project's add-ons. In `templates/profile.md`, the `addons` key names both places. Verify: each scenario of the `overlay-mode` delta about the PM and of the `addons` delta maps to one sentence.
- [x] 3.2 In `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md` and `roles/bug-hunter.md`, replace the fixed profile path with the path that the brief gives. In `skills/pm.shared.md`, name both places of the profile (decision 2). Verify: a search over the four role files for `.agents/profile.md` finds no match.
- [x] 3.3 In `roles/contract.md`, "Committable content hygiene", change the rule on private context and the sentence on public project identities as decision 7 says. Verify: each scenario of "Records hold no private context" maps to a sentence of the contract, and `roles/qa.md` needs no edit for it.
- [x] 3.4 Run the build. Verify: `pwsh -File scripts/build.ps1 -Verify` passes, and the new sentences are in the generated agents of `plugin/` and in `codex/`.

## 4. The documents

- [x] 4.1 In `docs/how-to.md`: name both places of the profile in the first paragraph and in the table; give the overlay place in "Your own add-on"; in "Overlay mode", add the step to fill the profile and the list of decision 8; add the `agent` setting to "Known client restrictions" with the result and the client version of task 1.1, and say in "The loop" and in "Overlay mode" what to do when "who are you?" does not answer as the PM. Run the build. Verify: `build.ps1 -Verify` passes, and the text agrees with the rules of group 3 and repeats none of them as a rule.
- [x] 4.2 In `README.md`, add the section on what a machine needs before the install sections (decision 5), and name the overlay place for a project's add-ons. Take the two install commands for PowerShell 7 from the vendor's current documentation. Verify: each scenario of "The README states what a machine needs" maps to a sentence, and the hand-back names the documentation page of each command.

## 5. The roadmap (PM)

- [x] 5.1 In `docs/roadmap.md`: add to step 6 that this change is done, with the date and the user's approval. In "What a project may add", "What lives where" and "Adoption in a repository", name the overlay's `addons/` folder beside `.agents/addons/`. Add a block "Small changes, from a read of Crew against a team repository (2026-12-30)" with these lines, each with its status:
  - Done in this change: project add-ons in the overlay; the profile's path in role text; the warning for an unfilled profile; the install command in the OpenSpec stop; what a machine needs, in the README; the `agent` warning and its trial; names of the repository in records.
  - Planned as `pull-request-delivery`: a project skill for the pull request, standing approval for the pull request, and comments on an open pull request.
  - Planned as `suggestion-fixes`: a setting that lets the PM have small suggestions fixed.
  - Not started: a newer OpenSpec pin, as its own change by the upgrade steps. A new machine gets the newest OpenSpec by default, and `crew overlay` stops there.
  - Not built, a known limit: a team repository that tracks agent files of its own. `crew check` reports its roles as not registered, and a role with a Crew name as an error, and the user cannot change those files.
  - To check in the trial, for adoption in overlay mode: no Git tag protects files outside Git, so the `before-crew/` copies in the store are the only way back, and the store has no history; the comparison covers the user-level folders and hidden files of the checkout, which `crew check` does not all see; `crew overlay` sets the output style, and no tracked settings file is involved.
  - Later, only if the user wants it: a review of another person's pull request, with a base, a head and a worktree and no change folder. It is its own workflow.
  - Not wanted: an import of older specs, changes and review files; Git history for the overlay store; support in Crew for one host, tracker, work journal, browser tool or product stack.

  Add to the open line about the base branch that `crew overlay` writes into a new profile (QA-041 of `overlay-mode`): the template warning of this change must then leave the seeded value out of its comparison.

  Verify: each line of this task is in the roadmap, and the roadmap text agrees with `roles/workflow.md` and `docs/how-to.md`.
