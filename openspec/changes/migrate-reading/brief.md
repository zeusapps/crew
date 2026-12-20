# Brief: migrate-reading

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\migrate-reading`
- Branch: `change/migrate-reading`
- Base commit: <the plan commit, set at gate A>

## Goal

`crew migrate` reads the older run states and finding statuses of Bell Tower and WorkLog correctly, and prints its "Not read" items in a fixed order. A small change before the pilot of step 5.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Windows only on this machine.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder: `D:\Code\ZeusApps.Crew\plugin`. This session does not load the plugin.
- Review settings: the defaults (QA and the code analyzer; 2 fix rounds). Add-ons on: none.
- Real older ledgers, read only: `D:\Code\ZeusApps.BellTower\openspec\changes\<name>\reports\findings.md` for `reassert-session-background`, `release-0-2-2`, `share-state-file-reads`; `D:\Code\ZeusApps.WorkLog\openspec\changes\extract-dashboard-shell\reports\findings.md`. Never change anything in those repositories; copy a change folder to a temporary folder outside every repository before `crew migrate` runs on it.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | Reading older ledgers | 1.1-1.2 | `scripts/crew.ps1`, `tests/Migrate.Tests.ps1`, `docs/ledger.md`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline <base commit> -Paths scripts tests docs/ledger.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder or in another repository. Never run `install.ps1` without `-TargetHome` set to a temporary folder.

## Decisions every specialist needs

- Generated files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- `python3` can hang on this machine; use `pwsh` or `python`.
- Delete any `testResults.xml` that a test run leaves at the repository root.
