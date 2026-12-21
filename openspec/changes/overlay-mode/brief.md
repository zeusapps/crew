# Brief: overlay-mode

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\overlay-mode`
- Branch: `change/overlay-mode`
- Worktree: none: the main checkout
- Base commit: `f5ae8cd`

## Goal

Overlay mode: Crew works in a team repository with nothing of its own committed. State lives in `~/agent-work/<name>/` (profile and an OpenSpec store with no Git); `crew overlay` sets up each checkout; changes reach `develop` by pull request.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`, from `pwsh` at the repository root. Windows only on this machine; scripts must also run on macOS.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Kit folder: `D:\Code\ZeusApps.Crew\plugin`
- Review settings: final review by QA and the code analyzer, no group reviews; 2 fix rounds. Models: the role defaults. Add-ons on: none.

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The overlay command | 1.1 | `scripts/crew.ps1`, `tests/Overlay.Tests.ps1`, generated files through the build |
| 2 | The check | 2.1 | `scripts/crew.ps1`, `tests/Check.Tests.ps1`, generated files through the build |
| 3 | The rules and documents | 3.1 | `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `README.md`, generated files through the build |
| Fixes | Findings of the final review | QA-001, QA-002, ANALYSIS-001 to 005, 007 | The paths of groups 1 to 3, `tests/Overlay.Tests.ps1`, `docs/ledger.md`, `docs/openspec-upgrade.md` |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline f5ae8cd -Paths roles templates docs/how-to.md docs/ledger.md docs/openspec-upgrade.md README.md scripts tests plugin codex` (the two `docs/` files were added for the fix round; Build 1 to QA 1 used the list without them)

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the real home folder (`~/agent-work`, `~/.claude`, `~/.codex`, `~/.crew`), in OpenSpec's real configuration (`%APPDATA%\openspec`) or store registry (`%LOCALAPPDATA%\openspec`), in another repository, or in this machine's Claude Code or Codex settings. Tests and trials use temporary folders, `-OverlayRoot` in a temporary folder, and both `XDG_CONFIG_HOME` and `XDG_DATA_HOME` set to temporary folders (the store registry follows `XDG_DATA_HOME`); `tests/Overlay.Tests.ps1` shows how. Never run `install.ps1` without `-TargetHome` set to a temporary folder.

## Decisions every specialist needs

- Generated files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- `crew overlay` never changes a tracked file, the repository's `.gitignore` or a commit; it writes only the overlay folder, `.git/config` (local), `.git/info/exclude` and the hidden client files of the checkout.
- In the final review, only QA runs the full Pester suite. The code analyzer runs targeted tests only.
- `python3` can hang on this machine; use `pwsh` or `python`.
- Delete any `testResults.xml` that a test run leaves at the repository root.
