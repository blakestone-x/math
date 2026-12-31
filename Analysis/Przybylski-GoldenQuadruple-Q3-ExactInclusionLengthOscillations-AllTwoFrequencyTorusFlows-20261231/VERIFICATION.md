# Verification

Date: 31 December 2026.

## Exact scope and source
Actual primary source [Przybylski arXiv:2611.00973v3](https://arxiv.org/html/2611.00973v3), current v3 dated 14 November 2026, was read directly: Definition 2.9 (lines 239–244) uses closed tolerances, §6 Proposition 6.11 and line 649 define inclusion length and bound its order, §8.8 Question 3 (lines 821–823) asks whether the normalized limit exists at u=1. The manuscript treats both closed and strict tolerances and gives exact cluster limits. The exact largest-gap theorem used is [Chow–Technau, arXiv:2010.09069, Theorem 2.2 p22](https://arxiv.org/pdf/2010.09069), directly checked, with explicit index conversion from m+1 points to N points. Classical Alessandri–Berthé and earlier Anikushin inclusion-length growth results are cited, not claimed as new.

## Mathematical independent checks
- Root reviewer HARD-PASS: derived the centered radial strict increase, transverse sublevel width, real shift/index mapping and waiting-length relation, exact three-gap staircase and boundary inequalities, general bounded/unbounded CF nonconvergence, explicit golden norm maximum and scale.
- Separate prior reviewer HARD-PASS: reconstructed all of those steps independently, including every Fibonacci index, support duality, stationarity and strict concavity, exact constants and cluster interval.
- Numerical display in README is only a diagnostic evaluation of the exact algebraic formula. No finite numerical test substitutes for the proof.
- Final four-page LaTeX PDF compiled and every page visually checked. No overfull/underfull or unresolved-reference warnings remained.

## Prior search
Current own repository exact source ID search and direct public registries WRS (14,045 records) and AIRR (5,012 records) gave no matching record for the exact source/golden question. Focused current/historical title, author, normalized inclusion length, irrational two-frequency and three-gap searches were checked: the actual source and classical growth/rotation literature were found, but no identical answer was located in those checks. These are scoped searches, not a guarantee of exhaustive priority. The source itself credits Slater's return-gap theorem, Naito, Anikushin and Goda; we explicitly distinguish existing growth estimates from this exact limit computation.

No formal Lean proof of the analytic theorem is claimed.


Direct current-author follow-up: Michał and Leon Przybylski, [arXiv:2612.30182v1](https://arxiv.org/html/2612.30182v1), 18 December 2026, solves the rank-one distance-set size and extremal-set classification. Its actual full HTML contains no inclusion-length discussion and does not overlap Question 3. This packet makes no claim about that classification. The independent focused source/historical gate finished GREEN for the precise Question 3 and all-two-frequency scope.
