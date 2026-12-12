# Common neighborhoods, rank profiles, and the anchor catalogue

This note supplies the two selection arguments in the [prefix proof](theorem.md). We use the same notation, in particular $L=\log J$, $M=\log L$.

## 1. Common curves intervals

Suppose $m_0$ curves on one interval are graphs of functions, each two having at most one crossing, with any ties at an isolated meeting resolved consistently with the order just after it. In our use they are translated lower semicircles restricted away from their vertical tangencies, and distinct curves either never meet or cross transversally once. Fix $0<\rho<1/10$ and let $d\le m_0$ be large in terms of $\rho$. There is a partition into $O_\rho(m_0/d)$ consecutive intervals, each having at least $(1-3\rho)d$ fixed curves among the highest $d$ at every position.

Here is the proof, including the shallow-level estimate by [Clarkson–Shor sampling](https://page.math.tu-berlin.de/~felsner/Lehre/SemProbMeth/10e-clarkson-shor.pdf). Sweep through the orders, expanding each multiple crossing to a shortest sequence of adjacent swaps reversing the tied block. No pair swaps twice. Use the order after the entire block for a query at the tied coordinate. If several disjoint blocks cross at once process them in any fixed order. This is a finite sequence of permutations, and it suffices to group consecutive states of that sequence; only actual query states will be used.

There are $O(m_0d)$ swaps with fewer than $d$ entries strictly higher than the swapped pair. Choose each curve independently with probability $1/d$. Each such swap changes the highest chosen curve with probability at least $d^{-2}(1-1/d)^d\ge1/(4d^2)$: it suffices to choose both swapped curves and none above. A highest chosen curve once displaced can never return, because the displacing curve remains above it. The expected number of changes is at most $m_0/d$, proving the estimate.

Put $a=\lfloor\rho d\rfloor$. At the start of a group mark the highest $d-a$. End the group just before the $a$-th distinct marked curve has ever left the top $d$, and start anew at that state. Until then at least $d-2a$ of the marks are common throughout. For each of the $a$ first exits, at least $a$ downward swaps involving that curve occurred before or at its first exit, all with fewer than $d$ entries above the pair. A downward swap is charged to only one curve. Each restart therefore spends at least $a^2$ of the counted swaps on disjoint portions of the sweep, giving the claimed interval count. Removing states not used for queries can only reduce the number of groups. Sites with the same horizontal coordinate receive the same assignment.

## 2. Packing distance-rank profiles

Consider a retained block $X$ and its common neighbors $Y$ from (6) of the prefix proof. Write $r(x,y)\in\{1,\dots,J\}$ for the rank of $|x-y|$ in $\Lambda$. We first partition $X$ into at most $|X|/6$ parts in which any $p,u$ have
$$
\frac{1}{|Y|}\sum_{y\in Y}|r(p,y)-r(u,y)|=O(\sqrt{JM}).
\tag{8}
$$
Round the bound on the number of parts down; the blocks grow unboundedly.

For each $y$ use the $J-1$ open disks centered at $y$ with radii strictly between successive entries of $\Lambda$. Encode a site of $X$ by its membership bits in all these disks. The normalized Hamming distance between two words equals their mean rank difference divided by $J-1$.

We give the packing argument for completeness, following the weighted unit-distance graph method of Haussler (see [Mustafa's account](https://lipn.univ-paris13.fr/~mustafa/Research/Papers/shallowpackinglemma.pdf)). On any $t\ge1$ sampled coordinates there are at most $t(t-1)+2$ distinct traces: the circles cut the plane into at most that many regions, as each additional circle meets the preceding circles in at most $2(t-1)$ points when it is the $t$-th. Repetitions do not increase the count and no site lies on a boundary. In particular the family does not shatter four coordinates (at most 14 traces instead of 16).

A family $\mathcal B$ of binary words shattering no $d+1$ coordinates has at most $d|\mathcal B|$ unordered pairs differing at just one coordinate. To see this, split on the last coordinate and let $U,I$ be the union and intersection of the two projected families. Pairs internal to the two slices are bounded by the sum of the pair counts in $U,I$: a pair counted in both slices also lies in $I$. Cross-slice pairs contribute $|I|$. Now $U$ has shattering dimension at most $d$, and $I$ at most $d-1$ since a shattered set there can be augmented by the last coordinate. Induction on word length proves the bound; when $d=0$ there is at most one word. The weighted version gives at most $d$ times the total integer vertex weight if each edge gets the smaller endpoint weight, by summing over weight thresholds.

Take $h$ words mutually separated by normalized Hamming distance at least $\delta\in(0,1)$. Sample $t=\lceil12/\delta\rceil$ coordinates independently with replacement. Give each trace weight equal to its number of preimages in the $h$ words. The weighted pair count is at most $3h$. For each of the $t$ positions, condition on all others. A trace class of size $b$ on the other positions splits into sizes $a,b-a$ at the free position. Its contribution at that position is at least $a(b-a)/b$, of expectation at least $\delta(b-1)/2$ by counting separated pairs. There are at most $t^2+2$ classes. Each pair of sampled traces at Hamming distance one contributes for just its one differing position, so
$$
3h\ge (t\delta/2)(h-t^2-2),
\qquad h\le2(t^2+2)=O(\delta^{-2}).
$$
Take a maximal such separated family with $\delta=C\sqrt{M/J}$. By (6) a sufficiently large fixed $C$ makes its size at most $|X|/6$. Assign every word to a representative within distance $\delta$ (or itself). The triangle inequality proves (8).

Split each part arbitrarily into disjoint triples, losing at most two sites per part. At least $2|X|/3$ sites are covered. In any ordered triple $p,u,v$ from this construction at least $9|Y|/10$ targets $y$ satisfy
$$
|r(p,y)-r(u,y)|,\ |r(p,y)-r(v,y)|\le \Delta,
\qquad \Delta=\lceil C'\sqrt{JM}\rceil
\tag{9}
$$
for a sufficiently large fixed $C'$, by (8) and Markov's inequality. Call them good. Across all blocks, the number of possible ordered columns of three cross lengths satisfying (9) is at most
$$
U=J(2\Delta+1)^2=O(J^2 M).
$$

## 3. Counting anchor data

For each selected triple let $p$ be vertically lowest, and order the other sites $u,v$ so that $|p-u|\ge|p-v|$, breaking ties arbitrarily. We obtain the following common lists, independent of the block:
* a list of $O(J^3 M^3)$ possible values of $|p-u|$ for the ordinary triples;
* a list of $O(JM)$ possible pairs of squared-distance differences for the exceptional triples, which are collinear.

### Noncollinear bases

Among the good targets there are $\gg |Y|^3$ ordered triples that are **not** right triangles, allowing collinear triples. Indeed any five distinct points contain one such triple. Otherwise, fixing a diameter pair, all other points lie on the circle with this diameter since any right triangle containing that pair must have it as hypotenuse. Five points on one circle admit three with no antipodal pair, which cannot form a right triangle. Counting five-subsets proves the required cubic bound.

For each such choice the three ordered columns determine at most $2^{11}$ possible values of $|p-u|$ in configurations with these properties. This is exactly the parameter count of [batch 1603, rigid triples §1](../effective-six-longest-two-layers-1603/triples.md), with its nonflexibility condition checked as follows. The six joints in this complete bipartite framework are distinct since the cross lengths are positive. By [Kovalev and Orevkov, *Complete bipartite graphs flexible in the plane*, Theorem 1](https://arxiv.org/pdf/2212.11231#page=1) ([journal version](https://doi.org/10.4213/sm9867e)), the only flexible nonoverlapping Euclidean realizations with at least three joints per part have the two parts on perpendicular lines, or the parts at vertices of respective axis-parallel rectangles with common center in some orthogonal coordinates. The bases are noncollinear and the other triple is not a right triangle, so neither mechanism occurs. In the parameter argument the base determinant is nonzero and these exclusions persist locally: noncollinearity is open, as is nonvanishing of the three target angle dot products. For three distinct collinear targets all those products are also nonzero. Thus the same real singular-point count applies, without needing strictly obtuse bases.

Different ordered target triples for the same bases yield different matrices: three distances to noncollinear points determine a site uniquely by subtracting squares. Keep the lengths occurring for at least a fixed positive constant times $J^3$ distinct matrices, as guaranteed by (6). There are only $O(U^3/J^3)=O(J^3M^3)$ such lengths.

### Collinear bases

Use coordinates $p=0$, $u=(a,0)$, $v=(b,0)$, with $a>0$ and $r=b/a\notin\{0,1\}$. For a target $y$ write
$$
D_1(y)=|u-y|^2-|p-y|^2=a^2-2ay_1,\qquad
D_2(y)=|v-y|^2-|p-y|^2=b^2-2by_1.
$$
If no perpendicular line contains at least half the good targets, there are $\gg |Y|^2$ ordered good target pairs $y,z$ with different first coordinates. From their columns
$$
r=\frac{D_2(y)-D_2(z)}{D_1(y)-D_1(z)},\qquad
a^2=\frac{D_2(y)-rD_1(y)}{r(r-1)} .
$$
Each column occurs for at most two sites by two-circle intersection. Thus $a$ occurs for $\gg J^2$ distinct column pairs and belongs to a list of size $O(U^2/J^2)=O(J^2M^2)$, added to the ordinary list.

Otherwise choose a perpendicular line containing at least half the good targets. Put the triple in the exceptional class, and record the constant pair $(D_1,D_2)$ on that line. There are $\gg J$ distinct good columns giving that pair, since each has multiplicity at most two. Hence the number of possible recorded pairs is $O(U/J)=O(JM)$. This avoids assuming that the chord $a$ itself is pinned in a flexible configuration.
