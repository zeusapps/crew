# Brief: paraphrase-decisions

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\paraphrase-decisions`
- Branch: `change/paraphrase-decisions`
- Worktree: none: the main checkout
- Overlay: none
- Base commit: `e034623`

## Goal

Record user decisions as a filtered paraphrase, not as quotes. Keep scope and limits. Keep private context out of new records.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands, from `pwsh` at the repository root: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root, made before the first run
- Review settings: final review by QA and the code analyzer, no group reviews; 2 fix rounds
- Models: defaults
- Add-ons on: none

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 and 2 | The rules of the roles, and the ledger | 1.1 to 1.3, 2.1 | `roles/`, `templates/qa-report.md`, `docs/ledger.md`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline e034623 -Paths roles templates docs/ledger.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's client settings

## Decisions every specialist needs

- Files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- Each rule is in one place. Role, workflow and template files name no project.
- Existing records stay as they are. The new rule covers new text only, this change's records included.
- Only QA runs the full Pester suite. Use `python` or `pwsh`, not `python3`.
- Delete any `testResults.xml` that a test run leaves.
