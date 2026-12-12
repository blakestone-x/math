# A proximity check for the two conic inputs

This appendix gives a second derivation of [the occupancy facts in radii §1](radii.md), with an explicit constant. It is not needed if one takes Natarajan–Sheffer directly. It specializes the Solymosi–Zahl proximity idea used by [Natarajan and Sheffer, §3](https://link.springer.com/article/10.1007/s00454-026-00872-4), together with the degree-two intersection calculation from [batch 1651, occupancy §2](../effective-rare-distance-biclique-transfer-1651/occupancy.md#2-explicit-conic-estimates). There is no novelty claim for the distinct-distance exponent on curves.

Suppose there are more than $2^{16}n^{2/3}$ sites on a noncircular irreducible conic, or that many on **each** of two nonconcentric circles. In the former case use the same conic twice. As in batch 1651 take retained sets $X,Y$ on the two curves, each of size $h>2^{13}n^{2/3}$, after omitting the rational parameter seam, removing opposite centers where appropriate and avoiding the forbidden pairs there. In the single-conic case take $X=Y$. The selection loses a factor less than eight for sufficiently large sets. We recall the inputs, which hold for any retained subsets, not just the original size threshold in that batch.

1. We have injective rational parametrizations of degree at most two at the retained points, with each coordinate expressed using a common denominator within each parametrization. Each pin on one side and any specified distance allow at most four opposite sites.
2. For distinct labels $p,q\in X$ the loci $|x-p|=|y-q|$ with $x,y$ on the second curve have pairwise intersection bound 32 for distinct ordered labels. The dual bound is 32 for $x\ne y$ among retained test sites. The parameter-plane drawing gives at most 100 paths and 56 exceptional incidences per label. Thus for any choice of at most $a$ labels and at most $a$ test pairs, all off the two diagonals, the incidence count is at most $2^9 a^{4/3}$ for $a\ge1$. Indeed after retaining one edge per pair the simple graph has at most $a$ vertices and crossing number at most $16a^2$, hence at most $\max(6a,(72\cdot16)^{1/3}a^{4/3})\le11a^{4/3}$ edges. Restore multiplicity and endpoints: $32\cdot11+156\le2^9$.

Set $k=\lfloor h^2/(2^{12}n)\rfloor$. By the lower bound on $h$, $1\le k\le h$ and $k\ge h^2/(2^{13}n)$. Divide each ordered parameter set into $k$ consecutive blocks of sizes at most $\lceil h/k\rceil$. Use a bounded grid of $k$ by $k$ open rectangles, avoiding the parameters on all cut lines including the outer boundaries.

For each of the at most $n$ distance values, at most $2^8 k$ grid cells contain a pair of that length. To see this, the equation $|x(t)-y(u)|^2=d^2$ becomes a nonzero polynomial equation of total degree at most eight by clearing denominators. It is nonzero since the opposite distance function for any retained pin is nonconstant. Choose all cuts generically within their gaps to avoid entire linear components of any of these finitely many polynomials. At most $2(k+1)\cdot8\cdot4=64(k+1)$ cells have a boundary meeting the zero set, by univariate restriction and four cells per intersection at most.

For other occupied cells the zero set in the closure is compact and contained in the open cell. Replace the polynomial by its squarefree part and remove factors independent of $u$. This can be done over $\mathbb C$ grouping conjugate factors to preserve real coefficients. No removed vertical zero line could have met such a cell, as it would meet the boundary too. For the remaining polynomial $G$, a point with minimum $t$ in this compact set must satisfy $\partial G/\partial u=0$ by the implicit function theorem. Since $G$ is squarefree and all remaining factors depend on $u$, this derivative is coprime to $G$ in characteristic zero. There are at most $8\cdot7=56$ such points by [plane Bézout, e.g. Mathialagan Theorem 5.5](https://arxiv.org/pdf/1912.01883#page=14). If $G$ is constant there are no such cells. This proves the cell count.

Group all $h^2$ ordered source-target pairs by their cell and their distance. By Cauchy–Schwarz the number of ordered equal-distance comparisons in common cells is at least
$$
h^4/(2^8kn)\ge16h^2 .
$$
The diagonals $p=q$ and $x=y$ cost at most $8h^2$ by item 1. Each remaining comparison is an incidence with $p,q$ in a common source block and $x,y$ in a common target block. The number of ordered labels and the number of ordered test pairs are each at most $a=2h^2/k\le2^{14}n$, since the maximum block size is at most $2h/k$. Item 2 now gives
$$
8h^2\le 2^9(2^{14}n)^{4/3},
\qquad h\le2^{37/3}n^{2/3}<2^{13}n^{2/3},
$$
a contradiction. The evaluated threshold here concerns the occupancy inputs only, not the final rare-distance bound.
