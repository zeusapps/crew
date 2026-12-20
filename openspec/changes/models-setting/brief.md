# Brief: models-setting

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\models-setting`
- Branch: `change/models-setting`
- Base commit: <the plan commit, set at gate A>

## Goal

A `models` setting in the profile: the model and effort of each role in Claude Code, and whether the PM may override them. Before the Bell Tower pilot (step 5).

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Windows only on this machine.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder: `D:\Code\ZeusApps.Crew\plugin`. This session does not load the plugin.
- Review settings: the defaults (QA and the code analyzer; 2 fix rounds). Models: the role defaults. Add-ons on: none.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | Rules and templates | 1.1 | `roles/workflow.md`, `roles/pm.md`, `templates/brief.md`, `templates/profile.md`, `docs/profile-example.md`, `docs/how-to.md`, generated files through the build |
| 2 | The checks | 2.1 | `scripts/crew.ps1`, `tests/Check.Tests.ps1`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline <base commit> -Paths roles templates docs/how-to.md docs/profile-example.md scripts tests plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's Claude Code or Codex settings. Never run `install.ps1` without `-TargetHome` set to a temporary folder.

## Decisions every specialist needs

- Generated files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- `python3` can hang on this machine; use `pwsh` or `python`.
- Delete any `testResults.xml` that a test run leaves at the repository root.
