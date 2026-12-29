# When the corners lose on a square grid

**Extension.** [Three regimes and a tilted optimizer](third.md) removes the small-size restriction below and adds a third infinite family using a second verification method.

**Research note, 28 December 2026.** On a 6-by-6 lattice, a square of side 4 beats the four outer corners for the mean absolute discrepancy of distance histograms. The comparison extends to infinitely many sizes. A separate normalization problem in a proposed upper bound changes its asymptotic order. We give an exact maximum in two infinite regimes and characterize every optimizer in each.

## What is being checked

The target is [Boldyriew et al., *Tinkering with Lattices*, arXiv:2009.12450v2](https://arxiv.org/abs/2009.12450v2), dated 31 January 2021. See the [PDF](https://arxiv.org/pdf/2009.12450v2), definitions 2.1–2.4 (p. 3), definition 3.1 (p. 8), the brute-force discussion in §4 (p. 9), and Example 4.1, equation (4.3) (p. 11).

Section 4 describes configurations maximizing error for several subset sizes, citing brute force without stating the tested grid range there. Our comparisons disprove an unrestricted reading for the exact metric. They make no claim about unreported experimental ranges. The authors explicitly use displacement classes as a simplification in subsequent calculations. We distinguish that proxy from definition 3.1. The upper bound in (4.3) uses the symbol for the exact error and explicitly discusses convergence to it.

We use the positive distances actually realized in the grid, indexing them by their **squares**. This resolves a notation mismatch between definition 2.2, which lists distances, and (3.1), which writes a square root on the frequency subscripts. The square map is one-to-one on positive distances. Each unordered pair contributes once.

This is an audit of a preprint. A targeted search by title and arXiv identifier for corrections, counterexamples, and revisions found no superseding arXiv version or correction resolving these comparisons. The [author's publication list](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/papers.html) lists it as submitted. Priority, journal status, and all possible later corrections have not been independently established. These results concern one lattice statistic. They do not settle the classical or pinned Erdős distance problem.

## The exact objective

Let $G=\{0,\ldots,N-1\}^2$, $S\subseteq G$, $|S|=p$ and $D$ be the set of positive squared distances in $G$. Write $L_r,S_r$ for the two unordered pair histograms and $B=|D|$. Put $c=N^4/p^2$. Then

$$
B\varepsilon(S)=\sum_{r\in D}|cS_r-L_r|
=\binom{N^2}{2}+c\binom p2-2W(S),\qquad
W(S)=\sum_{r\in D}\min(cS_r,L_r).
$$

This follows from $|x-y|=x+y-2\min(x,y)$. Maximizing error is equivalent to minimizing the overlap $W$. For a gap $(a,b)$ with $N>a\ge b\ge0$ and $a>0$, the contribution to $L_{a^2+b^2}$ is $2(N-a)(N-b)$ if $b=0$ or $a=b$, and $4(N-a)(N-b)$ otherwise, by translation, reflection and coordinate exchange. **Add all representations of a squared length before computing the absolute value.**

On the 6-by-6 grid, $B=19$, $c=81$ for $p=4$ and the fixed term is $630+486=1116$. The side-5 square has four sides of squared length 25 and two diagonals of squared length 50. The side-4 square has the same multiplicities at 16 and 32.

| Side | Full-grid counts at those two lengths | Overlap | Exact error |
|---|---|---|---|
| 5 | 36 and 2 | 38 | $1040/19$ |
| 4 | 24 and 8 | 32 | $1052/19$ |

The count 36 includes 12 axis pairs and 24 pairs from the 3-4-5 triangle. Exhausting all 58,905 four-point subsets gives exactly the four translates of the smaller square as maxima.

## A sharp four-point result

Call a positive integer $m$ a hypotenuse if $m^2=x^2+y^2$ with positive integers $x,y$. Write $A=\binom{N^2}{2}+3N^4/8$. For $p=4$ the following hold.

| Condition | All maximizers | Maximum error |
|---|---|---|
| $N\ge4$ and $N-1$ is not a hypotenuse | The four corners | $(A-4N-4)/B$ |
| $N\ge66$, $N-1$ a hypotenuse and $N-2$ not a hypotenuse | The four translates of an axis-parallel square of side $N-2$ | $(A-8N-16)/B$ |

**First row.** Split the grid into two horizontal strips of at most $\lceil N/2\rceil$ rows each. Some pair has smaller coordinate gap $b\le\lfloor(N-1)/2\rfloor$. If $b=0$ its length has count at least $2N$. If $0<b<a$ the count is at least $4(N-b)\ge2N+2$. If $a=b$ it is at least $2(N-b)^2>2N$. The cap $N^4/16$ exceeds $2N+2$. Four planar points realize at least two distances, since at most three points in the plane are mutually equidistant. Every occupied bin contributes at least two to $W$. Hence $W\ge2N+2$.

Equality requires the selected pair to have axis gap $N-1$ with no additional representation, and the only other bin must have count two. The latter is the grid diameter, so two points are opposite corners. Each remaining point must be at distance $N-1$ from both of those corners. The two circle intersections are the other corners. Conversely the corners achieve this bound when the side is not a hypotenuse.

**Second row.** Write $m=N-1$, $s=N-2$. The only representations of $s^2$ and $2s^2$ as sums of two squares, up to order and signs, are $(s,0)$ and $(s,s)$. Indeed, if $a^2+b^2=2s^2$, the coordinates have the same parity and $((a+b)/2)^2+((a-b)/2)^2=s^2$. Thus a square of side $s$ has overlap $4N+8$.

Suppose $W\le4N+8$. The cap exceeds this threshold, so each occupied length has full-grid count at most $4N+8$. Every pair has a coordinate gap greater than $3N/4$, since otherwise its count is at least $N^2/8>4N+8$. Partition at $N/2$ in both coordinates. Each quadrant contains exactly one point. Pairs in the same horizontal half must be more than $3N/4$ apart horizontally, and pairs in the same vertical half must be more than $3N/4$ apart vertically. Thus each point lies within $N/4$ in each coordinate of its corresponding corner.

For each of the four adjacent pairs the smaller gap $b$ is less than $N/4$. If $b>0$, the count is at least $4(N-a)(N-b)>3N(N-a)$, forcing $a=N-1$. If $b=0$, then $2N(N-a)\le4N+8$ forces $a\ge N-2$. But an axis gap $m$ is impossible. For positive legs $x\ge y$ of $m$, the count at $m^2$ is at least

$$
2N+4(N-x)(N-y)\ge 2N+8(N-m/\sqrt2)>4N+8
$$

since $x\le N-2$, $y\le m/\sqrt2$, and $x=y$ is impossible. All adjacent horizontal and vertical gaps along their long directions are therefore at least $N-2$. This puts every point within one grid step in each coordinate of its corresponding corner. Adjacent pairs now have gaps either $(N-2,0)$ or $(N-1,1)$ up to order, contributing respectively at least $4N$ or $4(N-1)$. Both types cannot occur because the lengths are different and their counts together exceed the budget. If all were the second type, all horizontal and vertical spans would be $N-1$, forcing the four outer corners, which have zero transverse gap. Hence all are the first type, giving precisely the four claimed squares.

**Infinite families.** Powers of two are never hypotenuses, by repeated reduction modulo 4. Thus $N=2^j+1$, $j\ge2$, falls in the first row. For $N=2^{4j+2}+2$, $j\ge1$, $N-1$ is divisible by 5, so it admits a scaled 3-4-5 triangle, while $N-2$ is a power of two. This gives infinitely many exact failures of the corner rule. The case $j=0$ in this second sequence is the exhaustive check above. The classification leaves other sizes open.

## Three simultaneous failures on odd grids

For a side $m$ use the four corners of $[0,m]^2$ for $p=4$, add the center for $p=5$, or use the full three-by-three grid of spacing $m/2$ for $p=9$. For $N=21$ the improvements in $\varepsilon$ from shrinking the side from 20 to 18 are respectively $160/197$, $1132/197$, and $2408/197$.

For an infinite family let $N=2^{4j+3}+3=10u+1$ for $j\ge1$, so $u\ge13$. Compare $m=10u$ with $s=10u-2$. Every bin count is at most $2N^3$ by summing over the first positive coordinate gap and its uniquely determined nonnegative partner, counting both orders when needed. Every occupied bin of these three shapes has multiplicity at least two, so for $N\ge131$ we have $cS_r\ge 2N^4/81>2N^3$. Thus the overlap is the sum of occupied full-grid counts.

In each column below, each row is the **additional** overlap from the newly occupied lengths. The last row uses the three-by-three grid which contains the preceding shapes.

| Shape | Lower bound at side $m$ | Exact at side $s$ |
|---|---|---|
| Four corners | $2N+2+4(4u+1)(2u+1)$ | $6N+18$ |
| Add center | $2(5u+1)^2+4(9u+1)(3u+1)$ | $2(5u+2)^2$ |
| Add edge midpoints | $2N(5u+1)+4(7u+1)(6u+1)+4(5u+1)$ | $2N(5u+2)+12(5u+2)$ |

The left column counts the usual gaps and the additional representations $(6u,8u)$ for $m^2$, $(u,7u)$ for $m^2/2$, and $(3u,4u)$ for $m^2/4$. For the new squared distance $5m^2/4$ it includes just the gap $(m,m/2)$. In the right column $s$ and $s/2$ are powers of two. Reducing modulo 4 repeatedly reduces the representations to sums of squares equal to 1, 2 or 5, each unique up to symmetry. Every left entry exceeds its right counterpart for $u\ge13$. So all three configurations lose at once. Global optimality of the competing five- and nine-point shapes is not asserted.

## Why the proposed upper bound eventually fails

Equation (4.3) gives an upper bound for the corner square of

$$
U(N)=\tfrac52N^2-\tfrac52N-\frac{15}{2(N-1)}-\frac{16}{N+2}+\tfrac{13}{2}.
$$

For $N=144$, direct counting gives $B=7300$, $L_{143^2}=4560$, $L_{2\cdot143^2}=2$ and

$$
\varepsilon=94053623/1825>537465882/10439=U(144).
$$

The problem persists at arbitrarily large scales. The triangle inequality controls the **sum** after splitting lengths into displacement classes. Dividing each side by its own number of bins does not preserve that inequality. In particular, if $K$ is the number of displacement classes and $E$ their mean absolute discrepancy, the valid bound is $\varepsilon\le(K/B)E$ with the same scale factor $c$.

A uniform replacement follows directly from the overlap formula. At most $\binom p2$ bins are occupied, each with $L_r\le2N^3$. Consequently

$$
0\le \left(1-\frac1{2p}\right)N^4-\frac{N^2}{2}-B\varepsilon(S)
\le 4\binom p2 N^3.
$$

For fixed $p$, the leading term is common to every shape. By the [Landau–Ramanujan theorem](https://arxiv.org/abs/1509.02013), $B=\Theta(N^2/\sqrt{\log N})$, by sandwiching between the counts of positive sums of two squares up to $(N-1)^2$ and $2(N-1)^2$. Therefore $\varepsilon(S)=\Theta(N^2\sqrt{\log N})$ for every fixed $p$, uniformly in $S$. The ratio of the true corner error to (4.3) tends to infinity.

## Reproduction

Run `python3 check.py` with Python 3.9 or newer. The script checks two full-grid counting methods against each other on small grids, exhausts four-point subsets at $N=4,5,6$, and compares exact rational discrepancies with the formulas. The proofs cover the infinite families. The computation checks selected instances and does not constitute formal verification.
