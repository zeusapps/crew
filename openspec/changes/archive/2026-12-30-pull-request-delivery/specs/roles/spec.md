# Spec Delta

## MODIFIED Requirements

### Requirement: The PM checks a commit before the push

Before each push, also one that standing approval covers, the PM SHALL compare what each new commit holds with what it meant to commit, for example with `git show --stat`, and fix a wrong commit before the push.

#### Scenario: A commit that misses a file
- **WHEN** a commit of the PM holds less than the PM meant to commit
- **THEN** the PM adds a commit with the missing part, and pushes only after the check passes

#### Scenario: A push on standing approval
- **WHEN** the profile has standing approval for the pull request and the PM is about to push with no question
- **THEN** the PM makes the same comparison first

## ADDED Requirements

### Requirement: Comments on an open pull request are findings

While a pull request of a change is open, the PM SHALL read its state, its checks and its new comments each time it resumes the change. A comment that asks for a change SHALL become a finding of the change, with a `PR-` ID and the link of the comment. Its fix SHALL go to the developer, and QA SHALL recheck it before the push. The PM SHALL NOT answer or resolve a comment in the user's place.

#### Scenario: A reviewer asks for a small change
- **WHEN** a comment asks for a rename in code that the change added
- **THEN** the PM records it as `PR-001` with the comment's link, assigns it to the developer, has QA recheck it, and commits the fix as a new commit on the change branch

#### Scenario: A comment that changes the agreed behavior
- **WHEN** a comment asks for behavior that the plan does not hold
- **THEN** the PM assigns nothing, and asks the user with a recommendation and a draft of an answer

#### Scenario: The push of a fix without standing approval
- **WHEN** a fix for a comment is verified and the profile's approval setting is `ask`
- **THEN** the PM asks the user before it pushes the fix

#### Scenario: Nothing new on the pull request
- **WHEN** the PM resumes a change that waits for its pull request, and the pull request is open with no new comment and no failed check
- **THEN** the PM says so and starts no run

### Requirement: The PM reads the pull request text before it opens it

Before the PM opens a pull request or changes its title or description, it SHALL read that text for secrets, quotes of the user and private context, as part of its hygiene search. In overlay mode the text SHALL name no file of the store, no report and no finding ID.

#### Scenario: A description in overlay mode
- **WHEN** the PM writes the description of a pull request for a repository in overlay mode
- **THEN** the description gives the change and its checks in plain words, and names no ledger, no report and no finding ID

#### Scenario: A remark of the user in the description
- **WHEN** the draft of a description holds a personal remark of the user
- **THEN** the PM takes it out before it opens the pull request
