# Brief: pilot-fixes

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\pilot-fixes`
- Branch: `change/pilot-fixes`
- Base commit: `debd80b`

## Goal

Fix the small gaps that the Bell Tower pilot found in Crew's rules, templates, script and setup documents, and make worktrees and a base branch other than `main` normal cases.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Windows only on this machine.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder: `D:\Code\ZeusApps.Crew\plugin`. This session does not load the plugin.
- Pilot records (read only): `D:\Code\ZeusApps.BellTower\openspec\changes\archive\2026-12-21-adopt-crew\` and `D:\Code\ZeusApps.BellTower\openspec\changes\archive\2026-12-21-silence-alert-on-navigation\`
- Review settings: final review by QA and the code analyzer, no group reviews; 2 fix rounds. Models: the role defaults. Add-ons on: none.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The PM's rules | 1.1, 1.2 | `roles/pm.md`, `roles/workflow.md`, generated files through the build |
| 2 | The templates | 2.1 | `templates/profile.md`, `templates/brief.md`, `docs/profile-example.md`, generated files through the build |
| 3 | The ledger and the checks | 3.1 | `templates/ledger.md`, `docs/ledger.md`, `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `tests/Check.Tests.ps1`, generated files through the build |
| 4 | The setup documents | 4.1 | `README.md`, `docs/how-to.md` |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline debd80b -Paths roles templates docs/how-to.md docs/ledger.md docs/profile-example.md README.md scripts tests plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository (Bell Tower is read only), or in this machine's Claude Code or Codex settings. Never run `install.ps1` without `-TargetHome` set to a temporary folder.

## Decisions every specialist needs

- Generated files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- Each rule is written in one place. The PM role owns what to work on and when to stop; the workflow owns assignment, worktrees and commits.
- In the final review, only QA runs the full Pester suite. The code analyzer runs targeted tests only.
- `python3` can hang on this machine; use `pwsh` or `python`.
- Delete any `testResults.xml` that a test run leaves at the repository root.
