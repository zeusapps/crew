# Design

## Context

The sources are Switchyard's files at commit `07aa7ec`: `.agents/roles/` (pm, developer, qa, code-analyzer, project-facts), `.agents/workflows/openspec-delegation.md`, `.agents/templates/` (qa-report, analysis-report, findings), `.claude/agents/`, `.codex/agents/`, `.claude/output-styles/pm.md`, `docs/agent-workflow.md` and `scripts/review-identity.ps1` (178 lines). The QA heuristics come from WorkLog's `.agents/roles/qa.md` and its QA report template.

Facts from the client documentation, checked on 2026-12-18:

- A Claude Code plugin can carry agents (with `model` and `effort`), skills, output styles and a `bin/` folder. `${CLAUDE_PLUGIN_ROOT}` is replaced in agent, command and skill bodies. It is not documented for output styles. Plugin agents ignore `mcpServers`, `hooks` and `permissionMode`.
- Codex plugins carry skills but not agent roles. Codex reads user skills from `~/.agents/skills` and roles from `.toml` files in its agents folder. Codex has no output styles.

## Goals / Non-Goals

**Goals:**

- Each role, the contract and each template exists once in the sources.
- A session in either client gets the same instructions.

**Non-Goals:**

- A Codex plugin. Codex plugins cannot carry roles, so the install script is enough for now.
- Publishing the plugin to a public marketplace.

## Decisions

### 1. Sources and generated files

Sources: `roles/<role>.md`, with front matter for each client (name, description, model, effort) and the role text as the body. `roles/contract.md`, `roles/pm.md`, `roles/workflow.md` and `templates/*.md` hold no front matter.

`scripts/build.ps1` writes:

| Output | Claude Code | Codex |
| --- | --- | --- |
| Specialist roles | `plugin/agents/<role>.md`: front matter plus role text plus contract | `codex/agents/crew-<role>.toml`: `developer_instructions` with role text plus contract |
| PM | `plugin/skills/pm/SKILL.md` and `plugin/output-styles/pm.md` | `codex/skills/crew-pm/SKILL.md` |
| Templates, contract, workflow | Copied into `plugin/` and read through `${CLAUDE_PLUGIN_ROOT}` | Copied by the install script to `~/.crew/` |
| Scripts | `plugin/bin/review-identity.ps1`, `plugin/bin/crew.ps1` | Copied by the install script to `~/.crew/bin/` |

Generated files are committed, because Claude Code installs a plugin from the Git repository. `build.ps1 -Verify` fails when a generated file differs from what the sources make.

*Alternative:* agents that only point to a role file to read, as Switchyard's do now. Rejected for the generated agents. Putting the role text and the contract in the agent saves a read at every start, and the agent still works if a read is refused. The sources still hold each rule once.

### 2. Names

Claude Code puts the plugin name in front: `crew:developer`. Codex roles have no namespace, so the files and names are `crew-developer`, `crew-qa`, `crew-code-analyzer` and the skill `crew-pm`.

### 3. Models

The models of the current role definitions are kept. Claude Code: developer and QA on `sonnet`, code analyzer on `opus` with high effort. Codex: developer and QA on `gpt-6-luna`, code analyzer on `gpt-6.1-sol` with high reasoning effort. The ledger shows that `gpt-6-luna` often returned early. That evidence goes to step 2's run log, and this change does not act on it.

### 4. How the main session becomes the PM

- **Claude Code:** the `pm` skill (`/crew:pm`) loads the PM role and the workflow through `${CLAUDE_PLUGIN_ROOT}`. The output style `PM` is short and tells the session to use that skill first. It does not contain paths, because path replacement is not documented for output styles. A project selects the style in its settings, and the plugin does not force it.
- **Codex:** the `crew-pm` skill does the same, with paths under `~/.crew/`. The pilot step adds the `AGENTS.md` line that starts it.

### 5. The profile file

The profile is `.agents/profile.md`, in Markdown with fixed `##` headings. Settings and extensions are in one fenced YAML block under `## Settings and extensions`, so that `crew check` can read them without parsing the prose. The role text refers to the profile by section heading.

*Alternative:* the whole profile in YAML. Rejected, because people and agents read the prose sections more often than scripts read the settings.

### 6. crew check

`crew.ps1 check <repo>` is one PowerShell script with a `check` subcommand. It reads the profile, the agent folders of both clients, the skills folders and the OpenSpec skills' `generatedBy` metadata, and prints one line for each problem. The exit code is 1 for errors, and 0 for warnings only or for no problems.

### 7. Version pin

`openspec-version.txt` at the repository root holds `1.13.1`. `crew check` reads it from the plugin root or `~/.crew/`, depending on which client runs the check.

### 8. Tests

Pester 5 tests in `tests/` cover the build (it can be repeated, and verify mode detects changes), the install (into a temporary home only) and each kind of problem in `crew check`, using fixture repositories made in temporary folders. Probes that need a real client session are manual tasks with their results recorded in the QA report.

### 9. How this change is built

Until this change is done, the specialists come from Switchyard's agent definitions. Each assignment replaces Switchyard's project facts with this repository's paths and checks. The change uses the existing findings template, and the ledger follows [the ledger format](../../../docs/ledger.md) where that template allows.

## Risks / Trade-offs

- [`${CLAUDE_PLUGIN_ROOT}` is documented for agent and skill bodies but not tried here] → a probe task in area 3 checks it with `--plugin-dir` before anything depends on it.
- [Codex may not load roles from the user agents folder] → a probe task in area 4. If it fails, the fallback is a `.codex/agents` folder for each project, made by the install script on request, and the result is recorded under the parity rules.
- [Generated agents with inlined contract are long] → the contract is short. Step 3 measures the start cost.
- [macOS not tried] → the scripts avoid Windows-only calls, and the report marks macOS as unverified.

## Migration Plan

None. Nothing outside this repository changes. Installing on this machine and switching Switchyard to Crew are later steps.
