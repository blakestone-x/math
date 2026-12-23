# Nonnegative two-heap subtraction games are computationally universal

**Major theorem:** One fixed finite ordinary normal-play move set in N_{>0} × {0,1} has an EXPTIME-complete losing-position language. This unconditionally disproves Gurvich–Vyalyi (Algorithms 2021, §8, Conjecture 1): polynomial recognition of every fixed game with nonnegative difference vectors.

**Further complete theorems:** Outcome equivalence of two such ordinary planar move sets is co-r.e.-complete even if they differ by adjoining one fixed vector. A single fixed game also has an r.e.-complete existential losing-position query along an explicitly parametrized rational-slope ray. These settle the computational-universality direction of Larsson–Saha–Yokoo (arXiv:2307.12458v4 Problem 63) in the undecidable-equivalence and explicit simulation sense.

**Credit and verification:** Prior NHLOCAL planar semilinearity/periodicity disproof (curated by Cinna Davis) is expressly credited and different from Conjecture 1. Mixed-sign universality and prior circular-tape simulation credited. Full proof passed independent internal cold audit, exact finite checker author PASS, external peer review and priority remain outstanding. Not a Lean formalization, not undecidability of a single finite position, not a result about full Grundy equivalence or the three-move conjectures.

Read proof.tex. Run `python3 checker.py` for the exact direct ordinary-board regression; complete proofs are analytic, not extrapolations. Author and independent proof-audit receipts included. Primary [Gurvich–Vyalyi source](https://doi.org/10.3390/a14030071), [Larsson–Saha–Yokoo source](https://arxiv.org/abs/2307.12458), [prior semilinearity audit](https://itsdavis.com/solved-conjectures/results/planar-subtraction-games/audit/).


[Compiled proof PDF](proof.pdf) · [independent root replay](independent-root-replay.txt), all 1,612,620 ordinary board outcomes and one-move isolation checks passed.
