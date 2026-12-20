# Proposal

## Why

This change delivers step 4 of the [roadmap](../../../docs/roadmap.md). The roadmap planned it as "Bug hunter and cloud access", built into the kit. On 2026-12-20 the user changed the plan: "Not every product needs azure connection. Not every product needs countless reviews and reworks. Not every product should have extra subagents." Crew becomes a small base with a set of extra rules that the user configures and extends. The user also asked for "a way to override the default core rules": who reviews what, when, and how often. Azure is an add-on.

Today every task group gets a QA review and a code analysis, every change gets both again at the end, and each finding gets up to two fix rounds. A small product pays for all of it.

## What Changes

**Group 1: review settings and add-ons, in the role text**

- The base stays the same for every project: the PM loop and the gates, the developer, the role contract, the ledger, OpenSpec, and at least one independent review of each change before gate B.
- A new, optional `review` setting in the profile overrides the base's defaults:
  - `groups`: the roles that review each task group. The default is QA and the code analyzer.
  - `final`: the roles that review the finished change. The default is QA and the code analyzer. It always names QA.
  - `fixRounds`: the number of fix rounds for each finding before the PM asks the user. The default is 2.
- A new setting, `addons`, replaces `optionalRoles`. It lists the add-ons that are on. An add-on is a folder with one file, `addon.md`: a short description, the roles that read it, an optional role that it turns on, an optional profile section that it needs, and its rules. Crew's add-ons are in the kit's `addons/` folder. A project's own add-ons are in `.agents/addons/`.
- The PM reads each add-on that is on. The brief names, for each role, the add-on files that the role reads, and the review settings of the change. An add-on adds rules and never relaxes one. When an add-on is off, no agent reads it.
- A registered project role no longer has `reviewTier`. The `review` setting names it where it reviews.

**Group 2: the scripts**

- `crew check` reads the `review` and `addons` settings. It reports an add-on that the profile lists and no folder holds, an add-on whose profile section is missing, a review role that is not known or not on, a `final` list without QA, a `fixRounds` value that is not a whole number from 1 to 5, a project add-on with a Crew name, and the old keys `optionalRoles` and `reviewTier` with what to use instead.
- The build copies `addons/` into the Claude Code plugin and the Codex kit folder. The install script already copies the whole kit folder.

**Group 3: the bug hunter add-on**

- A new role, the bug hunter, in both clients. It looks for how the code can break outside the agreed scenarios. Each finding needs a concrete trigger: a path that a real use or a real failure can reach. A risk with no trigger is a note in the report, not a finding. It suggests how to prevent each break, within the profile's "Scope of robustness".
- A report template for it, with `BUG-` finding IDs.
- The add-on `addons/bug-hunter/addon.md` turns the role on. The `review` setting says where it reviews.

**Group 4: the Azure add-on**

- The add-on `addons/azure/addon.md`, with the cloud access rules of the roadmap. The profile's "Azure" section names the subscriptions and resource groups in scope, and the roles that may run `az`.
- Reading is routine. Any command that changes a resource needs the user's approval, through the PM. No agent runs a command that prints secrets, unless the user asks. Output goes into a committed file only when it is short and has no secrets or personal data.

## Capabilities

### New Capabilities

- `addons`: what an add-on is, where it lives, how a project turns it on, and how its rules reach the roles. It includes Crew's two add-ons.
- `review-settings`: the base's review defaults and the profile setting that overrides them.

### Modified Capabilities

- `profile`: the settings `addons` and `review` replace `optionalRoles`; a project role has no `reviewTier`.
- `crew-check`: the new problems for add-ons and review settings.
- `roles`: the bug hunter as an optional role; the brief names add-ons and review settings.
- `distribution`: the bug hunter agent in both clients, and the `addons/` folder in the kit.

## Non-goals

- A live trial of `az` against a real subscription. The Azure add-on is checked with fixtures. A live trial waits until a project that uses the kit needs Azure.
- Machine add-ons in `~/crew-extras/` or `~/agent-work/`. They belong to step 6, overlay mode, where the profile also lives outside the repository.
- Settings for other base rules, for example the severity gate or the four-agent limit. This change gives settings only for what the user named: who reviews, when, and how often.
- Step 4a (OpenSpec 2) and every later step, and the fixed order of the "Not read" items of `crew migrate`.

## Impact

- Changed sources: `roles/workflow.md`, `roles/pm.md`, `roles/contract.md`, `roles/bug-hunter.md` (new), `templates/profile.md`, `templates/brief.md`, `templates/bug-hunt-report.md` (new), `addons/` (new), `docs/profile-example.md`, `docs/how-to.md`, `README.md`, `scripts/crew.ps1`, `scripts/build.ps1`, and the tests in `tests/`.
- The generated files in `plugin/` and `codex/`.
- A profile with `optionalRoles` or `reviewTier` fails `crew check` until it is changed. No profile is in use yet: the pilot is step 5.
- The ledger format does not change. The Runs table already names the role of each run.
- Both clients get the same role text and add-ons. The bug hunter is a Claude Code agent and a Codex role.
