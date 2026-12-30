# Project profile

This file holds the facts of one project. Copy it to `.agents/profile.md` in the project's repository and fill every section. In overlay mode, the profile lives in the overlay folder, `<overlay>/profile.md`, and `crew overlay` writes it from this template. Crew's roles read it by section heading, so keep the headings and their order. The examples below are about an invented project, a small recipe app. Replace them with your own facts.

**The rule for a profile.** A profile adds to Crew's rules. This covers the sections "Product rules", "Scope of robustness", "Tests" and "Safety". It never removes or relaxes a rule of the core, the rules that are the same in every repository. Settings such as `review` and `models` are the exception: they override a default of the workflow or of a policy. To change a rule of a policy in another way, a project replaces the whole policy with its own file (see the `policies` key below). The text of a profile does not do that. If a profile contradicts the core, or a default policy that the project did not replace, the PM follows Crew and tells the user about the conflict. For example, a profile cannot say that the developer may commit. Specialists never commit.

## Product

Write the product's name, and one or two sentences about what it is and who uses it. Every role reads this first.

Example:

Recipe Shelf is a desktop app that keeps a family's recipes. One person adds recipes, and a few family members read them.

## Commands

Write the commands that specialists run, from the repository root. Give each command once, with the folder if it is not the root. Write the headless form of each test command, so that no window opens and takes the focus. A check that must open a window goes under "Visible checks".

- Restore: the command that installs the dependencies.
- Build: the command that builds everything.
- Tests: the command for the main tests.
- Interface tests: the tests of an interface, unit tests and browser tests, if the project has one. List each command under this entry. The developer runs all of them when an interface changes. A suite that is too slow for each developer run goes under "Slow suite" instead.
- Slow suite: optional. A suite that is too slow for each developer run. Give the command, the role that runs it, the reason, and how to run single tests of it. The role is QA when the entry names none, and it must be a role that reviews the finished change. The developer does not run the whole suite.
- Visible checks: optional. A check that must open a visible window. Give the command, the reason that it cannot be headless, and the kinds of change that need it.
- Format (developer): the command that formats the files. Add a form that formats only the changed files, for a tree with other pending edits.
- Format (reviewers): the check-only form. It changes no file. A reviewer reports a failure outside its target as unrelated and does not fix it.

Example:

- Restore: `./run restore`
- Build: `./run build`
- Tests: `./run test`
- Interface tests, in `web`:
  - Unit tests: `./run test-web`
- Slow suite, in `web`: the browser tests, `./run test-web-e2e`. They run with no window.
  - Run by: QA
  - Reason: they take about ten minutes.
  - Single tests: `./run test-web-e2e <test files>`
- Visible checks:
  - Smoke test: `./run smoke`. It cannot be headless, because it checks that the real window opens. Needed for changes of the window, the startup or the packaging.
- Format (developer): `./run format`. On a tree with unrelated pending edits: `./run format --files <changed files>`
- Format (reviewers): `./run format --check`

## Layout

Write the code areas and what each one is for. Say which areas are an interface, so that the developer runs the interface tests when it changes. Say where the style rules and the architecture rules are. Roles follow and judge against those documents. Do not copy them here.

Example:

- `src/core`: recipe storage and search. No dependency on the window or the web.
- `src/app`: the window and the start-up code.
- `web`: the interface. This is an interface. Its browser tests are in `web/e2e`. They are the slow suite.
- `tests`: the automated tests.
- Style rules: `docs/style.md`. Architecture rules: `docs/architecture.md`.

## Product rules

Write the product decisions that apply to every change, and the places the PM plans from. The PM stops for the user when a change would break one of these decisions. Only the PM reads this section. Specialists do not read it. They read "Product", "Commands", "Layout", "Scope of robustness", "Tests", "Safety", and the sections of their add-ons, so write a rule that specialists must follow in one of those.

- Follow-up list: the path of the file where the PM records the findings that a change defers, if the project has one.
- Roadmaps: where the roadmap of an effort is kept, or the path of a standing roadmap, if the project has one. With no roadmap, the PM follows its role: it takes the next step from the open changes and then from you.

Example:

- The follow-up list is `docs/follow-ups.md`.
- The roadmap of a set of changes that belong together is `docs/roadmaps/<effort>.md`. There is no standing roadmap.
- Every recipe export keeps the original text of the recipe.

## Scope of robustness

Write who uses the product, what always matters, and what is not supported. Reviewers rate findings by this section, and they prefer the simplest fix. Code for something that is not supported is not wanted, and neither are findings about it.

Example:

- Who uses it: one main user on one system, and a few readers.
- Always matters: no lost recipes, and a saved file that a newer version can still read.
- Not supported: files from builds that were never released, and attackers who already run programs as the same user.

## Tests

Write the project's rules for tests, the functional checks that QA runs, the residue patterns that QA searches for, and whether QA takes screenshots.

- Test rules: how tests are written here, for example what each test covers and how time or the network is faked.
- Functional checks for QA: the real checks that QA runs beyond the commands, with the system each one needs. "Commands" holds the slow suite and the visible checks, so do not list them again here.
- Residue patterns: text that must not stay in committed documents, such as review markers or notes from manual tests. QA searches for them. Intended examples inside code fences are not residue.
- Screenshots: whether QA takes them, and of which screens or states. Write `none` for a project with no screens, for example a command-line tool.

Example:

- Test rules: one test for each behavior. Use a fake clock, never the real time. Use a temporary folder for files.
- Functional checks for QA: add a recipe through the web interface with no window, restart the app with no window, and find the recipe. Run this on each system in the settings below.
- Residue patterns: `TODO(review)`, `FIXME`, `manual test:`, `lorem ipsum`
- Screenshots: each changed screen, in light and dark mode.

## Safety

Write what an agent must never do in this project. Think of the user's data, the user's running programs, secrets, remote systems and the default data folder.

Example:

- Never open or change the user's real recipe folder. Pass `--data-dir` with a disposable folder.
- Stop only the programs that you started.
- Never call a real network service in an automated test.
- The app works offline. No feature may need a network.
- Never push, and never contact a remote other than package registries and documentation.

## Settings and extensions

This section holds one JSON block. `crew check` and the PM read it. Every key is optional, and any key that is not listed here is an error. The block is plain JSON, so it cannot hold comments.

```json
{
  "addons": [],
  "platforms": [
    { "name": "Windows", "checks": ["build", "tests", "interface tests", "slow suite", "format check"] },
    { "name": "macOS", "checks": ["build", "tests"] }
  ],
  "clients": ["claude-code", "codex"],
  "commits": { "defaultBranch": "main", "ciCheck": "Validate" },
  "roles": [
    {
      "name": "recipe-import-reviewer",
      "purpose": "Checks that recipe import keeps the original text",
      "when": "A change touches the import code",
      "findingPrefix": "IMP"
    }
  ],
  "skills": [
    { "name": "recipe-fixtures", "when": "A task needs sample recipe files" }
  ]
}
```

What each key means:

- `addons`: the names of the add-ons that are on. "Core, policies and the project" in `docs/how-to.md` lists Crew's add-ons. A project's own add-on is a folder `.agents/addons/<name>/`, or `<overlay>/addons/<name>/` in overlay mode, with a file `addon.md`. Use an empty list if there are none. An add-on that needs a section of this profile, such as "Azure", is an error until you write that section.
- `policies`: optional, and not in the block above, so that Crew's defaults apply. The names of the policies that the project replaces with its own file, for example `["feedback"]`. A name is `team`, `triage`, `approvals`, `delivery`, `feedback` or `close`. The file of each is `.agents/policies/<name>.md`, or `<overlay>/policies/<name>.md` in overlay mode. It starts with front matter that has `name` (the policy's name) and `description`. A file that is not listed here is not in use. A setting that is an option of a replaced policy, such as `review.fixRounds` for `triage`, has no effect unless your file names the setting. "Your own policy" in `docs/how-to.md` gives the steps.
- `review`: optional, and not in the block above, so that the defaults stay as the `team` and `triage` policies give them. Add it to override the review defaults of those policies. `groups` lists the roles that review each finished task group, and an empty list means no group review. `final` lists the roles that review the finished change. `fixRounds` is the number of failed fix rounds on one finding before the PM asks you. `suggestions` is `defer` (the default: the PM defers each finding that the severity gate leaves out, unless you ask for a fix) or `fix-small` (the PM may have a small one fixed in one round, a `suggestion` and also a `warning` outside the gate; the `triage` policy gives the conditions under "Small findings outside the gate"). A missing entry has the default that the `team` or the `triage` policy gives. These policies give the limits and the roles that a list can hold. For a small product, use `{ "groups": [], "final": ["qa"], "fixRounds": 1 }`.
- `models`: optional, and not in the block above, so that the defaults stay as the workflow gives them. Add it to set the model, and the effort, of each role in Claude Code. A key is a role (the developer, QA, the code analyzer, the role of an add-on that is on, or a role that you register) or `overrides`. A role's value is a model name (`haiku`, `sonnet`, `opus` or `fable`) or an object with `model` and an optional `effort` (`low`, `medium`, `high`, `xhigh` or `max`). `overrides` says whether the PM may use another model for one run: `ask` (the default) or `never`. Codex does not apply it. For a thrifty project, use `{ "developer": "sonnet", "qa": "sonnet", "code-analyzer": { "model": "sonnet", "effort": "medium" }, "overrides": "ask" }`.
- `platforms`: the systems that the product must work on. Each entry has `name` and `checks`: the checks that must run on that system before a change is complete, where they apply to the change. A check that ran on one system says which one.
- `clients`: the AI clients that need matched behavior. The values are `claude-code` and `codex`. Use an empty list if the product has no AI feature.
- `commits`: `defaultBranch` is the branch that changes start from and merge into. When it is not set, it is the repository's default branch. Set it for a repository that integrates on a branch other than `main`, for example `develop`. `flow` is `merge` (the default: the PM merges after CI passes) or `pull-request` (the PM opens a pull request and the team merges it). `ciCheck` is the name of the CI run that must pass before a merge. Two more entries are valid only with `pull-request`. `pullRequestSkill` is the name of a skill under `skills` that does the host's part: the push of the change branch, opening the pull request, and reading its state, checks and comments. Without it, the PM uses `gh`. `pullRequestApproval` is `ask` (the default: the PM asks you before the push and the pull request) or `standing` (the PM opens the pull request without asking when the change meets the conditions that the `approvals` policy gives, and you review the result there).
- `roles`: the roles that the project adds. Each has `name`, `purpose`, `when` (when the PM uses it) and `findingPrefix`. The `review` key says where the role reviews. `findingPrefix` is the start of the role's finding IDs, for example `SEC`.
- `skills`: the skills that the project adds. Each has `name` and `when` (when the PM uses it).

Rules for extensions:

- A project may replace a policy with its own file, under `policies`. It never changes the core.
- A project's add-on, role or skill never changes a rule of the core or of a policy. An add-on only adds rules.
- The PM starts only Crew's roles and the roles listed under `roles`. It never gives work to a role that is not listed.
- A project's role follows the role contract of Crew. The PM gives the contract's path in each assignment.
- A project's add-on never uses the name of a Crew add-on, and never starts with `crew`.
- A project's role or skill never uses the name of a Crew role, skill or template, and never starts with `crew`.
