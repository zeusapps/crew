# Brief: switchyard-fixes

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\switchyard-fixes`
- Branch: `change/switchyard-fixes`
- Worktree: none: the main checkout
- Overlay: none
- Base commit: `6dc48c2`

## Goal

Fix the four gaps that Switchyard's adoption found in Crew: a slow test suite, the approval of required checks, work while the user is away, and uncommitted PM records. Also make headless tests the rule, as the user asked on 2026-12-22.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands, from `pwsh` at the repository root: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root, made before the first run
- Switchyard's records (read only): `D:\Code\ZeusApps.Git\openspec\changes\archive\2026-12-21-adopt-crew\`
- Review settings: final review by QA and the code analyzer, no group reviews; 2 fix rounds
- Models: defaults
- Add-ons on: none

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The rules of the roles | 1.1, 1.2 | `roles/`, generated files through the build |
| 2 | The ledger | 2.1 | `docs/ledger.md`, generated files through the build |
| 3 | The profile template and the example | 3.1, 3.2 | `templates/profile.md`, `docs/profile-example.md`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 6dc48c2 -Paths roles templates docs/ledger.md docs/profile-example.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's client settings

## Decisions every specialist needs

- Files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- Each rule is in one place. Role, workflow and template files name no project.
- Only QA runs the full Pester suite. Use `python` or `pwsh`, not `python3`.
- Delete any `testResults.xml` that a test run leaves.
