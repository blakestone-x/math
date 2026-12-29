# The unique crossover for rough-distinct and rough-odd double partitions

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [References](references.bib) · [Exact verifier](verify.py) · [Interval certificates](intervals.json) · [Verification](VERIFICATION.md).

William J. Keith observed that the number of double partitions with distinct positive rough parts exceeds the odd-rough-parts count up to n=1125, then falls below at 1126, and asked whether it crosses again. We prove that the crossover is unique: D_n>O_n for 2≤n≤1125 and D_n<O_n for every n≥1126. Equality holds at n=0,1. Sharp logarithmic growth rates are also established: log D_n∼(2/3)2^(3/4)π√(2/3)n^(3/4), log O_n∼π²n/(6 log n).

Source [Keith arXiv:2612.09320v1](https://arxiv.org/abs/2612.09320) §5, using the source's convention omitting the optional empty component. Exact finite recurrences and 48 rational interval certificates through 2,000,000 bridge the analytic proof for all larger n. The source generating functions and known Hardy–Ramanujan and partition-number estimates are prior. No constant-prefactor asymptotic or other empty-component convention is claimed. Two independent mathematical hard audits and independent verifier replays; priority provisional.
