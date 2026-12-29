# Weighted threshold insertion: exact adaptive minimax, strict two-round gap

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact Fraction checker](verify.py) · [Reproduced output](verification.txt) · [Audit and prior](VERIFICATION.md).

An exact polynomial-time dynamic program solves the deterministic-query minimax game for all positive rational rank weights, with either deterministic or privately randomized final insertion slot. Six equal weights and three queries give strict two-round gaps: deterministic slot 1/3 optimal vs 1/2 two rounds, randomized slot 3/16 optimal vs 1/4. By continuity the gaps persist for slowly decreasing geometric weights. This answers a general extension of the two-round strategy negatively, not a characterization of all slower decays or a result about randomized queries.

Source [Vagalinski arXiv:2612.43717](https://arxiv.org/abs/2612.43717) §6. Two independent internal audits; exact Python rational replay. No external peer review; novelty provisional.
