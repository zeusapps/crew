# Design

## Context

- Today Crew's files live in the repository: `.agents/profile.md`, `openspec/` (specs, changes with brief, reports, ledger), `.claude/settings.json` (`outputStyle`), the `crew-pm` line in `AGENTS.md`, and the OpenSpec skills in `.claude/skills/` and `.agents/skills/` (`skillsScope: project`).
- OpenSpec 2.4.1 has stores: standalone OpenSpec roots registered on the machine (`openspec store setup <id> --path <folder> --no-init-git`). Every root-resolving command takes `--store <id>`. The store registry is in OpenSpec's data folder, `%LOCALAPPDATA%/openspec` on Windows or `$XDG_DATA_HOME/openspec` when that is set; the global configuration is in `%APPDATA%/openspec` or `$XDG_CONFIG_HOME/openspec`. A store root holds `openspec/` and `.openspec-store/store.yaml`; a store id is kebab-case (Build 1 found these). A `store:` pointer and `store bind` need an `openspec/config.yaml` in the project, so they do not fit a team repository.
- Claude Code: `.claude/settings.local.json` holds personal settings for one project and overrides `.claude/settings.json`. `permissions.additionalDirectories` gives file access outside the project.
- Codex: in each folder it reads `AGENTS.override.md` before `AGENTS.md` and uses the first file that exists. The workspace-write sandbox writes only in the project and in folders given with `--add-dir`.
- Git: `.git/info/exclude` and the local configuration (`.git/config`) are never committed and are shared by all worktrees of a repository (`git rev-parse --git-common-dir`).
- The user's answers of 2026-12-21 are in the proposal.

## Decisions

### 1. State outside, client files hidden in the checkout

All state (profile, specs, changes, briefs, reports, ledgers) is in `~/agent-work/<name>/`. A few client files must be in the checkout, because the clients read them only there: `.claude/settings.local.json`, `AGENTS.override.md` and the OpenSpec skills. They are written by `crew overlay` and hidden by `.git/info/exclude`. This keeps the team's `.gitignore` and history unchanged, and it needs no file in the repository that names Crew.

The overlay folder layout:

```text
~/agent-work/<name>/
  profile.md
  store/            OpenSpec store root (openspec/specs, openspec/changes, skills generated here)
```

### 2. Finding the overlay

`crew overlay` writes `crew.overlay` (absolute folder) and `crew.store` (store id) with `git config --local`. Every worktree of the repository reads them. The default name is the folder name of the main checkout, the parent of `git rev-parse --path-format=absolute --git-common-dir`; `-Name` sets another. The store id is `crew-<name>` in lower case, with characters that OpenSpec does not accept replaced by `-`; the developer checks the rule for ids in the CLI.

### 3. OpenSpec without a project root

The PM passes `--store <crew.store>` to every OpenSpec command; the OpenSpec skills already keep `--store` once it is chosen. No `openspec/` folder is in the repository, so a command without the flag finds no root and fails instead of writing into the wrong place.

### 4. Skills

`crew overlay` generates the skills in the store root (`openspec init <store> --tools claude,codex --scope project --force`, which sets `skillsScope: project`; Build 1 found that `update` takes no store), then copies the `openspec-*` skill folders to the checkout's `.claude/skills/` and `.agents/skills/`. One mechanism for both clients. Claude Code can also load skills from an additional directory, but only after the user trusts that directory in a separate session; a copy needs no extra step. Running `crew overlay` again refreshes the copies, for example after an OpenSpec update.

### 5. Client files

- `.claude/settings.local.json`: `"outputStyle": "crew:PM"` and the overlay folder in `permissions.additionalDirectories`. The script reads the file as JSON, sets only these two values (adds the folder once), and keeps the rest.
- `AGENTS.override.md`: "In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work. Read and follow `AGENTS.md` in this folder: it holds the team's instructions." The second sentence is needed because Codex uses the override in place of `AGENTS.md`.
- Exclude lines: `/.claude/settings.local.json`, `/AGENTS.override.md`, and one line for each copied skill folder, added once each, under a comment line `# crew overlay`.
- When a path that it would write is tracked (`git ls-files --error-unmatch`), the script stops before writing anything.

### 6. The PM

A new section "Overlay mode" in `roles/workflow.md` owns the rules: detection, the profile path, `--store`, records only in the store, commits only implementation files, `crew overlay` in each new worktree, Codex `--add-dir`. The brief gets an "Overlay" line (the folder, or "none"). Everything else of the workflow is the same: the review identity covers implementation paths in the checkout; reports go to the reserved paths in the store.

### 7. Pull requests

`commits.flow: "pull-request"` changes stages 5, gate B and 6. At gate B the user approves the push and the pull request. The PM pushes, opens the pull request into `commits.defaultBranch` with the host's command line (`gh pr create`, or `az repos pr create` when the Azure add-on is on), records its link in the ledger, and waits. The Stage line is `Gate B` until the push, then `6. Close` with "waiting for the pull request". A red CI run on the pull request is a finding of the change, as today. The PM never merges and never approves the pull request. When the team merges it, the PM asks to archive. `merge` stays the default, so the pet projects keep their flow.

### 8. crew check

With `crew.overlay` set, `Read-Profile` reads `<overlay>/profile.md`; the ledger checks read `<overlay>/store/openspec/changes`; the OpenSpec version checks read the store. New checks: tracked Crew files (error), a missing client file or exclude line in the checked checkout (warning). Problem lines name the overlay files by absolute path.

### 9. Tests

`tests/Overlay.Tests.ps1` builds a temporary Git repository with a worktree, a temporary folder for `-OverlayRoot`, and `XDG_CONFIG_HOME`, `XDG_DATA_HOME` and the home variables pointing at temporary folders, so no test touches the user's OpenSpec configuration, store registry, home or repositories. The script takes the overlay root from `-OverlayRoot` (default `~/agent-work`) for tests.

### 10. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| Becoming the PM | `.claude/settings.local.json`, `outputStyle` | `AGENTS.override.md` |
| Access to the overlay | `additionalDirectories` | `--add-dir` at start (the how-to says so) |
| OpenSpec skills | Copies in `.claude/skills/` | Copies in `.agents/skills/` |
| PM rules, `--store`, pull requests, `crew check` | Same files and script | Same files and script |

Codex is not used at work today (the user, 2026-12-21); its part is built and checked on this machine only.

## Risks

- Claude Code or Codex may change how they read these local files. Mitigation: `crew check` warns when a client file is missing, and the how-to gives the two-question check.
- A team may track `.claude/settings.local.json` or a skill folder of the same name. Mitigation: `crew overlay` stops with an error and changes nothing.
- The overlay folder has no history (the user's choice). A deleted folder loses the ledgers. The how-to says so.
- The trial at work happens after the merge, on the user's work machine. Until then, overlay mode is checked on scratch repositories here.
