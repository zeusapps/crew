---
name: team
description: Who reviews a task group and the finished change, and when another role runs
---

# Team

## The `review` setting

The profile's settings may hold `"review": { "groups": [...], "final": [...] }`. Each of these two entries is optional, and a missing one has the default that is written here.

- `review.groups`: the roles that review each finished task group. Default: `qa` and `code-analyzer`. An empty list means no review of the groups: the final review covers them. A group that changes only tests, scripts, configuration or documentation gets one light QA review, limited to correctness and safety, when `groups` names `qa`. It gets no review when `groups` does not name `qa`.
- `review.final`: the roles that review the finished change. This is the target that you accept. Default: `qa` and `code-analyzer`. The list always names `qa`, which gives the independent evidence for verify and the hygiene check for the commit. A profile that leaves `qa` out, or gives an empty list, conflicts with this policy: add `qa` and tell the user.

A role in `groups` or `final` is `qa`, `code-analyzer`, the role of an add-on that is on, or a role that the profile registers. The developer is not a reviewer. You may still review small groups together with the final target.
