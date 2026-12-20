# Tasks

Each group is one developer assignment, and the groups run one after the other: groups 1 and 2 both change `docs/how-to.md`, and group 3 tests the add-ons of group 2. QA and the code analyzer review group 1 as one milestone. Groups 2 and 3 are reviewed together with the final target, as the last milestone.

## 1. Review settings and add-ons in the role text

- [x] 1.1 In `roles/workflow.md`, replace the fixed review tiers with the `review` setting (design decision 2): the three entries and their defaults, written once; the light review of a documentation group; the recheck by the finder; the final QA review that no setting removes. Replace "two failed fix-and-recheck cycles" with `fixRounds`. Remove `reviewTier` from the text on registered roles. In `roles/pm.md`, make the loop table and "When else to stop" point to these settings, not restate them. Verify: each default is in `roles/workflow.md` only, and each scenario of the `review-settings` spec delta can be checked against the text.
- [x] 1.2 In `roles/workflow.md` and `roles/pm.md`, add the add-on rules (design decisions 1, 3 and 4): the three layers; the PM reads each add-on that is on before it plans; it starts an add-on's role only when the add-on is on; an add-on adds rules and never relaxes one; a conflict goes to the user. In `roles/contract.md`, add the one rule for readers. Verify: the scenarios of the `addons` spec delta for "The profile turns add-ons on" and "Add-on rules reach their readers" can be checked against the text, and no rule is in two files.
- [x] 1.3 In `templates/brief.md`, add the lines for the review settings and for the add-ons that are on, with path and readers. In `templates/ledger.md` and `docs/ledger.md`, replace text that assumes two reviewers ("both reports") with the reviewers of the review settings; the version line stays. Verify: the brief template stays about 30 lines, and the ledger template's first line does not change.
- [x] 1.4 In `templates/profile.md` and `docs/profile-example.md`, replace `optionalRoles` with `addons`, add the optional `review` key with its meaning, remove `reviewTier` from the role entry, and describe a project's own add-ons in `.agents/addons/`. Verify: both files show a valid settings block under the new rules of design decision 5.
- [x] 1.5 In `docs/how-to.md` and `README.md`, describe the base, the review settings with the small-product example, and add-ons: Crew's, and how a project writes its own. Run the build. Verify: `build.ps1 -Verify` passes, and a search of `roles/`, `templates/` and `addons/` for product names finds none.

## 2. Crew's add-ons

- [x] 2.1 Add `roles/bug-hunter.md` (design decision 6), with its front matter for both clients. Add `bug-hunter` to the Crew role names in `scripts/crew.ps1`. Verify: the build makes `plugin/agents/bug-hunter.md` with `maxTurns` and `codex/agents/crew-bug-hunter.toml`, and the Check test for the names that the build makes passes.
- [x] 2.2 Add `templates/bug-hunt-report.md`, with a trigger, an effect and a prevention for each finding, and a section for notes. Add `bug-hunt-report` to the Crew template names in `scripts/crew.ps1`. Verify: the template follows the analysis report's frame, and the Check test for the names that the build makes passes.
- [x] 2.3 Add `addons/bug-hunter/addon.md` (design decision 6) and `addons/azure/addon.md` (design decision 7). Verify: each scenario of "The bug hunter add-on" and "The Azure add-on" in the `addons` spec delta can be checked against the text, and neither file restates a rule of the contract or the workflow.
- [x] 2.4 In `docs/how-to.md`, add the bug hunter to the role tables and to "Models", and describe the two add-ons and the profile's "Azure" section. Run the build. Verify: all Pester tests pass and `build.ps1 -Verify` passes.

## 3. The scripts

- [x] 3.1 In `scripts/build.ps1`, copy each `addons/<name>/addon.md` into `plugin/addons/` and `codex/crew/addons/` with no generated mark; `{{crew}}` is replaced as in every copy. Verify: a Build test checks that each copy equals its source, and the build's verify mode reports a hand edit of a copy.
- [x] 3.2 In `scripts/crew.ps1`, change the settings keys and add the checks of design decision 5, with the kit's add-on names read from the kit's `addons/` folder. Update the script's help text. Verify: a Check test for each error of decision 5 and each scenario of the `crew-check` and `profile` spec deltas, and the tests for the profile template and the example pass.
- [x] 3.3 Check that the install copies the add-ons. Verify: an Install test finds `addons/azure/addon.md` and `addons/bug-hunter/addon.md` under the test home's `.crew/`. Run the build. Verify: all Pester tests pass and `build.ps1 -Verify` passes.
- [x] 3.4 Make `scripts/install.ps1` refuse a parameter that it does not know, so that a mistyped name cannot install into the real home folder (added after QA 2, follow-up F-1). Verify: an Install test calls the script with an unknown parameter and a test home, and the call fails and writes nothing.

## 4. Close

- [ ] 4.1 Update `docs/roadmap.md`: mark step 4 done with the date and the user's approval. Verify: the Status table shows step 4 done.
