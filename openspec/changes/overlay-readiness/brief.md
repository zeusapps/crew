# Brief: overlay-readiness

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\overlay-readiness`
- Branch: `change/overlay-readiness`
- Worktree: none: the main checkout
- Overlay: none
- Base commit: `47badd2`

## Goal

A team repository can be set up in overlay mode with one complete place for its content, the overlay folder. `crew check` shows an unfilled profile and an `agent` setting. Records may use the names that the repository already holds.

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
| 2 | The check and the overlay command | 2.1-2.5 | `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`, generated files through the build |
| 3 | The rules | 3.1-3.4 | `roles/workflow.md`, `roles/contract.md`, `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md`, `roles/bug-hunter.md`, `skills/pm.shared.md`, `templates/profile.md`, generated files through the build |
| 4 | The documents | 4.1, 4.2 | `docs/how-to.md`, `README.md`, generated files through the build |

The PM does groups 1 and 5.

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 47badd2 -Paths scripts tests roles skills templates docs/how-to.md README.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's client settings

## Decisions every specialist needs

- Files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- A test never reads or writes the user's home folder, OpenSpec configuration or Claude Code settings. It points the home variables at a temporary folder, as `tests/Overlay.Tests.ps1` does.
- `crew overlay` keeps its stop for an OpenSpec version other than the pin. Only the message changes.
- The warning for `agent` does not depend on the trial. The how-to entry does: its assignment gives the result.
- Only QA runs the full Pester suite. Use `python` or `pwsh`, not `python3`.
- Delete any `testResults.xml` that a test run leaves.
