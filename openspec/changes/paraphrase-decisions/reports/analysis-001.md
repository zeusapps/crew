# Analysis report: paraphrase-decisions / Analysis 1

Result: 6 findings. 0 critical, 2 warnings, 4 suggestions. The gap that the developer named breaks no agreed requirement (ANALYSIS-003).

## Review target

- Reviewer / role: Analysis 1 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.356 (from the ledger) / subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-22 21:13 UTC
- Change root / assignment: `openspec/changes/paraphrase-decisions`, Analysis 1, final review
- Task and requirement references: tasks 1.1, 1.2, 1.3, 2.1, 3.1 in [tasks.md](../tasks.md); [roles delta](../specs/roles/spec.md); [ledger delta](../specs/ledger/spec.md); [design.md](../design.md)
- Scope and relevant neighboring paths: `roles/`, `templates/`, `docs/ledger.md`, the generated copies in `plugin/` and `codex/`, and the added lines of `docs/roadmap.md`. Neighbors: `roles/workflow.md`, `skills/pm.shared.md`, `docs/how-to.md`, `openspec/specs/`
- Baseline commit: `e034623`
- Implementation identity: `head=3c77aee baseline=e034623 files=21 diff=e80cd635437e untracked=0/e3b0c44298fc`. Diff SHA-256: `e80cd635437e8299f634b5b9d6a3bc87e4ccb05e99d542d19c72b13687cfc57a`. No untracked files
- Before/after identity: the same summary line before and after. It is also the expected line
- Prior reports / rechecked findings: none

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Rule in more than one place | Read the diff of the sources. Search `roles/`, `templates/`, `skills/`, `addons/`, `docs/`, `openspec/specs/` for rules on user words, quotes, hygiene and personal data | The main rule is only in `roles/contract.md`. `roles/pm.md` holds only what is special to permissions | ANALYSIS-005, ANALYSIS-006 |
| Contradictions | Compare the new category with each rule that acts on a hygiene finding | `docs/ledger.md` allows fewer redactions than `roles/workflow.md` orders | ANALYSIS-001 |
| Reach of the rule | Follow each reader to the text: specialists, QA, PM, both clients, overlay mode | Agent files of both clients carry the contract. The PM has only pointers to it. QA's file set needs Git | ANALYSIS-002, ANALYSIS-003, ANALYSIS-004 |
| Drift from the design | Map decisions 1 to 6 and each delta scenario to a sentence | Each decision has its text. Decision 1 holds only in part for the PM | ANALYSIS-004 |
| Leftover rules for exact words | The search above | No rule asks for exact user words in a record. The main specs still do, and the two deltas replace those places | Passed |
| Generated copies | `pwsh -NoProfile -File scripts/build.ps1 -Verify` | `Up to date: 54 generated files.` Exit code 0 | Passed |
| Size | Word count of the sources, before and after | Contract +122, PM +42, QA +85, ledger format +17, roadmap +72 words | Measured |
| Performance | None | The change is instruction text | Not applicable |
| Full Pester suite | None | QA runs it | Not performed, by assignment |

## Findings

### ANALYSIS-001: The ledger format does not allow the redaction that the new category needs

- Severity: warning
- Related task / requirement: 1.1, 2.1; "Records hold no private context", "QA reads for quotes and private context"; design decision 3
- Locations: `docs/ledger.md:22` and `:26`; `openspec/specs/ledger/spec.md:66`; compare `roles/workflow.md`, "Commits", first paragraph
- Observation: QA now reports a quote of the user or private context as `critical`. The workflow says that a hygiene finding blocks the commit, and that the PM redacts it in change artifacts. The ledger is such an artifact, and its User decisions section is the most likely place for a hit. But the ledger format says that earlier text is never changed, with one exception: a secret or personal data. A quote is neither. The contract also lists private context apart from personal information. The PM then has two rules that contradict each other. The main spec of the ledger has the same narrow exception, and the delta does not change it.
- Proposed improvement and benefit: Name the hygiene rules in place of the two old categories.
  - Line 22: "The one exception is the redaction of a hygiene finding, which is recorded without the value."
  - Line 26: "The ledger follows the hygiene rules of the role contract, in overlay mode too." Keep the sentence that it is never committed to the team's repository.
  - Add the requirement "Rewritten and added-only parts" to the ledger delta with the same exception.
- Behavior-preservation risks: Low. Secrets and personal data stay covered, because the contract names them. The rule that nothing else changes stays.
- Evidence type: source observation
- Verification / measurement plan: Read the two lines and the delta against "Commits". Run `build.ps1 -Verify` and `openspec validate --strict`.
- Relationship: none

### ANALYSIS-002: In overlay mode, QA's reading covers none of the change's records

- Severity: warning
- Related task / requirement: 1.3; "QA reads for quotes and private context", "User decisions are paraphrased"; design decision 5
- Locations: `roles/qa.md:27-28`; compare `docs/how-to.md`, "Overlay mode", step 1, and `openspec/specs/overlay-mode/spec.md:11`
- Observation: The new bullet limits the reading to "the files of the hygiene check above". That check covers only files that Git would commit. In overlay mode the change folder, with its planning files, reports and ledger, is in a store with no Git. So QA reads none of these records. The rule itself applies there, and the requirement for QA has no exception for overlay mode. The words "since the baseline commit" have no meaning for that store either.
- Proposed improvement and benefit: Add one sentence to the bullet: "In overlay mode, read all text of the change folder too." If the PM wants no reading there, state that limit in the delta instead. Either choice removes the two readings.
- Behavior-preservation risks: Low. The change folder is new with each change, so no old record is read. The pattern search keeps its scope.
- Evidence type: source observation. No overlay was set up for a trial
- Verification / measurement plan: Read the bullet for one change in a repository and one in an overlay. Each record of the change must be in the set.
- Relationship: none

### ANALYSIS-003: The PM's check of its own records before a commit has no reading

- Severity: suggestion
- Related task / requirement: 1.3; design decision 3. This is the gap that the developer named
- Locations: `roles/workflow.md:160` ("re-run the same search") and `:162` ("Run the hygiene search over them yourself first")
- Observation:
  - **No agreed requirement or decision is broken.** "Records hold no private context" binds the writer, and the PM is the writer. "QA reads for quotes and private context" binds QA only. Decision 3 gives the PM the redaction, not a reading. The proposal does not name the workflow file.
  - **Records before the first QA report are read, but late.** QA reads all text that the change adds since the baseline, so it reads the committed planning files. But the PM commits them first, at gate A. A later redaction is a new commit, and the text stays in the older one. The approved push then publishes it. For patterns this cannot happen, because the search runs before each record commit.
  - **Records after the last QA report are never read.** Examples are the last ledger entries, the closing record, the archive, and a roadmap note between changes.
- Proposed improvement and benefit: Add one sentence after "commit only those that pass" on line 162: "The hygiene search of this section includes a reading of the new text for quotes of the user and private context." It covers both places. It also answers a part of the open roadmap item QA-007. It is small, so do it in this change if a fix round runs for another finding.
- Behavior-preservation risks: Low. The PM reads its own short texts. No new run or gate. `roles/workflow.md` is in the permitted paths of the brief.
- Evidence type: source observation
- Verification / measurement plan: Read both paragraphs of "Commits". Run `build.ps1 -Verify`.
- Relationship: near ANALYSIS-004, which is about writing, not checking

### ANALYSIS-004: The PM meets the paraphrase rule only if it opens the contract

- Severity: suggestion
- Related task / requirement: 1.1; design decisions 1 and 6
- Locations: `roles/workflow.md:11`; `roles/pm.md:54`; `docs/ledger.md`, "User decisions"; `skills/pm.shared.md:5`
- Observation: The PM writes most records of user decisions. Specialists carry the contract in their instructions, but the PM does not. Its text in both clients has pointers only. The general pointer, `roles/workflow.md:11`, tells the PM to write in the plain words of the "Plain words" section. That reads as a rule about style. It does not say that the section also controls what a record may hold. The PM role states the paraphrase only for permissions of unattended work. So a PM that does not open the contract sees no rule for an ordinary decision, such as an answer at a gate. Design decision 1 depends on this pointer.
- Proposed improvement and benefit: Make the pointer say what it points to, with no copy of the rule. For example, end line 11 with: "Its rules for the user's decisions and for private context apply to your records too." This keeps one source for the rule.
- Behavior-preservation risks: None found. The sentence adds no new rule.
- Evidence type: source observation. The rows of this change's ledger are paraphrases, so no failure was seen
- Verification / measurement plan: Read the PM's loaded text for both clients. The pointer must be in both copies of the workflow.
- Relationship: near ANALYSIS-003. One edit of the workflow can fix both

### ANALYSIS-005: QA's two hygiene bullets state the same report and recheck rules twice

- Severity: suggestion
- Related task / requirement: 1.3
- Locations: `roles/qa.md:27-28`; compare `roles/contract.md:58`
- Observation: Both bullets say that a hit is `critical`, how to cite it, and that the check applies to recheck and light reviews. The second bullet also repeats the contract's rule not to repeat the text. The two bullets are one check with two methods. As separate bullets, only the first is called the hygiene check, but the requirement calls a hit of the reading a hygiene finding too.
- Proposed improvement and benefit: Put the reading in the first bullet, before "Report each hit". Then remove the last two sentences of the second bullet. This removes about 30 words and makes each hit a hygiene finding, which the workflow knows how to handle.
- Behavior-preservation risks: Low. Keep the difference in scope: the pattern search covers whole files, and the reading covers added text only.
- Evidence type: source observation
- Verification / measurement plan: Map both scenarios of "QA reads for quotes and private context" to the merged text. Run `build.ps1 -Verify`.
- Relationship: do it together with ANALYSIS-002, because both edit the same bullet

### ANALYSIS-006: Two roadmap lines do not fully agree with the new rule

- Severity: suggestion
- Related task / requirement: 3.1
- Locations: `docs/roadmap.md:145` (changed line) and `:65` (older line)
- Observation: The shared decision on line 145 lists what stays exact, but leaves out text that the user gives as product content. It then says that the user is never quoted. Read alone, it forbids an exact label for a button, which the contract allows. Line 65 is an open item that asks which ledger gets the user's words when they name two changes. After this change, no ledger gets those words. The open question is now about the recorded permission.
- Proposed improvement and benefit: On line 145, write "Code, commands, quoted errors and product text from the user stay exact." On line 65, replace "the user's words when they name two changes" with "a permission that names two changes". A later change then starts from the right rule.
- Behavior-preservation risks: None. The file is outside the review identity, and only the PM writes it.
- Evidence type: source observation
- Verification / measurement plan: Compare line 145 with `roles/contract.md:34-35`.
- Relationship: none

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| None | Not applicable | First analysis of this change | Not applicable |

## Assessment and limitations

- The change follows its design. One main rule is in the contract, and the other files hold only what is special to them. No feature leftovers and no second mechanism were found.
- Fix ANALYSIS-001 and ANALYSIS-002 before the commit. The other four are optional. ANALYSIS-002 with ANALYSIS-005, and ANALYSIS-003 with ANALYSIS-004, are each one edit.
- A fix of ANALYSIS-001 needs the PM to change the ledger delta. No other finding needs a planning change, unless the PM limits the reading in ANALYSIS-002.
- Not performed: the full Pester suite (QA runs it), a trial in a live Codex or overlay session, and a complete reading of the change's records for hygiene (QA owns it).
- No unexpected edit of the target was seen. This report is the only file that this run wrote.
