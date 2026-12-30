---
name: close
description: "What happens after the change is in the base branch: the archive, the follow-ups, the status"
---

# Close

## The archive

- After the change is in the base branch, archive it when the `approvals` policy allows it.
- At the archive step, use `openspec-archive-change`. When the change removes the last requirement of a capability, put `retire_capabilities: true` in the change's `.openspec.yaml` first. Without it, the archive does not delete that capability's spec.

## The follow-ups

Before archiving, give each deferred finding a row in Follow-ups with where it went.

## The status

After the change is merged and archived, update the roadmap status, where there is a roadmap.
