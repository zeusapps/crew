# Proposal

## Why

Crew's workflow still uses the `findings.md` ledger that step 1 copied from Switchyard. That file has no single place to resume from, keeps gates and the user's instructions in different places, and does not record how each agent run ended. Step 2 of the [roadmap](../../../docs/roadmap.md) makes the [ledger format](../../../docs/ledger.md) the kit's ledger, with a template and workflow rules.

Crew is installed once for each machine. When a new kit version changes the ledger, every repository on the machine gets the new instructions at the same time, also a repository with a change in progress. So the kit needs a safe way to bring an older ledger to the current format. The instructions must not carry the names and rules of older formats. *(Decided by the user on 2026-12-18.)*

## What Changes

- **BREAKING:** the ledger of a change is `reports/ledger.md`. The template `templates/findings.md` becomes `templates/ledger.md` in the sections of the ledger format: Now, Current orchestrator, User decisions, Runs, Findings, History, Follow-ups and Completion.
- The first line of a ledger is its format version: `Ledger format: 1`. The template holds the current version. The instructions name no older format and no older file name.
- The workflow and the PM role use the new sections: a Runs row before each run starts, a Now block rewritten at each change of state, user decisions in one dated log, open findings first, follow-ups at closing. The Now block replaces `handoff.md`.
- The workflow has one general rule for older ledgers: when `reports/ledger.md` is missing or its first line is not the template's first line, the PM runs `crew migrate` before it does any other work in the change.
- New `crew migrate <change folder>` converts an older ledger once and loses nothing: it copies the old text word for word under "Before format 1", fills the sections it can read with confidence, and marks run data it cannot rebuild as "not recorded". It renames the file with `git mv` when the file is tracked. The PM then completes the Now block and the user decisions from the old text.
- `crew check` reports each open change whose ledger needs migration.
- `docs/ledger.md` becomes version 1, no longer "proposed". The roadmap's open question about the file name gets its answer.

## Capabilities

### New Capabilities

- `ledger`: the ledger file, its format version, its sections and their rules, and the migration of an older ledger

### Modified Capabilities

- `crew-check`: a new kind of problem, an open change whose ledger needs migration

## Non-goals

- Shorter hand-backs, the change brief, the usage stop and the `crew usage` script: step 3. This change adds the outcome `stopped: usage limit`, but not the rule that stops the work.
- The bug hunter's `BUG-` findings in use: step 4. The format already reserves the prefix.
- The move to OpenSpec 2: step 4a.
- Migrating the open changes in Switchyard, WorkLog and Bell Tower: steps 5 and 7. They do not use Crew yet. This change tests `crew migrate` on read-only copies of their ledgers only.
- Change state outside the repository: step 6 (overlay mode).
- A ledger script for routine edits: after the pilot.

## Impact

- Changed sources: `roles/workflow.md`, `roles/pm.md`, `roles/developer.md`, `templates/findings.md` (renamed to `templates/ledger.md`), `scripts/crew.ps1`, `docs/how-to.md`, `docs/ledger.md`, `docs/roadmap.md`, and the generated files in `plugin/` and `codex/`.
- New tests in `tests/` for `crew migrate` and the new check.
- Archived changes keep their `findings.md`. `crew check` and `crew migrate` look only at open changes.
- This change itself starts with a ledger in the new format.
