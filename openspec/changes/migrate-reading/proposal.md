# Proposal

## Why

Bell Tower is the pilot of step 5 (the user's choice, 2026-12-20). Its three open changes have older ledgers, and a dry run of `crew migrate` on copies of them, and of WorkLog's open change, read some values wrongly:

- A finding status with added words counted as open: `duplicate of ANALYSIS-040`, `duplicate of ANALYSIS-001`, `deferred (known limitation in design.md)`.
- Nearly every Bell Tower run state became `not recorded`, though the text says what happened: `returned (done: ...)`, `returned (partial: ...)`, `returned (blocked: ...)`, `cancelled: never started ...`. WorkLog uses `accepted; ...`, `partial returned; ...`, `returned partial; ...` and `... handed off; ...`.
- The order of the "was not found" items in the "Not read" line changes between runs (QA-001 of `crew-ps1-cleanup`, a small change in the roadmap).

The PM could correct each ledger by hand, but the pilot should show the tool working, and Switchyard and WorkLog follow.

## What Changes

- `crew migrate` reads a finding status by its first word when the full text is not a known status, writes that status in the new row, and lists each status it shortened.
- `crew migrate` reads an older run state by the words that say its outcome: a run that is still reserved, assigned or running stays `running`; `partial` or `blocked` gives `partial`; `returned`, `accepted` or `handed off` gives `handed off`; `cancelled` gives `stopped: PM`. Any other state stays `not recorded` and is listed, as today.
- The "Not read" items come out in a fixed order.

## Capabilities

### Modified Capabilities

- `ledger`: how a migration reads older run states and finding statuses, and the order of its "Not read" line.

## Non-goals

- Changes to older ledgers in any repository. The migration runs in step 5, in Bell Tower's own change.
- Stale `reserved` and `assigned` runs in a finished change (WorkLog): the older ledger says so, and `running` is what the migration must write. The PM checks each `running` run on resume, as the ledger format already says.
- Step 5 itself.

## Impact

- `scripts/crew.ps1` (the migration tables and their reading), `tests/Migrate.Tests.ps1`, `docs/ledger.md` (the migration paragraph), the generated copies.
