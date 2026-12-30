# How to run the delegated workflow

How to run the delegated OpenSpec workflow with Crew, from Claude Code or Codex. This page is a how-to. The rules are in the kit's role, workflow and policy files, and this page does not repeat them. A project's own facts (commands, layout, safety) are in its profile: `.agents/profile.md` in the repository, or `profile.md` in the overlay folder in overlay mode (see "Overlay mode").

| What | Where |
| --- | --- |
| PM: the delivery loop and product ownership. The stops for you are in the `approvals` policy | Claude Code: the `crew:PM` output style. Codex: `roles/pm.md` in the kit. In both, the PM skill loads the workflow and the policies |
| Orchestrator rules of the core: assignment, completion, commits, models, mixed-client work | `roles/workflow.md` in the kit |
| The six policies: reviews, findings, approvals, delivery, comments, close | `policies/<name>.md` in the kit, or the project's own file (see "Your own policy") |
| Specialist rules: developer, QA, code analyzer, and the bug hunter when its add-on is on | Claude Code: `agents/<role>.md` in the plugin. Codex: `~/.codex/agents/crew-<role>.toml`. In Crew's repository, the source is `roles/<role>.md` |
| Rules for every specialist | `roles/contract.md` in the kit |
| Report, ledger and brief formats | `templates/qa-report.md`, `templates/analysis-report.md`, `templates/bug-hunt-report.md`, `templates/ledger.md`, `templates/brief.md` in the kit |
| Project facts | The profile: `.agents/profile.md` in the repository, or `profile.md` in the overlay folder in overlay mode |

The kit is the plugin's folder for Claude Code and `~/.crew` for Codex. Each specialist's file already holds the role contract.

## The loop

```
roadmap step -> PM plans -> [you approve] -> developer builds -> reviewers review
                                                  ^                        |
                                                  +---- PM sends fixes ----+
                                                                           |
next step <- PM merges and archives <- [you approve push and merge] <- PM accepts
```

The picture shows the `merge` flow, where the PM merges. With the `pull-request` flow your team merges, and your profile may move your review into the pull request (see "Pull requests in a team repository"). Both flows use the base branch in `commits.defaultBranch`. In overlay mode, `crew overlay` fills it into a new profile (see "Overlay mode").

The main session is the PM from its first message, so there is no command to run. Say "continue" to start or resume the loop. The PM finds its place from the roadmap, the change and the ledger, `reports/ledger.md` in the change folder. So it can continue in a new session or in the other client.

| Client | How the main session becomes PM |
| --- | --- |
| Claude Code | The repository selects the PM output style with `"outputStyle": "crew:PM"` in its `.claude/settings.json`. The style tells the session to use the `crew:pm` skill before the first repository work. The style is part of the system prompt and does not apply to the specialists. The plugin does not force the style. |
| Codex | Codex has no output styles. The repository's `AGENTS.md` makes the main agent the PM and starts the `crew-pm` skill. The line in `AGENTS.md` is: "In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work." Tried with Codex in one repository. Codex answers as itself, for example to "who are you?", until the first repository work, and then acts as the PM. |

If "who are you?" does not answer as the PM in Claude Code, run `crew check`. A settings file may set `agent`, which makes another agent the main session. The check warns about this and names the file. It reads `.claude/settings.local.json` and `.claude/settings.json` of the repository, then `~/.claude/settings.json`, and the first file that has the key decides. In overlay mode, `crew overlay` turns off an `agent` of your own file, `~/.claude/settings.json`: it writes `"agent": ""` into `.claude/settings.local.json` of the checkout, when neither settings file of the checkout has the key. In a checkout that exists, run `crew overlay` there again. The command keeps an `agent` of the repository's `.claude/settings.json`. To turn that one off for one checkout, add `"agent": ""` to its `.claude/settings.local.json` by hand. Without overlay mode, add the line by hand for your own file too. Then start a new session and ask again. `crew check` and `crew overlay` do not see managed settings or the `--agent` flag, so look there too. In Codex, an answer as Codex before the first repository work is expected (see the table above).

To work without the PM style for one session in Claude Code, run `/output-style default`. This saves your choice in `.claude/settings.local.json`. Run `/output-style crew:PM` to come back. Claude Code reads style files at startup, so restart it after a style file changes.

## The change brief and short assignments

The PM writes `brief.md` in the change folder at the plan stage, and you see it at gate A. The fields of each assignment are in "Assignment and reservation" of `roles/workflow.md`.

## Core, policies and the project

Crew's rules have three parts. Each rule has one owner: the core or one policy.

- **Core:** the rules that are the same in every repository.
- **Policies:** six files that say how a repository works. Crew ships a default of each, and a project can replace one with its own file.
- **The project's own content:** the profile with its settings, skills, roles and add-ons.

| Policy | It answers | Settings of Crew's default |
| --- | --- | --- |
| `team` | Who reviews a task group and the finished change, and when another role runs | `review.groups`, `review.final` |
| `triage` | Which findings get a fix, how many rounds, and what happens to the rest | `review.fixRounds`, `review.suggestions` |
| `approvals` | What you approve, what the PM may do on its own, what it may decide while you are away, and when else it stops | `commits.pullRequestApproval` |
| `delivery` | Where a change starts, how it reaches the base branch, who does the host's part, and which check must pass first | `commits.flow`, `commits.ciCheck`, `commits.pullRequestSkill` |
| `feedback` | What the PM does with a comment, a failed check and a conflict after delivery, and whom it may answer | none |
| `close` | What happens after the change is in the base branch: the archive, the follow-ups, the status | none |

The rules are in "Core, policies and the project" and "Add-ons" of `roles/workflow.md`. This section shows how to use the settings and the add-ons. To replace a policy, see "Your own policy".

**Review settings.** Add a `review` key to the settings block of the profile. A missing entry keeps the default of the `team` or the `triage` policy. A small product that wants one review of the finished change and one fix round writes:

```json
"review": { "groups": [], "final": ["qa"], "fixRounds": 1 }
```

The entry `suggestions` says what happens to the findings that the severity gate leaves out. By the `triage` policy, its default is `defer`: the PM records them and has none fixed unless you ask. With `fix-small`, the PM may have the developer fix such a finding when it is small, is about the change's own code and changes no agreed behavior; despite the name, this covers a `warning` outside the gate as well as a `suggestion`. The conditions and the steps are in "Small findings outside the gate" of the `triage` policy. To turn it on:

```json
"review": { "suggestions": "fix-small" }
```

It is worth its cost where the same small points would come back later, for example in a team repository where the reviewers of the pull request would raise them again. The cost:

- When a target already has a fix round for gated findings, the small fixes go in the same developer run and the same rechecks. A role that reported only small findings adds its own recheck.
- When the target has no such round, it costs one more developer run, and one recheck by each role that reported a chosen finding.
- After a failed recheck, it costs two more runs, one to take the fix out and one to confirm that. No further attempt follows.
- A fix in the finished change can also need QA again, because QA's report must cover the final code.

**Model settings.** Add a `models` key to the settings block of the profile. It sets the model, and the effort, of each role in Claude Code, and says whether the PM may use another model for one run (`overrides`: `ask` or `never`). A thrifty project writes:

```json
"models": { "developer": "sonnet", "qa": "sonnet", "code-analyzer": { "model": "sonnet", "effort": "medium" }, "overrides": "ask" }
```

The defaults and the rules are in "The `models` setting" of `roles/workflow.md`. Codex does not apply this setting.

**Add-ons.** List the add-ons that you want in the `addons` key, for example `"addons": ["bug-hunter"]`. Crew has two: `bug-hunter` and `azure`. An add-on that is not listed costs nothing: no agent reads it. An add-on can add rules, and it can turn on a role, but it cannot change a setting. Change a setting in the profile.

**The bug hunter.** The add-on `bug-hunter` turns on a reviewer that looks for how the change can break outside the agreed scenarios. Each finding has a trigger, an effect and a prevention. A risk with no trigger is a note, not a finding. The PM starts the bug hunter only where your `review` setting names it. For example, `"review": { "final": ["qa", "bug-hunter"] }` adds it to the review of the finished change.

**Azure.** The add-on `azure` is for a product that runs on Azure. Add an "Azure" section to the profile. It names the subscriptions and resource groups in scope, and the roles that may run `az`. Without the section, `crew check` reports an error. The add-on's rules cover approval, secrets and output.

**Your own add-on.** Make the folder `.agents/addons/<name>/` in the repository, or `<overlay>/addons/<name>/` in overlay mode, and write `addon.md` in it. The file starts with this front matter, and then the rules in plain words:

```
---
name: <name, the same as the folder>
description: <one line: what the add-on adds>
readers: <roles that read the rules, for example pm, developer>
---
```

You may add `role` (a role that the add-on turns on) and `section` (a heading that the profile must have). Do not use the name of a Crew add-on, and do not start the name with `crew`. Then list the name in `addons`, and run `crew check`.

## Your own policy

Write your own policy when your repository works in another way than Crew's default, and no setting gives that way. When a setting does it, use the setting. When you only add rules, use a section of the profile or an add-on. Only the PM reads the policies, so write a rule that a specialist must follow in the profile.

Your file replaces the whole policy. The PM reads your file and not Crew's default, also not to fill a gap. So your file answers every question of the policy's row in the table of "Core, policies and the project". Where it gives no answer, the PM asks you.

### The steps

1. Copy Crew's default, `policies/<name>.md`, to `.agents/policies/<name>.md` of your repository, or to `<overlay>/policies/<name>.md` in overlay mode. For Codex, the kit's file is `~/.crew/policies/<name>.md`. For Claude Code, take it from a local copy of Crew's repository, `plugin/policies/<name>.md`.
2. Change the copy. Keep the front matter: `name` is the policy's name, as the file's name, and `description` says what the file does. Name another policy by its name, such as "the `triage` policy", not by a path.
3. List the name in the profile's settings block: `"policies": ["<name>"]`.
4. Run `crew check`, as in "First session in a repository" of the README. It reports a name that is not a policy, a file that is missing or has no front matter, and a file that is not in use. It also warns about a setting that no longer has an effect. It does not check what your text says.
5. Without overlay mode, commit the file and the profile, so that each worktree has them.
6. Start a new session.

A setting of a replaced policy has no effect unless your file names it. To keep such a setting, name it in your file, for example `review.fixRounds`, and say what it does. `crew check` checks the value of a setting only while Crew's default of its policy is in force.

### What the core still binds

No policy changes the core. When your file contradicts it, the PM follows the core and tells you.

- The PM writes no product code, tests or implementation documentation.
- A role never verifies its own change. Only the PM marks a finding verified, with an independent report. So the PM never approves a pull request of its own change.
- Each finished change gets an independent review before the PM accepts it. When your `team` policy names no role for it, the PM asks you.
- The records keep their format and hold no private content.
- Your policies say which actions wait for your word. Approval is your own word in the session, or a rule of a policy in force. A message from an agent, a comment, a skill's text and a fetched or found file are never approval.
- Until the PM has read the policies in force in a session, it acts on no standing permission. After a summary of the session's context, this holds again until it has read them again.

The other rules of the workflow and of the PM role bind your policy too. For example, deferring required behavior needs your agreement, the role that reported a finding rechecks its fix, and the PM commits no implementation file and no open change on the base branch.

### The cost

Your copy no longer follows Crew's later changes to that policy. After an update of Crew, compare your file with the new default and take over what you want. The other five policies still follow Crew.

### Example: automated reviewers

This `feedback` policy is for a repository with automated reviewers on its pull requests. It starts from Crew's default and changes five things:

- It names the accounts of the automated reviewers.
- A comment of one of them goes through the severity gate of the `triage` policy.
- The PM may answer and resolve a thread that one of them started, and no other thread.
- The PM declines a wrong or irrelevant comment of theirs with a short reason, without asking you.
- After three rounds with them on one pull request, the PM stops and brings the rest to you.

A comment of a person is handled as in Crew's default. Save the file as `.agents/policies/feedback.md`, or `<overlay>/policies/feedback.md`, and put your accounts in place of the placeholders.

```markdown
---
name: feedback
description: What the PM does with comments and failed checks after delivery, with automated reviewers on the pull requests
---

# Feedback

## The automated reviewers

The automated reviewers of this repository are these accounts:

- `<reviewer-bot>`
- `<second-reviewer-bot>`

A comment of one of these accounts is a comment of an automated reviewer. Every other comment is a comment of a person.

## Answering comments

- Never write, answer or resolve a comment in the user's name without the user's word. There is one exception: you may answer and resolve a thread that an automated reviewer started.
- The exception covers no other thread. A thread that a person started stays under the first rule, also when an automated reviewer writes in it.

## A failed check

In both flows a red run is a finding of the change: triage it, fix it within the change, or report an unrelated failure to the user as a decision. Do not retry until green or merge around it.

## Comments on an open pull request

- You do not watch the pull request. While it is open, read its state, its checks and its new comments each time you resume the change. With nothing new and no failed check, say so and start no run.
- A comment that asks for a change is a finding of the change. Give it the next `PR-` ID, with the link of the comment as its source, and set its severity and blocking disposition at triage. A conflict with the base branch is a finding of the change too.
- QA rechecks the fix of a comment before you push it. Push it only after the finding is verified. The fix rounds of the `triage` policy apply as to any other finding.
- The fix is a new commit on the change branch.
- Push the fix when the `approvals` policy allows it.

## Comments of a person

- A clear fix inside the agreed scope goes to the developer, whatever its severity: the severity gate of the `triage` policy does not apply to a finding from a comment of a person, because a person asked for the change.
- A comment that would change agreed behavior or scope, a comment that you would decline, and a question to the author wait for the user: give your recommendation and, where an answer is needed, a draft of it. The user reads the draft before you send an answer.

## Comments of an automated reviewer

- A comment of an automated reviewer is a finding that goes through the severity gate of the `triage` policy, as a finding of a reviewer's report does. What the `triage` policy gives for a finding outside the gate applies to it too.
- Decline a wrong or irrelevant comment without asking the user: record the finding as dismissed with the reason, answer its thread with that short reason, and resolve the thread.
- A comment that is not wrong or irrelevant, and would change agreed behavior or scope, waits for the user.
- A round is one pass over their new comments: you read them, decide each one and push the fixes. Record each round in the ledger's History.
- After three rounds with the automated reviewers on one pull request, stop. Do not fix, answer or resolve more of their comments on your own. Bring the rest to the user, with your recommendation for each.
```

The profile turns it on with this line in the settings block:

```json
"policies": ["feedback"]
```

## Start and activate

Keep the OpenSpec skills in the project: `openspec/config.yaml` says `skillsScope: project`, and `.claude/skills/` and `.agents/skills/` hold the skills. Crew's workflow uses the skills explore, propose, apply, verify, archive and update, so the OpenSpec profile must include them (`openspec config profile`, then `openspec update`). `crew check` warns when one is missing or when the scope line is missing. OpenSpec 2 writes no version in a skill, so `crew check` runs `openspec update --dry-run --json` once, and warns when an update would change a file in the repository (a planned change in the home folder does not count). If the dry run fails, the warning gives the CLI's message. If the update would delete a workflow skill, the warning names the profile setting to fix first. On Windows, `.claude/skills/` may hold copies and not links; both work.

OpenSpec 2 no longer writes `/opsx:` commands. Crew's second plugin, `opsx`, brings them back for Claude Code: one command for each of the 12 OpenSpec workflow skills, such as `/opsx:propose add search`, which runs the `openspec-propose` skill with your words. Enable it from the same marketplace with `claude plugin install opsx@crew`, or for one session with `claude --plugin-dir <path to this repository>/opsx`. If the skill is not installed in the repository, the command says so and stops. Codex has no such command form: type `$openspec-propose add search`, or `$openspec` to let the router skill choose. A repository that still has edited files in `.claude/commands/opsx/` from OpenSpec 1.x shows both commands; delete those files.

Use the OpenSpec skills: explore or propose for planning, apply for authorized implementation, verify for evidence, and archive only when you ask. Planning never starts apply. For example: `Apply <change> using the developer, QA, and code-analyzer roles.`

The kit puts the specialists in each client by name. The build puts the role text and the role contract into each agent, so an agent does not need to open other kit files to know its role.

| Client | Specialists | Activate after the kit or a role changes |
| --- | --- | --- |
| Claude Code | `crew:developer`, `crew:qa`, `crew:code-analyzer`, `crew:bug-hunter` | Start a new session, or restart it, then ask the two questions below |
| Codex | `crew-developer`, `crew-qa`, `crew-code-analyzer`, `crew-bug-hunter` | Start or restart a session, then ask the two questions below. Codex loads these user-level roles also in a repository that it does not trust |

To check, ask a new or restarted session, in each client: "who are you?" and "which subagents can you start?" The answers show the PM role and the four Crew roles from the table. In Codex, the first answer may name Codex itself until the first repository work.

Edits to `AGENTS.md`, to the profile and to role files are read at session start, so restart the session before you expect the subagents to see them. A native role does not prove execution. Compare reports for the recorded client, version, mode, and model.

## Models

The defaults are declared in the front matter of each specialist's agent file (in Crew's repository, the sources `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md` and `roles/bug-hunter.md`), so a project needs no model settings. A project that wants other values sets `models` in its profile (see "Core, policies and the project"). Developer and QA use a cost-efficient model. The code analyzer and the bug hunter use the strongest reasoning model with high effort. Codex developer and QA declare no effort and inherit the main session's reasoning effort.

To use another model for one assignment on Claude Code, the orchestrator follows the profile's `overrides` (see "The `models` setting" in `roles/workflow.md`): it asks you first, or it makes no override. A Codex role pins its values: the model for all four roles, and the effort for the code analyzer and the bug hunter. These cannot be overridden for one assignment (see "Known client restrictions" below). Then the PM records that no override was applied. Reports record the resolved model ID.

Claude Code roles have a turn limit, the `claude-max-turns` field of the role source, which the build writes as `maxTurns` in the agent file: It stops only a run that does not end. The PM records a run that stops at the limit as `partial` and checks its outputs. A Codex role has no turn limit (see "Known client restrictions").

## Local extras

Two optional files on your machine give the PM a voice and the roles names. They are outside every repository, and Crew never copies them.

- `~/crew-extras/voice.md`: free text that describes how the PM talks in the chat, for example `Talk like a gardener: take images from the garden. Be silent about images when the news is bad.`
- `~/crew-extras/names.md`: one line for each role, for example `- developer: Pat` and `- qa: Sam`.

The PM reads both at the start of a session. It uses the voice only in the chat. Its written records and its approval questions stay in plain words. The names show in the chat and in the ledger's Role cells, as `developer (Pat)`. Specialists get neither.

When you write `voice.md`:

- Give the voice a concrete world to take images from, such as a kitchen or a harbor. A list of adjectives gives generic images.
- Say when the voice is silent, for example with bad news.
- Leave out a rule for exact images. The PM role already has it.

An exact image holds the cost of the thing. For example, a cache is a note of a phone number: faster than asking again, and wrong when the number changes.

## Overlay mode

Use overlay mode in a team's repository where nothing of Crew's may be committed. The rules are in "Overlay mode" of `roles/workflow.md`.

1. Run `crew overlay <checkout>`. It makes the overlay folder, `~/agent-work/<name>/` (`-OverlayRoot <folder>` keeps overlays elsewhere), with `profile.md` and an OpenSpec store in `store/` (no Git). It records `crew.overlay` and `crew.store` in the repository's local Git configuration, which every worktree reads.
2. In the checkout it writes `.claude/settings.local.json` (the output style, access to the overlay, and `"agent": ""` when your own settings file names an agent and neither settings file of the checkout has the key), `AGENTS.override.md` (for Codex), and copies of the OpenSpec skills in `.claude/skills/` and `.agents/skills/`. It hides them in `.git/info/exclude`. It never changes a tracked file, `.gitignore` or a commit.
3. Fill the profile, `<overlay>/profile.md`. The command writes a new one from the template, and fills `commits.defaultBranch` with the default branch that `origin/HEAD` of the local repository names. It does not call the remote. With no `origin/HEAD`, the value of the template stays, and the command says so. Check the base branch, set `commits.flow`, and fill every section with the facts of the project. `crew check` warns while the profile is still the same as the template, the base branch left out. It does not see a profile that is only partly filled.
4. Run `crew overlay` again in each new worktree, and after an OpenSpec update. It keeps the profile and the store, and refreshes the rest. A profile that exists never changes, its base branch included.
5. Start Codex with `--add-dir <overlay folder>`, so that its subagents can write the reports in the store.
6. Check it with two questions in a new session: "who are you?" (the PM) and "which store do you use?" (`crew.store`). `git status` must show only implementation files, and `crew check <checkout>` must report no error.

If "who are you?" does not answer as the PM in Claude Code, run `crew overlay` in this checkout again, also when the checkout already exists. It turns off an `agent` of your own settings file. Then start a new session and ask again. If it still does not answer as the PM, run `crew check`. When it warns about an `agent` of the repository's `.claude/settings.json` or of `.claude/settings.local.json`, the command keeps that value. To turn it off, set `"agent": ""` by hand in `.claude/settings.local.json` of the checkout. A later run keeps your line. Each worktree has its own file, so do this in each one. Look also at managed settings and at the `--agent` flag, which neither command sees. "The loop" says more about this setting.

A project's other content lives outside the team's repository too:

- **Project add-ons:** `<overlay>/addons/<name>/addon.md`. `crew overlay` does not make the `addons` folder. An `.agents/addons/` folder in a checkout is an error in `crew check`: move its add-ons to the overlay.
- **Your own skills and roles:** the user-level folders of each client, unless the team's repository tracks them. Claude Code: `~/.claude/skills` and `~/.claude/agents`. Codex: `~/.agents/skills` and `~/.codex/agents`. Register them in the profile as usual. `crew check` does not read these folders, so keep the name rules yourself: do not use the name of a Crew role, skill or add-on, and do not start a name with `crew`.
- **The follow-up list and the roadmaps:** files in the overlay folder. Name them in "Product rules" of the profile.

The overlay folder has no history. If you delete it, the ledgers and the specs are lost, and so are the profile and the add-ons.

## Pull requests in a team repository

With `"flow": "pull-request"` in `commits`, the PM pushes the change branch and opens a pull request into `commits.defaultBranch`. Your team merges it. The change then closes, and the PM asks you before it archives it. The rules are in "The `pull-request` flow" of the `delivery` policy and in the `approvals` policy. This section shows how to set it up. It describes Crew's default policies. A project's own policy can change what the PM does (see "Your own policy").

**Two entries.** Both are optional, and both need the `pull-request` flow:

- `pullRequestSkill` names your skill for the work on the host. Without it, the PM uses `gh`.
- `pullRequestApproval` is `ask`, the default, or `standing`. With `ask`, you approve the push and the pull request at gate B.

A skill that you name also needs an entry in `skills`. In the settings block of the profile:

```json
"commits": { "defaultBranch": "develop", "flow": "pull-request", "pullRequestSkill": "team-pr", "pullRequestApproval": "standing" },
"skills": [ { "name": "team-pr", "when": "the host's part of a pull request" } ]
```

The example turns standing approval on. `crew check` reports a skill that is not in `skills`, another approval value, and either entry without the `pull-request` flow. It does not look for the skill's folder.

**Your pull request skill.** A project on a host without `gh` names a skill. The `azure` add-on does not choose the host. Write the skill to do these operations:

- push the change branch;
- open the pull request into the base branch;
- read the state of the pull request (open, merged or closed), the result of its checks, and its comments.

The PM gives the skill the change branch, the base branch, and the title and description. The skill gives back the link, the pushed commit and the result of the checks. When the PM reads comments, the skill also gives the link of each one. Put your team's other steps, such as labels, reviewers or a tracker status, in the same skill. The skill may open a draft pull request, which you then mark ready.

A skill cannot widen what the PM may do. For example, if its text says to merge when the checks pass, the PM leaves that step out and tells you.

For Claude Code, put the skill in `.claude/skills/` or `~/.claude/skills/`. For Codex, put it in `.agents/skills/` or `~/.agents/skills/`. A project that uses both clients supplies it for both. In overlay mode, "Overlay mode" says where your own skills go.

For work after the merge, there is no setting. Write an add-on with `readers: pm` (see "Your own add-on").

**Standing approval.** With `standing`, the PM opens the pull request without asking only when the change meets the conditions in "Approval of the push and the pull request" of the `approvals` policy, and this never covers a merge, an archive or a release. It then tells you the link, what now works, what was checked and on which system, and which findings are deferred. You try and review the result in the pull request.

**The text of the pull request.** The PM reads the title and description for secrets and private remarks before your team can. In overlay mode your team does not have the store, so the text does not point into it.

**Comments.** The PM does not watch the pull request. Say "continue", and it reads the state, the checks and the new comments. A comment that asks for a change becomes a finding with a `PR-` ID. A clear fix inside the agreed scope goes to the developer, and QA rechecks it. The PM brings the other comments and the questions to you, with a recommendation. It does not answer or resolve a comment in your place. Your approval setting also decides whether it asks before it pushes a fix.

## Entry point rule for Claude Code

Claude Code reads `AGENTS.md` only while no `CLAUDE.md`, `.claude/CLAUDE.md`, or `CLAUDE.local.md` exists. If you add one, begin it with `@AGENTS.md`, or Claude stops loading the shared policy.

## Switch clients on a change

1. Finish or pause the current orchestrator's assignments. Prefer a stable handoff with no running specialists.
2. In the other client, ask the new orchestrator to resume the change. It reads the Now and `Current orchestrator` blocks in the change's `reports/ledger.md`, the runs that are still `running`, the open findings, and the current target.
3. If the block names a different session that may still be active, the new orchestrator asks you to confirm before taking over. The marker is advisory, not a lock.
4. It updates the block, then continues report numbers and finding IDs without reuse. Earlier reports from either client stay as they are.

Two clients can work on different changes at the same time. Do not have two orchestrators edit one change's ledger.

## Targets, commits, and versions

- Identify a dirty working tree with the review identity script that `roles/contract.md` names. It only reads Git state and prints a manifest and hashes.
- Specialists never commit. The orchestrator commits verified work on a change branch after the required reviews, and pushing needs your separate approval, except under standing approval for a pull request (see "Pull requests in a team repository").
- Discovery and execution trials are recorded in each change's reports. Anything not yet tried stays unverified.
- Reviewers' write limits and the no-nesting rule are behavioral instructions in the role files. Whether a client enforces them natively is documented only after a recorded probe.

## Known client restrictions

Recheck these when a client is upgraded.

- Claude Code 2.1.309 and 2.1.332, native `code-analyzer` subagent, auto mode, observed in another project that uses these roles: writing the assigned report is refused with "Subagents should return findings as text, not write report files. Include this content in your final response instead." Fallback: the analyzer returns the report as text and the orchestrator saves it verbatim, as the section "Reports and evidence" of `roles/workflow.md` describes. The write also fails at times with no refusal message (reported by the user; versions not recorded). The fallback is the same.
- Claude Code 2.1.358 on Windows, tried on 2026-12-30 in print mode (`claude -p`, no window), with the question "who are you?": the `agent` setting competes with the PM output style. With `"outputStyle": "crew:PM"` and no `agent` in the project settings, the session answered as the PM. With `agent` naming another agent in `.claude/settings.json` as well, it answered as that agent and said that it acted as the PM: both sets of instructions loaded. With `"agent": ""` in `.claude/settings.local.json` over that value, it answered as the PM only, so an empty value in the local file clears the key for that repository. Not tried: the key in managed settings, the `--agent` flag, an interactive session, Codex and macOS. `crew check` warns about the setting (see "The loop").
- Claude Code 2.1.358 on Windows, reported on 2026-12-30 from use in another repository, not a trial in Crew's repository: `"agent": ""` in `.claude/settings.local.json` also overrides an `agent` of the user's own settings file, `~/.claude/settings.json`. `crew overlay` writes this value (see "Overlay mode").
- Claude Code 2.1.353 removed the `/agents` command, so the check in "Start and activate" uses two questions.
- Codex limits the subagents of one session through the user's Codex configuration: `[agents] max_concurrent_threads_per_session` (legacy alias `max_threads`). When it is unset, the default of the multi-agent backend applies. In Bell Tower, Codex said it runs at most three at once. Source: `codex-rs/config/src/config_toml.rs` and `codex-rs/core/src/config/mod.rs`, read through Context7 on 2026-12-21. Crew never changes the user's configuration. The PM keeps under the limit (`roles/workflow.md`).
- Codex 0.179.0, documentation and source, checked on 2026-12-19, not at run time: a role has no turn limit. The configuration source (`codex-rs/config/src/config_toml.rs`, `AgentsToml`) has no such field. Its only runtime limit, `job_max_runtime_seconds`, is kept only so that old files still load, and does nothing. Fallback: none. The PM watches a Codex run and stops it by hand.
- Codex CLI 0.164.0, documentation and source: a `model` or `reasoning_effort` given for one assignment does not override a value pinned in the role file, per the Codex subagents documentation. Not tried at run time. Fallback: accept the role default and record that no override was applied.

- Codex: the profile's `models` setting has no effect, because the role files pin the model and the effort (see the previous entry). Fallback: accept the role defaults. The PM records once in the ledger's History that it did not apply the setting.

Seen in trials for Crew on 2026-12-18:

- Codex 0.178.0 on Windows: Codex ignores the `.codex` folder of a repository that it does not trust. User-level roles in `~/.codex/agents` and skills in `~/.agents/skills` still load in such a repository. A project's own roles in its `.codex/agents` need a trusted repository.
- Codex 0.178.0: a role's name comes from the `name` field in its file, not from the file name. A project role with the same name as a user role wins, and it takes missing fields from the user role. This is why Crew's roles use the prefix `crew-`, and projects do not use it.
- Claude Code 2.1.353: `${CLAUDE_PLUGIN_ROOT}` is replaced in agent and skill bodies. It is not replaced in output styles. Role and skill text may use it. A style may not.
- Claude Code 2.1.353: a plugin's output style is selected with the plugin name in front, `crew:PM`, not `PM`.
