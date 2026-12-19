# Design

## Context

See `proposal.md` for why. The code that changes is in `scripts/crew.ps1`: the status table `$FindingGroups` and the `switch` in the Findings part of `Invoke-Migrate`, and the first-line comparison in `Invoke-Migrate` and in `Test-Ledgers`. `Get-KitTemplateLines` already turns CRLF into LF, and `Get-FirstLine` splits on `\r?\n`, so no line that these functions return ends in `\r`.

## Goals / Non-Goals

**Goals:**

- Each of the two rules has one place in the script.
- The tests show that the output does not change.

**Non-Goals:**

- Splitting `Invoke-Migrate` into one function for each older format. That waits for format 2 (ANALYSIS-022).

## Decisions

### 1. One status table with five slots

One table maps each known status to a slot: `reported`, `assigned`, `awaiting-verification` and `awaiting-user-decision` are 0 (open), `deferred` is 1, `verified` is 2, `dismissed` is 3, and `duplicate` is 4. The count line uses the slot. The sort group is `[Math]::Min(slot, 2)`, so verified, dismissed and duplicate findings still sort together, in their original order, after the deferred ones. An unknown status gets slot 0 and is still listed as "counted as open".

Alternative: keep the group table and derive the count from it. A group does not tell verified, dismissed and duplicate apart, so the count needs the finer table. The finer table gives the group, not the reverse.

### 2. One helper for "is the ledger current"

A helper takes the change's `reports` folder and returns the ledger's first line (or `$null`) and whether that line equals the first line of the kit's ledger template. `Invoke-Migrate` and `Test-Ledgers` both call it. The three `TrimEnd("`r")` calls go away.

`Invoke-Migrate` still checks that the template's first line looks like `Ledger format: <n>` and reads the number from it, because only migrate needs the number. The helper does not do that check, so `crew check` does not start to fail on a broken template where it does not fail today.

The developer picks the helper's name and return shape. Its comparison stays case-sensitive (`-ceq`), as it is now.

### 3. The test before the refactor

The new Migrate test makes an older ledger with one finding for each of the eight known statuses and one unknown status. It checks the count line and the order of the IDs. It must pass on the code before decision 1, so the developer writes and runs it first.

### 4. Removing the repeated Check test

The loop test "treats every role and template that the build makes as a shadowed name" writes a project template for each file in `templates/`, `ledger.md` included, and checks each error. The removed test checked the same error for `ledger.md` alone. Exit code 1 for a shadowed template is still checked by "reports a template that uses a Crew name".

### Claude Code and Codex

The build copies `scripts/crew.ps1` into both kits. The change is the same in both clients, and `build.ps1 -Verify` shows that the copies are current.

## Risks / Trade-offs

- [A refactor changes the output with no error] → The existing Migrate and Check tests stay unchanged, apart from the one removed test. The new status test runs on the old code and on the new code.
- [The helper hides migrate's version check] → Decision 2 keeps that check in migrate.
