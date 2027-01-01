# Complete finite-window pinwheel covering density

An exact answer to both parts of Jalan's Problem 1 (arXiv:2612.45509v1, Section 8), in the source's positive integer-period model with labelled agents and the empty roster allowed. The predecessor already established the exact unique two-plateau law for all N≥32 and the all-N equality criterion (powers of two only). This companion resolves every smaller N by exact finite certificate, including the exceptional plateau N=12–15, density 89/84.

Predecessor immutable source: https://github.com/blakestone-x/math/blob/806b5770f67aca89d0327efd75204b8729ac5854/Combinatorics/Kelvin-Jalan-Pinwheel-Covering-Problem3-Exact-Fixed-Agent-First-Second-Density-20270101/Problem1-Exact-Finite-Window-Two-Plateaus/paper.tex

Run `python3 check-small.py` (optional integer workers argument, e.g. `python3 check-small.py 4`). The exact output is `check-small-output.txt`. The certificate uses integer/rational arithmetic, finite exact cooldown search, monotone subdivision, and prior sufficient density/folding theorems. No external solver or floating-point comparison. The author replay completed 149 jobs, 211,189 boxes and 138,505 cover tests, PASS.

No claim of non-dyadic small maximizing roster uniqueness, no new Problem 2 claim. Source-known dyadic cases and prior AFTD/He inclusive density guarantees are credited. Absolute priority is not certified.
