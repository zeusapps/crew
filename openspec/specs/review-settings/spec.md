# review-settings Specification

## Purpose
Defines the base's review defaults and the profile setting that overrides who reviews, when, and how many fix rounds a finding gets.

## Requirements

### Requirement: The base reviews each change once at least

Every change SHALL get an independent review of its finished target before it is accepted. The review SHALL cover the agreed scenarios and the hygiene of the files that Git would commit. No policy, setting or add-on SHALL remove it. Under Crew's default `team` policy the reviewer is QA, so the `final` review list SHALL always name QA.

#### Scenario: A profile with no final QA review
- **WHEN** a profile sets `review.final` to an empty list or to `["code-analyzer"]`, and the project does not replace the `team` policy
- **THEN** `crew check` reports an error, and the PM adds QA to the final review and tells the user about the conflict

#### Scenario: A project's team policy names another reviewer
- **WHEN** a project replaces `team`, and its file names a registered role for the review of the finished change
- **THEN** the PM assigns that review to the role, and asks it for the scenarios and for the hygiene of the files that Git would commit

### Requirement: Review defaults that the profile can override

The profile's settings MAY hold a `review` object with the entries `groups`, `final`, `fixRounds` and `suggestions`. Each entry SHALL be optional, and a missing entry SHALL have its default: `groups` is QA and the code analyzer, `final` is QA and the code analyzer, `fixRounds` is 2, and `suggestions` is `defer`. The workflow SHALL write each default once, next to its setting name.

#### Scenario: No review setting
- **WHEN** a profile has no `review` key
- **THEN** each task group and the finished change get a QA review and a code analysis, and a finding gets at most two fix rounds

#### Scenario: A small product
- **WHEN** a profile sets `"review": { "groups": [], "final": ["qa"], "fixRounds": 1 }`
- **THEN** the task groups get no review, the finished change gets one QA review, and after one failed fix round on a finding the PM asks the user

#### Scenario: A light review of documentation
- **WHEN** a task group changes only documentation and `groups` names QA
- **THEN** the group gets a light QA review only

#### Scenario: A fix is rechecked by its finder
- **WHEN** the developer fixes a finding that the code analyzer reported, and `groups` is empty
- **THEN** the code analyzer rechecks the fix

#### Scenario: No suggestions entry
- **WHEN** a profile's `review` setting has no `suggestions` entry
- **THEN** the PM records every suggestion as deferred, with no fix unless the user asks

### Requirement: The PM follows the review settings

The PM SHALL assign reviews of each finished task group to the roles in `groups`, and of the finished change to the roles in `final`. A role in either list SHALL be QA, the code analyzer, the role of an add-on that is on, or a role that the profile registers. After `fixRounds` failed fix rounds on one finding, the PM SHALL stop and ask the user.

#### Scenario: A registered reviewer in the final review
- **WHEN** a profile registers the role `security-reviewer` and sets `"final": ["qa", "security-reviewer"]`
- **THEN** the PM assigns the finished change to QA and to `security-reviewer`

### Requirement: Small findings outside the gate can be fixed

With `review.suggestions` `fix-small`, the PM MAY assign a finding that the severity gate leaves out to the developer when all of these hold: it is about code that the change adds or rewrites; its fix is small, needs no choice of behavior or architecture, and stays inside the permitted paths; and it changes no agreed behavior. With `defer`, the PM SHALL record such a finding as deferred, with no fix unless the user asks.

#### Scenario: A third copy of a rule
- **WHEN** the entry is `fix-small`, and the code analyzer reports as a suggestion that the change adds a third copy of a rule that already has two copies
- **THEN** the PM assigns the removal of the new copy to the developer, and a merge of the two older copies stays deferred

#### Scenario: A suggestion about older code
- **WHEN** the entry is `fix-small`, and a suggestion is about code that the change does not add or rewrite
- **THEN** the PM records it as deferred

#### Scenario: A warning outside the gate
- **WHEN** the entry is `fix-small`, and a `warning` that breaks no agreed acceptance or safety meets every condition
- **THEN** the PM may assign it in the same way as a suggestion

#### Scenario: A fix that needs a design choice
- **WHEN** the entry is `fix-small`, and the fix of a suggestion needs a choice between two structures
- **THEN** the PM records it as deferred

#### Scenario: A gated finding with the entry on
- **WHEN** the entry is `fix-small`, and a reviewer reports a `critical` finding
- **THEN** the finding gets fix rounds as with `defer`, and `fixRounds` applies to it

### Requirement: One round for a fix outside the gate

A finding that the PM assigns under `fix-small` SHALL get one fix round, together with the gated fixes of the same target when there are any. The role that reported it SHALL recheck it, and `fixRounds` SHALL NOT apply to it. When the developer hands it back as not small, or its fix fails the recheck, the finding SHALL be deferred with the reason. A fix that failed its recheck SHALL be taken out of the code first.

#### Scenario: Together with a gated fix
- **WHEN** one target has a gated finding and a small suggestion that the PM chose
- **THEN** one developer run holds both fixes, and the recheck names both IDs

#### Scenario: No gated fix
- **WHEN** a target has no gated finding and three small suggestions that the PM chose
- **THEN** one developer run holds all three, and each reporter rechecks its own once

#### Scenario: Not small after all
- **WHEN** the developer hands a chosen suggestion back because its fix needs a design choice
- **THEN** the PM records it as deferred with that reason, and starts no second run for it

#### Scenario: A fix that fails its recheck
- **WHEN** the recheck of a suggestion's fix fails
- **THEN** the developer restores the code of before that fix, the reporter confirms it, the finding is deferred, and the PM starts no second attempt

#### Scenario: A recheck of such a fix
- **WHEN** a reviewer rechecks the fix of a suggestion
- **THEN** it checks the named IDs and regression, and raises no new suggestion

### Requirement: The developer and the other reviewers of a fix outside the gate

The assignment of a finding under `fix-small` SHALL name it as optional, and SHALL say that the developer may hand it back as not small or as wrong. The fix changes the review target, so the rule for a later implementation change SHALL apply: each other review of that target runs again for what the fix touched, or the PM records why its coverage carries forward.

#### Scenario: The developer learns that it may hand the finding back
- **WHEN** the PM assigns a small suggestion under `fix-small`
- **THEN** the assignment names the finding as optional, and says that the developer may hand it back

#### Scenario: A fix after the QA report
- **WHEN** a small finding of the code analyzer is fixed in the finished change after QA reported
- **THEN** QA reviews what the fix touched, or the PM records why QA's coverage carries forward

### Requirement: A failed fix outside the gate can be taken out

Before a developer run that holds a fix under `fix-small`, the PM SHALL save a copy of every file with uncommitted changes outside the repository. A restore SHALL put back only what the failed fix changed, from that copy. When the restore fails its recheck, or the failed fix broke agreed behavior, that SHALL be a gated finding with its own ID, and the restore SHALL be its first fix round.

#### Scenario: A copy before the run
- **WHEN** the PM assigns a small suggestion under `fix-small`
- **THEN** it saves a copy of the files with uncommitted changes outside the repository before the developer run starts

#### Scenario: A failed small fix beside a gated fix
- **WHEN** one run fixed a gated finding and a small suggestion in the same file, and only the recheck of the suggestion fails
- **THEN** the developer puts back what the fix of the suggestion changed, from the copy, and the gated fix stays

#### Scenario: A restore that the reporter cannot confirm
- **WHEN** the reporter finds that the code after the restore is not the code of the copy
- **THEN** the PM records a gated finding with a new ID, counts the restore as its first fix round, and `fixRounds` applies to it
