# Spec Delta

## ADDED Requirements

### Requirement: Policy problems

The check SHALL report these problems of the `policies` setting and the project's policy files: an error for a setting that is not a list of names; an error for a name that is not one of Crew's policies; an error for a listed policy whose file is missing, or whose front matter lacks `name` or `description`, or gives another `name` than the file's; and a warning for a policy file that the profile does not list.

#### Scenario: A name that Crew does not define
- **WHEN** a profile lists `"policies": ["reviews"]`
- **THEN** the check reports an error that names `reviews` and lists Crew's policies

#### Scenario: A listed policy with no file
- **WHEN** a profile lists `"policies": ["feedback"]` and the project has no `policies/feedback.md` beside the profile
- **THEN** the check reports an error that names the missing file

#### Scenario: A policy file with a wrong name in its front matter
- **WHEN** the project's `policies/feedback.md` has `name: comments` in its front matter
- **THEN** the check reports an error for that file

#### Scenario: A policy file that is not in use
- **WHEN** the project has `policies/close.md` beside the profile and the profile does not list `close`
- **THEN** the check reports a warning that says that the file is not in use, and how to turn it on

#### Scenario: A valid policy
- **WHEN** a profile lists `feedback` and the project's `policies/feedback.md` has `name: feedback` and a description
- **THEN** the check reports no problem for the policy

### Requirement: Settings of a replaced policy

The check SHALL report a warning for a setting that has no effect because the project replaces its policy and the project's file does not name the setting. The settings and their policies SHALL be: `review.groups` and `review.final` for `team`; `review.fixRounds` and `review.suggestions` for `triage`; `commits.pullRequestApproval` for `approvals`; `commits.flow`, `commits.ciCheck` and `commits.pullRequestSkill` for `delivery`.

#### Scenario: A setting that the project's file does not name
- **WHEN** a profile lists `triage` in `policies` and sets `review.suggestions`, and the project's `triage` file does not hold the text `review.suggestions`
- **THEN** the check reports a warning that says that the setting has no effect

#### Scenario: A setting that the project's file names
- **WHEN** a profile lists `delivery` in `policies` and sets `commits.flow`, and the project's `delivery` file holds the text `commits.flow`
- **THEN** the check reports no warning for the setting

### Requirement: Value checks follow the default policy

The check SHALL apply Crew's check of a setting's value only while Crew's default of that setting's policy is in force, and a check that joins two settings only while both policies are Crew's defaults. Under a replaced policy it SHALL still report a `review.groups` or `review.final` entry that is not a list, and an unknown key.

#### Scenario: A value that Crew's default would refuse
- **WHEN** a profile lists `triage` in `policies`, the project's `triage` file names `review.fixRounds`, and the profile sets `review.fixRounds` to 0
- **THEN** the check reports no error for the value

#### Scenario: Standing approval under a project's own delivery policy
- **WHEN** a profile lists `delivery` in `policies` and sets `commits.pullRequestApproval` to `standing` with no `commits.flow`
- **THEN** the check reports no error that asks for the `pull-request` flow

#### Scenario: No replaced policy
- **WHEN** a profile lists no policy and sets `review.fixRounds` to 0
- **THEN** the check reports the error for the value
### Requirement: Policies in overlay mode

In overlay mode, `crew check` SHALL take the project's policy files from the `policies/` folder of the overlay. It SHALL report an error when the checked checkout has an `.agents/policies/` folder, tracked or not, and the message SHALL say to move its files to the overlay. Without an overlay, it SHALL take the project's policy files from `.agents/policies/`.

#### Scenario: A policy in the overlay
- **WHEN** the overlay's profile lists `feedback` in `policies`, and `<overlay>/policies/feedback.md` has valid front matter
- **THEN** the check reports no problem for the policy

#### Scenario: A policy left in the checkout
- **WHEN** a checkout of a repository in overlay mode has `.agents/policies/feedback.md`
- **THEN** the check reports an error for `.agents/policies` that says to move the file to the overlay's `policies/` folder

#### Scenario: A repository without an overlay
- **WHEN** a repository with no `crew.overlay` lists `feedback` in `policies` and has `.agents/policies/feedback.md` with valid front matter
- **THEN** the check reports no problem for the policy
