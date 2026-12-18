# Design

## Context

The sources are Switchyard's files at commit `07aa7ec`: `.agents/roles/` (pm, developer, qa, code-analyzer, project-facts), `.agents/workflows/openspec-delegation.md`, `.agents/templates/` (qa-report, analysis-report, findings), `.claude/agents/`, `.codex/agents/`, `.claude/output-styles/pm.md`, `docs/agent-workflow.md` and `scripts/review-identity.ps1` (178 lines). The QA heuristics come from WorkLog's `.agents/roles/qa.md` and its QA report template.

Facts from the client documentation, checked on 2026-12-18:

- A Claude Code plugin can carry agents (with `model` and `effort`), skills, output styles and a `bin/` folder. `${CLAUDE_PLUGIN_ROOT}` is replaced in agent, command and skill bodies. It is not documented for output styles, and a trial with Claude Code 2.1.353 showed that it is not replaced there. A plugin's output style is selected with the plugin name in front: `crew:PM`. Plugin agents ignore `mcpServers`, `hooks` and `permissionMode`.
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
| PM | `plugin/output-styles/pm.md`: the style's own text plus the PM role text. `plugin/skills/pm/SKILL.md`: loads the workflow and gives the kit's paths | `codex/skills/crew-pm/SKILL.md`: loads the PM role and the workflow |
| Templates, contract, workflow, `docs/how-to.md`, `openspec-version.txt` | Written into `plugin/` and read through `${CLAUDE_PLUGIN_ROOT}` | Written into `codex/crew/`, with the PM role. The install script copies that folder to `~/.crew/` |
| Scripts | `plugin/bin/review-identity.ps1`, `plugin/bin/crew.ps1` | `codex/crew/bin/`, copied by the install script to `~/.crew/bin/` |

The front matter uses flat keys, one `key: value` on each line, so the build reads it without a YAML library: `name`, `description`, `claude-model`, `claude-effort`, `codex-model`, `codex-effort`. A role leaves out an effort key that it does not set.

A specialist role or the workflow names a file of the kit as `{{crew}}/<path>`, for example `{{crew}}/templates/qa-report.md`. The build replaces `{{crew}}` with `${CLAUDE_PLUGIN_ROOT}` for Claude Code and with `~/.crew` for Codex. `roles/pm.md` contains no kit paths, because it goes into the output style.

The sources of the other generated files: `roles/pm-output-style.md` holds the front matter and the own text of the PM output style, `skills/` holds the text of the `pm` skill for each client, and `scripts/` holds the scripts.

Generated files are committed, because Claude Code installs a plugin from the Git repository. `build.ps1 -Verify` fails when a generated file differs from what the sources make.

`.gitattributes` keeps every text file on LF line endings, so that verify mode gives the same result on Windows and macOS.

The install script removes the `crew-` roles and skills and the `~/.crew/` files that the build no longer contains. The `crew` prefix is reserved, so these files are always Crew's. Its home parameter is `-TargetHome`, because `$Home` is read-only in PowerShell.

*Alternative:* agents that only point to a role file to read, as Switchyard's do now. Rejected for the generated agents. Putting the role text and the contract in the agent saves a read at every start, and the agent still works if a read is refused. The sources still hold each rule once.

### 2. Names

Claude Code puts the plugin name in front: `crew:developer`. Codex roles have no namespace, so the files and names are `crew-developer`, `crew-qa`, `crew-code-analyzer` and the skill `crew-pm`.

### 3. Models

The models of the current role definitions are kept. Claude Code: developer and QA on `sonnet`, code analyzer on `opus` with high effort. Codex: developer and QA on `gpt-6-luna`, code analyzer on `gpt-6.1-sol` with high reasoning effort. The ledger shows that `gpt-6-luna` often returned early. That evidence goes to step 2's run log, and this change does not act on it.

### 4. How the main session becomes the PM

- **Claude Code:** a repository selects the output style in its settings (`"outputStyle": "crew:PM"`), and every session there is the PM from its first message. The build puts the PM role text into the output style, so the PM's rules are in the system prompt for the whole session and do not depend on a skill run. The style contains no paths, because paths are not replaced in output styles. It tells the session to use the `pm` skill (`crew:pm`) before the first repository work. The skill loads the workflow and gives the paths of the contract, the templates and the scripts through `${CLAUDE_PLUGIN_ROOT}`. The plugin does not force the style, so a repository that does not select it gets the plain client.
- **Codex:** Codex has no output styles. The `crew-pm` skill loads the PM role and the workflow, with paths under `~/.crew/`. The pilot step adds the `AGENTS.md` line that makes the main agent the PM and starts the skill.

`roles/pm.md` stays the one source of the PM role text for both clients.

*Alternative:* a short output style that only starts the skill, with the PM role loaded by the skill. Rejected, because the session is then the PM only after it runs the skill, and a skill's text can be lost when a long session is compacted. The workflow stays in the skill because it is long and the PM needs it only for repository work.

### 5. The profile file

The profile is `.agents/profile.md`, in Markdown with fixed `##` headings. Settings and extensions are in one fenced JSON block under `## Settings and extensions`, so that `crew check` can read them without parsing the prose. The role text refers to the profile by section heading.

The block is JSON because PowerShell 7 reads JSON without an added module on Windows and macOS, and it has no reader for YAML. *(Approved by the user on 2026-12-18.)*

The block is one object with these keys and no others:

| Key | Value |
| --- | --- |
| `optionalRoles` | The names of Crew's optional roles that are on. Crew has none in this change, so the list is empty |
| `platforms` | A list of objects with `name` and `checks`: a system, and the checks that must run on it |
| `clients` | The AI clients that need matched behavior: `claude-code`, `codex` |
| `commits` | An object with `defaultBranch` and `ciCheck`, the name of the CI run that must pass before a merge |
| `roles` | The project's own roles: objects with `name`, `purpose`, `when`, `reviewTier` and `findingPrefix` |
| `skills` | The project's own skills: objects with `name` and `when` |

*Alternative:* the whole profile in one data file. Rejected, because people and agents read the prose sections more often than scripts read the settings.

### 6. crew check

`crew.ps1 check <repo>` is one PowerShell script with a `check` subcommand. It reads the profile, the agent folders of both clients, the skills folders and the OpenSpec skills' `generatedBy` metadata, and prints one line for each problem. The exit code is 1 for errors, and 0 for warnings only or for no problems.

### 7. Version pin

`openspec-version.txt` at the repository root holds `1.13.1`. The build copies it without the generated mark, because the spec asks for a file that holds only the version. `crew check` reads it from the plugin root or `~/.crew/`, depending on which client runs the check.

### 8. Tests

Pester 5 tests in `tests/` cover the build (it can be repeated, and verify mode detects changes), the install (into a temporary home only) and each kind of problem in `crew check`, using fixture repositories made in temporary folders. Probes that need a real client session are manual tasks with their results recorded in the QA report.

### 9. How this change is built

Until this change is done, the specialists come from Switchyard's agent definitions. Each assignment replaces Switchyard's project facts with this repository's paths and checks. The change uses the existing findings template, and the ledger follows [the ledger format](../../../docs/ledger.md) where that template allows.

## Risks / Trade-offs

- [The plugin layout and the user-level Codex roles were tried only with hand-written files, on 2026-12-18 (results in the roadmap's open questions)] → the probe tasks in areas 3 and 4 repeat the trials with the built files.
- [Codex ignores the `.codex` folder of a repository it does not trust, so a project's own roles need a trusted repository] → Crew's roles do not depend on this. The Codex probe in area 4 uses a trusted repository to see Crew's roles beside a project's.
- [Generated agents with inlined contract are long] → the contract is short. Step 3 measures the start cost.
- [macOS not tried] → the scripts avoid Windows-only calls, and the report marks macOS as unverified.

## Migration Plan

None. Nothing outside this repository changes. Installing on this machine and switching Switchyard to Crew are later steps.
