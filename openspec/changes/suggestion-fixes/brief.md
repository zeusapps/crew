# Brief: suggestion-fixes

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\suggestion-fixes`
- Branch: `change/suggestion-fixes`
- Worktree: none: the main checkout
- Overlay: none
- Base commit: `47badd2`. Other planned changes touch the same files. Before the first assignment, the PM brings this branch onto the base branch and writes the new base commit here.

## Goal

A project can let the PM have small findings outside the severity gate fixed, in the code that the change itself adds, in one round with a recheck. The default stays that every such finding is deferred.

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
| 2 | The rules | 2.1-2.3 | `roles/workflow.md`, `roles/bug-hunter.md`, `templates/profile.md`, generated files through the build |
| 3 | The documents | 3.1 | `docs/how-to.md`, generated files through the build |

The PM does group 4.

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline <base commit> -Paths scripts tests roles templates docs/how-to.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's client settings

## Decisions every specialist needs

- Files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- The entry is `review.suggestions`, with the values `defer` (the default) and `fix-small`. The severity gate does not change.
- The report templates get no new field.
- The rules of this change are text for the PM. Only the value check of `crew check` has tests.
- Only QA runs the full Pester suite. Use `python` or `pwsh`, not `python3`.
- Delete any `testResults.xml` that a test run leaves.
