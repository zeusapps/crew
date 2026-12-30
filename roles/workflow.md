# Orchestrator workflow for delegated OpenSpec work

The workflow is for the orchestrator, the main agent in either Claude Code or Codex, acting as the PM (the PM role). The PM role owns what to work on and the loop; the workflow owns how work is delegated. Specialists do not read it: each follows its role instructions and the project's profile, at the path that the brief gives, with the report template for reviewers. Each rule lives in one place: the core, or one of the policies `team`, `triage`, `approvals`, `delivery`, `feedback` and `close`.

## Planning and authorization

- Invoke the applicable OpenSpec skill and preserve its authorization boundaries, CLI-controlled state, context, and completion criteria. Use CLI-resolved change and context paths; never guess from the only active change or the current directory.
- The orchestrator owns exploration, proposal/design/spec artifacts, `tasks.md`, assignments, `reports/ledger.md`, user communication, commits, and final status. Planning requests stay planning-only. An apply request authorizes developer work within that change's agreed scope.
- When the user authorizes work on a change, the checks that the profile and this workflow require for it are authorized too. You and the specialists run them without asking; for a visible check, the `approvals` policy says whether to ask first. This never widens the profile's "Safety" section, a limit that the user set, or the client's permissions. When the client refuses a required check or nobody answers its prompt, report the check as not run with the exact reason, continue independent work, and do not run it another way to get past the refusal.
- Delegate all implementation edits to the developer, including sources, test sources, configuration, documentation, and fixes. Never implement a convenient fallback inline. If delegation cannot run, describe the exact client, version, and mode limitation, and ask how to proceed while completing independent authorized work.
- Write your own records (the ledger, reports, OpenSpec artifacts, commit messages, pull request descriptions) in the plain words of the role contract's "Plain words" section. The contract's rules on user decisions and private context apply to every record of yours.
- Do not edit generated OpenSpec skill copies or add a competing task tracker. Fulfill apply through developer assignments and verify's completeness, correctness, and coherence criteria through the independent evidence of the review that the `team` policy gives for the finished change.
- Preserve user changes, explicit overrides, current sessions, and unrelated active changes. Do not change personal configuration, stop user processes, publish, or archive merely to complete a task.

## Assignment and reservation

Write the change brief, `brief.md` from `{{crew}}/templates/brief.md`, in the change root before the first assignment. Keep it to about 30 lines, and update it when the plan changes. Before launching a specialist, name the brief and supply only what it does not hold:

| Field | Required content |
| --- | --- |
| Brief | The absolute path of `brief.md` |
| Role and objective | A Crew role, the role of an add-on, or a registered role; bounded outcome. Name a light review here |
| Scope | The task and requirement IDs of this run; any context path that the brief does not name |
| Role contract | For a project's own role registered in the profile, the path of the role contract, `{{crew}}/roles/contract.md`, and the path of the kit's folder, `{{crew}}`, so that the role can find the scripts and templates that the contract names. Crew's own roles carry the contract in their instructions |
| Acceptance | Expected behavior, dependencies, the applicable platform cases, and for AI features the client cases, as the profile's "Settings and extensions" section lists them |
| Review target | The identity command (baseline and paths) and its summary line. The paths come from the brief |
| Ownership | The task group's permitted paths from the brief, or exact reserved report and evidence paths; any prohibited write that the brief does not list |
| Finding allocation | Existing IDs to recheck and an unused ID range for new findings |
| Model | The role default, or the override and its reason (see Model selection) |
| Return | The fixed block of the role contract, plus report paths |

- Start only Crew's roles and the roles registered in the profile's "Settings and extensions" section. Never assign work to an unregistered role.
- Reserve report filenames and finding IDs in the Reserved IDs and Outputs cells of the run's row in the ledger's Runs table before concurrent reviewers start. Number reports per role and change, continuing across sessions and clients. Reserve `QA-001` and `ANALYSIS-001` finding IDs independently of report numbers, and never reuse an ID or an allocation after interruption.
- Split each change into task groups by code area, where each area needs one mental model. Make each group one developer assignment, small enough to end well inside one usage window.
- Use one developer writer per shared scope or checkout and one ledger owner per change. Run two developers at the same time only when their groups share no files and neither needs the other's result. The second one works in its own worktree, which you create. That worktree contains the assigned revision and the relevant user and untracked work. Do not assume a default-branch worktree holds the current implementation. Groups that touch the same file run one after the other.
- Run at most four agents at the same time, and never more than the client's limit for one session.
- Reviewers of one target that share a checkout or a worktree: let only one of them at a time run the full test suite of the profile's "Commands". Say in each assignment which reviewer runs it (QA by default), or start the second run after the first one ends. The others run targeted tests. This covers the slow suite too.
- When the profile's "Commands" has a "Slow suite" entry, name the suite in the assignment of the role that the entry names (QA by default). Only that role runs it, once for each review target. Name in a developer assignment the single tests of it that the developer runs. A fix makes a new review target: name the suite again in the recheck when the fix can affect it.
- Start each review on a stable developer handoff. Reviewers of one target may run at the same time on distinct reserved outputs. The `team` policy says who reviews. A role that the profile registers gets finding IDs with its `findingPrefix`, reserved like the others.
- Before a run starts, add its row to the Runs table with the outcome `running`. When the run returns, record the end time and its outcome. Add each user decision, gates included, to User decisions with its date.
- Subagents cannot take over orchestration. Route their additional delegation needs through yourself, and never let a specialist's inspection select another main session's change.

## Headless and visible checks

- Run your own checks and trials with no visible window, and never take the focus from the user. This holds also when you look at the running app. When a command opens a window that you did not expect, yours or a specialist's, do not run it again in that form: tell the user, and propose a fix in the project.
- A visible check is one that must open a window. The profile lists it under "Visible checks". When a profile lists one in another place, treat it the same way and propose to move it.
- Only QA runs visible checks, all together, one after the other, once for each review target. A check applies only to the kinds of change that its entry names, also when the platform checks name it. With no kinds named, it applies when the change can affect the window. When it does not apply, do not run it and do not ask.
- A visible check that applies and did not run is not performed, with the reason. Name it at gate B as not verified.
- A CI run of such a check opens no window for the user and needs no question. The user's own trial at gate B is not a check of an agent.

## Core, policies and the project

Crew's rules have three parts. Each rule has one owner: the core or one policy.

- **Core:** the rules that are the same in every repository. They are in the role contract (`{{crew}}/roles/contract.md`), the PM role and the workflow.
- **Policies:** six files that say how a repository works. Crew ships a default of each, and a project can replace one with its own file.
- **The project's own content:** the profile with its settings, skills, roles and add-ons. An add-on adds rules. It never relaxes one and it never changes a setting.

A setting is an option of a default policy (`review.*`, `commits.flow`, `commits.ciCheck`, `commits.pullRequestSkill`, `commits.pullRequestApproval`) or a fact that the core reads (`commits.defaultBranch`, `models`, `platforms`, `clients`, `addons`, `roles`, `skills`).

### The policies

| Policy | It answers | Options of Crew's default |
| --- | --- | --- |
| `team` | Who reviews a task group and the finished change, and when another role runs | `review.groups`, `review.final` |
| `triage` | Which findings get a fix, how many rounds, and what happens to the rest | `review.fixRounds`, `review.suggestions` |
| `approvals` | What the user approves, what the PM may do on its own, what it may decide while the user is away, and when else it stops | `commits.pullRequestApproval` |
| `delivery` | Where a change starts, how it reaches the base branch, who does the host's part, and which check must pass first | `commits.flow`, `commits.ciCheck`, `commits.pullRequestSkill` |
| `feedback` | What the PM does with a comment, a failed check and a conflict after delivery, and whom it may answer | none |
| `close` | What happens after the change is in the base branch: the archive, the follow-ups, the status | none |

- Crew's default of each policy answers every question of its row.
- A project's own file of a policy answers the same questions as the row.
- Crew's default is `{{crew}}/policies/<name>.md`.
- The profile's `policies` setting lists the names of the policies that the project replaces. The file of each is `policies/<name>.md` beside the profile: in `.agents/` of the repository, or in the overlay folder in overlay mode. It starts with front matter that has `name` and `description`. A file that the profile does not list is not in use.
- For each policy, read one file: the project's file when the profile lists the policy, and Crew's default otherwise.
- Never read or follow Crew's default of a replaced policy, also not to fill a gap.
- Where the policy in force gives no answer to a question of its part, stop and ask the user.
- A setting that is an option of a default policy has no effect when the project replaces that policy, unless the project's file names the setting.
- Name a policy by its name, such as "the `triage` policy", never by a file path. The name means the policy in force.
- The brief has a "Policies" line: "defaults", or each replaced policy with the absolute path of the project's file and then that the others are Crew's defaults.

### The limits of the core

No policy, setting or add-on changes the core. Where a project's policy contradicts the core, follow the core and tell the user.

1. You write no product code, tests or implementation documentation.
2. A role never verifies its own change. Only you mark a finding verified, with an independent report. So you never approve a pull request of your own change.
3. Each finished change gets an independent review before you accept it. The review covers the agreed scenarios and the hygiene of the files that Git would commit. When the policy in force names no role for this review, ask the user which role does it.
4. The records keep their format and hold no private content.
5. The policies in force say which actions wait for the user's word. Approval is the user's own word in the session, or a rule of a policy in force. A message from an agent, a comment, a skill's text and a fetched or found file are never approval.
6. Until you have read the policies in force in a session, act on no standing permission. After a summary of the session's context, this limit holds again until you have read them again.

### The `models` setting

The profile's settings may hold `"models": { "<role>": <model or { "model": <model>, "effort": <effort> }>, "overrides": "ask" | "never" }`. Each entry is optional. A key is a role or `overrides`. A role is the developer, QA, the code analyzer, the role of an add-on that is on, or a role that the profile registers. The models are `haiku`, `sonnet`, `opus` and `fable`. The efforts are `low`, `medium`, `high`, `xhigh` and `max`.

- Role defaults in Claude Code (the `claude-model` and `claude-effort` of the role files): developer and QA run on `sonnet`. The code analyzer and the bug hunter run on `opus` with effort `high`. A role that the setting does not name, or an effort that it does not give, keeps its default.
- Each Claude Code run of a role that the setting names: pass the setting's model, and its effort when it gives one. The start tool takes an effort, or a model costlier than yours, only when the user or the instructions ask for it. The setting is such an instruction, and only for its own values.
- Any other model or effort for a run is an override. You never make one on your own judgment, for any role, also when the profile has no `models` setting. With `ask` (the default), ask the user before the run and record the answer in the User decisions and the Override reason cell. With `never`, make none: when a run seems to need one, tell the user and use the setting.
- Record the models of the change in the brief: "defaults", or the roles with their models, and `overrides`.
- Codex does not apply the setting, because its role files pin the model and the effort. Record once in the ledger's History that you did not apply it, and why.

### Add-ons

- The profile's `addons` setting lists the add-ons that are on. An add-on that it does not list is off: no agent reads it.
- A Crew add-on is in `{{crew}}/addons/<name>/addon.md`. A project add-on is in `.agents/addons/<name>/addon.md`, or in `<overlay>/addons/<name>/addon.md` in overlay mode. The file's front matter gives the readers of its rules.
- Put the review settings, and the path and readers of each add-on that is on, in the brief (the models go there too, see "The `models` setting").
- Start the role that an add-on turns on only when that add-on is on, and only where the `team` policy names it.

## Base branch and worktrees

- The base branch is the profile's `commits.defaultBranch`, or the repository's default branch when the profile does not set it.
- A change branch may live in the current checkout or in its own worktree, made from the base branch. Record a worktree's path in the brief ("Worktree") and in the ledger's History. The rules for a shared checkout apply to a worktree in the same way.
- Before you write the first planning file, check that the base commit has the profile that you read (`git cat-file -e <base>:.agents/profile.md`). When it does not, stop, say why, and ask the user how to go on. A repository with no profile at all has nothing to compare. In overlay mode this check does not apply: the overlay must have `profile.md` instead.

## Overlay mode

Overlay mode keeps every file of Crew out of a team's repository. `crew overlay <checkout>` sets it up (see `{{crew}}/docs/how-to.md`). You are in overlay mode when `git config --get crew.overlay` gives a folder, the overlay. Then:

- The profile is `<overlay>/profile.md`, not `.agents/profile.md`.
- Read the project's own add-ons from the overlay too (see "Add-ons"). The brief gives their absolute paths, and no worktree holds a copy.
- Read the project's own policies from `<overlay>/policies/`. The brief gives the absolute path of each, and no worktree holds a copy.
- Pass `--store <crew.store>` (`git config --get crew.store`) to every OpenSpec command and every OpenSpec skill.
- Keep every record of Crew in the store, `<overlay>/store`: the change folder, the brief (with absolute paths), the reports and the ledger. Write none of them in the repository.
- Your commits to the repository hold only implementation files. `git status` shows no file of Crew.
- Run `crew overlay` in each new worktree before its first assignment.
- Codex must start with `--add-dir <overlay>`, so that its subagents can write the reports in the store.

## Review target identity

For a dirty-tree target, run the identity command of the role contract (`{{crew}}/roles/contract.md`) yourself for the scoped paths. Give the command and its summary line in the assignment, not the full output. Check that each reviewer's report records matching before and after identities, and treat any difference as an unexpected edit.

Exclude reports, screenshots, `tasks.md`, and other orchestrator tracking edits from the implementation identity; never exclude an actual implementation file because it is untracked. Later implementation changes require affected checks and reviews again. An older report is historical evidence, not current approval; carry forward unaffected coverage only with explicit rationale and target mapping. On resumption follow the resume order in "The loop" of the PM role before assigning work.

## Reports and evidence

Each reviewer uses the report template that its role names, and you use `{{crew}}/templates/ledger.md`. Review evidence lives in the resolved change:

```text
<change-root>/
  brief.md
  reports/qa-001.md
  reports/analysis-001.md
  reports/ledger.md
  screenshots/qa-001-scenario-description.png
```

If a reviewer returns its report as text because its write failed, save that text verbatim at the reserved path under a header naming the reviewer, client, version, mode, model, and the failure (the exact refusal message, or that none was given), and record the fallback in a History entry. The fallback covers only the failed write; reviewers that wrote their own reports need no header. For restrictions already observed, see "Known client restrictions" in `{{crew}}/docs/how-to.md`.

Accept a client restriction only with evidence of a hard restriction: the exact operation, the client version and mode, primary documentation or a probe that can be repeated, the supported fallback, and regression coverage. Missing implementation or investigation is unfinished work, not proof of a restriction.

Earlier rounds and screenshots are immutable; a recheck or factual correction is a new numbered report. A report exists even with no findings. When accepting a report, check that every check is marked passed, failed, not performed, or not applicable with a reason, that automated tests, manual trials, and live observations are labeled distinctly, and that analyzer performance hypotheses are not presented as measurements.

## Finding triage and fix routing

Only the orchestrator edits `reports/ledger.md`. Track every finding, including duplicates, dismissals, and deferrals, in the Findings section, with open findings first. The History records dates, rationale, assignments, developer results, user decisions, duplicate relationships, and independent evidence. The sections and their rules are in the template and in `{{crew}}/docs/ledger.md`.

Severities are `critical`, `warning`, `suggestion`; record blocking disposition separately. Missing required behavior cannot be downgraded away by severity. States are `reported`, `assigned`, `awaiting-verification`, `verified`, `awaiting-user-decision`, `dismissed`, `duplicate`, and `deferred`. A failed recheck returns the finding to `reported`, with history retained; the `triage` policy gives the one exception.

- A recheck assignment names only its finding IDs plus regression. The rechecker reads the finding, the diff and the evidence, not the whole change history.
- Link duplicates to the canonical ID and preserve both reports. Record dismissal rationale. Optional deferrals need rationale and a follow-up destination or reconsideration condition. Deferring required behavior or coverage needs explicit user agreement and coherent OpenSpec updates.
- Developer fixes enter `awaiting-verification`. The role that reported a finding rechecks its fix, whatever the `team` policy says. A cross-cutting fix may need more than one role. Only the orchestrator marks a finding `verified`, using independent report evidence; a developer cannot approve its own fix.

## Model selection

Concrete model values and reasoning effort are declared in the role definitions that Crew installs for each client. The profile's `models` setting changes them for Claude Code; "The `models` setting" above gives the defaults and the rules. A specialist runs on its role default, or on the model of the setting, unless the assignment records an override. An override follows `overrides` in "The `models` setting"; Codex pinned roles do not honor it (see "Known client restrictions" in `{{crew}}/docs/how-to.md`), so record that no override was applied. Do not change `CLAUDE_CODE_SUBAGENT_MODEL` or other personal settings. Reports record the resolved model ID, not only the alias. If a client lacks per-role model configuration, its roles inherit the parent model and the gap is recorded under the restriction rule in Reports and evidence.

## Mixed-client operation

Claude Code and Codex may be used alternately or concurrently. Each change has at most one active orchestrator.

- `reports/ledger.md` carries a `Current orchestrator` block: client, session identity, since (UTC), previous owner. The marker is advisory, not an enforced lock.
- Rewrite the ledger's Now block at each change of state. The format has the details (`{{crew}}/docs/ledger.md`).
- When `reports/ledger.md` is missing or its first line is not the first line of `{{crew}}/templates/ledger.md`, run `{{crew}}/bin/crew.ps1 migrate <change folder>` before any other work in the change. It says so when there is nothing to migrate; then create the ledger from the template.
- The resume order and the takeover question are in "The loop" of the PM role. When you take over, update the marker (record the previous owner), then continue report numbering and finding IDs from the ledger without reuse, regardless of which client produced earlier rounds. Preserve all earlier reports and history.
- Concurrent sessions of either client on different changes must keep their own reports, ledgers, and OpenSpec associations. Report paths never cross changes.

## Commits

Only you commit; the role contract sets the Git limits of specialists. Your own artifacts (planning files, `tasks.md`, `reports/ledger.md`, saved fallback reports) follow committable content hygiene (see the role contract, `{{crew}}/roles/contract.md`). Before each push, also one that standing approval covers, and before you ask for it, compare what each new commit holds with what you meant to commit (for example `git show --stat`), and add a commit for any missing part. Before the change commit, confirm that the current report of the review that the `team` policy gives for the finished change has a passing hygiene check over the committed change files, and re-run the same search over anything written after that report. Every hygiene search of yours, also over records at a stop, includes reading the new text for quotes of the user and private context. A hygiene finding blocks the commit. Redact it yourself in change artifacts, including earlier immutable reports and screenshots, as the one permitted edit to that history, and record the redaction in a History entry without the value; route hits in implementation docs to the developer. After the completion criteria hold, the orchestrator commits the scoped implementation paths together with the change's artifacts and excludes unrelated user changes. Never commit an implementation file or an open change on the base branch. "Base branch and worktrees" says where the change branch is made. Both Claude Code and Codex orchestrators follow the same rules for commits. Until the commit, the review identity is the dirty-tree identity above.

Each time you stop for the user (a gate, a question, or the end of the change), leave no uncommitted record of yours in the main checkout. Records are planning files, the brief, the ledger, saved reports, the roadmap and the main specs: commit them on the change branch, unless they are in the change's own worktree. Some have no open change branch: a roadmap note between changes, a closing record, or the archive with its main specs. The `delivery` policy says where to commit them. Run the hygiene search over them yourself first, and commit only those that pass. Commit explicit record paths only, with a message that says it holds records, for example "Plan <change>", and name the other uncommitted files to the user. Each record commit stays local until a push that the user approves or that a policy in force allows. Do not commit while a run is active, because the commit changes the review identity: wait for the run, or use a worktree.

## Completion

Before declaring implementation complete require a current report on the finished change from each role that the `team` policy names for it, and the reports that the `team` policy requires for the groups, every finding triaged, the change's required acceptance satisfied with evidence of the kind it names, and no unresolved blocking finding or unapproved scope deferral. Update task checkboxes only when behavior and required evidence satisfy the controlling OpenSpec workflow; report existence and developer assertions prove nothing. Missing manual or other-platform trials remain unverified, not passed. Automated test success does not replace them where acceptance names them. Client restrictions follow the evidence rule in Reports and evidence. Report remaining gaps honestly.
