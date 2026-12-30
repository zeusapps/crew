# Brief: pull-request-delivery

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\pull-request-delivery`
- Branch: `change/pull-request-delivery`
- Worktree: none: the main checkout
- Overlay: none
- Base commit: `3664dba`, the change commit of `overlay-readiness` on its branch. This change starts from that branch, because the user asked for all three changes before the next gate. It merges only after `overlay-readiness`.

## Goal

A project can name a skill that does the host's part of a pull request, and can move the user's review of the result into the pull request. Comments on an open pull request go through the developer and QA. The PM never merges.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands, from `pwsh` at the repository root: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Review settings: defaults. QA and the code analyzer review the finished change, together with the groups; 2 fix rounds
- Models: defaults
- Add-ons on: none

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The check | 1.1 | `scripts/crew.ps1`, `tests/Check.Tests.ps1`, generated files through the build |
| 2 | The rules | 2.1-2.4 | `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `docs/ledger.md`, generated files through the build |
| 3 | The documents | 3.1 | `docs/how-to.md`, generated files through the build |

The PM does group 4.

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 3664dba -Paths scripts tests roles templates docs/ledger.md docs/how-to.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's client settings

## Decisions every specialist needs

- Files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- The two entries are `commits.pullRequestSkill` and `commits.pullRequestApproval` (`ask` or `standing`). There is no entry for a skill after the merge.
- The base names one host tool, `gh`, as the default. No rule names `az repos`.
- No rule lets the PM merge or approve a pull request. A forced push and an answer to a comment need the user's word.
- The rules of this change are text for the PM. No test opens a pull request or contacts a host.
- Only QA runs the full Pester suite. Use `python` or `pwsh`, not `python3`.
- Delete any `testResults.xml` that a test run leaves.
