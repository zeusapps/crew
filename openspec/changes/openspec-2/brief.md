# Brief: openspec-2

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\openspec-2`
- Branch: `change/openspec-2`
- Base commit: `4f71ccc`

## Goal

Move Crew from OpenSpec 1.13.1 to 2.4.1, keep `/opsx:` commands through a small Claude Code plugin, and check the OpenSpec skills that Crew's workflow needs. Roadmap step 4a.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Product rules: `docs/roadmap.md`. Windows only on this machine; macOS is not available.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder (`{{crew}}`, `${CLAUDE_PLUGIN_ROOT}`): `D:\Code\ZeusApps.Crew\plugin`. This session does not load the plugin.
- Review settings: the defaults (QA and the code analyzer; 2 fix rounds). Add-ons on: none.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | OpenSpec update in Crew | 1.1-1.2 | `.agents/skills/`, `.claude/skills/`, `.claude/commands/opsx/`, `openspec/config.yaml`, other files that `openspec update` writes in the repository |
| 2 | Pin, check and documents | 2.1-2.3 | `openspec-version.txt`, `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `docs/openspec-upgrade.md`, `docs/how-to.md`, `roles/`, `skills/`, `templates/`, generated files through the build |
| 3 | The opsx plugin, and ANALYSIS-021 | 3.1-3.2 | `scripts/build.ps1`, `tests/Build.Tests.ps1`, `scripts/crew.ps1` and `tests/Check.Tests.ps1` (ANALYSIS-021 only), `opsx/`, `.claude-plugin/marketplace.json`, `docs/how-to.md`, `README.md`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline <base commit> -Paths .agents .claude/skills .claude/commands openspec/config.yaml openspec-version.txt roles skills templates scripts tests docs/how-to.md docs/openspec-upgrade.md README.md .claude-plugin plugin codex`

Group 3 runs add `opsx` once it exists.

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/` (the archive writes them)
- Reports that another role owns
- Anything in the home folder. Never run `openspec init --scope global`, and never run `install.ps1` without `-TargetHome` set to a temporary folder.

## Decisions every specialist needs

- Generated files under `plugin/`, `codex/` and `opsx/commands/` change only through `scripts/build.ps1`.
- The OpenSpec CLI on this machine is already 2.4.1. Do not install another version.
- `python3` can hang on this machine; use `pwsh` or `python`.
