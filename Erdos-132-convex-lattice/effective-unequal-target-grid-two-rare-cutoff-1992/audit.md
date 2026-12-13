# Independent internal transfer audit: unequal angular grid

**PASS** for the following source hashes. Internal proof review and finite checks are not formal verification or external peer review.

```
dca65c0477be45881275a2ae655e5b613714e453ccbbdf01a2e30dfe66fbfefd  theorem.md
70bb591f04c69622620decec310242957c0f0093e435041ac4e2c1614426d675  verify.py
812c52c403ae1b4827afc75f0858c90c86e57d0b87b99814dd323f96e2cf4430  replay.txt
```

* The input from 1990 is only §2 (4) under its preliminary $10^{36}$ assumption, not the final threshold. The circle estimate of 1596 §2 with $K=1,Q=15$ costs exactly $902458288639042220401461559296000000<10^{36}$. The largest shell is therefore strictly between $n/25600$ and $n/15$, and the nonzero pins number at least $n-1$.
* Zero-length coincidences belong in the denominator $D+1$. For equal-shell targets, fixing the first target and both equal-radius pins leaves at most two options, because pins exclude the common center. For unequal target radii only reversed pin radii can match. There are two orders and in each one at most $mr\cdot2r$ comparisons. After division by $nM^2$, the respective one- and two-shell upper bounds are below $1.347$ and $1.279$.
* For fixed ordered shell radii the common scaling equation has at most two roots unless both differences vanish, a matched case. An affine plane in an unmatched hyperplane cannot contain five product points: either both projections give lines, or a graph equation vanishes identically on the first circle. In the latter case the linear part is zero or orthogonal; zero contradicts a nonzero pin, and orthogonality forces matching by equal sum and product of squared radii.
* Splitting each projected circular order at its two turns costs at most two new block pieces. Each of four monotone arc pairs contributes at most the sum of its two piece counts in cells, hence at most $4t+8$ in total. The affine quadruple count works for ordered solutions because the product lies on a sphere and the plane through any three of its distinct points contains at most four solutions. Hölder in a cell and then over $t^2$ cells gives the exponent $-3/4$ of $t$ with coefficient bounded by $3.4$ as stated.
* For two shells, the first part of (5) is charged four times with the divisor $1.65^2$, while the second is weighted by the exact ordered-shell product sum $M^2$. The resulting slacks relative to $1.99$ are $6/125$ and $19727/544500$. Isolated Python replay matched, including 45,532 unmatched ordered pin pairs, 17,046 solutions, 19,956 grid counts, four doubled hyperplanes and 100 quadruple samples. No all-order conclusion follows.
