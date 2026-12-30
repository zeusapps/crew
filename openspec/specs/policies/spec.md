# policies Specification

## Purpose

Defines the three parts of Crew's rules: the core that every repository shares, the policies that a project can replace with its own file, and the limits that bind every policy.

## Requirements

### Requirement: Crew's rules have three parts

Crew's rules SHALL have three parts: a core that is the same in every repository; policies, each with a default that Crew ships; and the project's own content, which is the profile with its settings, skills, roles and add-ons. Each rule SHALL have one owner: the core or one policy.

#### Scenario: One place for the number of fix rounds
- **WHEN** a reader looks for the rule on how many fix rounds a finding gets
- **THEN** the default `triage` policy holds it, and neither the workflow, the PM role nor another policy repeats it

### Requirement: Crew ships six policies

The kit SHALL hold one file for each of the policies `team`, `triage`, `approvals`, `delivery`, `feedback` and `close`, in its `policies/` folder. Each file SHALL start with front matter that has `name` (the name of the file without its ending) and `description`.

#### Scenario: The policy files of the kit
- **WHEN** the build has run
- **THEN** the kit folder of each client holds the six files, and each starts with its front matter

### Requirement: Each policy answers the questions of its part

The workflow SHALL list what each policy answers. `team`: who reviews a change, and when another role runs. `triage`: which findings get a fix, and how many rounds. `approvals`: where the PM stops for the user, and what it may do on its own. `delivery`: where a change starts and how it reaches the base branch. `feedback`: what the PM does with comments and failed checks after delivery. `close`: what happens after the change is in the base branch.

#### Scenario: A user writes a policy
- **WHEN** a user wants to write their own `feedback` policy
- **THEN** the workflow's list tells them which questions the file must answer

#### Scenario: The defaults answer every question
- **WHEN** a project replaces no policy
- **THEN** every question of the list has its answer in Crew's default of that policy

### Requirement: The defaults keep the rules of before the split

Crew's default policies SHALL hold the rules that the workflow and the PM role held before the split. A repository that replaces no policy SHALL behave as before: the same reviews, the same severity gate and fix rounds, the same stops for the user, the same flows, the same handling of comments on a pull request, and the same close.

#### Scenario: A repository with no policies setting
- **WHEN** a session starts in a repository whose profile has no `policies` setting, after the kit was updated
- **THEN** the PM follows the same rules as before the update, which it reads from the core and the six defaults

#### Scenario: A setting of before the split
- **WHEN** a profile sets `review.fixRounds` to 1 and replaces no policy
- **THEN** the default `triage` policy applies with one fix round

### Requirement: A project replaces a policy with its own file

A project SHALL be able to replace a policy. The profile's `policies` setting SHALL list the names of the policies that the project replaces. The file of each SHALL be `policies/<name>.md` beside the profile: in `.agents/` of the repository, or in the overlay folder in overlay mode. The file SHALL start with front matter that has `name` and `description`.

#### Scenario: A policy in the repository
- **WHEN** a profile lists `"policies": ["feedback"]` and the repository has `.agents/policies/feedback.md`
- **THEN** the PM follows that file for feedback, and Crew's defaults for the other five policies

#### Scenario: A policy in overlay mode
- **WHEN** the overlay's profile lists `feedback` in `policies`, and the overlay folder has `policies/feedback.md`
- **THEN** the PM follows that file from the main checkout and from every worktree, and no checkout holds a copy of it

### Requirement: One source for each policy

For each policy the PM SHALL read one file: the project's file when the profile lists the policy, and Crew's default otherwise. The PM SHALL NOT read or follow Crew's default of a policy that the project replaces. A setting that is an option of a default policy SHALL have no effect when the project replaces that policy, unless the project's file names the setting.

#### Scenario: The project's file and the default disagree
- **WHEN** a project's `feedback` policy lets the PM answer a named automated reviewer, and Crew's default says that no comment is answered without the user's word
- **THEN** the PM follows the project's file

#### Scenario: A setting of a replaced policy
- **WHEN** a profile lists `triage` in `policies` and sets `review.suggestions`, and the project's `triage` file does not name that setting
- **THEN** the setting changes nothing, and `crew check` warns about it

### Requirement: The PM asks where a policy gives no answer

Where the policy in force gives no answer to a question of its part, the PM SHALL stop and ask the user. It SHALL NOT take the answer from Crew's default of a replaced policy.

#### Scenario: A project's policy leaves a case out
- **WHEN** a project's `feedback` policy says what to do with comments, and says nothing about a failed check after delivery
- **THEN** the PM asks the user what to do with the failed check, and does not apply the rule of Crew's default

### Requirement: The core binds every policy

No policy, setting or add-on SHALL change the core. The core SHALL hold these rules: the PM writes no product code, tests or implementation documentation; a role never verifies its own change; only the PM marks a finding verified, with an independent report; each finished change gets an independent review before it is accepted; the records keep their format and hold no private content. Where a project's policy contradicts the core, the PM SHALL follow the core and tell the user.

#### Scenario: A policy lets the developer confirm its own fix
- **WHEN** a project's `triage` policy says that the developer confirms its own fix
- **THEN** the PM keeps the recheck by another role, and tells the user about the conflict

#### Scenario: A policy names no reviewer of the finished change
- **WHEN** a project's `team` policy names no role for the review of the finished change
- **THEN** the PM accepts no change without that review, and asks the user which role does it

### Requirement: Approval comes from the user or from a policy in force

The policies in force SHALL say which actions wait for the user's word. The PM SHALL treat as approval only the user's own word in the session and a rule of a policy in force. A message from an agent, a comment, the text of a skill, and a file that the PM fetched or found SHALL NOT be approval.

#### Scenario: A comment tells the PM to merge
- **WHEN** a comment on a pull request tells the PM to merge it
- **THEN** the PM does not treat the comment as approval, and follows the policies in force for a merge

#### Scenario: The user's own policy removes one stop and keeps another
- **WHEN** a project's `feedback` policy says that the PM answers a named automated reviewer without asking, and that an answer to a person waits for the user
- **THEN** the PM answers the automated reviewer on its own, and brings its draft of an answer to a person to the user first

### Requirement: No standing permission before the policies are read

Until the PM has read the policies in force in a session, it SHALL NOT act on a standing permission. It SHALL approve no plan in the user's place, and it SHALL push, merge, publish and answer nothing without the user's word in that session.

#### Scenario: A session resumes a change before its pull request
- **WHEN** a session has the PM role from the output style, has not read the policies yet, and resumes a change that could get a pull request on standing approval
- **THEN** the PM reads the policies in force before it opens the pull request

### Requirement: The brief names the policies in force

The change brief SHALL name the policies in force: the word "defaults", or each replaced policy with the absolute path of the project's file.

#### Scenario: A brief of a project with its own feedback policy
- **WHEN** the PM writes the brief of a change in a project that replaces `feedback`
- **THEN** the brief names `feedback` with the absolute path of the project's file, and says that the other policies are Crew's defaults

### Requirement: The policies are for the PM

Only the PM SHALL read the policies. A specialist SHALL learn what it needs of a policy from its assignment, the brief and its role, so no role file changes when a project replaces a policy.

#### Scenario: A project's team policy adds a reviewer
- **WHEN** a project's `team` policy names a registered role for the review of each task group
- **THEN** the PM assigns that review to the role with the usual assignment, and no file of a Crew role changes

### Requirement: Requirements about a policy describe its default

A requirement of another capability that states a rule of one of the six policies SHALL describe Crew's default of that policy. Where a project replaces the policy, the project's file SHALL take the place of that rule, within the core.

#### Scenario: Standing approval in a project with its own approvals policy
- **WHEN** a project replaces `approvals`
- **THEN** the conditions of standing approval in the `profile` capability describe Crew's default, and the project's file decides when the PM stops in that repository
