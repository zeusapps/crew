# Proposal

## Why

Today the PM records every `suggestion` as deferred, with no fix unless the user asks. A `warning` that breaks no agreed acceptance or safety is outside the severity gate in the same way. This keeps a change small, and it is the right default for a thrifty project.

Some projects want the cheap improvements in the code that the change itself adds. In a team flow this matters more: when Crew defers such a finding, a person raises it again in the pull request, after the push, where a fix costs more. A read of Crew against one team repository on 2026-12-30 named this gap.

This is a small change outside the numbered steps of the [roadmap](../../../docs/roadmap.md). It adds one entry to the review settings that step 4, "Add-ons and review settings", delivered. The read for step 6 found the need.

## What Changes

- **A new entry of the `review` setting.** `review.suggestions` is `defer` (the default, today's behavior) or `fix-small`.
- **What `fix-small` allows.** The PM may send a finding outside the severity gate to the developer when three things are true: it is about code that the change adds or rewrites; its fix is small and stays inside the permitted paths; and it changes no agreed behavior.
- **One round.** Such a finding gets one fix round, together with the gated fixes of the same target when there are any. The role that reported it rechecks it. `fixRounds` does not apply.
- **A way out.** When the developer hands the finding back as not small, it is deferred. When its fix fails the recheck, the fix is taken out of the code, from a copy that the PM saved before the run, and the finding is deferred. A restore that fails is a gated finding.
- **`crew check`** reports a value other than `defer` or `fix-small`.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `review-settings`: the new entry with its default, and four new requirements: what `fix-small` allows, how its one round ends, what the developer and the other reviewers learn of such a fix, and how a failed fix is taken out.
- `crew-check`: a problem line for an unknown value of `review.suggestions`.

## Non-goals

- A change to the severity gate. A `critical` finding, and a `warning` that breaks agreed acceptance or safety, get fix rounds as today.
- Fixes in code that the change does not add or rewrite.
- A size field in the report templates. The PM judges from the finding, and the developer can hand it back.
- A setting for each severity or each reviewer.
- The other items of the read of 2026-12-30. They are the changes `overlay-readiness` and `pull-request-delivery`.
- The later steps of the roadmap: the trial in a team repository (step 6) and the roll-out (step 7).

## Impact

- `scripts/crew.ps1` and `tests/Check.Tests.ps1`.
- `roles/workflow.md`, `templates/profile.md`, and the generated copies in `plugin/` and `codex/`.
- `docs/how-to.md` and `docs/roadmap.md`.
- A profile without the entry behaves as before.
- With `fix-small`, a review target can cost one more developer run and one more recheck by each reporter. A fix in the finished change can also need QA again.
