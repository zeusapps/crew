# Proposal

## Why

The code analyzer of step 2 found three small duplications in `crew.ps1` and its tests (ANALYSIS-023, 024 and 025 in step 2's `analysis-002.md`). Today each copy agrees with the other, so nothing is broken. But ledger format 2 will need a third reader of the ledger's first line and may add finding statuses. If that work starts with two copies of each rule, one copy can change without the other, with no error. The [roadmap](../../../docs/roadmap.md) lists this cleanup as a small change from the reviews of step 2, to be done before any ledger format 2. It belongs to no numbered step.

## What Changes

- `crew migrate` has one table of finding statuses. Today it has two: one table sorts the findings (open, deferred, closed), and a `switch` statement counts them (open, deferred, verified, dismissed, duplicate). (ANALYSIS-023)
- `crew migrate` and `crew check` use one helper to decide "is this ledger current". Today each has its own copy of the rule. The three `TrimEnd("`r")` calls that do nothing go away. (ANALYSIS-024)
- The Check test "treats ledger as a reserved template name" is removed. The loop test over all of the kit's templates already checks `ledger`. (ANALYSIS-025)
- A new Migrate test sets the counts and the order for each known finding status. It is written first and passes on the code as it is now, so it guards the refactor. Today no test has a `dismissed` or a `duplicate` finding.

No output, exit code or file that `crew` writes changes.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

None. No behavior changes, so the change has no spec deltas (`skip_specs: true`).

## Non-goals

- Ledger format 2 and its converter. ANALYSIS-022 (one converter from each older format to the current one) stays a note for that work.
- ANALYSIS-026 (the resume order in two places). It is a documentation change, not a `crew.ps1` change.
- Step 3 (lighter context) and every later step.

## Impact

- Changed sources: `scripts/crew.ps1`, `tests/Check.Tests.ps1`, `tests/Migrate.Tests.ps1`, and the generated copies of `crew.ps1` in `plugin/bin/` and `codex/crew/bin/`.
- `docs/roadmap.md`: the cleanup is marked done.
- Both clients run the same `crew.ps1`, so Claude Code and Codex get the change together.
