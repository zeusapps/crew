# Crew roadmap

Crew is one kit for the delegated way of working that Switchyard, WorkLog and Bell Tower each carry their own copy of today. A PM session plans each change with OpenSpec, a developer builds it, and QA, a code analyzer and optionally a bug hunter review it. A ledger records every decision and every agent run, so the work can resume after a usage limit or an outage.

The kit is installed once per machine. Each repository keeps only a short profile. On the work machine the kit runs in overlay mode and commits nothing of its own to the team's repository.

Background and measurements: the analysis document "One agent kit for every project" (2026-12-18), based on [The Orchestrator Tax](https://martinfowler.com/articles/orchestrator-tax.html).

## Status

| Step | What it delivers | Status |
| --- | --- | --- |
| 0. Plan | This roadmap, the [ledger format](ledger.md), OpenSpec in this repository | Done: approved by the user on 2026-12-18 |
| 1. Core kit | Roles, workflow, templates, role contract and profile template extracted from Switchyard, with WorkLog's QA heuristics; build into a Claude Code plugin and Codex user files; `crew check`; OpenSpec version pin | Done: merged on 2026-12-18 with the user's approval, change archived |
| 2. Ledger | The ledger format as a template and workflow rules; `crew migrate` for older ledgers | Done: merged on 2026-12-19 with the user's approval, change archived |
| 3. Lighter context | Short hand-backs in plain words, change brief, skill named in assignments, splitting by code area, git safety, screenshots as the profile says; turn limits for roles; the PM's voice and the role names as local extras. The stop at a usage limit is left out (see "Usage limits") | Done: merged on 2026-12-19 with the user's approval, change archived |
| 4. Add-ons and review settings | A small base that every project gets; review settings in the profile that override the base's defaults (who reviews, when, and how many fix rounds); add-ons that a project turns on, Crew's first two being the bug hunter and Azure through `az`; a project's own add-ons. Planned again by the user's decision of 2026-12-20 (see "Core, policies and the project's own content") | Done: merged on 2026-12-20 with the user's approval, change archived |
| 4a. OpenSpec 2 | Crew moves from OpenSpec 1.13.1 to 2.4.1 first, then gives the pilot the same version. The `/opsx:` commands stay in Claude Code through a small `opsx` plugin, as the user asked on 2026-12-20 | Done: merged on 2026-12-20 with the user's approval. Switchyard, WorkLog and Bell Tower keep 1.13.1 skills until each is updated; `crew check` warns there |
| 5. Pilot in Bell Tower | Bell Tower uses the kit instead of its own copy (the user chose Bell Tower over Switchyard on 2026-12-20), as "Adoption in a repository" says: its agent files compared with Crew's and the differences turned into rules, the replaced files kept; one change from start to finish; session figures compared | Done: Bell Tower adopted the kit with change `adopt-crew` in Bell Tower, merged on 2026-12-20 with the user's approval (tag `pre-crew` before it) and archived on 2026-12-21. The change `silence-alert-on-navigation` ran under Crew from plan to archive on 2026-12-20 and 2026-12-21: one developer, one QA and one analyzer run (developer and QA on sonnet, analyzer on sonnet with effort high, as Bell Tower's profile says), no fix round, six user decisions. Token cost not measured |
| 6. Overlay mode | Change state in `~/agent-work/<repo>`, team commit rules; trial on the work machine. On the work machine almost every change runs in its own worktree and starts from `develop` (the user, 2026-12-21), so the state outside the repository must work from any worktree of it | Built: change `overlay-mode`, merged on 2026-12-21 with the user's approval. `crew overlay`, overlay-aware `crew check`, `commits.flow: pull-request`. The changes `overlay-readiness`, `pull-request-delivery` and `suggestion-fixes`, from a read of Crew against a team repository on 2026-12-30, are done: merged on 2026-12-30 with the user's approval, after the session that made the read judged them, and archived (see the small changes of that read below). Done too, from the user's decision of 2026-12-30 below: the change `overlay-setup` (two additions to `crew overlay`), and on top of it the change `core-and-policies` (the split of the rules into a core and policies), both merged on 2026-12-30 with the user's approval and archived. Next: the user's trial on the work machine |
| 7. Roll-out | Switchyard and WorkLog; the order is decided after the pilot | In progress. Switchyard adopted the kit with change `adopt-crew` there (its step 8f), merged on 2026-12-21 with the user's approval and archived the same day. The tag `pre-crew` is on `715dfb2`. Its first change under Crew, `show-author-avatars` (step 8g), followed the profile: reviews only at the end, the full browser suite only in QA, one fix round. The gaps that Switchyard found are fixed in Crew with change `switchyard-fixes`. WorkLog adopted the kit with change `adopt-crew` there on 2026-12-23: merged into its `main` on the machine with the user's approval and archived, not pushed yet by the user's decision. The tag `pre-crew` is on `734c9dc`, local. Its comparison had 28 rows: 16 rules moved to the profile, 5 dropped, 5 already in Crew, 2 proposals for Crew. Left: the user's checks in a new session in both clients, and the push |

Later, after the pilot: OpenSpec presets (2.4) as a way to share one OpenSpec setup across the user's projects; a ledger script for routine edits, reading rare rules only when needed, and a trial of the analyzer at the final target only.

Small changes, from the reviews of step 2:

- Templates copied with no "Do not edit" mark, so a file made from a template needs no edit before use (ANALYSIS-004, approved by the user on 2026-12-19). Done: change `templates-without-mark`, merged on 2026-12-19 with the user's approval and archived. It removed the ledger's special case in the build, so ANALYSIS-005 is moot. The rule for the version line is in [the ledger format](ledger.md).
- A cleanup of `crew.ps1` and its tests before any ledger format 2: one table of finding statuses, one check for "is the ledger current", no repeated test (ANALYSIS-023, 024, 025). Done: change `crew-ps1-cleanup`, merged on 2026-12-19 with the user's approval and archived.
- A fixed order for the "Not read" items of `crew migrate`, with a test. Today the order of the "was not found" items changes between runs (QA-001 of `crew-ps1-cleanup`). Done: change `migrate-reading`, merged on 2026-12-20 with the user's approval.
- Keep Pester result files out of the repository: a test run can leave `testResults.xml` at the root, with the computer and account names, and nothing ignores it (F-2 of `addons`). Not started.
- Drop the `generatedBy` comparison in `crew check` once no repository has OpenSpec 1.x skills; the dry run of `openspec update` already finds them. Needs a spec change (F-1 of `openspec-2`). Not started.
- Make `Get-Help scripts/crew.ps1` show the help: `#Requires -Version 7.0` comes before the `<#` block, so PowerShell does not read it (F-2 of `openspec-2`). Not started.
- Seed the profile's `commits.defaultBranch` from the repository's default branch in `crew overlay`; today it says `main`, so a repository with only `develop` gets a warning until the user edits the profile (QA-041 of `overlay-mode`). Done: change `overlay-setup`, merged on 2026-12-30 with the user's approval and archived. The command reads the branch from `origin/HEAD` of the local repository, and the warning for a profile that is still the template (change `overlay-readiness`) leaves the value out of its comparison.
- Make the leftover-folder test of `tests/Overlay.Tests.ps1` set `TMPDIR` too, so it checks the cleanup on macOS (ANALYSIS-041 of `overlay-mode`). Not started.
- Speed up `tests/Overlay.Tests.ps1`, about 1 minute (ANALYSIS-008 of `overlay-mode`). Not started.
- A `models` setting in the profile: the model and effort of each role for that project, and whether the PM may ask the user to run a role on another model or effort (`ask`, the default, or `never`; the PM never overrides on its own judgment). The PM passes them on each run in Claude Code; a role that the setting does not name keeps its default. The user wants to be thrifty in pet projects and generous at work (2026-12-20). Claude Code only: the user runs Codex only locally and Claude Code is the main driver, so Codex keeps the role defaults, a recorded exception to the parity rule. Done: change `models-setting`, merged on 2026-12-20 with the user's approval, before the pilot as the user decided.
- `crew migrate` reads a run state in free text as a known state where it can, and a finding status with added words ("duplicate of ANALYSIS-040", "deferred (known limitation …)") by its first word, with a test for each (dry run of 2026-12-20). Before the pilot: Bell Tower's open changes have these values. Done: change `migrate-reading`, merged on 2026-12-20 with the user's approval. It also reads Bell Tower's `Source` and `Blocking` columns.

Small changes, from the Bell Tower pilot (`adopt-crew` and `silence-alert-on-navigation` in Bell Tower, 2026-12-20 and 2026-12-21). Done: change `pilot-fixes`, merged on 2026-12-21 with the user's approval, with the user's notes of that day: worktrees are a normal case, and a change starts from `commits.defaultBranch` (`develop` at work). The three suggestions of its review were fixed in the change too:

- The profile template names the project's follow-up list, and says what the PM does with no roadmap (CMP-005).
- Specialists read the profile's Product rules, or the template says where rules for specialists go (CMP-006).
- A roadmap for each effort, not one standing roadmap: the user starts a new idea with OpenSpec explore and writes a roadmap only for a set of related changes, one change per step. Today `roles/pm.md` assumes one roadmap (ANALYSIS-005).
- The exact Codex line for `AGENTS.md`, which the README and the how-to wait for: Bell Tower's line works ("In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work").
- The how-to's activation check uses `/agents`, which Claude Code 2.1.353 removed. Ask the session which subagents it can start.
- `crew migrate` leaves the ledger template's History placeholder in a migrated ledger.
- Codex runs at most three subagents at once; the workflow allows four agents at a time. The limit is the user's Codex setting `[agents] max_concurrent_threads_per_session`, so the rule is now "four, and never more than the client's limit".
- The PM branched a new change from a base with no profile, after it saw that. It should stop and ask.
- The PM wrote a proposal by hand, not with the `openspec-propose` skill. The PM's instructions should name the skill.
- QA and the code analyzer ran the full test suite at the same time in one worktree and got false failures (5, then 2). Only one reviewer runs the full suite in a worktree, or each reviewer gets its own.
- The PM pushed a commit that missed part of its ledger entry (`978e6b9` in Bell Tower). The PM checks what a commit holds before the push.
- The ledger's Stage line was written without the stage number the ledger format shows.

Small changes, from Switchyard's adoption (`adopt-crew` and `show-author-avatars` in Switchyard, 2026-12-21). Done as one change, `switchyard-fixes`, as the user asked; merged on 2026-12-22 with the user's approval. The change also makes headless tests the rule, because the user sees test runs open visible instances of the app and take the focus:

- A separate entry for a slow suite in the profile template's Commands, with the run that owns it. Switchyard's full browser suite takes 8 to 10 minutes and runs only in QA, once per review target. Under "Interface tests" the developer would run it too (CMP-008, ANALYSIS-001 of `adopt-crew`). Refresh `docs/profile-example.md` with it.
- The rule that the required checks are authorized: a check that the profile names as required runs with no further approval (CMP-017).
- The overnight-approval pattern: what the PM may decide in the user's place when the user approves a run overnight, and how it shows those choices at gate B.
- An uncommitted PM record in the main checkout looks like another session's work: step 8g's session saw this change's note there and made a worktree for itself. The PM commits its records, or keeps them in its change's own worktree, before the user starts a new session.

Small changes, from the reviews of `switchyard-fixes`. Not started:

- Name the slow suite only for a target that can affect it. Today QA runs it on each review target, also for a change with no interface work (ANALYSIS-005).
- Remove about 150 words that repeat a rule in `roles/` and `templates/profile.md`; the report has the list (ANALYSIS-006).
- Three wording fixes: say which ledger gets a permission that names two changes (ANALYSIS-007); say what the PM's hygiene search looks for and which reports it commits (QA-007); tell the analyzer and the bug hunter about the slow suite, and QA that only the visible checks that apply run (QA-008).

A small change outside the steps, from a review of this repository's history on 2026-12-22:

- Records paraphrase the user's decisions and hold no private context. Permissions for unattended work keep their named changes and limits. QA reads the text that a change adds for both, and the PM reads its own records before a commit. Older records stay as they are. Done: change `paraphrase-decisions`, merged on 2026-12-22 with the user's approval and archived. One suggestion is left: merge the two hygiene bullets of `roles/qa.md` (ANALYSIS-005).

A small change outside the steps, from the use of a voice on 2026-12-23:

- When the PM's voice explains a thing with an image, the image is exact; with no exact image, the PM uses plain words. The how-to says how to write a voice file that gives good explanations. Done: change `exact-voice-images`, merged on 2026-12-23 with the user's approval and archived.

Small changes, from WorkLog's adoption (`adopt-crew` in WorkLog, 2026-12-23). Not started:

- Let the PM commit a finished task group on the change branch when its checks pass, and its reviews when the setting asks for them. Such a commit is local and is not an approval. Today the implementation is one commit at the end (CMP-012).
- Before a search for the cause of a runtime failure, read the logs, exit codes and crash records of the processes that the check owns, and cite them. A long check has a time limit for the whole run (CMP-022, CMP-023).
- The comparison of an adoption also checks which paths the old rules treated as an interface. WorkLog's host folder was lost as one and found only in the review (ANALYSIS-002 of `adopt-crew` there).
- A profile's "Safety" item that binds the PM names the limits it means. A sentence that binds the PM to the whole list forbids the PM's own approved push (ANALYSIS-001 of `adopt-crew` there). The profile template can say so.

Learned in WorkLog (change `adopt-crew` there, 2026-12-23):

- `openspec update` adds the repository to OpenSpec's own list of projects in its folder under the user's local application data. It writes no skill there when `skillsScope: project` is set.
- A session of the old workflow that is open in the checkout commits on the adoption branch after the PM switches to it. Ask the user about open sessions before the branch is made, or use a worktree.
- **Cost:** 4 developer runs, 3 QA runs, 4 analyzer runs (comparison, final review, two rechecks) and 5 rows of user decisions; no product code changed.

To do in Switchyard, as its own change there: use the "Slow suite" name, move the smoke test and the real-window checks to "Visible checks", and remove the local rule for required checks from `AGENTS.md`.

Small changes, from a read of Crew against a team repository (2026-12-30). The read compared the kit with the agent setup of one team repository. Nobody installed Crew there. The user asked for a plan of every item at once, and approved the three plans on the same day:

- Change `overlay-readiness`. Done: merged on 2026-12-30 with the user's approval, and archived. It holds:
  - A project's own add-ons live in the overlay's `addons/` folder in overlay mode. `crew check` reads them there, and reports an `.agents/addons/` folder in the checkout as an error.
  - The specialist roles take the profile's path from the brief.
  - `crew check` warns for a profile that is still the unchanged template.
  - The stop of `crew overlay` for another OpenSpec version gives the install command for the pinned version. The stop itself stays (see "OpenSpec versions").
  - The README says what a machine needs.
  - `crew check` warns when a Claude Code settings file sets `agent`. A trial on Claude Code 2.1.358 showed that the agent and the PM output style then load together, and that an empty value in `.claude/settings.local.json` clears the key.
  - Records may use the names and terms that the repository already holds. No record holds data about the product's customers or users.
- Change `pull-request-delivery`. Done: merged on 2026-12-30 with the user's approval, and archived. Its design comes from reading: no pull request has run under Crew yet. It holds:
  - `commits.pullRequestSkill` names a skill of the project that does the host's part of a pull request. Without it the PM uses `gh`. The base no longer names `az repos`.
  - `commits.pullRequestApproval` is `ask` (the default) or `standing`. With `standing`, the PM opens the pull request without the stop of gate B when the change meets the conditions of the workflow. It never covers a merge, an archive or a release.
  - A comment on an open pull request that asks for a change is a finding. The developer fixes it and QA rechecks it. The PM never answers a comment in the user's place.
  - The PM reads the title and the description of a pull request for private content before it opens it.
- Change `suggestion-fixes`. Done: merged on 2026-12-30 with the user's approval, and archived. It holds:
  - `review.suggestions` is `defer` (the default) or `fix-small`. With `defer`, every finding that the severity gate leaves out is deferred, as before.
  - With `fix-small`, the PM may have such a finding fixed when it is about code that the change adds or rewrites, its fix is small and needs no choice of behavior or architecture, and it changes no agreed behavior. This covers a suggestion, and a warning that breaks no agreed acceptance or safety.
  - Such a fix gets one round, and its reporter rechecks it. A fix that fails its recheck is taken out of the code, and the finding is deferred.
- A newer OpenSpec pin, as its own change by the steps of [the upgrade document](openspec-upgrade.md). Not started. A new machine gets the newest OpenSpec by default, and `crew overlay` stops there until the user installs the pinned version.
- A known limit, not built: a team repository that tracks agent files of its own. `crew check` reports its roles as not registered, and a role with a Crew name as an error, and the user cannot change those files.
- To check in the trial of step 6, for adoption in overlay mode:
  - No Git tag protects files outside Git. The `before-crew/` copies in the store are the only way back, and the store has no history.
  - The comparison covers the user-level folders and the hidden files of the checkout, which `crew check` does not all see.
  - `crew overlay` sets the output style, and no tracked settings file is involved.
- Later, only if the user wants it: a review of another person's pull request, with a base, a head and a worktree and no change folder. It is its own workflow.
- Not wanted: an import of older specs, changes and review files; Git history for the overlay store; support in Crew for one host, tracker, work journal, browser tool or product stack.

Small changes, from the reviews of the three changes of 2026-12-30. Not started. The split into a core and policies (below) moves much of the text that they are about, so check each one against the new files first:

- From `overlay-readiness`:
  - The text on the add-on folder says twice which place applies (ANALYSIS-002).
  - A test builds a stand-in command that it does not need (ANALYSIS-003).
  - Tests leave `HOME` empty, so Git loses its global configuration in them (ANALYSIS-004).
  - An unfilled profile that came from an older kit gets no warning (ANALYSIS-005).
  - The check for the template has a guard that it does not need (ANALYSIS-006).
- From `pull-request-delivery`:
  - A pull request that is closed without a merge has no next step (ANALYSIS-004).
  - Small repeats in the rules (ANALYSIS-005).
  - Records that the PM writes after the pull request opens may never reach the base branch (ANALYSIS-006).
  - Standing approval needs every required check verified. A check that only the pull request's CI run performs cannot be verified before the pull request exists, so standing approval may never apply in such a repository. Needs the user's decision (ANALYSIS-007).
  - A conflict with the base branch has no finding ID, no rechecker and no fix path. Needs the user's decision (ANALYSIS-008).
  - The host's part does not name a change of the title or the description, or the posting of an answer that the user approved (ANALYSIS-009).
  - The result of the checks does not exist yet when the PM records the pull request, and the link has no field in the ledger's Completion (ANALYSIS-010).
  - No rule says whether the PM goes on with other work while a pull request waits (ANALYSIS-011).
  - `crew check` has a second copy of the code that reads a skill's name, and one awkward message (ANALYSIS-012).
  - A third test covers the same typing error (ANALYSIS-013).
- From `suggestion-fixes`:
  - A finding that meets the conditions and that the PM does not choose has no named state (ANALYSIS-004).
  - A finding that turns out to be wrong is deferred, not dismissed (ANALYSIS-006).
  - One bullet repeats the recheck rule of the role contract (ANALYSIS-007).
  - `templates/brief.md` names three review entries and not `suggestions` (ANALYSIS-009).
  - The second condition names one task group, and a finished change has several (ANALYSIS-010).
- From `overlay-setup`, a later change of the same day. These are about `scripts/crew.ps1` and its tests, which the split does not move:
  - A default branch with letters outside ASCII goes wrong into a new profile when the console is not UTF-8. The cause is in the script's Git helper, so a fix belongs there, for every caller (ANALYSIS-002).
  - Four runs in the new tests of `crew overlay` repeat what other tests show, and one check command is written twice (ANALYSIS-003).
  - Older than the change, seen by both reviewers and not raised as a finding: a local settings file of zero bytes ends `crew overlay` with an unclear PowerShell message. Nothing is written.
- From `core-and-policies`:
  - `crew check` has two readers of front matter, one for an add-on and one for a policy, and they already differ: an unknown key in the front matter of a policy is not reported (ANALYSIS-010).
  - The text that the PM reads in every session grew by 14 % with the split, from 7561 to 8635 words before the fix round, and part of it repeats: the new section of the workflow says twice that each rule has one owner, `approvals` says in five places that a push, an archive or a release waits for the user, and `delivery` says four times that the team merges the pull request (ANALYSIS-013).
  - The how-to repeats the table of the policies and the limits of the core, and this roadmap has the table a third time. No check compares the copies (ANALYSIS-014).
  - Two tests of `crew check` repeat what wider tests show (ANALYSIS-015).
  - Not tried in a client: what a session keeps of the policies after it summarizes its context. The PM role says to read them again then (ANALYSIS-008).

A decision of the user on 2026-12-30, after the three changes, with the follow-up of the session that made the read:

- Crew must be a foundation that each repository adjusts to its needs: its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request. The three changes answered one repository by adding settings and rule text to the base, and the follow-up asked for more of the same. So the base splits into three parts: a core that is the same in every repository; policies, each with a default that Crew ships and that a project can replace with its own file; and the project's own content (the profile, skills and add-ons). What needs the user's approval before it leaves the machine is a policy too. The user's example: a message of the PM to an automated reviewer needs no reading by the user, and a message to a person does. Done: change `core-and-policies`, merged on 2026-12-30 with the user's approval and archived. It rewrote "Closed for change, open for extension" below.
- Follow-up, item 1: rules for automated reviewers on a pull request. Not built in Crew. The how-to of `core-and-policies` shows such rules as an example of a project's own `feedback` policy, which that repository can copy and adjust.
- Follow-up, item 2: `crew overlay` turns off an `agent` setting of the user for the checkout, so that a new worktree needs no edit by hand. Done: change `overlay-setup`, merged on 2026-12-30 and archived. The command turns off only an `agent` of the user's own settings file. An `agent` of the repository's own tracked settings stays, and `crew check` keeps its warning for it.
- Follow-up, item 3: `crew overlay` fills the base branch of a new profile. It is the item of `overlay-mode` in the small changes of step 2 above. Done: change `overlay-setup`, merged on 2026-12-30 and archived.
- A result of that session: on Claude Code 2.1.358 for Windows, an empty `agent` in the checkout's local settings overrides an `agent` of the user's own settings file. The how-to records it as a report from that repository (change `overlay-setup`); nobody tried it in Crew's own repository.

## Shared decisions

These apply to every step.

### One source, two clients

- Each role is written once under `roles/`. A build script makes the Claude Code agent files and the Codex `.toml` files from it. Nobody edits generated files.
- Claude Code gets the kit as a plugin from this repository, which is its own marketplace. Codex plugins cannot carry agent roles, so an install script copies the roles to `~/.codex/agents` and the skills to `~/.agents/skills`.
- Every feature works in both clients. An exception needs the evidence that the parity rules in Switchyard's `AGENTS.md` ask for: the operation, client version and mode, documentation or a probe, the fallback, and a regression check.

### Closed for change, open for extension

Crew is a foundation that each repository adjusts to its needs. The core is closed: no project changes it, so every repository has the same roles, the same records and the same limits, and a change of the core reaches every project in the next version. The rest is open: a project replaces a policy with its own file, and adds its own facts, skills, roles and add-ons.

Until 2026-12-30 the rule was that a project never changes a rule of Crew, and that every difference between two repositories is a change of Crew. One team repository then needed three changes of Crew in a day and asked for a fourth. The user decided on the split below.

#### Core, policies and the project's own content

*Decided by the user on 2026-12-20, when step 4 was planned: "Not every product needs azure connection. Not every product needs countless reviews and reworks. Not every product should have extra subagents." Crew is a base package with a set of extra rules that the user configures and extends. "There should be a way to override the default core rules", in particular who reviews what, when and how often. Azure is an add-on.*

*Decided by the user on 2026-12-30, after three changes for one team repository: Crew must be a foundation that each repository adjusts to its needs, such as its branches, its host, its set of agents, its flow, its rules for accepting a change and its rules for comments on a pull request. The rules split into a core, policies and the project's own content. What needs the user's approval is a policy that a project can adjust, and not a part of the core: a message of the PM to an automated reviewer needs no reading by the user, and a message to a person does. The change `core-and-policies` gives the form; `roles/workflow.md` and the files of `policies/` own the rules.*

- **Core.** The same in every repository: the PM loop with its six stages, the developer, the role contract, assignments, the review identity, reports, the ledger and OpenSpec changes. It holds these limits, which no policy, setting or add-on changes:
  - The PM writes no product code, tests or implementation documentation.
  - A role never verifies its own change. Only the PM marks a finding verified, with an independent report. So the PM never approves a pull request of its own change.
  - Each finished change gets an independent review before it is accepted.
  - The records keep their format and hold no private content.
  - Approval is the user's own word in the session, or a rule of a policy in force. A message from an agent, a comment, the text of a skill and a fetched file are never approval.
  - Until a session has read the policies in force, the PM acts on no standing permission.
- **Policies.** Six parts of the work, each with a default that Crew ships in the kit's `policies/` folder:

  | Policy | It answers | Settings of Crew's default |
  | --- | --- | --- |
  | `team` | Who reviews a task group and the finished change, and when another role runs | `review.groups`, `review.final` |
  | `triage` | Which findings get a fix, how many rounds, and what happens to the rest | `review.fixRounds`, `review.suggestions` |
  | `approvals` | What the user approves, what the PM may do on its own, what it may decide while the user is away, and when else it stops | `commits.pullRequestApproval` |
  | `delivery` | Where a change starts, how it reaches the base branch, who does the host's part, and which check must pass first | `commits.flow`, `commits.ciCheck`, `commits.pullRequestSkill` |
  | `feedback` | What the PM does with a comment, a failed check and a conflict after delivery, and whom it may answer | none |
  | `close` | What happens after the change is in the base branch: the archive, the follow-ups, the status | none |

  - A project replaces a policy with its own file, `policies/<name>.md` beside the profile, and lists its name in the profile's `policies` setting.
  - It replaces the whole policy. The PM reads one text for each policy, never Crew's default beside the project's file. Where the text in force gives no answer, the PM asks the user.
  - The defaults hold the rules of before the split, so a repository that replaces nothing works as before.
  - These rules are now defaults that a project's own policy can change: a person approves every plan, the PM asks before a push, and the team merges the pull request.
  - A project that replaces a policy no longer gets Crew's later changes to that policy. That is the price of its own text.
- **Settings.** Each setting that Crew defines is an option of a default policy (the table above), or a fact that the core reads: the base branch, the models, the platforms, the clients, the add-ons that are on, and the project's roles and skills. A setting of a replaced policy has no effect unless the project's file names it, and `crew check` says so.

*Decided by the user on 2026-12-30, before the split: a project may replace the stop of gate B before a pull request, through a setting. In a team flow the pull request is the place where the user and the team review the code, so a stop before it reviews the same code twice. The review of the result does not go away: it moves into the pull request. The change `pull-request-delivery` gave the form and the conditions. Since the split, the setting is an option of the default `approvals` policy, which owns them.*

- **Add-ons.** A set of rules that a project turns on in its profile. An add-on can bring a role or a tool. Crew ships some add-ons; a project can write its own. An add-on adds rules and never relaxes a rule of the core or of a policy in force. When an add-on is off, no agent reads its rules.
- **Not open.** The loop keeps its six stages in every repository, and the developer stays Crew's. A project that needs its own stages or its own builder role needs a change of Crew. Crew ships no rules for one team's tools: rules for automated reviewers on a pull request are a project's own `feedback` policy, and the how-to shows one as an example.
- **Tools for each role** come with an add-on: the add-on names its tool and the profile names the roles that may use it. There is no separate setting.

What a project may add or replace:

| Extension | Where | Condition |
| --- | --- | --- |
| Its own policies | `.agents/policies/<name>.md`, or the overlay's `policies/` folder in overlay mode | Listed by name in the profile's `policies` setting. Each one replaces Crew's default of that policy as a whole, within the core |
| Its own roles (subagents) | The project's `.claude/agents/` and `.codex/agents/`, or local extras | Registered in the profile with a purpose, when the PM uses it and its finding prefix. The review settings say when it reviews. It follows the role contract |
| Its own skills | The project's `.claude/skills/` and `.agents/skills/` | The PM may use them and name them in assignments. They do not replace a Crew skill |
| Project rules | The profile | They add requirements, for example the Windows and macOS cases. They never relax a rule of the core or of a policy. To change a rule of a policy, the project replaces the policy |
| Add-ons | Crew's add-ons in the kit; the project's own in `.agents/addons/`, or in the overlay's `addons/` folder in overlay mode | Turned on by name in the profile. They add rules and never relax one |
| Settings | The profile | Only the settings Crew defines: add-ons on, policies replaced, review settings (with `review.suggestions` for small findings outside the severity gate), models, commit rules (with the skill and the approval for a pull request), platforms, client parity |
| Extra checks | The profile | Added to the checks of a role, for example the project's build and test commands |
| Hooks and tools | The project's own configuration | They do not change what Crew's roles may do |

The rules for extensions:

- **The role contract.** Every role, Crew's or a project's, follows the same base rules: write only the assigned paths, never commit, push or start agents, hand back in at most 15 lines, use the report template and the reserved finding IDs. Crew's own roles carry the contract in their instructions. The PM gives the path of the contract in every assignment to a project's role, so that role gets it without copying it.
- **No shadowing.** A project never defines a role, skill or template with the name of a Crew one. Claude Code shows Crew's roles as `crew:developer`. Codex roles are not namespaced, so Crew installs them as `crew-developer`, and projects do not use the `crew` prefix.
- **The core wins a conflict.** If a profile, a project's role or a project's policy contradicts the core, the PM follows the core, reports the conflict to the user, and proposes a fix in Crew or in the project. If a profile's text contradicts a default policy that the project did not replace, the PM follows the default and says that such a rule belongs in the project's own policy.
- **A check makes it visible.** `crew check` reads a repository and reports shadowed names, unregistered roles, profile settings that Crew does not define, a policy name that Crew does not define, a listed policy with no file, a policy file that the profile does not list, and a setting that has no effect because its policy is replaced.

### What lives where

| Layer | Contents | Location |
| --- | --- | --- |
| Kit | Roles, workflow, default policies, templates, skills, scripts | This repository, installed per machine |
| Profile | Product name, commands, layout, platforms, client parity, scope of robustness, safety, add-ons on, policies replaced, review settings, commit rules | `.agents/profile.md` in a personal repository; `~/agent-work/<repo>/profile.md` in overlay mode |
| Project policies | A project's own text for one of the six policies | `.agents/policies/` in a personal repository; `~/agent-work/<repo>/policies/` in overlay mode |
| Project add-ons | A project's own rules for the roles that each add-on names | `.agents/addons/` in a personal repository; `~/agent-work/<repo>/addons/` in overlay mode |
| Change state | OpenSpec change, brief, reports, ledger | The change folder in a personal repository; `~/agent-work/<repo>/` in overlay mode |
| Local extras | Extensions that must not leave one machine, under the same rules as a project's extensions | `~/crew-extras/`, built into the user-level agent folders by the install script |

The kit contains nothing about an employer, a customer or a user's machine.

### Roles

| Role | Default | Job |
| --- | --- | --- |
| PM | Main session | Plans, assigns, triages, keeps the ledger, commits, stops at the user's gates |
| Developer | On | Builds one code area per assignment |
| QA | On by default; the review settings decide | Checks the agreed behavior and its evidence |
| Code analyzer | On by default; the review settings decide | Looks for duplication, complexity, architecture drift and what can be removed |
| Bug hunter | Off; the `bug-hunter` add-on turns it on | Looks for how the code can break outside the agreed scenarios, and suggests how to prevent it |

- Only the PM starts agents. Specialists never commit, push, switch branches or start other agents.
- Every assignment names the skill that started the work (for example `/opsx:apply`) and the path of its instructions, the profile, and the change brief. The specialist reads them; the PM does not paste them.
- Every hand-back is at most 15 lines. Details go in the report file.
- A finding needs a concrete trigger: a path through the code that a real use or a real failure can reach. A risk with no trigger is a note in the report, not a finding. This keeps the bug hunter from producing speculation.

### Communication

Two layers. The plain-language rule is Crew's and is closed. The voice and the names are extensions for each machine.

- **Specialists write in simple words.** Hand-backs, reports, the ledger, OpenSpec artifacts and commit messages follow the core rules of ASD-STE100 Simplified Technical English. Sentences are short, in the active voice and in simple tenses. A procedure gives one instruction in each sentence. Each word has one meaning. Code, commands, quoted errors and product text from the user stay exact. A user decision is paraphrased with its scope and limits, never quoted, and private context stays out. A hand-back starts with its result.
- **The PM may have a voice.** A machine can give the PM a persona for its chat with the user, for example a writer whose style it copies. The voice is a local extra (`~/crew-extras/voice.md`), so it never goes into a repository.
- **The voice stays in the chat.** The ledger, reports, commits, PR descriptions and work-log entries are always in plain words. Others read them, and the next session resumes from them.
- **An image that explains is exact.** When the voice explains a thing with an image or a comparison, every detail of the image is true of the thing, and the cost or the limit of the thing is in the image. With no exact image, the PM explains in plain words. At a gate, one such image may explain a choice that the user must weigh.
- **Gates are asked in plain words.** A question that asks the user to approve something is written plainly, even when the PM speaks in its voice. There must be no doubt about what the user approves.
- **Specialists have names, not voices.** A machine can give each role a name (local extras or the profile). The ledger records the name next to the role. Specialists talk only to the PM, so they need no personality.

### Work distribution

- One change at a time for each repository.
- A change is split into code areas that each need one mental model. Each area is one developer assignment, small enough to finish well inside one usage window.
- Two developers run in parallel only when their areas share no files and neither needs the other's result. The second one works in its own worktree. A change may also run in its own worktree, made from the base branch.
- Reviewers of the same target may run in parallel; in one checkout or worktree, only one of them runs the full test suite at a time. At most four agents run at once, and never more than the client's limit.
- In the shared checkout, specialists never run `stash`, `reset`, `checkout -- <path>`, `restore`, `clean`, `switch`, `rebase`, `worktree add` or `worktree remove`.

### Usage limits

*Left out by the user on 2026-12-19, in the plan of step 3: Claude Code gives the usage readings only to the status line, so they are not easy to get. Crew has no usage reading and no stop point. Each role has a turn limit where the client allows one. The rules below stay as a record and are not built.*

- Both clients have a 5-hour and a weekly usage window for the whole account. The PM and all specialists use the same windows, so a share for each subagent is not possible.
- The profile sets the stop point, for example `usage_stop: 80` (percent used in either window).
- A `crew usage` script gives the same reading for both clients: the percent used and the reset time of each window. Codex: the last `token_count` event with `rate_limits` in the session log under `~/.codex/sessions`, in the file that ends with `$CODEX_THREAD_ID.jsonl`. Claude Code: the `rate_limits` object that the status line receives, saved to a file.
- The PM reads the usage before each assignment and before each review. At the stop point it starts no new run. It records the readings, the finished work and the next step in the ledger, and tells the user. Work continues when both windows are below the stop point or when the user tells it to continue.
- A run that has started can go past the stop point. A turn limit for each role (`maxTurns` in Claude Code) stops a run that does not end. Neither client lets the PM set a limit when it starts a subagent.
- If no reading is available, the PM tells the user and waits for approval before more work.
- This replaces the "Codex usage budget" rule in the user's global Codex instructions, so that both clients follow the same rule. *(Requested by the user on 2026-12-18.)*

### Cloud access

*An add-on, `azure`, by the user's decision of 2026-12-20: not every product needs a cloud.*

- The profile names the cloud, the tool (for Azure, the `az` CLI), the subscriptions and resource groups in scope, and which roles may use it.
- Reading is routine: logs, metrics, resource state and configuration without secrets. Any command that changes a resource needs the user's approval, the same as a push.
- Agents never run commands that print secrets, such as listing keys, connection strings or app settings, unless the user asks. Output that contains secrets or personal data is redacted before it is written anywhere.
- Logs and query results from a cloud stay in the change's reports on that machine. They are never committed to a team repository.

### Ledger

- Every change has one ledger, written only by the PM, in the [ledger format](ledger.md).
- Every agent run gets a ledger row before it starts, so a run that a usage limit or an outage interrupts stays visible.

### OpenSpec versions

- Crew pins the OpenSpec version it is tested with. `crew check` compares the installed CLI, the pin and the version that generated a repository's OpenSpec skills, and warns when they differ.
- A new OpenSpec version comes to Crew first, as its own change: read the release notes, update, look at the changed skills and commands, adjust Crew's rules and move the pin. Then it goes to each repository, one commit for each repository.
- *(Requested by the user on 2026-12-18.)*

### Adoption in a repository

How a repository moves to Crew, in the pilot (step 5) and in the roll-out (step 7). It runs as an OpenSpec change in that repository.

- **No loss of the user's flow.** Before any file is replaced, each local agent file is compared with its Crew counterpart: the roles and agents in `.agents/roles/`, `.claude/agents/` and `.codex/agents/`, the templates, the PM role and output style, `project-facts.md`, `AGENTS.md` and `CLAUDE.local.md`. Each difference that matters becomes one of these, and the user decides each one:
  - already in Crew: nothing to do;
  - specific to the project: a rule in the profile or in a project add-on, in `.agents/addons/` or in the overlay's `addons/` folder in overlay mode;
  - good for every project: a proposal to change Crew itself, as its own change in Crew;
  - out of date: dropped.
  The comparison is a report in the change, with one row for each difference and its decision.
- **Replaced files are kept.** Every file that Crew replaces or deletes is copied first into the change folder, under `before-crew/`, with its original path and a list that gives each file's path and hash and the commit it came from. The folder is archived with the change, so it stays as a reference when a gap shows up later. A Git tag on the commit before the adoption makes a full rollback one command.
- *(Requested by the user on 2026-12-20.)*

Found by a dry run on 2026-12-20 (nothing written; `crew migrate` ran on copies):

- OpenSpec: in each of the three repositories, the update changes 25 skill files, adds the 8 files of the `openspec` router and removes the 12 `/opsx` command files. It removes no workflow skill. Each needs `skillsScope: project`.
- `crew check`: 9 errors in each. The local `developer`, `qa` and `code-analyzer` (in `.agents/roles/`, `.claude/agents/` and `.codex/agents/`) and the `qa-report` and `analysis-report` templates use Crew's names, and there is no profile. `project-facts.md` holds most of a profile. Switchyard also has its own PM role and output style. The project skill `install-dev-build` (WorkLog, Bell Tower) stays.
- `crew migrate` converted the 5 open changes without loss of text, but read some values wrongly: free-text run states became "running" (18 of 42 runs in WorkLog's `extract-dashboard-shell`), and a status with added words, such as "duplicate of ANALYSIS-040" or "deferred (known limitation in design.md)", counted as open (Bell Tower).
- Bell Tower, the pilot, is on `main` with a clean tree and three open changes; their ledgers are the ones `crew migrate` misreads. Switchyard (`ZeusApps.Git`) is on `change/working-tree-follow-ups` with uncommitted work; WorkLog is on a change branch.

Learned in the pilot (Bell Tower, change `adopt-crew` there, merged on 2026-12-20). Its archived change is the model for the next adoptions: its plan, brief, comparison report and ledger.

- **Order.** Install Crew on the machine before the build ends, merge the adoption, and only then start a new change. A change begun before the merge branches from a default branch with no profile, and its specialists run without the project's facts and Safety rules. In the pilot, the new change was rebased onto `main` after the merge.
- **Files the plan must name**, besides the agent files: `.claude/settings.json` with `"outputStyle": "crew:PM"` (without it, Claude Code does not start as the PM); the Codex line in `AGENTS.md`: "In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work"; the local how-to of the old workflow and any link to it; and the main spec of the old workflow, which the change retires with a delta and `retire_capabilities: true`.
- **The comparison** also covers files outside the agent files that describe the old workflow, and lists rules that move to the profile unchanged apart from the rows to decide. Rules for specialists go in Commands, Layout, Scope of robustness, Tests or Safety, because specialists do not read Product rules. The hygiene rules are already in the role contract; do not copy them.
- **Settings** are decided with the comparison: `review` and `models` for that project. The adoption change itself runs on Crew's defaults.
- **Old ledgers:** `crew migrate`, then the PM fills each Now block and the User decisions from the "Before format 1" text, and checks it against the old notes for decisions in free text.
- **Review identity:** when it covers `openspec`, it includes the PM's own files. The PM measures it after its own last write and writes nothing in the change until the hand-back.
- **Checks after the install:** ask a new session in the repository "who are you?" and "which subagents can you start?" in Claude Code and in Codex (`/agents` is gone in Claude Code 2.1.353). Codex answers as Codex until the first repository work, then as the PM.
- **Cost:** in the pilot, 5 developer runs, 1 QA run, 4 analyzer runs (one blocked by the PM's identity mistake) and 4 user decisions; no product code changed.

Learned in Switchyard (change `adopt-crew` there, 2026-12-21):

- The comparison had 19 rows: 10 rules moved to the profile, 6 dropped, 1 already in Crew, 2 proposals for Crew. One blocking finding came from the profile's shape, not its text: a slow suite inside an entry that the developer runs in full.
- The user merged before the trial change and pushed after it. The trial change's push published the adoption too. Its `Validate` passed on Windows; the macOS job got no hosted runner.
- **Cost:** 4 developer runs, 1 QA run, 3 analyzer runs (comparison, final review, recheck) and 8 rows of user decisions in its ledger; no product code changed.

### Platforms

- Windows is the daily platform. Scripts are PowerShell 7, which also runs on macOS. A check that ran on only one system says which one.

## Open questions

| Question | Needed by | Recommendation |
| --- | --- | --- |
| Should OpenSpec keep its skills in each project or install them once per machine (global)? | Step 4a | In each project. Decided by the user on 2026-12-20: "let's put skills on the project level". Earlier the same day: "each approach have pros and cons". In each project: every repository is self-contained and pins its version, and each upgrade is one commit per repository. Global: one install for every project, like Crew, and nothing in a team repository, but all repositories move at once and `crew check` must also read the home folder. Mixing the two is confusing: in Claude Code a personal skill wins over a project skill of the same name, and Codex does not say which one runs. Every repository records `skillsScope: project` in `openspec/config.yaml`, and no global skills are installed. Step 6 may look at it again for team repositories |
| Does the employer allow a plugin from a personal GitHub repository? | Step 6 | The user checks. Fallback: install from a local copy of this repository |
| Does an allow rule stop Claude Code from refusing report writes by a subagent? | Step 3 | No probe. The user's answer of 2026-12-19: agents sometimes cannot write their reports, with no clear reason. The agent then returns the report as text and the PM saves it. Step 3 makes this fallback cover every failed write |
| Does Codex load agent roles from `~/.codex/agents`? | Step 1 | Yes. Tried on 2026-12-18 with Codex 0.178.0 on Windows and a hand-written role: `~/.codex/agents/crew-developer.toml` was listed and started, and a skill in `~/.agents/skills/crew-pm` was available. Both work in a repository that Codex does not trust. The role name comes from the `name` field in the file, not from the file name. Step 1 repeated the trial with the built files and `install.ps1` on 2026-12-18: the three `crew-` roles were listed with their models and efforts, and `crew-developer` started with the role text and the contract. The built `crew-pm` skill was not seen at its install place, because Codex on Windows reads user skills from the real home folder and the trial used a temporary home. The same skill file was listed from Codex's own skills folder. A second trial, with the user's approval, put the built skill into the real `~/.agents/skills` for one session: Codex listed `crew-pm` there, and the folder was removed after |
| Do the Codex roles appear as `crew-developer` and the Claude Code roles as `crew:developer`, beside a project's own roles? | Step 1 | Claude Code: yes. Tried on 2026-12-18 with Claude Code 2.1.353 and a hand-written plugin loaded with `--plugin-dir`: `crew:developer` and the project's `developer` were both listed and each started with its own instructions. The skill is `crew:pm`. `${CLAUDE_PLUGIN_ROOT}` is replaced in agent and skill bodies and not in output styles. The output style is selected as `crew:PM`, not `PM`. Codex: `crew-developer` appears. The project's own role was not loaded in the trial, because Codex ignores the `.codex` folder of a repository it does not trust. Step 1 tried the two together on 2026-12-18 with the built files: in a trusted repository, `crew-developer` and the project's `developer` were both listed, and each answered with its own instructions. The trust entry needs the repository's path with backslashes on Windows. In Codex a project role with the same name wins, and it takes missing fields from the user role. The `crew-` prefix prevents this |
| Should the ledger file be renamed from `findings.md` to `ledger.md`? | Step 2 | Yes, for every open change. Decided by the user on 2026-12-18: the instructions name only `reports/ledger.md`, whose first line is its format version. A kit update reaches every repository on the machine at once, so an open change with an older ledger is converted once with `crew migrate`, which keeps the old text word for word. `crew check` lists open changes that need it. Archived changes keep their files |
| Can Crew rely on the Codex session log for usage readings? | Step 3 | Not needed: the usage readings are left out (see "Usage limits"). Codex 0.179.0 writes them to the session log, in `token_count` events with `rate_limits` |
| What saves Claude Code's usage readings to a file: Bell Tower's status line or a Crew script? | Step 3 | Not needed: the usage readings are left out (see "Usage limits"). Bell Tower does not save them today |

## Building the kit itself

Each step is one OpenSpec change in this repository, run with the same loop. Until step 1 is done, the specialists come from the agent definitions in Switchyard, and each assignment names this repository's checks. From step 1 on, the kit's own plugin is loaded with `--plugin-dir`.
