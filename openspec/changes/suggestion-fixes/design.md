# Design

## Context

- `roles/workflow.md`, "Finding triage and fix routing": only `critical` findings, and `warning`s that break agreed acceptance or safety, get a fix round. Every `suggestion` is recorded as deferred, with no fix or recheck unless the user asks.
- The same section says that the role that reported a finding rechecks its fix, and that only the PM marks a finding `verified`.
- `roles/qa.md` and `roles/code-analyzer.md` say that a recheck raises no new suggestions. `roles/bug-hunter.md` does not say it.
- The `review` setting has three entries: `groups`, `final` and `fixRounds`. `crew check` knows these keys.
- A later change to the implementation needs the affected reviews again. So a fix that no reviewer rechecks cannot reach gate B.

## Goals / Non-Goals

**Goals:**

- A project can have the cheap improvements of a change's own code done before the user or the team sees the change.
- The cost has a fixed limit: one round for each such finding.
- No fix that failed its recheck stays in the code.

**Non-Goals:**

- More findings. The reviewers report as before.
- A second way to reach a fix for a gated finding.

## Decisions

### 1. One entry, two values

- `review.suggestions` is `defer` or `fix-small`. The default is `defer`.
- The workflow writes the default once, next to the entry, as for the other entries.
- With `defer`, nothing changes. The user can still ask for a fix of a deferred finding.

Alternative: a value that fixes every suggestion. Rejected: a suggestion about older code, or one that needs a design choice, makes the change grow.

### 2. Which findings `fix-small` covers

It covers a finding that the severity gate leaves out: a `suggestion`, and a `warning` that breaks no agreed acceptance or safety. The read named only suggestions. A `warning` outside the gate is deferred in the same way today and matters more, so the entry covers both. The entry keeps the name `suggestions`, because most of these findings are suggestions.

The PM may assign such a finding when all of these are true:

1. It is about code that this change adds or rewrites. Older code that the change only uses is not covered.
2. Its fix is small. The recommendation of the report can be done as it is written, with no choice of behavior or architecture, inside the permitted paths of the task group.
3. It changes no agreed behavior: no scenario and no acceptance criterion.

The workflow gives one example: a change adds a third copy of a rule that already has two copies. To take the new copy out is small and is in the change's own code. To merge the two older copies is not, and it stays deferred.

The PM judges from the finding's text. Alternative: a size field in each report template, filled by the reviewer. Rejected: three templates get a field that only one optional entry uses. The developer's hand-back (decision 3) is the second check.

### 3. One round, and how it ends

- A finding that the PM assigns under `fix-small` gets one fix round. `fixRounds` does not apply to it.
- It goes to the developer together with the gated fixes of the same target when there are any. With none, the PM sends all chosen findings of that target in one developer run.
- The developer may hand a finding back as not small, or as wrong. The PM records it as deferred with that reason, and starts no second run for it.
- The role that reported the finding rechecks its fix, in a recheck assignment that names the IDs. A recheck raises no new suggestions. `roles/bug-hunter.md` gets that sentence too.
- When the recheck fails, the fix does not stay. The developer restores the code of before that fix, the reporter confirms it in its next recheck, and the finding is deferred. The PM starts no second attempt at the improvement. When the failed fix broke agreed behavior, that break is a gated finding, as today.
- The ledger shows the usual states: `assigned`, `awaiting-verification`, then `verified` or `deferred`. The Blocking cell says no. A gated finding goes back to `reported` after a failed recheck. A finding of this kind does not: it goes to `deferred`.

Alternatives:

- No recheck for these fixes. Rejected: unreviewed code would reach gate B, against the rule of one independent review of the finished change.
- Normal fix rounds after a failed recheck. Rejected: the cost would have no fixed limit, and the finding was optional.

### 4. `crew check`

- `review` accepts the key `suggestions`.
- An error for a value other than `defer` or `fix-small`, with the allowed values in the message.

### 5. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| The entry and its rules | `roles/workflow.md`, read by the PM | The same file |
| The recheck rule of the bug hunter | The generated agent `crew:bug-hunter` | The generated role `crew-bug-hunter` |
| `crew check` | `crew.ps1` | The same script |

## Risks / Trade-offs

- [The PM takes a fix for small when it is not] → The developer hands it back, and the finding is deferred.
- [A failed fix costs two more runs: one to take it out and one to confirm] → This happens only after a failed recheck, and no further attempt follows. The how-to states the cost.
- [A project with no group reviews pays a recheck for each target with such fixes] → The how-to says so next to the entry. The default stays `defer`.
- [The name `suggestions` does not say that it covers a `warning` outside the gate] → The workflow and the profile template say it in the entry's own text.
