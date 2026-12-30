# Brief: <change>

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: <absolute path of the change folder>
- Branch: <branch name>
- Worktree: <absolute path of the worktree, or "none: the main checkout">
- Overlay: <absolute path of the overlay folder, or "none">
- Base commit: <a commit of the base branch>

## Goal

<At most three lines: what the change does and why.>

## Read first

- Profile: <absolute path of the project's profile>
- Skill: <name and path of the skill that started the work, or none>
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root
- Review settings: <the `groups` and `final` roles and `fixRounds`, or "defaults">
- Policies: <"defaults", or each replaced policy with the absolute path of the project's file and then that the others are Crew's defaults>
- Models: <the roles with their models and efforts, and `overrides`, or "defaults">
- Add-ons on: <for each: name, absolute path of `addon.md`, readers; or "none">

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| <1> | <area> | <IDs> | <paths> |

Review identity of every run: `<pwsh -NoProfile -File <kit folder>/bin/review-identity.ps1 -Baseline <commit> -Paths <paths>>`

## Writes that no specialist makes

- Planning files, task checkboxes and `reports/ledger.md`
- Reports and screenshots that another role owns
- <Other paths, if any>

## Decisions every specialist needs

- <A decision from the plan that affects all groups, or none>
