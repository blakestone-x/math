# Exponential lower bounds for simple perfect squared rectangles and perfect-current rooted planar maps

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Current certificate](check.py) · [Noncrossing certificate](crossing.py)

**Status:** Complete proofs of the exponential lower subquestions of [Xin Nie, arXiv:2612.40591v1 §5 Questions 1 and 2](https://arxiv.org/abs/2612.40591v1). Two independent hard cold audits, independent exact rational full-network and rotational reconstruction, and director replay. Historical priority and external review remain open.

For all sufficiently large integers n, both the number of simple perfect squared rectangles up to similarity and the number of the source's rooted 3-connected perfect-current maps satisfy a lower bound C·2^(n/66) for suitable positive constants C. This extends the earlier Q2 construction to Q1 by proving exact noncrossing conditions at all vertices and faces and applying the original paper's injection and simplicity characterization. Consequently the bounds hold at every sufficiently large order, not just a subsequence.

Save check.py and crossing.py together and run `python crossing.py`. The exact rational finite certificates, analytic fan-decay proof, and counting argument establish all sufficiently large orders. Source Proposition 3.5 and §3 map/rectangle correspondence, Brooks–Smith–Stone–Tutte, and He's complementary repeated-gradient construction are credited. No exact asymptotic growth constant or universal random-map noncrossing conjecture resolution.

Developed with substantial AI assistance.

PDF SHA-256: 50ffd9fe93e4e564a45760111256ac71d162d93e09533fb5790781a380200386.
