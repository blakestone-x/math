# Compress physics

**AI-assisted research draft for independent review.** Started 17 December 2026.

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
| Nuclear masses | 2,549 measured ground-state masses (AME2020 / NUBASE2020) | [RULES.md](nuclear-masses/RULES.md) | [LEADERBOARD.md](nuclear-masses/LEADERBOARD.md) |

The particle data tables are the intended second league; they need a claim language
for relations between unlike quantities, which the nuclear league does not.

## Status and limits

- Internal checks only. No external specialist review.
- Scores depend on the reference machine (Python with `math` and `numpy`) and on the
  program-cost rule in the rules file. Differences between models are meaningful;
  the absolute number of bits is a convention.
- Compression is evidence that a regularity is real. It is not an explanation of it.

## Log

- 17 Dec 2026: rules v1, checker, data table and three baseline models published.
