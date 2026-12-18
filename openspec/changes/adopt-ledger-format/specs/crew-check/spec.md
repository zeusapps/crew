# Spec Delta

## ADDED Requirements

### Requirement: Ledgers that need migration

`crew check` SHALL report a warning for each open change, a folder under `openspec/changes/` other than `archive/`, whose `reports/` folder holds files and whose `reports/ledger.md` is missing or not current (see the `ledger` capability). The warning SHALL name the change folder and the `crew migrate` command to run. It SHALL not look at archived changes.

#### Scenario: An open change with an older ledger
- **WHEN** a repository has `openspec/changes/stage-and-commit/reports/findings.md` and no `reports/ledger.md` in that change
- **THEN** the check reports a warning for that change with the `crew migrate` command, and exits with success if there are no errors

#### Scenario: A current ledger
- **WHEN** every open change has a current `reports/ledger.md`, or has no reports yet
- **THEN** the check reports no ledger problem

#### Scenario: Archived changes
- **WHEN** a change under `openspec/changes/archive/` has only `reports/findings.md`
- **THEN** the check reports nothing for it
