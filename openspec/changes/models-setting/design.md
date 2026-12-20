# Design

## Context

- The role files set `claude-model`, `claude-effort` (code analyzer and bug hunter only) and `claude-max-turns`; the build writes them into the Claude Code agent files. Developer and QA: `sonnet`; code analyzer and bug hunter: `opus`, effort `high`.
- In Claude Code, the model that the orchestrator gives when it starts a subagent wins over the agent file's `model`; the agent file wins over a configured default subagent model, and that wins over the orchestrator's own model. The start tool accepts the models `haiku`, `sonnet`, `opus` and `fable`, and the efforts `low`, `medium`, `high`, `xhigh` and `max`. Its instructions say to pass an effort, or a model costlier than the orchestrator's, only when the user or instructions ask: the profile setting is such an instruction.
- `roles/workflow.md` "Model selection" allows an override for one run with a reason in the ledger's Override reason cell.
- The settings block of the profile is checked by `crew check` (`$SettingsKeys`, `$EntryKeys`); `review` lists roles with the rule "QA, the code analyzer, the role of an add-on that is on, or a registered role".

## Decisions

### 1. The shape of the setting

```json
"models": {
  "developer": "sonnet",
  "qa": "sonnet",
  "code-analyzer": { "model": "sonnet", "effort": "medium" },
  "overrides": "ask"
}
```

- A key is a role name, or `overrides`.
- A role's value is a model name, or an object with `model` and an optional `effort`.
- A role is the developer, QA, the code analyzer, the role of an add-on that is on, or a role that the profile registers. The developer can be named here, unlike in `review`.
- Models: `haiku`, `sonnet`, `opus`, `fable`. Efforts: `low`, `medium`, `high`, `xhigh`, `max`. These are the values that Claude Code's subagent start accepts.
- `overrides`: `ask` or `never`. Default `ask`.

The plan first had a third value, `allowed`, which let the PM override on its own judgment with a reason in the ledger, as "Model selection" allowed until now. The code analyzer found that this conflicts with the start tool's rule (ANALYSIS-001), and the user chose `ask` and `never` only (2026-12-20). Earlier the PM called this key `upgrades`. `overrides` replaces it: "stronger" needs an order of models that Crew does not have, and a cheaper model for a small task is also a change that a thrifty user may want to see.

### 2. How the PM applies it

- On each Claude Code run of a role that the setting names, the PM passes the setting's model, and its effort when it gives one. A role that the setting does not name, or an effort that it does not give, keeps the role default.
- Any other model or effort for a run is an override. The PM never makes one on its own judgment: Claude Code's subagent start tool says to pass an effort, or a model costlier than the orchestrator's, only when the user or instructions ask. `ask`: the PM asks the user before the run and records the answer in the User decisions. `never`: the PM makes none; when it thinks a run needs one, it tells the user and uses the setting. The rule holds for every role, also when the profile has no `models` setting, and replaces the override of "Model selection".
- A generous project names its strong models in the setting; the setting is the instruction that lets the PM pass them.
- The brief records the models of the change: "defaults", or the roles and their models, and `overrides`.
- In Codex, the setting has no effect. The PM records once in the ledger's History that the setting was not applied, and why.

### 3. The checks

`crew check` reports an error for: a `models` value that is not one object; a key that is not `overrides` and not a role of decision 1; a role value that is not a model name or an object with `model` and an optional `effort`; an unknown model or effort; an `overrides` value other than `ask` and `never`. The lists of models, efforts and `overrides` values are tables in `crew.ps1`.

### 4. Where the text goes

The examples use `sonnet` for every role, with the code analyzer at effort `medium`, as the thrifty choice. The user finds `haiku` too thrifty (2026-12-20); it stays an allowed value but no example suggests it.


- `roles/workflow.md`: "Layers" names two settings; a new subsection "The `models` setting" under "Layers, review settings and add-ons", with the defaults written once; "Model selection" refers to it.
- `roles/pm.md`: the profile rule names `models` next to `review` as a setting.
- `templates/brief.md`: a "Models" line next to "Review settings".
- `templates/profile.md`: the key and its meaning, with a thrifty example; `docs/profile-example.md` and `docs/how-to.md`: the same where they list settings.
- `docs/how-to.md` "Known client restrictions": Codex does not apply the setting.

## Risks / Trade-offs

- [Claude Code adds or renames a model alias] → The lists are one table each in `crew.ps1`; a change of Crew updates them.
- [A cheaper model fails more often] → The PM sees it in the ledger; `overrides: ask` lets the user approve a stronger model for one run.
