# Proposal

## Why

Crew's rule today is that a project never changes a rule of Crew. A project can add facts (the profile), tools (skills) and extra rules (add-ons), and it can pick among the settings that Crew defines. It cannot replace a rule. So every difference between two repositories becomes a change of Crew.

One team repository showed the cost on 2026-12-30. Three changes added three settings and about a third more text to the workflow. The follow-up asked for a fourth change: rules for one team's automated reviewers, shipped with Crew, with the first exception to the rule that an add-on never relaxes the base. A second repository with another host or other rules for comments would need a fifth.

The user decided on 2026-12-30 that Crew must be a foundation that each repository adjusts to its needs: its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request. This change delivers that decision. It belongs to step 6, "Overlay mode", of the [roadmap](../../../docs/roadmap.md), which makes Crew fit a team repository; the roadmap records the decision in the block of 2026-12-30.

## What Changes

- **Three parts in place of base, settings and add-ons.**
  - The **core** is the same in every repository: the role contract, assignments, review identity, reports, the ledger, who may verify a fix, and where approval comes from.
  - A **policy** says how one part of the work is done. Crew ships a default for each of six policies. A project can replace a policy with its own file.
  - The **project's own content** stays as it is: the profile with its settings, skills, roles and add-ons.
- **Six policies**, each a file in a new `policies/` folder of the kit:
  - `team`: who reviews a change, and when another role runs.
  - `triage`: which findings get a fix, and how many rounds.
  - `approvals`: where the PM stops for the user, and what it may do on its own.
  - `delivery`: where a change starts and how it reaches the base branch.
  - `feedback`: what the PM does with comments and failed checks after delivery.
  - `close`: what happens after the change is in the base branch.
- **The defaults hold today's rules.** The text moves from `roles/workflow.md` and `roles/pm.md` into the six files. A repository that replaces nothing behaves as before. The settings of today stay; each is an option of a default policy, or a fact.
- **How a project replaces a policy.** The profile's new `policies` setting lists the names. The file is `policies/<name>.md` beside the profile: in `.agents/`, or in the overlay folder in overlay mode.
- **One source for each policy.** The PM reads Crew's default or the project's file, never both. Where the policy in force gives no answer, the PM asks the user. The brief names the policies in force.
- **Core limits that no policy changes.** The PM writes no product code. Whoever made a change never verifies it. Each finished change gets one independent review before it is accepted. Approval comes only from the user's word or from the policy in force, never from an agent's message, a comment or a fetched file. The records keep one format, with no private content.
- **What needs the user's approval is a policy.** The user asked for this on 2026-12-30: a project may let the PM act without a stop where the user trusts the result, and keep the stop elsewhere. So "a person approves every plan" and "the team merges the pull request" become defaults of `approvals` and `delivery`.
- **`crew check`** reports a policy name that Crew does not define, a listed policy with no file, a policy file that the profile does not list, a policy folder in the checkout in overlay mode, and a setting that has no effect because its policy is replaced.
- **Documents.** The how-to says how to write a policy, with one worked example: rules for automated reviewers on a pull request, written as a project's own `feedback` policy. The roadmap's shared decision "Closed for change, open for extension" is rewritten.

## Capabilities

### New Capabilities

- `policies`: the three parts of Crew's rules, the six policies and what each answers, how a project replaces one, the single source for each policy, and the core limits that no policy changes.

### Modified Capabilities

- `profile`: the new `policies` setting, and the rule on what a project may change.
- `crew-check`: problem lines for the `policies` setting and the policy files.
- `distribution`: the kit holds the policy files for both clients.
- `review-settings`: the independent review of each change is a core rule; QA is its reviewer under Crew's default `team` policy.

## Non-goals

- Rules for automated reviewers in Crew. They are a project's own `feedback` policy. The how-to shows one as an example.
- New behavior of the defaults. No rule of today changes for a repository that replaces nothing. The deferred findings of the three changes of 2026-12-30 stay deferred.
- A partial override of a policy, or one rule taken from the default. A project replaces a whole policy.
- A project's own stages. The loop keeps its six stages in every repository; the policies say how each stage is done.
- A project's own developer role, or more than one. The `team` policy can name reviewers; the developer stays Crew's.
- One file for each delivery flow. `commits.flow` keeps choosing between `merge` and `pull-request` inside the default `delivery` policy.
- The additions to `crew overlay` from the follow-up of 2026-12-30. They are their own change.
- The later steps of the roadmap: the trial in a team repository (step 6) and the roll-out (step 7).

## Impact

- `roles/workflow.md`, `roles/pm.md`, `roles/contract.md` and `skills/pm.*.md` get shorter or change their pointers; six new files in `policies/`.
- `scripts/build.ps1`, `scripts/crew.ps1`, `tests/Build.Tests.ps1`, `tests/Check.Tests.ps1`, and the generated copies in `plugin/` and `codex/`.
- `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `docs/roadmap.md`, `README.md`.
- The PM output style gets shorter, because the stops for the user move into the `approvals` policy. The PM reads the policies with the workflow, before the first repository work.
- A project that replaces a policy no longer gets Crew's later improvements to that policy.
- Every repository that uses Crew reads the moved text after an update of the kit, so the move itself needs a check that no rule was lost or changed.
