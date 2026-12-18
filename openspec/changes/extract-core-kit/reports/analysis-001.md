# Analysis report: extract-core-kit / analysis-001

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.353, subagent, auto permission mode / `claude-opus-5-5`
- Date: 2026-12-18T21:13Z
- Change root / assignment: `openspec/changes/extract-core-kit` / Analysis 1, milestone tier, task groups 1 and 2
- Task and requirement references: tasks 1.1, 1.2, 1.3, 2.1, 2.2, 2.3; [roles spec](../specs/roles/spec.md), [profile spec](../specs/profile/spec.md), [design](../design.md) decisions 1, 4 and 5
- Scope and relevant neighboring paths: `roles/` (7 files), `templates/` (4 files), `docs/profile-example.md`. Read for context only: `skills/pm.*.md`, the generated `plugin/` and `codex/` files, `docs/how-to.md`, `docs/roadmap.md`, and Switchyard `07aa7ec`: `.agents/roles/`, `.agents/workflows/openspec-delegation.md`, `.agents/templates/`, `AGENTS.md`
- Baseline commit: `de5883e`
- Implementation identity (before): `pwsh -NoProfile -File scripts/review-identity.ps1 -Baseline de5883e -Paths roles templates docs/profile-example.md`

  ```text
  HEAD: de5883ebe4d4157c4343c255ddd873e3705d140c
  Baseline: de5883ebe4d4157c4343c255ddd873e3705d140c
  Paths: docs/profile-example.md roles templates
  Manifest: 12 untracked files (? docs/profile-example.md, ? roles/{code-analyzer,contract,developer,pm-output-style,pm,qa,workflow}.md, ? templates/{analysis-report,findings,profile,qa-report}.md)
  Tracked diff SHA-256: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  Untracked file SHA-256:
    5af7b7c2b33c707ba244213410886d8d61c5b655e4bbebb23025fa69811c1e5a  docs/profile-example.md
    5c0a9c924f181270c8f575cd7f4f84763939d0600d8ffd1b18090d783e0de3b1  roles/code-analyzer.md
    8291c6637b3ef33369530def7202b78e388f58e2bcb89ebc475770a58fe7942f  roles/contract.md
    3f74b8ce4401045711cbfa5afbb08efc91bdfcb588a7563b49557f85d6393e54  roles/developer.md
    81c496cb33e96ce5dc2002baf5fa874580c26bd37391e728db45d88da01a71ea  roles/pm-output-style.md
    64630eb79e83a21226fb1fa70d9308c1d966f21c44645348f44f6032c04afc76  roles/pm.md
    64f877da751798149495b68f743a353f03eea18e09fcb7e432c8bb2aa3f31566  roles/qa.md
    460d447b04d6cbd88c1503a884a59e01686f4e09841195f37e3092fe3dacb8bf  roles/workflow.md
    1d4a00955860b1e70b42897cc4567c238f0a92a337e0c588d554a3d2baa6c5fb  templates/analysis-report.md
    2a49ceb0f3779456d93aed104a77d4d2657eabf0082c29302762cf4dd421aa8c  templates/findings.md
    444b2bff9dcab9b01a5e7e20a113efdc5464d34c32f8f21e90f7fbd0ba3983ad  templates/profile.md
    6d2a51fd9b7329d4d866b80755f2d91e103038b5689b481da31d5779bb2f92db  templates/qa-report.md
  Summary: head=de5883e baseline=de5883e files=12 diff=e3b0c44298fc untracked=12/17af68b393a2
  ```

- Before/after identity: the same command after the analysis printed `Summary: head=de5883e baseline=de5883e files=12 diff=e3b0c44298fc untracked=12/17af68b393a2`. Before, after and the developer's hand-off line match. No unexpected mutation.
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Duplication: contract and specialist roles | Read `roles/contract.md` beside the three roles; compared with Switchyard `07aa7ec`: `.agents/roles/*.md` | Four contract rules are still restated in the roles; four reviewer rules are copied in `qa.md` and `code-analyzer.md` | ANALYSIS-007, ANALYSIS-008, ANALYSIS-009 |
| Duplication: `pm.md`, `pm-output-style.md`, `workflow.md` | Line-by-line comparison | Two-round limit, "silence is not approval", PM writes no code and PM ownership stated in two or three files | ANALYSIS-010 |
| Duplication: workflow and templates | Compared `templates/findings.md`, `qa-report.md`, `analysis-report.md` with workflow sections; `git diff --no-index` against the Switchyard templates | Templates point to workflow headings "Mixed-client operation" and "Finding triage and fix routing", which exist. Evidence-type wording differs in three places | ANALYSIS-011 |
| Duplication: profile template and example against roles | Read `templates/profile.md`, `docs/profile-example.md` | Kit rules restated in the example profile; the template holds PM extension rules that the workflow lacks | ANALYSIS-004, ANALYSIS-013 |
| Contradiction and drift | Compared review tiers, finding states and severities, return block, assignment fields, ledger name, profile section names | States, severities and ledger name `reports/findings.md` agree in all files. Profile headings in the roles match the template headings. The light-review definition and the return-block owner disagree | ANALYSIS-001, ANALYSIS-005 |
| Ownership | Checked each rule's audience against its file; checked that each `profile` and `roles` spec requirement reaches the file its actor reads | The profile-conflict rule exists only in profile files; Codex PM misses the output style's rules; contract line 3 is false for a project's role | ANALYSIS-002, ANALYSIS-003, ANALYSIS-006 |
| Simplification and leftovers | Search over `roles/` and `templates/` for the spec's project names and for Switchyard and WorkLog terms | Spec search (`Switchyard`, `WorkLog`, `Bell Tower`, `dotnet`, `npm`, `ui/`): no match. Leftovers: "real window" (Switchyard), WorkLog examples in the heuristics, `pm.md` line 5 adapter sentence | ANALYSIS-011, ANALYSIS-012 |
| Dangling references | Every `{{crew}}/...` path in the sources compared with the files that `build.ps1` writes to `plugin/` and `codex/crew/` | `{{crew}}/docs/how-to.md` is in neither output; `{{crew}}/roles/pm.md` is not in `plugin/` | ANALYSIS-001 |
| Agent names | Compared the names in `pm-output-style.md` and `workflow.md` with design decision 2 | Bare `developer`, `qa`, `code-analyzer`; no file names `crew:developer` or `crew-developer` | ANALYSIS-015 |
| Settings block | `ConvertFrom-Json` on the fenced JSON of both profiles | Both parse; keys are exactly the six of design decision 5 | No finding |
| Build | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 24 generated files.`, exit 0 | Passed (Windows) |
| Cost (observed measurement) | Word count (`-split '\s+'`) of the generated files and the sources | See "Cost measurement" below | Cuts named in ANALYSIS-007, -009, -010, -012 |
| Performance | Not applicable | Text only; no runtime code in the target | Not applicable |

### Cost measurement

Observed on Windows, word counts of the files at the reviewed identity (generated files from the current build, which `-Verify` confirmed up to date):

| Instruction set | Words |
| --- | --- |
| `plugin/agents/developer.md` (role + contract) | 909 |
| `plugin/agents/qa.md` | 1619 |
| `plugin/agents/code-analyzer.md` | 1097 |
| `codex/agents/crew-developer.toml` / `crew-qa.toml` / `crew-code-analyzer.toml` | 913 / 1623 / 1102 |
| `plugin/output-styles/pm.md` (style + `pm.md`) | 911 |
| `plugin/roles/workflow.md` (read by the `pm` skill) | 2065 |
| `plugin/skills/pm/SKILL.md` | 129 |
| Source `roles/contract.md` (in every specialist) | 558 |

The contract is 61% of the developer's instruction set and 34% of QA's. Cuts that keep every rule, by finding: ANALYSIS-009 about 60 words per reviewer agent; ANALYSIS-012 about 55 words in QA; ANALYSIS-010 about 60 words in the PM's instructions; ANALYSIS-007 and ANALYSIS-008 move text to the contract (about 120 words fewer in the sources, roughly neutral per agent). No start-time cost was measured; that is step 3.

## Findings

### ANALYSIS-001: Workflow points to kit files that the build does not ship, and to the wrong owner of the return block

- Severity: warning
- Related task / requirement: 1.2; design decision 1 (outputs table)
- Locations: `roles/workflow.md:3`, `roles/workflow.md:28`, `roles/workflow.md:57`, `roles/workflow.md:79`
- Observation:
  - Lines 57 and 79 send the PM to `{{crew}}/docs/how-to.md` ("Known client restrictions"). The build writes no `docs/` folder into `plugin/` or `codex/crew/`, and design decision 1 lists none. Both clients get a path to a missing file.
  - Line 3 names `{{crew}}/roles/pm.md`. `plugin/roles/` holds only `contract.md` and `workflow.md`, because the Claude Code PM role is in the output style. The path exists only for Codex.
  - Line 28 says the return block is "defined in the role file". It is now defined in `roles/contract.md` ("Return"). For a project's role this tells the PM to accept that role's own block.
- Proposed improvement and benefit: line 3: replace "(`{{crew}}/roles/pm.md`)" with "(the PM role)". Line 57: delete the sentence "For restrictions already observed, see ...". Line 79: delete the parenthesis "(see "Known client restrictions" in `{{crew}}/docs/how-to.md`)"; the sentence already states the restriction. Line 28: "The fixed block of the role contract, plus report paths". Alternative to the two deletions: add `docs/how-to.md` to the build outputs (group 3 change). Removes three broken pointers.
- Behavior-preservation risks: the PM loses the list of observed restrictions; the workflow's evidence rule (line 59) still governs them.
- Evidence type: source observation (file list of `plugin/` and `codex/` after `build.ps1 -Verify`)
- Verification / measurement plan: search the generated `plugin/roles/workflow.md` and `codex/crew/roles/workflow.md` for each kit path and confirm that the file exists under the same root.
- Relationship: none

### ANALYSIS-002: The PM's "How you work" rules reach only Claude Code

- Severity: warning
- Related task / requirement: 1.2; design goal "A session in either client gets the same instructions"; design decision 4 ("`roles/pm.md` stays the one source of the PM role text for both clients")
- Locations: `roles/pm-output-style.md:10-17`; `codex/skills/crew-pm/SKILL.md` (loads only `pm.md` and `workflow.md`)
- Observation: the six bullets of "How you work" (launching specialists is the normal way of working, never write a code change however small, "continue" runs to the next gate, check claims against evidence, a question gets an answer and an idea a roadmap place, decide routine matters) are PM behavior, not Claude Code style. Codex has no output style, and a search of `codex/` finds none of them. A Codex PM is not told, for example, that a small code change still goes to the developer. In Switchyard, Codex got part of this through `AGENTS.md` (Switchyard `07aa7ec`: `AGENTS.md`, "Delegated OpenSpec workflow"), which the kit does not carry.
- Proposed improvement and benefit: move lines 10-17 to `roles/pm.md` (a "How you work" section after the opening). Drop line 13's second sentence, which `workflow.md:8` already states. `pm-output-style.md` keeps lines 6 and 8 only. Both clients then get the same PM rules from one source.
- Behavior-preservation risks: none for Claude Code; the output style still contains `pm.md` after its own text.
- Evidence type: source observation
- Verification / measurement plan: after the build, search `codex/crew/roles/pm.md` for "However small".
- Relationship: ANALYSIS-010 (same lines duplicate `pm.md` and `workflow.md`)

### ANALYSIS-003: The rule "a profile never relaxes Crew; on conflict follow Crew and tell the user" is not in the PM's instructions

- Severity: warning
- Related task / requirement: 2.2; profile spec "Projects extend and never relax" (scenario "A profile allows specialists to commit"); roadmap "Crew wins a conflict"
- Locations: `templates/profile.md:5`, `docs/profile-example.md:5`; absent from `roles/pm.md` and `roles/workflow.md`
- Observation: the spec makes this a duty of the PM, but the only statement is inside the profile, which the project owns and may edit or shorten (the example already shortens it). The rule that guards against a relaxed profile lives in the file it guards. Neither the PM role nor the workflow tells the PM to report the conflict to the user.
- Proposed improvement and benefit: add one bullet to `roles/pm.md` "When else to stop": "the profile or a project's role contradicts a Crew rule: follow Crew, tell the user, and propose a fix in Crew or in the project." Keep `templates/profile.md:5` as guidance for the author. One sentence, backed by the spec requirement.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: search `roles/pm.md` for the rule; walk the spec scenario against the PM text.
- Relationship: none

### ANALYSIS-004: The workflow has no rule for a project role's `reviewTier` and `findingPrefix`

- Severity: warning
- Related task / requirement: 1.2, 2.2; profile spec "Extensions are registered" (scenario "reserves finding IDs with that prefix")
- Locations: `roles/workflow.md:31` (reserves only `QA-001` and `ANALYSIS-001`), `roles/workflow.md:33-36` (tiers name only QA and the analyzer), `templates/findings.md:18` ("<unused QA or ANALYSIS range>"), `templates/profile.md:126`, `templates/profile.md:129-132`
- Observation: the profile template defines the two keys, but the workflow, which the PM follows for reservation and review depth, never uses them. The tiers describe targets ("Milestone: both QA and code analysis"), so "a role's tier" has no defined meaning: it is not said whether a role with `reviewTier: fix` runs only at fix reviews, also at milestones, or in place of QA. Meanwhile `templates/profile.md:131-132` restate `workflow.md:22` and `:30`.
- Proposed improvement and benefit: after `workflow.md:36` add one sentence: "A role registered in the profile also runs at the tier its `reviewTier` names, beside Crew's reviewers, and gets finding IDs with its `findingPrefix`." In `findings.md:18` write "<unused range for the role's prefix>". Implements the spec scenario where the PM reads it.
- Behavior-preservation risks: none for Crew's roles.
- Evidence type: source observation
- Verification / measurement plan: walk the scenario "A registered project role" with the template's example role against the workflow.
- Relationship: none

### ANALYSIS-005: "Light review" means two different target sets

- Severity: warning
- Related task / requirement: 1.1, 1.3; workflow review tiers
- Locations: `roles/workflow.md:36` (Harness or docs: "test fixtures, scripts, configuration, documentation"); `roles/qa.md:25`, `roles/qa.md:31`, `templates/qa-report.md:28`, `roles/code-analyzer.md:36` ("docs-only or config-only target")
- Observation: the PM assigns a light QA review for a scripts or fixtures target, but QA's own definition does not cover scripts, so QA may run the full review and the six heuristics, or may not apply the "limit checks to correctness and safety" rule. In this repository the build and install scripts are the product, so the case is real. The definition is stated in four places. The analyzer sentence is dead text: `workflow.md:36` gives the harness tier to QA only. Carried over from Switchyard `07aa7ec`, but now spread to four files.
- Proposed improvement and benefit: keep the definition only in `workflow.md:36`. In `qa.md:25`, `qa.md:31` and `qa-report.md:28` write "In a light review (the harness or docs tier)". Delete the second sentence of `code-analyzer.md:36`.
- Behavior-preservation risks: none; QA learns the tier from the assignment.
- Evidence type: source observation
- Verification / measurement plan: search `roles/` and `templates/` for "docs-only"; expect no match.
- Relationship: none

### ANALYSIS-006: Two contract statements do not hold for a role that a project adds

- Severity: suggestion
- Related task / requirement: 2.1; roles spec "One role contract for every role" ("The contract SHALL apply equally to roles that a project adds")
- Locations: `roles/contract.md:3`, `roles/contract.md:17`; `roles/workflow.md:22`
- Observation:
  - Line 3: "this contract follows it in the same instructions". For a project's role the contract is a file named in the assignment (`workflow.md:22`), not part of its instructions.
  - Line 17 names the script as `{{crew}}/bin/review-identity.ps1`. A project role reads the built `plugin/roles/contract.md` as a file. Per design decision 1's documented facts, Claude Code replaces `${CLAUDE_PLUGIN_ROOT}` only in agent, command and skill bodies, so this role sees the literal variable and no mapping. Crew's own agents are not affected (the contract is in their bodies), and the PM gets a mapping from the `pm` skill. Hypothesis, not probed: whether the variable is set in the shell of a subagent.
- Proposed improvement and benefit: line 3: "For Crew's roles this contract follows the role text in the same instructions; a project's role gets its path in the assignment." `workflow.md:22`: add "and the path of `review-identity.ps1`".
- Behavior-preservation risks: none.
- Evidence type: source observation; performance not involved; the shell-variable point is a hypothesis
- Verification / measurement plan: one probe with a project role in Claude Code that reads `plugin/roles/contract.md` and runs the identity command.
- Relationship: none

### ANALYSIS-007: Reviewer rules are copied in `qa.md` and `code-analyzer.md`, and have already drifted

- Severity: suggestion
- Related task / requirement: 2.1; roles spec "One role contract for every role"
- Locations: `roles/qa.md:24-27` and `roles/code-analyzer.md:35-38`
- Observation: four rules appear in both reviewer roles: do not report phrasing; recheck scope and light review; record client, version, mode and model; recheck in a new report, earlier reports immutable, relative links, do not close findings. The wording already differs ("Do not close ledger findings yourself" against "Do not mark a finding closed yourself"; "Recheck developer fixes" against "Recheck an assigned developer correction"). A project's reviewer role, such as the template's `recipe-import-reviewer`, gets none of them. The contract already holds a reviewer rule (`contract.md:20`).
- Proposed improvement and benefit: move the four bullets once to a "Reviews" section of `roles/contract.md` ("for a role that reviews"), and delete them from both roles. Each rule then exists once, and project reviewers get it. About 100 words fewer in the sources; the reviewer agents stay about the same size, the developer grows by about 100 words unless the section is limited by its heading.
- Behavior-preservation risks: the developer reads rules that do not apply to it; the heading limits them.
- Evidence type: source observation
- Verification / measurement plan: each moved sentence appears once in `roles/`.
- Relationship: ANALYSIS-005 (light-review wording), ANALYSIS-009

### ANALYSIS-008: The profile path and the list of profile sections are fixed in three roles, though the assignment gives the path

- Severity: suggestion
- Related task / requirement: 1.1, 1.2; roles spec "Roles name the active skill and the profile"
- Locations: `roles/developer.md:23`, `roles/qa.md:18`, `roles/code-analyzer.md:31`; `roles/workflow.md:21`
- Observation: each role says "Follow the project's profile, `.agents/profile.md` in the repository: its Commands, Layout, Scope of robustness, Tests and Safety sections". The workflow gives the absolute profile path in every assignment, so the fixed path is a second source, which overlay mode (roadmap step 6) must change in three files. A project's role is not told to follow the profile's "Safety" section at all.
- Proposed improvement and benefit: add one rule to `roles/contract.md`: "Follow the profile named in your assignment, especially its Commands, Layout, Scope of robustness, Tests and Safety sections." Keep in each role only its role-specific use (QA's OS and client statement, the analyzer's Layout judgment).
- Behavior-preservation risks: none while the PM gives the path, which the spec requires.
- Evidence type: source observation
- Verification / measurement plan: search `roles/` for `.agents/profile.md`; expect only the workflow.
- Relationship: ANALYSIS-007

### ANALYSIS-009: Contract rules are still restated in the specialist roles

- Severity: suggestion
- Related task / requirement: 2.1 (verify: "each contract rule appears once in `roles/`"); roles spec "SHALL NOT restate it"
- Locations: `roles/code-analyzer.md:27` ("Never use shell tools to bypass ownership" = `contract.md:7`); `roles/code-analyzer.md:33` and `roles/qa.md:20` (record identity before and after, confirm match = `contract.md:20`); `roles/code-analyzer.md:34` and `roles/qa.md:22` ("Use finding IDs as the role contract says"); `roles/developer.md:17` ("Leave the working tree uncommitted" = `contract.md:12`)
- Observation: these lines repeat or point to rules that follow in the same instructions. They cost words in every start and can drift from the contract.
- Proposed improvement and benefit: delete the last sentence of `code-analyzer.md:27`, the bullets `code-analyzer.md:33` and `qa.md:20`, the sentence "Use finding IDs as the role contract says." in `code-analyzer.md:34` and `qa.md:22`. In `developer.md:17` keep "Report a stable handoff." About 60 words fewer in each reviewer agent.
- Behavior-preservation risks: none; the contract states each rule.
- Evidence type: source observation
- Verification / measurement plan: the task 2.1 verify search.
- Relationship: ANALYSIS-007

### ANALYSIS-010: The same PM rules are stated in `pm.md`, the output style and the workflow

- Severity: suggestion
- Related task / requirement: 1.2; design goal "Each role ... exists once in the sources"
- Locations: two-round limit `roles/pm.md:25`, `roles/pm.md:39`, `roles/workflow.md:72`; "continue independent work, silence is not approval" `roles/pm.md:43`, `roles/workflow.md:73`; the PM writes no code `roles/pm.md:7`, `roles/pm-output-style.md:13`, `roles/workflow.md:9`; the PM's artifacts `roles/pm-output-style.md:13`, `roles/workflow.md:8`
- Observation: both files reach the PM in the same session, so each copy only adds words and a chance to drift. The workflow states that it owns triage (`workflow.md:3`).
- Proposed improvement and benefit: delete the bullet `pm.md:39` (keep the stage-4 cell at line 25 as the loop's summary) and the second sentence of `pm.md:43`'s pair or the workflow's; reduce `pm-output-style.md:13` to its first sentence. About 60 words fewer in the PM's instructions.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: each rule found once across the three files.
- Relationship: ANALYSIS-002

### ANALYSIS-011: Evidence types are named three ways, and two are leftovers of a desktop app

- Severity: suggestion
- Related task / requirement: 1.1, 1.2, 1.3
- Locations: `roles/qa.md:21` ("simulated fixtures, installed native execution, and live observation"); `templates/qa-report.md:22`, `:32` ("automated test / real window / live"); `roles/workflow.md:61` ("automated tests, real-window trials, and live observations"), `roles/workflow.md:95` ("real-window or other-platform trials"); `roles/pm.md:5`
- Observation: the PM checks a QA report (`workflow.md:61`) against a vocabulary the QA role does not use. "Real window" is Switchyard's desktop window; a kit for any project (Crew itself has none) needs a generic term. `pm.md:5` ("Each client loads this role into the main session when the session starts") is a leftover of Switchyard's adapter sentence and is wrong for Codex, where the `crew-pm` skill loads it.
- Proposed improvement and benefit: define the evidence types once in `templates/qa-report.md:22` (for example "automated test / manual trial / live observation") and make `qa.md:21`, `workflow.md:61` and `workflow.md:95` refer to "the evidence types of the QA report template". Delete `pm.md:5`.
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: search `roles/` and `templates/` for "window"; expect only the profile template's invented example.
- Relationship: none

### ANALYSIS-012: WorkLog's product examples in the QA heuristics

- Severity: suggestion
- Related task / requirement: 1.3; roles spec "Roles contain no project facts"
- Locations: `roles/qa.md:36` ("repositories, archive state, ticket, date"), `:39` ("source, change, document, link targets"), `:40` ("From after Through"), `:41` ("Markdown section labels, task lines, review markers, search"), `:42` ("the OpenSpec CLI, git")
- Observation: these examples name WorkLog's filters, identifiers, fields and parsers. They do not trip the spec's search, but they are one project's facts in every QA start, and QA is the largest agent (1619 words).
- Proposed improvement and benefit: delete the five parentheses or replace each with one generic word. About 55 words fewer in QA; no rule lost.
- Behavior-preservation risks: QA loses concrete hints; the rule in each bullet stays.
- Evidence type: source observation
- Verification / measurement plan: word count of `plugin/agents/qa.md` after the build.
- Relationship: none

### ANALYSIS-013: The example profile restates kit rules

- Severity: suggestion
- Related task / requirement: 2.3; roadmap "Closed for change": project rules only add requirements
- Locations: `docs/profile-example.md:35` (exception evidence = `roles/workflow.md:59`), `docs/profile-example.md:36` ("A check that ran on only one system says which one" = `roles/qa.md:18`, `templates/profile.md:123`), `docs/profile-example.md:34` (roadmap path stated twice, also at line 9)
- Observation: the example is the pilot's starting point. Copies of kit rules in a profile drift when Crew changes the rule, which is the case the open-closed rules prevent.
- Proposed improvement and benefit: line 35: keep the project fact ("AI features support both clients; everything else is independent of AI clients") and delete the evidence sentences. Line 36: delete the last two sentences except the Mac CI fact. Line 34: keep one statement of the roadmap path.
- Behavior-preservation risks: none; the workflow keeps the evidence rule.
- Evidence type: source observation
- Verification / measurement plan: compare each "Product rules" bullet with the kit files.
- Relationship: none

### ANALYSIS-014: With the example profile, the developer no longer runs the browser tests

- Severity: suggestion
- Related task / requirement: 1.1, 2.3; roles spec "Behavior kept from Switchyard"
- Locations: `roles/developer.md:25`; `docs/profile-example.md:18-19`, `:28`
- Observation: Switchyard's developer ran "interface unit and browser tests when `ui/` changed" (Switchyard `07aa7ec`: `.agents/roles/developer.md`). The generic role runs "the interface tests". The example profile lists "Interface tests" and "Browser tests" as two commands, so a pilot developer runs only `npm test`. QA still runs the browser tests, so the defect is found later, not missed.
- Proposed improvement and benefit: in `docs/profile-example.md`, merge lines 18-19 into "Interface tests: `npm test` and `npm run test:e2e` in `ui/`".
- Behavior-preservation risks: none.
- Evidence type: source observation
- Verification / measurement plan: walk the developer rule against the example's "Commands".
- Relationship: none

### ANALYSIS-015: The PM's instructions use bare agent names

- Severity: suggestion
- Related task / requirement: 1.2; design decision 2
- Locations: `roles/pm-output-style.md:6`, `roles/pm-output-style.md:13`; `roles/workflow.md:19`
- Observation: the output style names the agents `developer`, `qa`, `code-analyzer`. In Claude Code they are `crew:developer` and so on; in Codex `crew-developer`. No PM file gives the client names, so the PM must infer them from the agent list. If a project still has its own `developer` (Switchyard has one until the pilot), "assign it to `developer`" points at the project's agent, which `workflow.md:30` forbids when it is not registered.
- Proposed improvement and benefit: in `pm-output-style.md` (Claude Code only) write `crew:developer`, `crew:qa`, `crew:code-analyzer`; the Codex skill text (outside this target) names `crew-developer` and so on.
- Behavior-preservation risks: none.
- Evidence type: source observation; the roadmap's trial shows both `crew:developer` and a project `developer` listed together
- Verification / measurement plan: probe 3.3 with a project `developer` present.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| none | - | - | not applicable |

## Assessment and limitations

The split of rules is mostly sound. Finding states, severities, the ledger name, the profile section names and the six settings keys agree across all files. The spec search for project names is clean, the JSON blocks parse, and `build.ps1 -Verify` passes. The defects are five warnings: two kit paths that do not exist in the built kit (ANALYSIS-001); PM rules that only Claude Code gets (ANALYSIS-002); two spec requirements on project extensions that live only in the profile files (ANALYSIS-003, ANALYSIS-004); and a contradictory light-review definition (ANALYSIS-005). The ten suggestions remove duplicated or leftover text; ANALYSIS-007, -009, -010 and -012 together cut about 175 words from the instructions without losing a rule.

Not performed: no client probe (the `${CLAUDE_PLUGIN_ROOT}` point in ANALYSIS-006 is a hypothesis); no start-time cost measurement (step 3). All checks ran on Windows. No unexpected writes; this report is the only file written. The orchestrator owns triage and ledger status.
