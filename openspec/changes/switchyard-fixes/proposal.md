# Proposal

## Why

Switchyard moved to Crew in step 7 of the [roadmap](../../../docs/roadmap.md) (the roll-out) with two changes on 2026-12-21: `adopt-crew` and `show-author-avatars`. They showed four gaps in Crew's rules and templates, listed there as "Small changes, from Switchyard's adoption". The user asked for one change that fixes all four (2026-12-22), in place of one change for each. WorkLog, the last repository of step 7, then starts from the fixed kit.

## What Changes

- **A slow suite has its own entry in the profile.** "Commands" gets an optional "Slow suite" entry with its command, the role that runs it, and the reason. That role runs it once per review target. The developer does not run it. Today the developer runs every item of "Interface tests", so Switchyard's browser suite of 8 to 10 minutes would run in each developer run and again in QA (CMP-008 and ANALYSIS-001 of `adopt-crew`).
- **Tests run headless.** Agents run tests and checks with no visible window, and never take the user's focus. The user asked for this on 2026-12-22, because test runs sometimes open visible instances of the app. A check that cannot be headless goes in an optional "Visible checks" entry of the profile. Only QA runs those checks, together, and the PM asks the user first.
- **Required checks need no further approval.** When the user approves the work, the checks that the profile and the workflow require are approved too. The PM and the specialists run them without a question. A blocked check is reported, and never bypassed (CMP-017). Visible checks are the exception: they need the user's word.
- **Work while the user is away.** The user can name changes that the PM plans and builds in their place, for example overnight. The PM then approves the plan of those changes, records each choice that the user would notice, and shows the choices at gate B. Push, merge, archive and release still wait for the user.
- **The PM leaves no uncommitted records in the main checkout.** When it stops for the user, the PM has committed its records, or they are in the change's own worktree. In Switchyard, a new session took such a record for another session's work.
- **The example profile** is made again from Switchyard's profile after the adoption.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `profile`: the slow suite entry, the headless commands and the visible checks entry of the template.
- `roles`: who runs the slow suite; headless tests and visible checks; approval of required checks; work while the user is away, and the base of a change that is built on another one; the PM's uncommitted records.
- `ledger`: how a choice in the user's place is recorded.

## Non-goals

- The adoption in WorkLog (the rest of step 7) and the trial on the work machine (step 6).
- The other small changes in the roadmap: those from `overlay-mode`, `testResults.xml`, and F-1 and F-2 of `openspec-2`.
- An edit in Switchyard. Its profile already keeps the full browser suite apart, and stays valid. Renaming that entry and removing its local rule for required checks is a later change there. So is the move of its smoke test and real-window checks to "Visible checks". Until then its sessions do not see that entry.
- A headless form of Switchyard's smoke test. That is product code of Switchyard.
- A new setting or a new check in `crew check`. The rules are text that the roles read.

## Impact

- `roles/pm.md`, `roles/workflow.md`, `roles/contract.md`, `roles/developer.md`, `roles/qa.md`, `templates/profile.md`, `docs/profile-example.md`, `docs/ledger.md`, the generated copies in `plugin/` and `codex/`, and `docs/roadmap.md`.
- Existing profiles and ledgers stay valid. The ledger format stays at version 1.
