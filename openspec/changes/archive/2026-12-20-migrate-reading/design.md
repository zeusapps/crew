# Design

## Context

Real values, read on 2026-12-20 from the older ledgers of Bell Tower (3 changes), WorkLog (1) and Switchyard (1):

| Run state (start) | Count | Now | After this change |
| --- | --- | --- | --- |
| `reserved`, `reserved; wait ...`, `assigned`, `assigned; ...`, `Running` | 19 | `running` | `running` |
| `returned (done: ...)`, `returned (done, no defects)`, `returned; ...`, `accepted; ...`, `accepted report; ...`, `accepted evidence; ...`, `stable correction handed off; ...` | 27 | `not recorded` | `handed off` |
| `returned (partial: ...)`, `returned (partial)`, `partial returned; ...`, `returned partial; ...`, `returned (blocked: ...)` | 9 | `not recorded` | `partial` |
| `cancelled: never started, ...` | 2 | `not recorded` | `stopped: PM` |
| `implementation released` | 1 | `not recorded` | `not recorded`, listed |

Finding statuses: `verified`, `deferred`, `dismissed` as today; `duplicate of ANALYSIS-040`, `duplicate of ANALYSIS-001`, `deferred (known limitation in design.md)` are counted as open today.

The outcome table is in `docs/ledger.md`; the statuses are listed there too.

## Decisions

### 1. States are read by words, in a fixed order of rules

The state is lowercased and split into words (letters only; "handed off" is matched as two words). The first rule that matches wins:

1. the first word is `reserved`, `assigned` or `running` → `running`;
2. a word is `partial` or `blocked` → `partial`;
3. a word is `cancelled` or `canceled` → `stopped: PM`;
4. the first word is `returned` or `accepted`, or the words hold `handed off` → `handed off`;
5. otherwise → `not recorded`, and the state is listed in "Not read", as today.

Rule 1 comes first so that `assigned; ... handed off ...` stays `running`: an older ledger wrote the latest state first. The rules live in one ordered table in `crew.ps1`, next to `$Format0States`, which they replace.

### 2. Statuses are read by their first word

When the whole status is not a known status, the first word (letters and hyphens) is tried. When it is known, the row gets that word, and the "Not read" line lists "status(es) shortened to their first word" with the old texts. The full old text stays in the "Before format" section. An unknown first word is counted as open and listed, as today.

### 3. "Not read" keeps the order of the older ledger

The "was not found" items follow a fixed list in the order of the older format's sections (Current orchestrator, Assignments and reservations, Summary) instead of the order of a hash table.

### 4. Other column headings of the same format

Bell Tower's Summary tables name two columns `Source` and `Blocking`, where the older template has `Source report(s)` and `Blocking decision` (ANALYSIS-004 of this change). The column table accepts each of these headings for its new column, so that the 14 Bell Tower findings keep their source and blocking value. Each new column may have more than one older heading; the first one that the older table has wins.

## Risks / Trade-offs

- [A state like `returned; blocked on review` reads as `partial`] → That is what it says; the PM checks the migrated rows against the old text, as today.
- [Another repository uses other words] → They stay `not recorded` and are listed; nothing is guessed beyond the table.
