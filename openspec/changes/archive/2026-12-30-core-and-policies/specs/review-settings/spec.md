# Spec Delta

## MODIFIED Requirements

### Requirement: The base reviews each change once at least

Every change SHALL get an independent review of its finished target before it is accepted. The review SHALL cover the agreed scenarios and the hygiene of the files that Git would commit. No policy, setting or add-on SHALL remove it. Under Crew's default `team` policy the reviewer is QA, so the `final` review list SHALL always name QA.

#### Scenario: A profile with no final QA review
- **WHEN** a profile sets `review.final` to an empty list or to `["code-analyzer"]`, and the project does not replace the `team` policy
- **THEN** `crew check` reports an error, and the PM adds QA to the final review and tells the user about the conflict

#### Scenario: A project's team policy names another reviewer
- **WHEN** a project replaces `team`, and its file names a registered role for the review of the finished change
- **THEN** the PM assigns that review to the role, and asks it for the scenarios and for the hygiene of the files that Git would commit
