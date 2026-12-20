# Design

## Context

See `proposal.md` for why. Facts that shape the approach, observed on 2026-12-20:

- The profile's settings block accepts six keys: `optionalRoles`, `platforms`, `clients`, `commits`, `roles` and `skills` (`$SettingsKeys` in `scripts/crew.ps1`). `optionalRoles` is in the template and the example, always as an empty list. Nothing reads its values.
- A registered project role has `reviewTier` (`milestone`, `fix` or `harness or docs`). The workflow uses it to place the role in a review tier.
- The workflow fixes the review tiers: a milestone gets QA and the code analyzer, a fix gets one reviewer, and harness or docs work gets a light QA review. The PM role stops a finding after two fix rounds. Both rules are in `roles/workflow.md` and `roles/pm.md`.
- The build makes an agent from each file in `roles/` that is not in `$NotRoles`, and copies the rows of `$CopyTable` into `plugin/` and `codex/crew/`. The install script copies all of `codex/crew/` to `~/.crew/`, and the plugin is the folder itself. So a new folder in the kit reaches both clients through one `$CopyTable` row.
- `crew check` runs from the kit (`<kit>/bin/crew.ps1`, or `scripts/crew.ps1` in this repository). The kit folder is the parent of its folder, so the check can find the kit's `addons/`.
- No project uses a profile yet. The pilot is step 5.

## Goals / Non-Goals

**Goals:**

- A small product can run with one review of the finished change and one fix round.
- A rule that only some products need lives in an add-on, and costs nothing when it is off.
- A project can write its own add-on without changing Crew.

**Non-Goals:**

- Settings for every base rule. The base keeps its other rules fixed; a later change can add a setting when a user asks for one.
- Machine add-ons (step 6) and a live Azure trial (see the proposal).

## Decisions

### 1. Three layers: base, settings, add-ons

- **Base:** rules that no setting changes: the role contract, the user's gates and their authorizations, only the PM starts agents and commits, the ledger, OpenSpec, the severity gate, the four-agent limit, and at least one independent review of each change before gate B.
- **Settings:** a short list of base defaults that the profile may override. This change adds one setting, `review`. Each default is written once, in the workflow, next to its setting name.
- **Add-ons:** rules that a project turns on. They add to the base and never relax it, the same rule that applies to a profile today.

The profile configures; add-ons extend. An add-on cannot change a setting. A project that wants other review settings writes them in its profile. So the result of a setting has one place to look.

Alternative: let add-ons also override settings, for example a "light review" add-on. Then two add-ons can set the same value, and the result depends on their order. A setting of a few lines in the profile is simpler.

### 2. The `review` setting

```json
"review": { "groups": ["qa", "code-analyzer"], "final": ["qa", "code-analyzer"], "fixRounds": 2 }
```

- The key and each of its three entries are optional. A missing entry has its default, which is the value above, the same as the rules today.
- `groups`: the roles that review each finished task group. An empty list means no review of the groups; the final review covers them. A group that changes only tests, scripts, configuration or documentation gets a light review by QA when `groups` names QA, and no review otherwise.
- `final`: the roles that review the finished change, the target that the PM accepts. It always names `qa`: this is the base's one independent review, and the commit rule and verify need a current QA report. (Added after Analysis 1, ANALYSIS-001.)
- A role in `groups` or `final` is `qa`, `code-analyzer`, the role of an add-on that is on, or a role that the profile registers. The developer is not a reviewer.
- `fixRounds`: a whole number from 1 to 5. After that many failed fix rounds on one finding, the PM stops and asks the user. More than 5 rounds on one finding is a sign that the plan is wrong, not that the fix needs another try.
- A fix is still rechecked by the role that reported the finding. The PM may still review small groups together with the final target, as today.
- A registered role loses `reviewTier`: the `review` setting places it. Its `when` still applies: the PM runs it only when the condition holds.

The small-product example in the how-to: `{ "groups": [], "final": ["qa"], "fixRounds": 1 }`.

### 3. The add-on format

An add-on is a folder named after the add-on, with one file, `addon.md`. The file starts with flat `key: value` front matter, as the role sources do:

| Key | Required | Value |
| --- | --- | --- |
| `name` | yes | The folder name |
| `description` | yes | One line: what the add-on adds |
| `readers` | yes | Comma-separated roles that read the rules: `pm`, `developer`, `qa`, `code-analyzer`, the add-on's own role, or a registered role |
| `role` | no | The Crew role or registered role that the add-on turns on |
| `section` | no | The heading of a profile section that the add-on needs, for example `Azure` |

The body holds the rules, in plain words. Kit add-ons use `{{crew}}` for the kit folder, as the workflow does. The build copies `addon.md` files with no generated mark, so the front matter stays on the first line. Like every copy, it replaces `{{crew}}` with the client's kit folder. (Corrected after Build 4.)

Places: Crew's add-ons in `{{crew}}/addons/<name>/addon.md`; a project's add-ons in `.agents/addons/<name>/addon.md`. A project add-on may not use the name of a Crew add-on or start with `crew`, the rule for roles, skills and templates today.

Alternative: a JSON file for each add-on. Markdown with front matter matches the role sources, and the rules are text that an agent reads.

### 4. How add-on rules reach the roles

- The PM reads `addon.md` of each add-on that is on at stage 1, before it plans.
- The brief gets two lines: the review settings of the change, and for each add-on that is on, its path and its readers.
- The role contract gets one rule: read the add-on files that the brief names for your role; they add to this contract and never relax it.
- A Crew role that an add-on turns on, such as the bug hunter, is installed in both clients like the other roles. The PM starts it only when its add-on is on. This keeps the build and the install as they are: an optional role is a role that the PM does not use by default.

### 5. `crew check`

The settings keys become `addons`, `review`, `platforms`, `clients`, `commits`, `roles` and `skills`. New errors:

- the old key `optionalRoles`, with the message to use `addons`; `reviewTier` in a role entry, with the message to use `review`;
- an add-on in `addons` that neither the kit nor `.agents/addons/` holds;
- an `addon.md` with missing or unknown front matter keys, or a `name` that is not its folder name;
- an add-on that is on, whose `section` is not a heading of the profile;
- a project add-on with a Crew add-on name or the `crew` prefix;
- a role in `review.groups` or `review.final` that is not a reviewer that is on, as decision 2 lists them;
- a `review.final` that does not name `qa`; a `fixRounds` that is not a whole number from 1 to 5; an unknown key in `review`.

The kit's add-on names come from the kit's `addons/` folder, not from a table, so a new Crew add-on needs no script change. The role name `bug-hunter` and the template name `bug-hunt-report` join `$CrewNames`.

### 6. The bug hunter

- `roles/bug-hunter.md`: model and effort like the code analyzer (Claude Code `opus`, effort `high`; Codex `gpt-6.1-sol`, effort `high`), `claude-max-turns: 100`. Its job: find how the target can break outside the agreed scenarios, prove each break with a concrete trigger, and suggest a prevention sized to the profile's "Scope of robustness". It may run disposable trials in a temporary folder to show a trigger. It writes only its report and evidence.
- A finding needs a trigger: the input, state or failure, and the path through the code that reaches the break. A risk with no trigger is a note in the report.
- `templates/bug-hunt-report.md`: the analysis report's frame, with a trigger, an effect and a prevention for each finding. Finding IDs are `BUG-<nnn>`, the prefix that the ledger format already lists.
- `addons/bug-hunter/addon.md`: `role: bug-hunter`, `readers: pm`. Its rules tell the PM where the bug hunter fits: it runs where the `review` setting names it, the final target being the cheapest place; it rechecks its own findings; its notes are not findings.

### 7. The Azure add-on

`addons/azure/addon.md`: `section: Azure`, `readers: pm, developer, qa, code-analyzer, bug-hunter`. The profile's "Azure" section names the subscriptions and resource groups in scope and the roles that may run `az`. Rules:

- Only the roles that the profile names run `az`, and only against the subscriptions and resource groups in scope. Each command names its subscription.
- Reading is routine: logs, metrics, resource state and configuration without secrets.
- A command that creates, changes, restarts or deletes a resource needs the user's approval. A specialist never runs one; it returns the need to the PM, and the PM asks the user.
- No agent runs a command that prints secrets (keys, connection strings, the values of app settings or Key Vault secrets) unless the user asks for that command.
- Raw output stays in a temporary folder outside the repository. A committed report quotes only a short excerpt with no secrets and no personal data, under the role contract's hygiene rules.
- `az login` is the user's. An agent that finds no login stops and returns the need.

### Claude Code and Codex

| Feature | Claude Code | Codex |
| --- | --- | --- |
| Review settings, add-ons, brief lines | `roles/workflow.md`, `roles/pm.md` and the contract, through the plugin | The same files, through `~/.crew` and the `crew-pm` skill |
| Bug hunter | Agent `crew:bug-hunter` | Role `crew-bug-hunter` |
| Add-on files | `${CLAUDE_PLUGIN_ROOT}/addons/` | `~/.crew/addons/` |

## Risks / Trade-offs

- [A profile with `optionalRoles` or `reviewTier` breaks] → No profile is in use yet. `crew check` names the new key in its message.
- [With `groups: []`, a defect in an early group is found only at the end] → The user chooses it per project. The default keeps today's reviews.
- [An add-on's rules may contradict the base] → The base wins, as for a profile today, and the PM reports the conflict. `crew check` cannot read meaning, so the analyzer reviews Crew's own add-ons.
- [The bug hunter's findings are speculation] → A finding without a trigger is a note, and the PM triages notes as no action.
