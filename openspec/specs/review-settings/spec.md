# review-settings Specification

## Purpose
Defines the base's review defaults and the profile setting that overrides who reviews, when, and how many fix rounds a finding gets.

## Requirements

### Requirement: The base reviews each change once at least

Every change SHALL get an independent QA review of its finished target before gate B. No setting or add-on SHALL remove it, so the `final` review list SHALL always name QA.

#### Scenario: A profile with no final QA review
- **WHEN** a profile sets `review.final` to an empty list or to `["code-analyzer"]`
- **THEN** `crew check` reports an error, and the PM adds QA to the final review and tells the user about the conflict

### Requirement: Review defaults that the profile can override

The profile's settings MAY hold a `review` object with the entries `groups`, `final` and `fixRounds`. Each entry SHALL be optional, and a missing entry SHALL have its default: `groups` is QA and the code analyzer, `final` is QA and the code analyzer, and `fixRounds` is 2. The workflow SHALL write each default once, next to its setting name.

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

### Requirement: The PM follows the review settings

The PM SHALL assign reviews of each finished task group to the roles in `groups`, and of the finished change to the roles in `final`. A role in either list SHALL be QA, the code analyzer, the role of an add-on that is on, or a role that the profile registers. After `fixRounds` failed fix rounds on one finding, the PM SHALL stop and ask the user.

#### Scenario: A registered reviewer in the final review
- **WHEN** a profile registers the role `security-reviewer` and sets `"final": ["qa", "security-reviewer"]`
- **THEN** the PM assigns the finished change to QA and to `security-reviewer`
