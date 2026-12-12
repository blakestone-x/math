# Local transversals through rank 30

**Further results, 12 December 2026.** A [second C++ implementation](verification/README.md) reproduces both certificates by direct cell projection and rejects three corrupted inputs. The [rank 31 proof](../Erdos-616-rank-31/README.md) excludes ten of twelve companion types. [Every component requires type $(3,4)$](../Erdos-616-rank-31/forced-34.md), and [a counterexample needs at least 199 vertices](../Erdos-616-rank-31/exteriors.md). The table still stops at 30.

12 December 2026 · Synthesis of earlier bounds and two computer-assisted proof proposals

For [Erdős problem 616](https://erdosproblems.ai/problems/616), write $t(r)$ for the largest transversal number of an $r$-uniform family in which every nonempty subfamily with union of size at most $3r-3$ has a common vertex. A transversal meets every edge. We take $r\ge3$.

## Proposed table

| Rank $r$ | $t(r)$ | Where the bound changes |
|---:|---:|---|
| 3–5 | 1 | General argument below |
| 6–10 | 2 | General argument below |
| 11–15 | 3 | General argument below |
| 16–21 | 4 | [Rank 21 certificate](../Erdos-616-rank-21/README.md) |
| 22–26 | 5 | [Rank 26 certificate](../Erdos-616-rank-26/README.md) · [Additional verifier tests](../Erdos-616-rank-26/audit/README.md) |
| 27–30 | 6 | General argument below |

Equivalently the values agree with $\lceil r/5\rceil$ except for a decrease of one at **21 and 26**. These two entries depend on separate certificate replays and are proposed proofs awaiting independent review. All other entries follow by elementary arguments given below. The upper bounds need the local condition only on subfamilies of at most seven members.

The background results are due to [Erdős, Hajnal and Tuza (1991)](https://doi.org/10.1016/0097-3165(91)90074-Q). An [August 2026 analysis](https://api.scinet.pub/f/e18b081e-6e0d-4664-a08e-3f2013f0897a) explains why 11 and 16 already follow from the full core construction. See also the [December 2026 general upper bound](https://itsdavis.com/solved-conjectures/results/erdos-616-local-transversals/proof/). This table does not claim priority for earlier bounds. The [projective calculation](../Erdos-616-binary-flats/README.md) imposes additional structure on edges and is separate.

## The general upper bound

Here is a short derivation of the earlier upper bound in the notation of the new reduction. Put $x=\lceil r/5\rceil$. Suppose every $x$ points can be avoided by some edge. Cover one edge by at most five sets of at most $x$ points each, and choose an edge avoiding each set. The minimum number $k$ of edges with empty intersection is at most six. It is at least four. Any pair meets since $2r\le3r-3$, and if three had empty intersection then the three disjoint pair overlaps would reduce the union to at most $3r-3$.

Covering a pair intersection in the same way shows that every pair meets in at least $x(k-3)+1$ points. In a minimal family of $k$ edges let $\rho$ be $kr$ minus the union size. Each vertex has multiplicity $d\le k-1$, so $\binom d2\le(k-1)(d-1)/2$. Summing pair sizes gives

$$
k(x(k-3)+1)\le \rho\le (k-3)r+2 .
$$

For $k\ge5$ the difference of the outer expressions is at least $x(k-3)(k-5)+k-2>0$. Thus $k=4$. The same count shows that the minimum pair size $x+1+p$ satisfies $4(x+1+p)\le r+2\le5x+2$. This is already impossible for $x=1$, and otherwise implies $p\le x-1$.

In a minimum pair $A,B$ choose two disjoint $(p+1)$-subsets of their intersection. For each choose an edge missing the other $x$ points of the intersection, meaning all points outside that chosen subset within $A\cap B$. Each new edge meets $A\cup B$ in at least $2(x+1+p)-(p+1)=2x+1+p$ points. Their traces in $A\cap B$ are disjoint. The resulting quartet has empty intersection and at least

$$
x+1+p+2(2x+1+p)=5x+3+3p>r+2
$$

repetitions, a contradiction. Hence $t(r)\le x$.

## The lower bounds

For a desired transversal number $y\ge2$ take all $(2y-1)$-subsets of a $(3y-2)$-point core and give each $r-(2y-1)$ fresh private points. Replacing a private point of a transversal by one core point of its edge cannot increase its size. On the core the covering number is $y$ by complementation.

Every triple meets because $3(y-1)<3y-2$. Four distinct edges with empty intersection must omit four $(y-1)$-sets covering the core. A point omitted by all four consumes three units of excess coverage. There are only $4(y-1)-(3y-2)=y-2$ such units. Thus these edges span at least

$$
4r-5y+2-\lfloor(y-2)/3\rfloor
$$

vertices. Five or more distinct edges span at least $5r-8y+4$ vertices by counting private parts and just one core part. Both expressions exceed $3r-3$ for the indicated ranges. It suffices to check the first rank in each row since both differences increase with $r$.

| $y$ | First rank | Four-edge lower bound | Five-edge lower bound | Local cutoff |
|---:|---:|---:|---:|---:|
| 2 | 6 | 16 | 18 | 15 |
| 3 | 11 | 31 | 35 | 30 |
| 4 | 16 | 46 | 52 | 45 |
| 5 | 22 | 64 | 74 | 63 |
| 6 | 27 | 79 | 91 | 78 |

A single edge gives the lower bound one. This proves every required lower bound. The two certificate arguments improve the upper bound by one exactly where this table requires it.

## Next case

The same argument gives $6\le t(31)\le7$. For the lower bound use the six-point-transversal construction above with four additional private points per edge. For the upper side a family requiring seven points would, by the [minimum-pair reduction](../Erdos-616-rank-26/geometry.md), need at least 181 vertices and contain one of twelve required quartet types. The task is to eliminate all twelve or construct an admissible family requiring seven points.
