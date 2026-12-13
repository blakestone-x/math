# A rank telescope on a conic or line

Here a **proper conic** is a nonempty real plane conic given by a polynomial of degree two with invertible homogeneous matrix. In particular a circle has positive radius. The sites and tests below are exact points, with no generic-position condition.

## Statement

Let $P$ be a set of $m$ planar sites, with their distances ranked in any common increasing list of at most $n$ distinct values containing zero, $n\ge m$. Put $q=n/m$. Suppose $s,B$ are integers, $s\to\infty$, $s\le B=o(m)$. Have disjoint groups of $B$ sites containing disjoint parts of sizes in $[s,2s)$. Exclude at most $B$ tests $z\in P$ at each site. The excluded tests may depend on the site in any way.

A column consists of one test and one cut between consecutive ranks. Its bit at a site is whether the distance to the test is below the cut. It is active for a group when both bits occur among sites of the group not excluding that test. Suppose group $b$ has $c_b$ active columns and
$$
\sum_b c_b\ll nm,\qquad
\#\{\text{active disagreements at any two sites of one part of }b\}
\ll\sqrt{s/B}\,c_b .
\tag{T1}
$$
Use all $P$ as tests, including sites not in any part.

**Lemma.** Suppose some parts with total size $\gg m$ each have more than $s/10$ sites on a proper conic, which can depend on the part. Then there is a family of $M\asymp m$ distinct ordered noncollinear triples, each within one of those parts, for which $\gg Mm$ placement–test incidences have rank span
$$
\max_j r_j-\min_j r_j\ll q\sqrt{B/s}
\tag{T2}
$$
among the three distances. The analogous conclusion with **collinear** triples holds if the concentration in each chosen part is instead on a line.

This is the line argument of [1717, §§1–2](../rare-distance-three-sevenths-growth-1717/telescopes.md) extended to proper conics and to any fixed positive fraction in place of $1/10$, allowing constants to depend on that fraction. It imposes no assertion that the test is unexcluded at every site of its triple.

## 1. A fixed number of blocks suffices for all tests

Choose the indicated conic in each part. It has at most two connected components. For instance an invertible affine change of coordinates gives an ellipse in circle form, a parabola $y=x^2$ or a hyperbola $xy=1$. A component containing at least half the chosen sites therefore has more than $s/20$. Order these sites along that component, choosing a cut outside the finite site set in the closed case. Use five consecutive blocks of sites of sizes differing by at most one. Their closed arc spans are disjoint. The blocks and endpoints are fixed **before** any test.

In the original Euclidean coordinates write the conic equation as $C(x)=0$. The gradient of $C$ is nonzero on the conic: vanishing there would give a kernel vector $(x,1)$ for its homogeneous matrix. A critical point of the squared distance to a test $z$ along a smooth regular parametrization must satisfy
$$
\det(\nabla C(x),x-z)=0.
$$
In fact this condition is equivalent to criticality since the tangent direction is perpendicular to $\nabla C(x)$. The determinant polynomial has degree at most two. If it vanishes identically on the conic, squared distance is constant on the chosen component. This includes a circle with the test at its center. Otherwise it has at most four zeros there: substitute the three canonical parametrizations as in [1770, §1](../planar-trimmed-weighted-comparison-1770/theorem.md#1-a-local-selection-lemma), transforming the determinant polynomial too, not the metric. This also works for polynomials of degree one or zero. Thus one of the five blocks has no critical point in the interior of its arc span. The derivative is continuous and nonzero there, so squared distance is monotone throughout that block, endpoints included. A critical point equal to an endpoint causes no loss. In the constant case any block works.

For a line use the chosen sites in order along the line and split into **two** blocks instead. If the line is $x_0+t u$ with $|u|=1$, then squared distance is a constant plus $(t-t_z)^2$, where $t_z=(z-x_0)\cdot u$. One of the two closed spans $[a,b]$ avoids the projection in its **open** interval. In particular one may choose a block by the exact test
$$
|2t_z-a-b|\ \ge\ b-a.
$$
There is no rounding tolerance or separation required: equality means the minimum is at an endpoint and is allowed. A projection at a block midpoint disqualifies that block but not the other. A projection in the gap allows both. These arguments allow $z$ itself to be a chosen site; the rank zero-distance entry is retained.

## 2. Summation

Take all triples of consecutive sites in order within each block, with no wraparound. These triples are distinct. In the conic case they are noncollinear: a line meets a proper conic in at most two points. Each block contributes $\gg s$ triples and each part contributes $O(s)$, so $M\asymp m$.

For each part and each test choose any one monotone block in §1 and use the triples from it. This leaves $\gg Mm$ incidences. Discard these incidences for that part and test if either endpoint of the chosen block excludes the test. There are at most $10B$ such tests per part by the fixed endpoint lists, even though the block choice depends on the test. This costs $O(sB)$ incidences per part, for a total $O(mB)=o(Mm)$.

For a retained test and part let $r_1,\ldots,r_j$ be the distance ranks of the block sites. Monotonicity (including ties) gives the following bound on the sum of the spans of its triples:
$$
\sum_{i=1}^{j-2}|r_{i+2}-r_i|\le2|r_j-r_1|.
$$
Indeed each consecutive difference is used at most twice. Every unit of the rightmost endpoint difference corresponds to an active disagreement by the endpoint rule. Summing over all tests, using all possible endpoint pairs of the at most five fixed blocks, costs $O(\sqrt{s/B}\,c_b)$ per part by (T1). Since there are at most $B/s$ parts per group, the total span is
$$
O\left(\sum_b (B/s)\sqrt{s/B}\,c_b\right)=O(mn\sqrt{B/s}).
$$
Dividing by the retained mass and discarding at most half for exceeding twice the resulting average proves (T2).
