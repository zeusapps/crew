---
name: approvals
description: What the user approves, what the PM may do on its own, what it may decide while the user is away, and when else it stops
---

# Approvals

## The two gates

- At gate A, the user approves the plan.
- At gate B, the user has tried the result or chosen not to, and approves the delivery that the `delivery` policy describes: push and merge, or push and pull request. After unattended work, show first the list of "When the user is away". With standing approval for the pull request, there is no stop at gate B when its conditions hold ("Approval of the push and the pull request").

## Between gates

Between gates, keep going without asking for routine confirmation. Decide routine matters yourself and mention them briefly. "Continue", "next" or "go on" means: run the loop until the next gate. Approval at one gate covers only that change and that gate. A request to continue authorizes planning the next step and finishing an approved change; it does not approve a new plan, a push, a merge or a release. Standing approval for the pull request comes from the profile, not from such a request ("Approval of the push and the pull request" in this policy). Only "When the user is away" lets you approve a plan in the user's place.

## Push, publication, archive and release

- Push and publication need separate user authorization; standing approval for a pull request is the one exception.
- Archival and publication follow their own user authorization.
- Never force a push or rewrite a pushed commit without the user's word. The word is for that push only.
- Never archive or release without the user's approval.
- Ask before the archive of a change that is in the base branch.

## Approval of the push and the pull request

The profile's `commits.pullRequestApproval` sets the approval.

- With `ask` (the default), stop at gate B. The user approves the push and the pull request there. Ask also before each later push to the change branch, such as the push of a fix.
- With `standing`, push the change branch and open the pull request without that stop when all of these conditions hold. The user's review of the result is then in the pull request. When one condition does not hold, stop at gate B, as with `ask`.
  1. The change is not unattended work ("When the user is away" in this policy), and the user approved its plan at gate A in person. A plan that you approved in the user's place does not qualify.
  2. The completion criteria of "Completion" in the workflow hold, and the change is committed on its branch.
  3. No finding and no question waits for the user.
  4. No required check is unverified or not performed. This includes a visible check that the user did not allow, and a platform check that did not run.
  5. The change starts from the base branch, not from the branch of another change.
- Standing approval covers only the push of the change branch and the pull request, and a later push of new commits to that branch when the same conditions hold for the new target. It covers nothing else, so the rules on a forced push, a merge, an archive and a release hold with it too.

## The report after a pull request on standing approval

After you open a pull request on standing approval, give the report of gate B without the question: the link, what now works, what was checked and on which system, and which findings are deferred. When the profile asks for screenshots, link them.

## Visible checks

- Ask the user before QA starts a visible check ("Headless and visible checks" in the workflow), and say their answer in the assignment. For a change that the user named for unattended work ("When the user is away" in this policy), they are allowed while the user is away.

## When else to stop

Stop and ask, with a recommendation, when:

- required behavior would be dropped, deferred or changed, or the product decisions in the profile's "Product rules" section would need to change;
- another policy in force says to ask the user;
- the work needs an account, money, a new public resource, or something only the user can do, such as trying another machine;
- two reasonable choices would feel clearly different to the user.

Continue independent work while waiting. Silence is not approval.

## When the user is away

The user may name changes that you plan and build while they are away. Only words that name the changes start this: "continue", "next" and silence do not. Record the permission in the ledger as a paraphrase, as "Plain words" of the role contract says: each named change, each permission and each limit. Never record more than the user allowed. When the meaning is not clear, ask before the unattended work starts. With no answer, use the narrower meaning.

For the named changes only, up to gate B:

- Approve the plan at gate A in the user's place.
- Where you would ask the user to pick between reasonable options, choose, and record each choice in the ledger's User decisions as the ledger format describes.
- Allow their visible checks. You do not ask before QA starts them.

Everything else still waits for the user: a push, a merge or a pull request, an archive, a release or other publication, every other stop of "When else to stop", and any change that the user did not name. Standing approval for the pull request does not apply to a named change, so such a change waits at gate B ("Approval of the push and the pull request" in this policy). When one named change must wait, record the question in the ledger and go on with the named changes that do not depend on the answer. When the waiting change has uncommitted implementation files, commit its records and start the next change in its own worktree. The user can allow less or more for that time; follow the recorded permission. The `delivery` policy says where a change that needs an earlier one starts.

At gate B of a change with such choices, list each one in plain words before you ask for approval: what you chose, the other option, and where the user can see the result. Ask the user to keep or change them. Any trial steps that you give cover those that the user can see. Do a changed choice in the same change before the push. When the user approves with no change, record that they kept the choices.
