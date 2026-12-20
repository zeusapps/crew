# Design

## Context

See `proposal.md` for why. Facts observed on 2026-12-20:

- Release notes v1.13.2 to v2.4.1, read from the GitHub releases of `Fission-AI/OpenSpec`. The changes that touch Crew: skills in `.agents/skills/` with links for Claude Code (2.0); `/opsx:*` commands removed (2.0); global skills and the `skillsScope` setting (2.1, 2.4.1); the `openspec` router skill (2.2); requirements over 500 characters fail `--strict` (1.14.1); a scenario needs a WHEN and a THEN step (1.16.0); `openspec update --dry-run` (1.15.0).
- The 2.4.1 skills have no `generatedBy` line: the package strips it, so that a skill's text stays the same across releases that do not change it (`stripVolatileFrontmatter` in `skill-generation.js`; Build 1 confirmed it). `openspec update --dry-run --json [path]` reports instead, read-only and in about 1.5 seconds, the files an update would change: `"changes": []` for Crew after the update, 45 changes for a copy with 1.13.1 skills. Its `globalSkills` entry only shows what a switch to global skills would add. The installer makes a link for a tool folder and falls back to a copy when a link fails; on this machine Build 1 got copies.
- The core profile is `propose, explore, apply, update, sync, archive`. The machine's profile is `custom` with all 12 workflows, `bulk-archive` and `verify` among them.
- In Claude Code, a personal skill wins over a project skill with the same name. Codex lists both and does not document which one runs. OpenSpec keeps a project's own skills unless the user runs `openspec init --scope global`.
- Node is 24.13.0; 2.4.1 needs 22.20 or newer for an npm install.
- `openspec update` in an agent or a script asks nothing: it refreshes the skills where they are.

## Goals / Non-Goals

**Goals:**

- Crew runs on OpenSpec 2.4.1, and `openspec validate --all --strict` passes after the archive.
- `/opsx:<workflow>` keeps working in Claude Code.

**Non-Goals:**

- Global OpenSpec skills (see the proposal).

## Decisions

### 1. OpenSpec skills stay at the project level

The user decided on 2026-12-20: "let's put skills on the project level". `openspec update` keeps Crew's skills in the project. The developer adds `skillsScope: project` to `openspec/config.yaml`, so a later interactive update does not offer to switch. Every repository that uses Crew does the same; `crew check` warns when the line is missing (decision 3). No global skills are installed.

### 2. The skill comparison goes into the ledger and the rules

The developer saves the six skills that Crew's workflow uses (explore, propose, apply, verify, archive, update) from the base commit to a temporary folder before the update, compares them after it, and lists in the handoff each change in behavior. The PM records the list in the ledger. A change that needs Crew's rules to change becomes a task in group 2, through a plan update.

### 3. `crew check` checks the workflow skills

Versions: `crew check` compares the CLI with the pin as today. A skill with `generatedBy` (OpenSpec 1.x) keeps today's comparison. For skills without it, the check runs `openspec update --dry-run --json <repository>` once, with `OPENSPEC_TELEMETRY=0`, and warns when `changes` lists a file inside the repository, naming the first paths and saying to run `openspec update`. A planned change in the home folder, such as OpenSpec's own config on a new machine, does not count (ANALYSIS-021). When the dry run would delete one of the six workflow skills, the warning says that the machine's profile lacks it and to fix the profile before `openspec update`. When the CLI is missing, the version is unknown, as today; when the dry run fails or lists `failures`, the warning gives the CLI's message (ANALYSIS-004). A test parameter, `-OpenSpecDryRun`, gives the dry-run result to the tests.

Skills:
For each client folder that holds OpenSpec skills, `crew check` warns for each of the six workflow skills that is missing, and names the profile setting (`openspec config profile`). It also warns when a repository with OpenSpec skills has no `skillsScope: project` in `openspec/config.yaml`. A repository with no OpenSpec skills keeps today's single warning. The name checks skip every folder named `openspec` or starting with `openspec-`. The list of six lives in one table of the script.

Under 2.x, `.claude/skills/openspec-*` may be a link to `.agents/skills/`. The check reads through links, and a test covers a linked skill folder where the system allows one.

### 4. The `opsx` plugin

- A folder `opsx/` at the repository root, with `.claude-plugin/plugin.json` (written by hand, like `plugin/.claude-plugin/`) and `commands/<workflow>.md`, which the build makes.
- The build makes the 12 command files from one table of workflow names. Each file has a one-line description and the body: run the `openspec-<skill>` skill with `$ARGUMENTS`; if the skill is not installed, say so and stop. The skill names: `openspec-propose`, `openspec-explore`, `openspec-new-change`, `openspec-continue-change`, `openspec-apply-change`, `openspec-update-change`, `openspec-ff-change`, `openspec-sync-specs`, `openspec-archive-change`, `openspec-bulk-archive-change`, `openspec-verify-change`, `openspec-onboard`.
- `.claude-plugin/marketplace.json` gets a second entry, `opsx`, with source `./opsx`.
- Each command has `disable-model-invocation: true`, so only the user starts it; the session itself picks the `openspec-*` skills (ANALYSIS-042).
- A project that still has the 1.x files in `.claude/commands/opsx/` would show both. `openspec update` removes the files it generated; the how-to says to delete edited leftovers.
- Codex has no `name:command` form. Codex users type `$openspec-propose` or `$openspec`. The how-to says so.

Alternative: user-level commands in `~/.claude/commands/opsx/`. That is personal configuration that no build keeps up to date.

### 5. Long requirements are split, not reworded

Each requirement over 500 characters keeps its name and its scenarios in a MODIFIED block with shorter text. The rest moves into one or more ADDED requirements, each with a new scenario. The meaning does not change. Only `crew-check` gets new meaning: the skill warning of decision 3, which `openspec-versions` holds.

### 6. Old skills against the new CLI

Switchyard, WorkLog and Bell Tower keep 1.13.1 skills until each is updated. QA checks, in a disposable copy of Crew's repository at a commit that has 1.13.1 skills, that the CLI commands those skills call still work under 2.4.1: `list --json`, `status --change <name> --json`, `instructions <artifact> --change <name> --json`, `instructions apply --change <name> --json`, `validate --strict`, `new change`, and `archive --yes`.

### Claude Code and Codex

| Feature | Claude Code | Codex |
| --- | --- | --- |
| OpenSpec skills | `.claude/skills/openspec-*`, a link or a copy of `.agents/skills/` | `.agents/skills/` |
| `/opsx:<workflow>` | The `opsx` plugin | None: `$openspec-<skill>` or `$openspec` |
| Skill warning in `crew check` | Reads `.claude/skills` | Reads `.agents/skills` |

## Risks / Trade-offs

- [Windows cannot make a link, so `.claude/skills/` holds copies] → Copies work the same; the next `openspec update` refreshes them. The developer records which one it got.
- [A 1.13.1 skill calls a command that 2.4.1 changed] → QA's check of decision 6 finds it before any other repository is touched.
- [`/opsx:` commands and a global `openspec-*` skill of another version] → No global skills are installed in this change.
