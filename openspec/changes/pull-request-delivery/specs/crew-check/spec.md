# Spec Delta

## MODIFIED Requirements

### Requirement: Commit flow problems

`crew check` SHALL report an error when `commits.flow` is a value other than `merge` or `pull-request`. It SHALL report an error when `commits.pullRequestSkill` is not the name of a skill that the profile registers, when `commits.pullRequestApproval` is a value other than `ask` or `standing`, and when either of them is set while `commits.flow` is not `pull-request`.

#### Scenario: A typing error
- **WHEN** the profile has `"flow": "pullrequest"`
- **THEN** the check reports an error that lists the allowed values

#### Scenario: A skill that is not registered
- **WHEN** the profile has `"pullRequestSkill": "team-pr"` and its `skills` list has no `team-pr`
- **THEN** the check reports an error that says to register the skill or remove the entry

#### Scenario: Standing approval with the merge flow
- **WHEN** the profile has `"pullRequestApproval": "standing"` and no `flow`, or the flow `merge`
- **THEN** the check reports an error that says the entry needs the `pull-request` flow

#### Scenario: An unknown approval value
- **WHEN** the profile has `"pullRequestApproval": "always"`
- **THEN** the check reports an error that lists `ask` and `standing`

#### Scenario: Both entries with the pull-request flow
- **WHEN** the profile has the `pull-request` flow, a registered `pullRequestSkill` and `"pullRequestApproval": "standing"`
- **THEN** the check reports no problem for them
