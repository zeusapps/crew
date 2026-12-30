# Brief: overlay-setup

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\.worktrees\overlay-setup\openspec\changes\overlay-setup`
- Branch: `change/overlay-setup`
- Worktree: `D:\Code\ZeusApps.Crew\.worktrees\overlay-setup`. Every read, write and command of a specialist is inside this folder. The folder above it, `D:\Code\ZeusApps.Crew`, is the main checkout: sessions on this machine read the kit from it, so no specialist reads or writes the same file there
- Overlay: none
- Base commit: `236a524`

## Goal

`crew overlay` leaves no edit by hand in a new checkout of a team repository: it turns off an `agent` of the user's own Claude Code settings for the checkout, and it fills the base branch of a new profile from the repository's default branch.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands, from `pwsh` at the root of the worktree: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Review settings: defaults. QA and the code analyzer review the finished change, together with the groups; 2 fix rounds
- Models: defaults
- Add-ons on: none

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The overlay command and the check | 1.1-1.4 | `scripts/crew.ps1`, `tests/Overlay.Tests.ps1`, `tests/Check.Tests.ps1`, generated files through the build |
| 2 | The how-to | 2.1-2.2 | `docs/how-to.md`, generated files through the build |

The PM does group 3.

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 236a524 -Paths scripts tests templates docs/how-to.md plugin codex`

## Writes that no specialist makes

- Planning files, task checkboxes and `reports/ledger.md`
- Reports and screenshots that another role owns
- `docs/roadmap.md`
- Any file of the main checkout
- Any Claude Code settings file of the user or of this repository. Every test and every check by hand uses a scratch repository and a temporary home folder, as `tests/Overlay.Tests.ps1` does

## Decisions every specialist needs

- The command acts on the user's own `agent` only. A key in the checkout's local file, or in the repository's `.claude/settings.json`, stays.
- The base branch comes from `origin/HEAD` of the local repository. No command calls a remote.
- A profile that exists never changes.
