# Proposal

## Why

This change delivers step 4a of the [roadmap](../../../docs/roadmap.md), "OpenSpec 2": Crew moves from OpenSpec 1.13.1 to the current release, 2.4.1, before the pilot. The release notes from 1.13.2 to 2.4.1 show three changes that affect Crew:

- OpenSpec 2.0 keeps one copy of its skills in `.agents/skills/`, and gives Claude Code a link or a copy in `.claude/skills/`. It removes the `/opsx:*` slash commands. The user likes the `/opsx:` prefix and asked to keep it (2026-12-20).
- From 1.14.1, `openspec validate --strict` fails on a requirement over 500 characters. Under 2.4.1, six of Crew's nine main specs fail: eight requirements are too long.
- A new install gets only the "core" profile: propose, explore, apply, update, sync and archive. Crew's workflow also uses verify, which only the "custom" profile installs. This machine uses "custom" with all 12 workflows.

The user approved the CLI upgrade on this machine (2026-12-20). The PM installed 2.4.1 during planning, so that the plan is checked under the new rules.

## What Changes

**Group 1: OpenSpec update in Crew**

- Preview and run `openspec update` in Crew's repository. Its skills move to `.agents/skills/`; `.claude/skills/` gets links or copies; the old `.claude/commands/opsx/` files go. `openspec/config.yaml` records `skillsScope: project`, the user's decision of 2026-12-20: skills stay at the project level.
- Compare the skills that Crew's workflow uses before and after, and change Crew's rules where they need it.

**Group 2: pin, check and documents**

- The pin moves to 2.4.1.
- `crew check` warns when a repository lacks one of the six OpenSpec skills that Crew's workflow uses, or when its `openspec/config.yaml` does not say `skillsScope: project`. It ignores the new `openspec` router skill in its name checks.
- `docs/openspec-upgrade.md` and `docs/how-to.md` describe the 2.x setup: where the skills are, the profile that Crew needs, and the `--dry-run` preview.

**Group 3: the `opsx` plugin**

- A second plugin in Crew's marketplace, `opsx`, with 12 commands that each run the matching `openspec-*` skill: `/opsx:propose`, `/opsx:apply` and so on. Claude Code only; Codex keeps `$openspec-propose` and the new `$openspec` router.

**Specs**

- The eight long requirements are split into shorter ones, with their scenarios kept. The text does not change in meaning.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `openspec-versions`: the pin is 2.4.1; the procedure previews the update; `crew check` checks the workflow skills that Crew uses.
- `distribution`: the `opsx` plugin; the PM output style requirement is split out.
- `crew-check`, `addons`, `review-settings`, `roles`, `ledger`: long requirements split, with no change of meaning, apart from the skill warning in `crew-check`.

## Non-goals

- Global OpenSpec skills. The user decided on 2026-12-20: "let's put skills on the project level". This change installs no global skills.
- Updating Switchyard, WorkLog or Bell Tower. Each gets its own commit later; Switchyard at the pilot (step 5). Until then `crew check` warns in each of them.
- Presets and lifecycle actions (2.3, 2.4). Presets may suit Crew later; the roadmap records the idea.
- Step 5 and every later step; the two small changes in the roadmap.

## Impact

- Generated OpenSpec files in Crew's repository: `.agents/skills/`, `.claude/skills/`, `.claude/commands/opsx/` (removed), `openspec/config.yaml`.
- Sources: `openspec-version.txt`, `scripts/crew.ps1`, `scripts/build.ps1`, `.claude-plugin/marketplace.json`, `opsx/` (new), `docs/openspec-upgrade.md`, `docs/how-to.md`, `README.md`, the tests, and any role or skill text that group 1 finds out of date.
- The generated files in `plugin/`, `codex/` and `opsx/`.
- The CLI on this machine is already 2.4.1. The other repositories still have 1.13.1 skills; they run against the 2.4.1 CLI until each is updated. QA checks that the commands those skills call still work.
