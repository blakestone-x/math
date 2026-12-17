# Compress physics

**AI-assisted research draft for independent review.** Started 17 December 2026.

**Result so far.** The 2,549 measured nuclear masses of NUBASE2020 in **20,197 bits**:
1,888 bits of program and 18,309 bits of data given the program. A liquid-drop formula
refitted online needs 32,351. The winning program is 20 lines and stores no
coefficient. Read the [checkpoint of 17 December](CHECKPOINT-2026-12-17.md) first, then
the [ledger](nuclear-masses/fleet/ledger/LEDGER.md) of what each physical idea is worth.

## The question

How short is the shortest program that reproduces a table of measured physical
quantities? The score is the length of the program plus the bits needed to write
each measurement given the program's prediction. Under this score a physical idea is
worth the bits it saves minus the bits it takes to state, and a coincidence that
costs more to state than it saves is worth nothing.

## How it is run

- The checker is the only referee. A model either lowers the total or it does not.
- A fleet of agents searches for models, each starting from a different idea.
- One agent attacks the checker, and one rewrites it from the rules alone, so that
  two independent implementations have to agree on every score.

## Leagues

| League | Data | Rules | Standings |
|---|---|---|---|
| Nuclear masses | 2,549 measured ground-state masses (AME2020 / NUBASE2020) | [RULES.md](nuclear-masses/RULES.md) (v2.1) | [LEADERBOARD.md](nuclear-masses/LEADERBOARD.md) |

Inside `nuclear-masses/`: `checker/` (the referee), `data/` (the table and how it was
built), `models/` (three baselines), `tools/` (leaderboard, sandbox scan, where the bits
go) and `fleet/` (one folder per agent: its models and its notes). The fleet folders of
most use to a reader are `fuse` (the winner), `ledger`, `frontier` (error bars and
predictions outside the table), `cleanroom` (the second checker) and `redteam2`.

The particle data tables are the intended second league; they need a claim language
for relations between unlike quantities, which the nuclear league does not.

## Status and limits

- Internal checks only. No external specialist review.
- The league scores prediction one step beyond known masses. The winner is not a
  reliable extrapolator further out, and the table it compresses is an evaluation, not
  a set of independent measurements. See the limitations in the checkpoint.
- Scores depend on the reference machine (Python with `math` and `numpy`) and on the
  program-cost rule in the rules file. Differences between models are meaningful;
  the absolute number of bits is a convention.
- Compression is evidence that a regularity is real. It is not an explanation of it.

## Log

- 17 Dec 2026: rules v1, checker, data table and three baseline models published.
- 17 Dec 2026: round one, eight agents. Best model 20,409 bits under rules v1, against
  31,527 for the online liquid-drop baseline
  ([frozen v1 standings](nuclear-masses/LEADERBOARD_v1.md)). A second checker, written
  from the rules text alone, reproduces all nine scored models: program bits exactly,
  data bits to 11 decimal places
  ([report](nuclear-masses/fleet/cleanroom/REPORT.md)). The searchers found two holes
  in the sandbox and a free information channel in the cost rule; no model used them.
- 17 Dec 2026: rules v2 close those faults and allow general Gaussian mixtures
  ([what changed](nuclear-masses/RULES.md#changes-from-v1)). Every round-one model
  keeps its data bits exactly; program costs rise by 150 to 1,250 bits. Best model
  under v2: 21,033 bits.
- 17 Dec 2026: round two, seven agents. Best model 20,197 bits
  ([`fleet/fuse/model.py`](nuclear-masses/fleet/fuse/model.py)). Merging the two
  leading approaches did not pay, nor did mixtures of experts or a single kernel; the
  gain came from a cheaper program and a retuned kernel. New:
  [ledger](nuclear-masses/fleet/ledger/LEDGER.md),
  [calibration and predictions](nuclear-masses/fleet/frontier/REPORT.md),
  [second red-team report](nuclear-masses/fleet/redteam2/REPORT.md).
- 17 Dec 2026: rules v2.1. The second checker found that a submission could overwrite
  `math.pi` inside the first checker. No model had; fixed
  ([what changed](nuclear-masses/RULES.md#changes-from-v2-v21)). No score moved, and
  the two checkers agree on all 33 scored files and on 842 of 844 test files (the two
  exceptions are nondeterministic on purpose).
- 17 Dec 2026: [checkpoint](CHECKPOINT-2026-12-17.md) written.
