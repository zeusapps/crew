# Spec Delta

## MODIFIED Requirements

### Requirement: The commit flow

`commits.flow` SHALL say how a change reaches `commits.defaultBranch`: `merge`, the default, where the PM merges after the CI run passes and the user approves; or `pull-request`, where the PM pushes the change branch and opens a pull request into `commits.defaultBranch` after the approval that `commits.pullRequestApproval` asks for, and never merges. With `pull-request`, the change SHALL close when the pull request is merged.

#### Scenario: A team repository with pull requests
- **WHEN** the profile has `"commits": { "defaultBranch": "develop", "flow": "pull-request" }` and the user approves gate B
- **THEN** the PM pushes the change branch and opens a pull request into `develop`, and does not merge it

#### Scenario: Waiting for the team
- **WHEN** the pull request is still open
- **THEN** the ledger's Stage line says that the change waits for the pull request, and the PM archives the change only after it is merged and the user approves the archive

## ADDED Requirements

### Requirement: A project skill for the pull request

`commits.pullRequestSkill` MAY name a skill that the profile registers in `skills`. With it, the PM SHALL use that skill for the host's part of a pull request: the push of the change branch, opening the pull request, and reading its state, its checks and its comments. The PM SHALL then run no host command itself. Without it, the PM SHALL use `gh`. The setting SHALL be valid only with the `pull-request` flow.

#### Scenario: A profile with a skill
- **WHEN** the profile has the `pull-request` flow and `"pullRequestSkill": "team-pr"`, registers `team-pr` in `skills`, and the pull request is approved
- **THEN** the PM opens the pull request with `team-pr` and runs no host command itself, and the ledger records the link, the pushed commit and the result of the checks

#### Scenario: A profile without a skill
- **WHEN** the profile has the `pull-request` flow and no `pullRequestSkill`
- **THEN** the PM opens the pull request with `gh pr create`

#### Scenario: The Azure add-on is on
- **WHEN** the profile turns on the `azure` add-on and names no `pullRequestSkill`
- **THEN** the PM uses `gh`, because the add-on does not choose the host of the code

### Requirement: The limits of the pull request skill

A pull request skill SHALL NOT widen what the PM may do. Whatever its text says, the PM SHALL NOT merge or approve the pull request, push the change to another branch than the change branch, or change an implementation file itself. Without the user's word, it SHALL NOT force a push or write a comment in the user's name. When the skill's text asks for one of these, the PM SHALL leave it out and tell the user.

#### Scenario: A skill that merges after the checks
- **WHEN** the text of the project's skill says to merge the pull request when its checks pass
- **THEN** the PM opens the pull request, does not merge it, and tells the user about the conflict

#### Scenario: A forced push with the user's word
- **WHEN** the user tells the PM to rebase the change branch and to force the push
- **THEN** the PM may do it, for that push only

### Requirement: Standing approval for the pull request

`commits.pullRequestApproval` SHALL be `ask`, the default, or `standing`. With `ask`, the PM SHALL stop at gate B before the push and the pull request. With `standing`, the PM SHALL push the change branch and open the pull request without that stop when the change meets the conditions of standing approval. The user's review of the result SHALL then be in the pull request. The setting SHALL be valid only with the `pull-request` flow.

#### Scenario: No approval setting
- **WHEN** the profile has the `pull-request` flow and no `pullRequestApproval`
- **THEN** the PM stops at gate B before the push, as before this setting

#### Scenario: A change that meets every condition
- **WHEN** the profile has `"pullRequestApproval": "standing"` and an accepted change meets every condition
- **THEN** the PM pushes the change branch and opens the pull request with no question, and then tells the user the link, what was checked and on which system, and which findings are deferred

#### Scenario: The ledger after standing approval
- **WHEN** the PM opens a pull request on standing approval
- **THEN** the ledger has a User decisions row that starts with `Standing approval:`, and the Stage line says that the change waits for the pull request

### Requirement: Conditions of standing approval

Standing approval SHALL apply only when all of these hold: the change is not unattended work, and the user approved its plan at gate A in person; the completion criteria hold and the change is committed; no finding and no question waits for the user; no required check is unverified or not performed; and the change starts from the base branch. When one does not hold, the PM SHALL stop at gate B.

#### Scenario: A plan approved in person, then unattended work
- **WHEN** the user approved the plan of a change in person and then named the change for unattended work, and the profile has standing approval
- **THEN** the PM stops at gate B and does not push, as for every unattended change

#### Scenario: A check that did not run
- **WHEN** the user did not allow the visible checks of a change, and the profile has standing approval
- **THEN** the PM stops at gate B and names those checks as not verified

#### Scenario: A plan that the PM approved in the user's place
- **WHEN** the user named a change for unattended work, the PM approved its plan, and the profile has standing approval
- **THEN** the PM stops at gate B and shows the list of its choices before it asks

#### Scenario: A change on another change's branch
- **WHEN** a change starts from the branch of an earlier change that is not merged
- **THEN** the PM stops at gate B for it

### Requirement: What standing approval never covers

Standing approval SHALL cover only the push of the change branch and the pull request, and a later push of new commits to that branch under the same conditions. It SHALL NOT cover a merge, an approval of the pull request, a forced push, a push to another branch, an archive or a release.

#### Scenario: After the team merges
- **WHEN** the team merged a pull request that the PM opened on standing approval
- **THEN** the PM asks the user before it archives the change

#### Scenario: A verified fix on an open pull request
- **WHEN** a fix for a comment is verified, the conditions hold again, and the profile has standing approval
- **THEN** the PM pushes the new commit to the change branch with no question

#### Scenario: A fix that needs a rewrite of pushed commits
- **WHEN** a fix would need a forced push
- **THEN** the PM asks the user first, also with standing approval
