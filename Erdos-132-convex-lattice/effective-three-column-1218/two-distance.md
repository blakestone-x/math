# A smaller explicit cutoff for two rare distances

In the case K=1, **10^5357 points suffice** for two distinct positive distances each occurring on no more than n unordered pairs. This is a classical consequence of the [three-column shape count](theorem.md) and the [opposite-bin proof, batch 1215](../effective-opposite-bins-1215/theorem.md), not a proof for the remaining sizes.

Keep J=10000, the existing bin partition, and all lower-bound and good-cell estimates. In the bad-cell argument the two lists may each have size at most

    8192 J^9 + 4 J^6 <= 8196 J^9:

the first and second terms are the noncollinear-base and collinear-base cases of the three-column proof, respectively. Only one listed distance per side is needed; the two lists may be different. Set the reciprocal density for the anchor-block estimate to q=10^49 instead of 10^71. With 72 arc pairs, at most 4 J^2 edges per cell and the same occupied-cell bound, the bad contribution divided by n is less than

    72 * 16 * 8196 * J^11 / q = 94.41792 < 95.

The other contributions are below 3210n (good) and 15n (boundary), for a total below 3320n, contradicting the unchanged strict lower bound above 3320n.

The direct circle reciprocal density 10J^2 and the minimum-distance anchor reciprocal density 12J/h, where h=1/(10000J), are also at most q. The largest size witness is at most 2^864 q^104, strictly below 10^5357. In particular n>2J^2+2, 2J<=hn/2, and the good-cell error from 288 possible boundary cells is still absorbed by the margin between 2400 times 2(2/3+h) and 3210. Thus all smaller-size assumptions in batch 1215 are met. Run `python3 verify-two-distance.py` for exact arithmetic.
