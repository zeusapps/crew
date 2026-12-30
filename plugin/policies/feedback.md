---
name: feedback
description: What the PM does with a comment, a failed check and a conflict after delivery, and whom it may answer
---

# Feedback

## Answering comments

- Never write, answer or resolve a comment in the user's name without the user's word.

## A failed check

In both flows a red run is a finding of the change: triage it, fix it within the change, or report an unrelated failure to the user as a decision. Do not retry until green or merge around it.

## Comments on an open pull request

- You do not watch the pull request. While it is open, read its state, its checks and its new comments each time you resume the change. With nothing new and no failed check, say so and start no run.
- A comment that asks for a change is a finding of the change. Give it the next `PR-` ID, with the link of the comment as its source, and set its severity and blocking disposition at triage. A conflict with the base branch is a finding of the change too.
- A clear fix inside the agreed scope goes to the developer, whatever its severity: the severity gate of the `triage` policy does not apply to a finding from a comment, because a person asked for the change. A comment that would change agreed behavior or scope, a comment that you would decline, and a question to the author wait for the user: give your recommendation and, where an answer is needed, a draft of it.
- QA rechecks the fix before you push it, because a person reported the finding. Push it only after the finding is verified. The fix rounds of the `triage` policy apply as to any other finding.
- The fix is a new commit on the change branch.
- Push the fix when the `approvals` policy allows it.
