# Proposal

## Why

A review of this repository's history on 2026-12-22 found no secrets. It did find records that quote the user and give private context about the user's work and habits. Two rules cause this: the role contract tells every writer to keep the user's words exact, and the hygiene rules do not name private context.

This is a small change outside the numbered steps of the [roadmap](../../../docs/roadmap.md). It changes the shared decision under "Communication" there.

## What Changes

- **Decisions are paraphrased.** A record gives what the user decided, its scope and limits, and the project reason when a later reader needs it. It does not quote the user.
- **Private context is filtered.** Records leave out personal remarks and details about the user's employer, team, private projects and habits. When such a detail affects the design, the record states it as a general requirement.
- **Permission for unattended work is paraphrased too.** The record keeps every named change, permission and limit. The PM asks before the user leaves when the meaning is not clear.
- **QA reads for quotes and private context** in the text that a change adds. A pattern search cannot find them. The PM reads its own records in the same way before it commits them.

Code, commands, quoted errors, and text that the user gives as product content stay exact.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `roles`: the user's words are no longer kept exact; how decisions and permissions are recorded; private context in the hygiene rules and in QA's check.
- `ledger`: the row that allows unattended work holds a paraphrase, not the user's own words; the PM may redact any hygiene finding in older text.

## Non-goals

- A cleanup of existing records, in the current files or in the Git history. That is a separate decision of the user.
- The repository's visibility and license, as requirements of this change. The user decided both separately at gate B; the license files are a separate commit on the same branch.
- An automatic check in `crew check`. The rule needs a reader.
- A change to `crew migrate`. It keeps the text of an older ledger as it is.
- The later steps of the roadmap: the trial of overlay mode (step 6) and the adoption in WorkLog (step 7).

## Impact

- `roles/contract.md`, `roles/workflow.md`, `roles/pm.md`, `roles/qa.md`, `templates/qa-report.md`, `docs/ledger.md`, the generated copies in `plugin/` and `codex/`, and `docs/roadmap.md`.
- Existing ledgers stay valid. The ledger format stays at version 1.
