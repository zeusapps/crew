# Crew

One kit for a delegated way of working with Claude Code and Codex. A PM session plans each change with OpenSpec. A developer builds it one code area at a time. QA, a code analyzer and, optionally, a bug hunter review it. A ledger records every decision and every agent run.

The kit is installed once per machine. Each repository keeps a short profile. On a team's repository the kit runs in overlay mode and commits nothing of its own.

- [Roadmap](docs/roadmap.md): the steps and the shared decisions
- [Ledger format](docs/ledger.md)
- [How to run the workflow](docs/how-to.md), and its section "Overlay mode" for a team's repository
- [How to upgrade OpenSpec](docs/openspec-upgrade.md)

## What is in the kit

- **Roles:**
  - PM: the main session. It plans changes, sends work to the specialists and talks to you.
  - Developer: builds the assigned tasks inside the assigned paths.
  - QA: tests a finished target and writes a report.
  - Code analyzer: reviews the code for duplication, complexity, architecture and speed, and writes a report.
- **Core, policies and the project:** the core holds the rules that every project follows. A project can replace one of six policies, such as who reviews or how a change is delivered, with its own file (see [Your own policy](docs/how-to.md#your-own-policy)). The profile can override the review defaults with its `review` setting, for example one review of the finished change for a small product. A project turns on add-ons for the rules that only some products need. A project can write its own add-ons in `.agents/addons/`, or in the `addons/` folder of the overlay in overlay mode. [How to run the workflow](docs/how-to.md) lists Crew's add-ons.
- **Templates** (`templates/`): the repository profile, the report templates of the reviewers and the ledger.
- **Scripts** (`scripts/`):
  - `build.ps1` makes the plugin and the Codex files from the sources.
  - `install.ps1` installs the Codex files for one user.
  - `crew.ps1` runs `crew check`, which reports where a repository breaks Crew's rules.
  - `review-identity.ps1` records the exact state of the files under review.

## What a machine needs

Install these before you install the kit.

- **PowerShell 7,** the command `pwsh`. Windows PowerShell 5.1 is not enough: the scripts are not ported to it. You need `pwsh` for the scripts of the kit, and the specialists run it during their work for the review identity script.
  - Windows: `winget install --id Microsoft.PowerShell --source winget`
  - macOS: `brew install powershell`. This needs Homebrew. The Homebrew community supports this formula, not Microsoft. Microsoft prefers its package file, see [Install PowerShell 7 on macOS](https://learn.microsoft.com/en-us/powershell/scripting/install/install-powershell-on-macos).
- **Git.**
  - Windows: `winget install --id Git.Git -e --source winget`
  - macOS: `xcode-select --install`
- **Node.js** with npm, and **OpenSpec** at the version that [openspec-version.txt](openspec-version.txt) holds. In `pwsh`, from the root of your local copy of this repository:

  ```
  npm install -g "@fission-ai/openspec@$((Get-Content openspec-version.txt -Raw).Trim())"
  ```

## Install for Claude Code

Choose one way. In both, `<path to this repository>` is a local copy of this repository.

1. Install from the marketplace in the repository. The marketplace name is `crew` and the plugin name is `crew`:

   ```
   claude plugin marketplace add <path to this repository>
   claude plugin install crew@crew
   ```

2. Use the plugin for one session, without installing it:

   ```
   claude --plugin-dir <path to this repository>/plugin
   ```

### The `opsx` plugin (optional)

The marketplace holds a second plugin, `opsx`. OpenSpec 2 no longer writes `/opsx:` commands, and this plugin gives Claude Code one command for each of the 12 OpenSpec workflow skills. For example, `/opsx:propose add search` runs the `openspec-propose` skill with "add search". Install it from the same marketplace, or use it for one session:

```
claude plugin install opsx@crew
claude --plugin-dir <path to this repository>/opsx
```

Codex has no command form like this. Codex users type `$openspec-propose add search`, or `$openspec` to let the router skill choose.

## Install for Codex

```
pwsh -File scripts/install.ps1
```

The script writes to three places:

- the roles to `~/.codex/agents`
- the skill to `~/.agents/skills`
- the kit to `~/.crew`

It never writes to a repository.

## Update

1. Pull this repository.
2. Claude Code: run `claude plugin update crew@crew`, then restart Claude Code. If you use `--plugin-dir`, only restart.
3. Codex: run `pwsh -File scripts/install.ps1` again. It also removes the Crew files that the build no longer makes.

## First session in a repository

1. Copy `templates/profile.md` to `.agents/profile.md` and fill it in.
2. Run the check. Where the kit folder is:
   - Codex: `~/.crew`, so run `pwsh -File ~/.crew/bin/crew.ps1 check .`
   - Claude Code with `--plugin-dir`: the plugin folder that you gave, so run `pwsh -File <that folder>/bin/crew.ps1 check .`
   - Claude Code with an installed plugin: do not look for the plugin's folder. Run the script from a local copy of this repository: `pwsh -File <path to this repository>/scripts/crew.ps1 check .`

3. Claude Code: set `"outputStyle": "crew:PM"` in the repository's `.claude/settings.json`.
4. Codex: add this line to the repository's `AGENTS.md`: "In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work." (Tried with Codex in one repository.) Until that first work, Codex answers as itself.
5. Start a new session. Ask: "who are you?" and "which subagents can you start?" The answers show the PM role and the four Crew roles. See [How to run the workflow](docs/how-to.md).
6. Say "continue".

## Working on Crew itself

- After you change a source file, run `pwsh -File scripts/build.ps1`.
- To check that the generated files are current, run `pwsh -File scripts/build.ps1 -Verify`.
- To run the tests, you need Pester 5 or later. Install it for the current user with `Install-Module Pester -Scope CurrentUser -Force -SkipPublisherCheck`. Then run `Invoke-Pester -Path tests`.
- The generated files are committed.

## Status

This is step 1 of the roadmap.

- Tried on Windows with Claude Code 2.1.353 and Codex 0.178.0.
- Not tried on macOS.

## License

MIT. See [LICENSE](LICENSE). The generated OpenSpec skills have their own notice in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).
