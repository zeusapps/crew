# Brief: exact-voice-images

Every assignment names this file. Where an assignment differs from the brief, the assignment wins.

## Change

- Change root: `D:\Code\ZeusApps.Crew\openspec\changes\exact-voice-images`
- Branch: `change/exact-voice-images`
- Worktree: none: the main checkout
- Overlay: none
- Base commit: `0058b16`

## Goal

When the PM's voice explains a thing with an image, the image is exact, on every machine with a voice file. The how-to says how to write a voice file that gives good explanations.

## Read first

- Profile: none. Crew's own repository has no `.agents/profile.md`. Commands, from `pwsh` at the repository root: `pwsh -File scripts/build.ps1`, `pwsh -File scripts/build.ps1 -Verify`, `Invoke-Pester -Path tests`.
- Skill: OpenSpec apply, `.claude/skills/openspec-apply-change/SKILL.md`
- Planning files: `proposal.md`, `design.md`, `specs/`, `tasks.md` in the change root
- Ledger: `reports/ledger.md` in the change root, made before the first run
- Review settings: final review by QA and the code analyzer, together with the one group; 2 fix rounds
- Models: defaults
- Add-ons on: none

## Task groups

| Group | Code area | Task IDs | Permitted paths |
| --- | --- | --- | --- |
| 1 | The voice rule and its how-to | 1.1, 1.2 | `roles/pm.md`, `docs/how-to.md`, generated files through the build |

Review identity of every run: `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline 0058b16 -Paths roles docs/how-to.md plugin codex`

## Writes that no specialist makes

- Planning files, this brief, task checkboxes and `reports/ledger.md`
- `docs/roadmap.md`, `openspec/specs/`
- Reports that another role owns
- Anything in the home folder, in another repository, or in this machine's client settings

## Decisions every specialist needs

- Files under `plugin/` and `codex/` change only through `scripts/build.ps1`.
- No specialist reads a file in `~/crew-extras/`. The kit holds no text of a machine's voice file.
- The rule in `roles/pm.md` has no example. The one example is in the how-to, as design decision 4 gives it.
- Only QA runs the full Pester suite. Use `python` or `pwsh`, not `python3`.
- Delete any `testResults.xml` that a test run leaves.
