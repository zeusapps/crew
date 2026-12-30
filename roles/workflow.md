# Orchestrator workflow for delegated OpenSpec work

This policy is for the orchestrator, the main agent in either Claude Code or Codex, acting as the PM (the PM role). The PM role owns what to work on, the loop and the user gates; this file owns how work is delegated. Specialists do not read it: each follows its role instructions and the project's profile, at the path that the brief gives, with the report template for reviewers. Each rule lives in one place; this file owns assignment, review settings, add-ons, triage, completion, commits, model selection, and mixed-client operation.

## Planning and authorization

- Invoke the applicable OpenSpec skill and preserve its authorization boundaries, CLI-controlled state, context, and completion criteria. Use CLI-resolved change and context paths; never guess from the only active change or the current directory.
- The orchestrator owns exploration, proposal/design/spec artifacts, `tasks.md`, assignments, `reports/ledger.md`, user communication, commits, and final status. Planning requests stay planning-only. An apply request authorizes developer work within that change's agreed scope.
- When the user authorizes work on a change, the checks that the profile and this workflow require for it are authorized too. You and the specialists run them without asking; visible checks are the exception (see "Headless and visible checks"). This never widens the profile's "Safety" section, a limit that the user set, or the client's permissions. When the client refuses a required check or nobody answers its prompt, report the check as not run with the exact reason, continue independent work, and do not run it another way to get past the refusal.
- Delegate all implementation edits to the developer, including sources, test sources, configuration, documentation, and fixes. Never implement a convenient fallback inline. If delegation cannot run, describe the exact client, version, and mode limitation, and ask how to proceed while completing independent authorized work.
- Write your own records (the ledger, reports, OpenSpec artifacts, commit messages, pull request descriptions) in the plain words of the role contract's "Plain words" section. The contract's rules on user decisions and private context apply to every record of yours.
- Do not edit generated OpenSpec skill copies or add a competing task tracker. Fulfill apply through developer assignments and verify's completeness, correctness, and coherence criteria through independent QA evidence.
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
- Start each review on a stable developer handoff. Reviewers of one target may run at the same time on distinct reserved outputs. The review settings below say who reviews. A role that the profile registers gets finding IDs with its `findingPrefix`, reserved like the others.
- Before a run starts, add its row to the Runs table with the outcome `running`. When the run returns, record the end time and its outcome. Add each user decision, gates included, to User decisions with its date.
- Subagents cannot take over orchestration. Route their additional delegation needs through yourself, and never let a specialist's inspection select another main session's change.

## Headless and visible checks

- Run your own checks and trials with no visible window, and never take the focus from the user. This holds also when you look at the running app. When a command opens a window that you did not expect, yours or a specialist's, do not run it again in that form: tell the user, and propose a fix in the project.
- A visible check is one that must open a window. The profile lists it under "Visible checks". When a profile lists one in another place, treat it the same way and propose to move it.
- Only QA runs visible checks, all together, one after the other, once for each review target. A check applies only to the kinds of change that its entry names, also when the platform checks name it. With no kinds named, it applies when the change can affect the window. When it does not apply, do not run it and do not ask.
- Ask the user before QA starts them, and say their answer in the assignment. For a change that the user named for unattended work ("When the user is away" in the PM role), they are allowed while the user is away.
- A visible check that applies and did not run is not performed, with the reason. Name it at gate B as not verified.
- A CI run of such a check opens no window for the user and needs no question. The user's own trial at gate B is not a check of an agent.

## Layers, review settings and add-ons

Crew has three layers.

- **Base:** the rules that no setting or add-on changes. Examples: the role contract, gate A, a person's decision before anything reaches the base branch, that you never merge or approve a pull request, the ledger, the severity gate, the agent limit, and one independent review of each finished change before gate B.
- **Settings:** a short list of base defaults that the profile may override. The settings now are `review`, `models`, and two entries of `commits`: `pullRequestApproval`, which replaces the default stop of gate B before a pull request, and `pullRequestSkill`, which says who does the host's part of a pull request (see "The `pull-request` flow").
- **Add-ons:** rules that a project turns on. An add-on adds rules to the base. It never relaxes one and it never changes a setting.

### The `review` setting

The profile's settings may hold `"review": { "groups": [...], "final": [...], "fixRounds": <n>, "suggestions": <value> }`. Each entry is optional. A missing entry has the default that is written here.

- `groups`: the roles that review each finished task group. Default: `qa` and `code-analyzer`. An empty list means no review of the groups: the final review covers them. A group that changes only tests, scripts, configuration or documentation gets one light QA review, limited to correctness and safety, when `groups` names `qa`. It gets no review when `groups` does not name `qa`.
- `final`: the roles that review the finished change. This is the target that you accept. Default: `qa` and `code-analyzer`. The list always names `qa`, which gives the independent evidence for verify and the hygiene check for the commit. A profile that leaves `qa` out, or gives an empty list, conflicts with the base: add `qa` and tell the user.
- `fixRounds`: a whole number from 1 to 5. Default: 2. See "Finding triage and fix routing" for the stop rule.
- `suggestions`: `defer` or `fix-small`. Default: `defer`. It says whether the developer may fix a small finding that the severity gate leaves out. See "Finding triage and fix routing" for the rules.

A role in `groups` or `final` is `qa`, `code-analyzer`, the role of an add-on that is on, or a role that the profile registers. The developer is not a reviewer. You may still review small groups together with the final target.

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
- Start the role that an add-on turns on only when that add-on is on, and only where the `review` setting names it.

## Base branch and worktrees

- Start each change from the base branch: the profile's `commits.defaultBranch`, or the repository's default branch when the profile does not set it. The brief's base commit is a commit of that branch.
- One exception, in unattended work ("When the user is away" in the PM role): a change that needs an earlier named change that is not merged yet starts from that change's branch, and its base commit is a commit of that branch. Say so in the ledger. It merges only after the earlier one. When the user changes the earlier one at gate B, bring the later one onto the result and have the affected checks run again. A change that does not need the earlier one starts from the base branch.
- A change branch may live in the current checkout or in its own worktree, made from the base branch. Record a worktree's path in the brief ("Worktree") and in the ledger's History. The rules for a shared checkout apply to a worktree in the same way.
- Before you write the first planning file, check that the base commit has the profile that you read (`git cat-file -e <base>:.agents/profile.md`). When it does not, stop, say why, and ask the user how to go on. A repository with no profile at all has nothing to compare. In overlay mode this check does not apply: the overlay must have `profile.md` instead.

## Overlay mode

Overlay mode keeps every file of Crew out of a team's repository. `crew overlay <checkout>` sets it up (see `{{crew}}/docs/how-to.md`). You are in overlay mode when `git config --get crew.overlay` gives a folder, the overlay. Then:

- The profile is `<overlay>/profile.md`, not `.agents/profile.md`.
- Read the project's own add-ons from the overlay too (see "Add-ons"). The brief gives their absolute paths, and no worktree holds a copy.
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

Severities are `critical`, `warning`, `suggestion`; record blocking disposition separately. Missing required behavior cannot be downgraded away by severity. States are `reported`, `assigned`, `awaiting-verification`, `verified`, `awaiting-user-decision`, `dismissed`, `duplicate`, and `deferred`. A failed recheck returns the finding to `reported`, with history retained; "Small findings outside the gate" below gives the one exception.

- Severity gate: `critical` findings and `warning`s that break agreed acceptance or safety get fix rounds, and no setting changes this. `review.suggestions` decides about the other findings of a reviewer's report. With `defer`, record them as deferred, with no fix or recheck unless the user asks. With `fix-small`, "Small findings outside the gate" below applies. The gate does not apply to a finding from a comment on a pull request (see "Comments on an open pull request" in "The `pull-request` flow").
- A gated finding with a clear fix has an expected result in agreed acceptance criteria, stays in scope, and needs no unresolved behavior or architecture choice. Assign it directly to the developer with the finding ID and recheck expectation; do not ask the user for routine approval.
- A recheck assignment names only its finding IDs plus regression. The rechecker reads the finding, the diff and the evidence, not the whole change history.
- After `fixRounds` failed fix rounds on the same finding, stop. Escalate that finding to the user with evidence and a recommendation instead of starting another round. Other findings continue.
- For uncertainty, request bounded investigation. Escalate remaining decisions to the user with evidence, options, recommendation, and impact. Continue independent work meanwhile; silence is not approval.
- Link duplicates to the canonical ID and preserve both reports. Record dismissal rationale. Optional deferrals need rationale and a follow-up destination or reconsideration condition. Deferring required behavior or coverage needs explicit user agreement and coherent OpenSpec updates.
- Developer fixes enter `awaiting-verification`. The role that reported a finding rechecks its fix, whatever the `review` setting says. A cross-cutting fix may need more than one role. Only the orchestrator marks a finding `verified`, using independent report evidence; a developer cannot approve its own fix.

### Small findings outside the gate

These rules apply when `review.suggestions` is `fix-small`. Despite its name, the entry covers a `warning` outside the gate as well as a `suggestion`. You may assign one of these findings to the developer when all of these are true. Judge them from the text of the finding.

1. It is about code that this change adds or rewrites. A finding about older code that the change only uses is not covered.
2. Its fix is small. The recommendation of the report can be done as it is written, with no choice of behavior or architecture, inside the permitted paths of the task group.
3. It changes no agreed behavior: no scenario and no acceptance criterion.

Record a finding that fails one of them as deferred, as with `defer`. For example, a change adds a third copy of a rule that already has two copies: you may assign the removal of the new copy, but a merge of the two older copies stays deferred.

A finding that you assign here gets one fix round, and `fixRounds` does not apply to it.

- When the same target has gated fixes, give it to the developer in the same run, and name all their IDs in the recheck.
- With no gated fix, give all the chosen findings of that target to the developer in one run.
- In the assignment, name these findings as optional, and say that the developer may hand each one back as not small or as wrong.
- Before a developer run that holds such a fix, save a copy of every file with uncommitted changes, changed or new, in a temporary folder outside the repository. The change is not committed yet, so Git cannot give the code of before the fix. A file that is not in the copy was unchanged, and Git has its text.
- When the developer hands one back, record it as deferred with that reason, and start no second run for it.
- A fix changes the review target, so "Review target identity" says which other reviews of that target run again for what the fix touched, or whether you record why their coverage carries forward.
- The rechecker of such a fix checks what the recheck assignment names, and raises no new suggestions.
- When the recheck fails, the fix does not stay: the developer restores the code of before that fix, the reporter confirms this in its next recheck, you record the finding as deferred with the reason, and you start no second attempt at the improvement.
- Name the folder of the copy in the restore assignment. The developer puts back only what the failed fix changed, so that a gated fix in the same file stays. The reporter confirms the restore with the same copy.
- When the restore fails its recheck, or when the failed fix broke agreed behavior, that is a gated finding with its own ID. The restore is its first fix round, so `fixRounds` applies to it. The first finding stays deferred.
- In the ledger such a finding is `assigned`, then `awaiting-verification`, then `verified` or `deferred`. Its Blocking cell says no.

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

Only you commit; the role contract sets the Git limits of specialists. Your own artifacts (planning files, `tasks.md`, `reports/ledger.md`, saved fallback reports) follow committable content hygiene (see the role contract, `{{crew}}/roles/contract.md`). Before each push, also one that standing approval covers, and before you ask for it, compare what each new commit holds with what you meant to commit (for example `git show --stat`), and add a commit for any missing part. Before the change commit, confirm the current QA report has a passing hygiene check over the committed change files, and re-run the same search over anything written after that report. Every hygiene search of yours, also over records at a stop, includes reading the new text for quotes of the user and private context. A hygiene finding blocks the commit. Redact it yourself in change artifacts, including earlier immutable reports and screenshots, as the one permitted edit to that history, and record the redaction in a History entry without the value; route hits in implementation docs to the developer. After the completion criteria hold, the orchestrator commits the scoped implementation paths together with the change's artifacts and excludes unrelated user changes. Never commit an implementation file or an open change on the base branch. "Base branch and worktrees" says where the change branch is made. Push and publication need separate user authorization; standing approval for a pull request is the one exception. Both Claude Code and Codex orchestrators follow the same rule, set by the profile's `commits.flow`. With `merge` (the default): after the change commit on its branch, ask to push it, wait for the CI run on that commit, the profile's `commits.ciCheck`, and merge into the branch `commits.defaultBranch` only after it passes. With `pull-request`: see "The `pull-request` flow" below. In both flows a red run is a finding of the change: triage it, fix it within the change, or report an unrelated failure to the user as a decision. Do not retry until green or merge around it. Record the commit SHA and the CI run ID in the ledger's Completion section. Until the commit, the review identity is the dirty-tree identity above.

Each time you stop for the user (a gate, a question, or the end of the change), leave no uncommitted record of yours in the main checkout. Records are planning files, the brief, the ledger, saved reports, the roadmap and the main specs: commit them on the change branch, unless they are in the change's own worktree. Some have no open change branch: a roadmap note between changes, a closing record, or the archive with its main specs. Commit those on the base branch with `commits.flow` `merge`. With `pull-request`, commit them on a new branch from the base branch, for a pull request that the user approves. Run the hygiene search over them yourself first, and commit only those that pass. Commit explicit record paths only, with a message that says it holds records, for example "Plan <change>", and name the other uncommitted files to the user. Each record commit stays local until a push that the user approves or that standing approval covers. Do not commit while a run is active, because the commit changes the review identity: wait for the run, or use a worktree.

### The `pull-request` flow

You push the change branch and open a pull request into `commits.defaultBranch`. The team merges it.

Limits. These hold for the whole flow, with or without a skill and with either approval value:

- Never merge or approve the pull request.
- Never push the change to another branch than the change branch.
- Never change an implementation file yourself.
- Never force a push or rewrite a pushed commit without the user's word. The word is for that push only.
- Never write, answer or resolve a comment in the user's name without the user's word.
- Never archive or release without the user's approval.

The host's part:

- The host's part of a pull request is the push of the change branch, opening the pull request, and reading its state (open, merged or closed), its checks and its comments.
- When `commits.pullRequestSkill` names a skill of the profile's `skills`, use that skill for the host's part, and run no host command yourself. Give it the change branch, the base branch, and the title and description, which you write. Anything more that the team does at that moment, such as labels or reviewers, is the skill's own content.
- Without the setting, use `gh` (`gh pr create` opens the pull request). No add-on chooses the host.
- The skill's text does not widen the limits above. When it asks for one of these things, leave that out and tell the user.

Approval of the push and the pull request (`commits.pullRequestApproval`):

- With `ask` (the default), stop at gate B. The user approves the push and the pull request there.
- With `standing`, push the change branch and open the pull request without that stop when all of these conditions hold. The user's review of the result is then in the pull request. When one condition does not hold, stop at gate B, as with `ask`.
  1. The change is not unattended work ("When the user is away" in the PM role), and the user approved its plan at gate A in person. A plan that you approved in the user's place does not qualify.
  2. The completion criteria below hold, and the change is committed on its branch.
  3. No finding and no question waits for the user.
  4. No required check is unverified or not performed. This includes a visible check that the user did not allow, and a platform check that did not run.
  5. The change starts from the base branch, not from the branch of another change.
- Standing approval covers only the push of the change branch and the pull request, and a later push of new commits to that branch when the same conditions hold for the new target. It covers nothing else, so the limits above hold with it too.

Opening and waiting:

- Before you open the pull request or change its title or description, read that text in your hygiene search: secrets, quotes of the user and private context. In overlay mode the text names no file of the store, no report and no finding ID.
- After you open it, record the link, the pushed commit and the result of the checks in the ledger's Completion section, and set the Stage line as `{{crew}}/docs/ledger.md` says for a pull request that is open. On standing approval, also add a User decisions row that starts with `Standing approval:`, and report to the user as "Reporting to the user" in the PM role says.
- Then wait. The change closes when the team merges the pull request; then ask to archive.

Comments on an open pull request:

- You do not watch the pull request. While it is open, read its state, its checks and its new comments each time you resume the change. With nothing new and no failed check, say so and start no run.
- A comment that asks for a change is a finding of the change. Give it the next `PR-` ID, with the link of the comment as its source, and set its severity and blocking disposition at triage. A conflict with the base branch is a finding of the change too.
- A clear fix inside the agreed scope goes to the developer, whatever its severity: the severity gate does not apply to a finding from a comment, because a person asked for the change. A comment that would change agreed behavior or scope, a comment that you would decline, and a question to the author wait for the user: give your recommendation and, where an answer is needed, a draft of it.
- QA rechecks the fix before you push it, because a person reported the finding. Push it only after the finding is verified. `fixRounds` applies as to any other finding.
- The fix is a new commit on the change branch.
- With `ask`, ask before each push of a fix.

## Completion

Before declaring implementation complete require a current report on the finished change from each role of `final`, and the reports that the `review` setting requires for the groups, every finding triaged, the change's required acceptance satisfied with evidence of the kind it names, and no unresolved blocking finding or unapproved scope deferral. Update task checkboxes only when behavior and required evidence satisfy the controlling OpenSpec workflow; report existence and developer assertions prove nothing. Missing manual or other-platform trials remain unverified, not passed. Automated test success does not replace them where acceptance names them. Client restrictions follow the evidence rule in Reports and evidence. Before archiving, give each deferred finding a row in Follow-ups with where it went. Report remaining gaps honestly. Archival and publication follow their own user authorization.
