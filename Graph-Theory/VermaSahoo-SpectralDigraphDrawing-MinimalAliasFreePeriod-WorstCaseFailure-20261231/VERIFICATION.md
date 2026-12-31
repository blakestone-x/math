# Technical verification

31 December 2026.

Two separate mathematical reconstructions verified the gauge signs, centered cycle residue and top-mode simplicity, matching boundary reversals, exact original level range, long-cluster separation including wraparound, and the optimal-rotation open/closed rounding-window arguments. The primary source is Verma–Sahoo arXiv:2612.48824v1; its Section 8.3 phase recommendation is empirical, not a universal theorem. The counterfamily is a worst-case result for low-gap cycles and does not contradict the conditional stability theorem.

## Reproduction

Run python check.py with the Python 3 standard library. The checker handles 48 instances at eight odd periods, three cycle lengths and two comparison periods. It verifies the exact orientation signs, level range, matching, centered residue, gauge recurrence and rational arc-window counts. Full output is in [check.log](check.log). The asymptotic proof is independent of finite testing.

The three-page PDF was built twice without final warnings and visually inspected.

## Literature scope

The source cycle twist spectrum and gain-switching identity are prior and credited. Scoped current/historical searches for the phase-selection failure, the own-repository source query and raw WRS/AIRR source/author searches returned no matching counterfamily. The novel contribution is the exact adverse recovery limits at consecutive alias-free periods for all odd minimal M, not a new cycle eigenvalue formula.
