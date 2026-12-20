# Tasks

Each group is one developer assignment, and the groups run one after the other: group 2 depends on what group 1 finds, and groups 2 and 3 both change `docs/how-to.md` and the tests. QA and the code analyzer review groups 1 and 2 as one milestone, and group 3 with the final target.

## 1. OpenSpec update in Crew

- [x] 1.1 Save the six workflow skills that Crew uses (explore, propose, apply, verify, archive, update) from the base commit into a temporary folder outside the repository. Run `openspec update --dry-run`, then `openspec update`, in Crew's repository. Add `skillsScope: project` to `openspec/config.yaml` (design decision 1). Verify: `openspec --version` is 2.4.1; `.agents/skills/` holds the 12 workflow skills and the `openspec` router (2.4.1 writes no `generatedBy` line; see design Context); `.claude/skills/` holds a link or a copy of each (record which); `.claude/commands/opsx/` is gone; `openspec update --dry-run` then reports no change.
- [x] 1.2 Compare the six saved skills with the new ones (design decision 2). Verify: the handoff lists each change in behavior that touches Crew's workflow, or says there is none.

## 2. Pin, check and documents

- [x] 2.1 Set `openspec-version.txt` to `2.4.1`. Verify: `crew check` on Crew's repository reports no version warning.
- [x] 2.2 In `scripts/crew.ps1`, add the warnings for missing workflow skills and for a missing `skillsScope: project`, read the skill version through the dry run for skills without `generatedBy` (design decision 3), and skip `openspec` and `openspec-*` folders in the name checks (design decision 3). Update the help text. Verify: a Check test for each scenario of "Crew's workflow skills are present", "OpenSpec skills stay in the project" and "Version comparison"; `crew check` on Crew's repository reports no OpenSpec warning; a test with a linked skill folder where the system allows a link; all Check tests pass.
- [x] 2.3 Update `docs/openspec-upgrade.md` (the pin, the `--dry-run` preview, where 2.x keeps the skills, the custom profile that Crew needs) and `docs/how-to.md` (the same facts where a user sets up a repository). Change the role text that group 1 found out of date: the PM's archive step names `retire_capabilities: true` in the change's `.openspec.yaml` for a change that removes a capability's last requirement, and QA says "not verified" for a verify check it could not run (`reports/handoff-build-1.md`). Run the build. Verify: all Pester tests pass, `build.ps1 -Verify` passes, and no file under `roles/`, `skills/`, `templates/` or `docs/` except the roadmap names `/opsx:` as an OpenSpec command.

## 3. The opsx plugin

- [x] 3.1 In `scripts/build.ps1`, make `opsx/commands/<workflow>.md` from one table (design decision 4). Add `opsx/.claude-plugin/plugin.json` and the `opsx` entry in `.claude-plugin/marketplace.json`. Verify: a Build test checks the 12 files and their skill names; `build.ps1 -Verify` reports a hand edit of a command file.
- [x] 3.2 In `docs/how-to.md` and `README.md`, describe how to enable the `opsx` plugin, and what Codex users type instead. Run the build. Verify: all Pester tests pass and `build.ps1 -Verify` passes.

## 4. Close

- [ ] 4.1 Update `docs/roadmap.md`: mark step 4a done with the date and the user's approval. Verify: the Status table shows step 4a done, and the open question on project or global skills is in "Open questions".
