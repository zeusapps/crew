# Brief: core-and-policies

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\.worktrees\core-and-policies\openspec\changes\core-and-policies`
- Branch: `change/core-and-policies`
- Worktree: `D:\Code\ZeusApps.Crew\.worktrees\core-and-policies`. Every read, write and command of a specialist is inside this folder. The folder above it, `D:\Code\ZeusApps.Crew`, is the main checkout: sessions on this machine read the kit from it, so no specialist reads or writes the same file there
- Overlay: none
- Base commit: `50ad97c`, the change commit of `overlay-setup`, which starts from `main` at `236a524`. Both changes touch the same script, tests and how-to, and `overlay-setup` is not merged yet, so this branch starts from its finished branch. This change merges only after `overlay-setup`

## Goal

Crew's rules split into a core that is the same in every repository, six policies with a default that Crew ships and that a project can replace with its own file, and the project's own content. A repository that replaces nothing behaves as before.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands, from `pwsh` at the root of the worktree: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root. "The move" in `design.md` says where each text goes
- Ledger: `reports/ledger.md` in the change root
- Review settings: defaults. QA and the code analyzer review the finished change, together with the groups; 2 fix rounds
- Models: defaults
- Add-ons on: none

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The build and the check | 1.1-1.3 | `policies/` (the six files, with front matter and heading only), `scripts/build.ps1`, `scripts/crew.ps1`, `tests/Build.Tests.ps1`, `tests/Check.Tests.ps1`, `tests/Overlay.Tests.ps1`, generated files through the build |
| 2 | The core section, `team` and `triage` | 2.1-2.3 | `roles/workflow.md`, `policies/team.md`, `policies/triage.md`, generated files through the build |
| 3 | The other four policies, the PM role and the skill | 3.1-3.5 | `roles/workflow.md`, `roles/pm.md`, `policies/approvals.md`, `policies/delivery.md`, `policies/feedback.md`, `policies/close.md`, `skills/pm.claude.md`, `skills/pm.codex.md`, `skills/pm.shared.md`; `tests/Build.Tests.ps1` for the one test of the reading list in both skills; pointers only in the other files of `roles/`, in `templates/`, `addons/`, `docs/ledger.md` and `docs/how-to.md`; generated files through the build |
| 4 | The templates and the documents | 4.1-4.3 | `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `README.md`, generated files through the build |

The PM does group 5.

A fix run writes the paths of the groups whose findings it has. Fix 1 also writes `roles/pm-output-style.md`, for ANALYSIS-012.

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 50ad97c -Paths scripts tests roles skills templates addons policies docs/how-to.md docs/ledger.md README.md plugin codex`. The script refuses a path that does not exist, so until task 1.1 has made `policies/`, run it without that path

## Writes that no specialist makes

- Planning files, task checkboxes and `reports/ledger.md`
- Reports and screenshots that another role owns
- `docs/roadmap.md`
- Any file of the main checkout

## Decisions every specialist needs

- A moved sentence keeps its words. The only changes are a pointer to a section that moved and the rewordings that "The move" names. The developer lists every sentence that it changed or dropped, with the reason.
- Each rule has one owner: the core or one policy. A policy names another policy by its name, never by a file path.
- No role file of a specialist gets a rule from a policy.
- The six policy names are `team`, `triage`, `approvals`, `delivery`, `feedback` and `close`.
