# Design

## Context

See [proposal.md](proposal.md) for the reasons. The rules that change now:

- `roles/contract.md`, "Plain words", keeps the user's words exact. "Committable content hygiene" names secrets, and machine and personal information, but not private context.
- `roles/pm.md`, "When the user is away", asks for the user's exact words. `docs/ledger.md` shows them in an example row.
- `roles/qa.md` checks hygiene over whole files, with a pattern search.

## Goals / Non-Goals

**Goals:** one rule for every writer and every record, with no loss of what a later session needs.

**Non-Goals:** a list of forbidden words, and a setting that turns the rule off.

## Decisions

### 1. The rule is in the role contract

Every specialist carries the contract, and the workflow already sends the PM to it. "Plain words" gets the paraphrase rule in place of the exact words. "Committable content hygiene" gets "Private context" as a category. `roles/pm.md` and `docs/ledger.md` hold only what is special to permissions. A copy of the rule in each file could drift.

### 2. Permissions are paraphrased, with their limits

Exact words would protect the scope of unattended work best, but they are also where personal remarks appear. The PM records the named changes, permissions and limits, and uses the narrower meaning in doubt. The rule in `roles/pm.md` that the user's words can allow less or more stays, and points to the recorded permission.

### 3. QA checks only added text for the new category

Older files hold quotes that this change does not remove. A check of whole files would block each later change that touches one of them. The pattern search for secrets and machine details still covers whole files. For an untracked file, all of its text is added text. The reading covers every record of the change, also those outside the review target: the roadmap, the main specs, and in overlay mode the change folder in the store (QA-001, ANALYSIS-002).

A hit is `critical`, as for the other hygiene categories. The PM redacts its own records, as "Commits" of the workflow says. The ledger's rule that older text never changes gets the same exception for every hygiene finding (ANALYSIS-001).

The PM commits records before the first QA report and after the last one. A quote in the first kind would stay in the history after a later redaction, and nobody would read the second kind. So the PM reads its new text itself, in "Commits" of `roles/workflow.md` (ANALYSIS-003). "Planning and authorization" there says that the contract's rules cover every record of the PM (ANALYSIS-004).

### 4. Public projects may be named

Records of an adoption need the name of the project and its change. The contract already allows public project identities that are in the repository. Only private projects are filtered.

### 5. The rule applies in overlay mode

Those records stay on one machine, but one rule is easier to follow, and text can move from there to a commit or a pull request.

### 6. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| Paraphrase and private context (specialists), QA's reading | The agent files, which carry the role and the contract | The role `.toml` files, which carry the same text |
| Paraphrase and permissions (PM) | The PM output style and the contract file | The `crew-pm` skill and the contract file |
| Ledger rules, QA report template | Same files | Same files |

## Risks / Trade-offs

- A paraphrase changes the meaning → the record must keep scope and limits, and the user sees the plan at gate A.
- A dispute about what the user said has no quote to settle it → accepted. The session has the original words while it exists.
- Private context needs judgment, so QA can miss it or report too much → the contract gives one example of a general requirement, and the PM triages each finding.
