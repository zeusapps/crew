# Brief: lighter-context

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\lighter-context`
- Branch: `change/lighter-context`
- Base commit: `5d4ac1b` (the plan)

## Goal

Make assignments and hand-backs short, keep the shared checkout safe, let the profile decide on screenshots, cover every failed report write, give Claude Code roles a turn limit, and let a machine give the PM a voice and the roles names. Roadmap step 3.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Product rules: `docs/roadmap.md`. Windows only on this machine; macOS is not available.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder (`{{crew}}`, `${CLAUDE_PLUGIN_ROOT}`): `D:\Code\ZeusApps.Crew\plugin`. This session does not load the plugin.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | Role and workflow text | 1.1-1.7 | `roles/`, `templates/`, `scripts/crew.ps1`, `tests/`, `docs/how-to.md`, `docs/profile-example.md`, `docs/ledger.md`, generated files through the build |
| 2 | Turn limits | 2.1-2.2 | `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md`, `scripts/build.ps1`, `tests/Build.Tests.ps1`, `docs/how-to.md`, generated files through the build |
| 3 | Local extras | 3.1-3.2 | `roles/pm.md`, `docs/how-to.md`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 5d4ac1b -Paths roles templates scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`
- Reports that another role owns

## Decisions every specialist needs

- Generated files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- `python3` can hang on this machine; use `pwsh` or `python`.
