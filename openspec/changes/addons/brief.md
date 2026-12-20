# Brief: addons

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\addons`
- Branch: `change/addons`
- Base commit: `f3af746` (the plan)

## Goal

Split Crew into a base, review settings that a profile can override, and add-ons that a project turns on. Ship two add-ons: the bug hunter and Azure. Roadmap step 4, as the user changed it on 2026-12-20.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Product rules: `docs/roadmap.md`. Windows only on this machine; macOS is not available.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder (`{{crew}}`, `${CLAUDE_PLUGIN_ROOT}`): `D:\Code\ZeusApps.Crew\plugin`. This session does not load the plugin.
- Review settings: the defaults (QA and the code analyzer for groups and the final target; 2 fix rounds). Add-ons on: none.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | Role text for review settings and add-ons | 1.1-1.5 | `roles/workflow.md`, `roles/pm.md`, `roles/contract.md`, `roles/qa.md`, `roles/pm-output-style.md`, `templates/qa-report.md`, `templates/brief.md`, `templates/ledger.md`, `templates/profile.md`, `docs/profile-example.md`, `docs/ledger.md`, `docs/how-to.md`, `README.md`, generated files through the build |
| 2 | Crew's add-ons | 2.1-2.4 | `roles/bug-hunter.md`, `templates/bug-hunt-report.md`, `addons/`, `scripts/crew.ps1` (the Crew names only), `docs/how-to.md`, generated files through the build |
| 3 | The scripts | 3.1-3.4 | `scripts/`, `tests/`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f3af746 -Paths roles templates addons scripts tests docs/how-to.md docs/profile-example.md docs/ledger.md README.md plugin codex`

Group 1 runs leave out `addons`: the script refuses a path that does not exist, and group 2 creates it.

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`
- Reports that another role owns

## Decisions every specialist needs

- Generated files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- No profile is in use yet, so the old keys `optionalRoles` and `reviewTier` get no migration, only a clear error.
- `python3` can hang on this machine; use `pwsh` or `python`.
