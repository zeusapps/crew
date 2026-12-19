# crew-check Specification

## Purpose
Defines `crew check`, which reports where a repository breaks Crew's open-closed rules, so that a project's extensions stay inside them.

## Requirements

### Requirement: Check a repository

`crew check <repository>` SHALL read the repository and report each problem with its kind, the file, and what to do. It SHALL change no file. It SHALL exit with an error when it finds an error, and with success when it finds only warnings or nothing.

#### Scenario: A clean repository
- **WHEN** the repository has a valid profile, registered extensions and no shadowed names
- **THEN** the check reports no problem and exits with success

#### Scenario: Read-only
- **WHEN** the check runs
- **THEN** `git status` of the repository is the same before and after

### Requirement: Kinds of problems

The check SHALL report these problems:

- an error for a project role, skill or template whose name a Crew one already uses, or that uses the `crew` prefix;
- an error for a role in the project's Claude Code or Codex agent folders that the profile does not register;
- an error for a profile setting that Crew does not define;
- an error for a missing profile, or a profile without a required section;
- a warning when OpenSpec versions differ (see the `openspec-versions` capability).

#### Scenario: Shadowed name
- **WHEN** a project has `.claude/agents/developer.md` or `.codex/agents/crew-qa.toml`
- **THEN** the check reports an error for that file

#### Scenario: Switchyard before the pilot
- **WHEN** the check runs on Switchyard as it is at commit `07aa7ec`
- **THEN** it reports Switchyard's own developer, QA and code-analyzer files, its three report and ledger templates, and the missing profile, which is expected until the pilot step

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
