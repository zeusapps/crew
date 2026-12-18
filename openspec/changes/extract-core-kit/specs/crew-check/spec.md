# Spec Delta

## Purpose

Defines `crew check`, which reports where a repository breaks Crew's open-closed rules, so that a project's extensions stay inside them.

## ADDED Requirements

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
- an error for a registered project role whose instructions do not refer to the role contract;
- an error for a profile setting that Crew does not define;
- an error for a missing profile, or a profile without a required section;
- a warning when OpenSpec versions differ (see the `openspec-versions` capability).

#### Scenario: Shadowed name
- **WHEN** a project has `.claude/agents/developer.md` or `.codex/agents/crew-qa.toml`
- **THEN** the check reports an error for that file

#### Scenario: Switchyard before the pilot
- **WHEN** the check runs on Switchyard as it is at commit `07aa7ec`
- **THEN** it reports Switchyard's own developer, QA and code-analyzer files and the missing profile, which is expected until the pilot step
