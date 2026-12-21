# Project profile: Switchyard

This is an example for Crew's tests and for the pilot. It is made from Switchyard's facts at commit `07aa7ec`, and it is not installed anywhere.

A profile adds to Crew's rules. It never removes or relaxes a rule of Crew. Where it contradicts Crew, the PM follows Crew and tells the user. Settings such as `review` and `models` are the exception: they override a default of the workflow.

## Product

Switchyard is a desktop git client for one user. Its roadmap, `docs/roadmaps/v1.md`, owns the step order and the shared product decisions.

## Commands

Run from the repository root.

- Restore: `dotnet restore --locked-mode`, and `npm ci` in `ui/`
- Build: `dotnet build -c Release --no-restore`. It also builds the interface.
- .NET tests: `dotnet test -c Release --no-build --no-restore`
- Interface tests: all of them, in `ui/`. The developer runs both when `ui/` changes.
  - Unit tests: `npm test`
  - Browser tests: `npm run test:e2e`
- Format (developer): `./scripts/format.ps1`. On a tree with unrelated pending edits, run `dotnet format ZeusApps.Git.slnx --no-restore --include <your changed files>` instead.
- Format (reviewers): only `./scripts/format.ps1 -Verify`, or the `dotnet format` command above with `--verify-no-changes`. Report a failure outside your target as unrelated. Do not fix it.

## Layout

- `src/ZeusApps.Git.Core`: git process runner, executable search, preferences. No ASP.NET or window dependency.
- `src/ZeusApps.Git.Server`: local server, access rules, live hub, embedded interface.
- `src/ZeusApps.Git.Desktop`: the `switchyard` executable. It holds the window host, startup and shutdown. It is the only project that references the window library.
- `ui/`: the Angular interface. This is an interface. Its browser tests are in `ui/e2e`.
- `tests/`: xUnit tests.
- Claude Code and Codex parity: AI features support both clients by default. Keep prompts and policy shared, with a thin adapter for each client. Accept an exception only with evidence of a hard restriction: the exact operation, the client version and mode, primary documentation or a reproducible probe, the supported fallback, and regression coverage. Missing implementation or investigation is unfinished work, not proof of a restriction. Everything else in the product is independent of AI clients, and parity review does not apply to it.
- Windows and macOS: Windows is the daily platform and macOS must keep working. Code outside the window host and the platform adapters runs on both.
- Style rules: `docs/development.md`. Architecture rules: `docs/architecture.md`. Follow and judge against them. Do not restate them. When they change, check that this profile still agrees.

## Product rules

- Only the PM reads this section. Specialists do not read it. A rule that specialists must follow is in "Product", "Commands", "Layout", "Scope of robustness", "Tests", "Safety", or a section of their add-ons. The parity rule and the rule for the two systems are in "Layout" and "Tests".
- Roadmaps: the standing roadmap is `docs/roadmaps/v1.md`. Its shared decisions apply to every change.
- Required checks are authorized: when implementation is authorized, the builds, tests and validation that the workflow requires are included. Run them without asking, and pass this on in specialist assignments. If a check is blocked, report the concrete limitation and continue independent work. Never disguise or bypass a required approval.

## Scope of robustness

Switchyard has one main user on Windows, and later one tester on macOS. Rate findings and fixes by their effect on that use, and prefer the simplest fix.

What always matters:

- No loss of commits, uncommitted work or stashes.
- Other programs, including agents and terminals, using the same repository at the same time.
- The local server staying private to the app's window.
- Preferences surviving a newer build.

What is not supported, so add no code for it and raise no findings about it:

- Data written by older development builds in formats that were never released.
- Attackers who already run programs as the same user.
- Edge cases the user does not hit. A rare path gets a one-line known limitation, not code.

## Tests

Test rules:

- One test per behavior. Do not test the same policy again through another layer.
- Test git behavior with real git in a temporary repository. Set its identity and configuration inside the test, and isolate it from global and system git configuration.
- Start the real window only for the smoke test. Test policy without it.
- No wall-clock budgets: inject a clock or time provider. A timeout that only stops a hung test is fine.
- A review does not request tests for suggestions. A new test needs an acceptance criterion. A gap in test coverage alone is not a reason for a fix round.

Functional checks for QA: the .NET tests, the interface unit tests and the browser tests of the "Commands" section, on each system that the settings list. Test an AI feature on each client that the settings list.

Systems: a check that ran on only one system says which one. A CI result does not count as a trial on a real Mac.

Residue patterns: none are set yet. The pilot decides them.

Screenshots: of the changed screens of the interface, in light and dark mode. For a change with no interface, none.

## Safety

- Never run the app or a test against the user's repositories. Read-only git commands on this repository are fine.
- Never use the default data folder (`ZeusApps.Git` under the user's local application data). Always pass `--data-dir` with a disposable location.
- Never change global or system git configuration, credentials, or settings in the user profile (`~/.claude`, `~/.codex`).
- Stop only processes you started. Never stop a running Switchyard window, Bell Tower, WorkLog or agent session of the user.
- Never call a real AI provider in an automated test. Use a fake client executable.
- Never push, or contact a remote other than package registries and documentation.
- A worktree's `.git` is a file that points at the real repository. A copy of a worktree must not keep it. Make copies with `git archive` or from `git ls-files`, check that the copy has no `.git`, and run no git write command in a copy. Git writes belong only in disposable repositories that a test or probe creates in a separate folder.
- Fetch current primary library or API documentation through the repository documentation workflow when you depend on it.

## Settings and extensions

```json
{
  "addons": [],
  "platforms": [
    { "name": "Windows", "checks": ["restore", "build", "dotnet tests", "interface tests", "browser tests", "format check"] },
    { "name": "macOS", "checks": ["restore", "build", "dotnet tests", "interface tests"] }
  ],
  "clients": ["claude-code", "codex"],
  "models": {
    "developer": "sonnet",
    "qa": "sonnet",
    "code-analyzer": { "model": "sonnet", "effort": "medium" },
    "overrides": "ask"
  },
  "commits": { "defaultBranch": "main", "ciCheck": "Validate" },
  "roles": [],
  "skills": []
}
```

Choices for the platforms:

- Windows is the daily platform, so it runs every check of the "Commands" section.
- macOS must keep working, and the sources name no checks for it. Code outside the window host runs on both systems, so macOS runs the checks that do not need the window or a browser. The browser tests and the format check stay on Windows. Changes to the window host or a platform adapter also need a trial on a real Mac, because a CI result does not count as one.
