# Sharp order and stability for distances on a fixed number of concentric circles

Let $P$ consist of $n$ distinct planar points and fix an origin $o$. Assume exactly $k\ge1$ **positive** radii about $o$ occur. The $k$ corresponding sets of sites are the shells; the center is optional. Put $n'=n-\mathbf1_{o\in P}$, and let $D$ count the distinct positive distances and $K$ the number of these occurring on at most $n$ **unordered** pairs. Equality at the threshold is rare. Write
$$
 N=\binom{k+1}{2},\qquad B_k=24\binom{N}{2}+k+1,
 \qquad L=\frac{k+1}{4}n'.
$$

**Theorem.** For each fixed $k$, for all sufficiently large $n$, one has $K\ge L-B_k$. Moreover, if
$$
 K\le L+\frac{n'}{1000k},
 \tag{1}
$$
then there is a positive integer $H$ such that, after one overall rotation, the sites on each shell are a subset of the vertices of a regular $H$-gon on that shell, with offset **zero or half a step**. In radians the two allowed angle grids are $2\pi\mathbb Z/H$ and $\pi/H+2\pi\mathbb Z/H$, taken modulo $2\pi$. Their total number of missing sites satisfies
$$
 0\le kH-n'\le\frac4{k+1}\left(K-L+B_k\right).
 \tag{2}
$$
Indeed,
$$
 \frac{NH}2-B_k\le K\le D\le\frac{NH}2+N+k,\qquad
 D-K\le 12\binom{N}{2}+k.
 \tag{3}
$$

Consequently:

* With or without a prescribed site at $o$, the two separate minima of $K$ and $D$ are both $L+O_k(1)$, for **all** sufficiently large cardinalities, not only a subsequence.
* For fixed $k$, $K=L+o(n)$, $D=L+o(n)$ and containment in these grids with $kH-n'=o(n)$ are equivalent along sequences as $n\to\infty$. The same equivalence holds with $O_k(1)$ errors in place of $o(n)$. This is not uniqueness at finite $n$. For $k=1$ see the [separate exact formulas](one-shell.md).

**Context and dependencies.** The [heavy-circle theorem, §§3–5](../heavy-circle-shell-structure-1799/theorem.md) supplies the initial $O_k(n^{2/3})$ overlap bound, the rare-count comparison and the polygon construction. Its source revision is [df9d88a8](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md), file SHA-256 `cb09baee82e6624a6e75ba24291e73ca35bc261e269989a2c5fc03a66ea14eef`. Here we derive rigidity from nearly minimal supports and then use a torsion bound to obtain the bounded error. Concentric circles are among the exceptions in [Pach and de Zeeuw, Theorem 1.2](https://arxiv.org/pdf/1308.0177v4#page=2) for distances **between** algebraic curves. That bipartite question is different: all within- and between-shell lists enter here. Literature check: 13 December 2026, including angular small-doubling criteria and the convex-polygon comparison in [one-shell.md](one-shell.md). No priority, formal verification or external peer review claim is made.

## 1. Small angular differences force a common grid

Let $m_i$ be the shell sizes and $M=n'/k$. For each unordered shell pair $i\le j$ let $\Delta_{ij}$ be its list of distinct distances, **including zero** if $i=j$. A pin on the smaller shell sees at most two points on the larger at any one distance. Thus $|\Delta_{ij}|\ge\max(m_i,m_j)/2$, also for $i=j$.

Assume (1). There are at most $n/2$ nonrare distances by counting pairs, so $D=O_k(n)$. The largest shell contains at least $M$ sites, more than $n^{3/4+1/8}$ eventually. By the heavy-circle theorem, $D-K=O_k(n^{2/3})$ and two different labels $ij$ have lists meeting in $O_k(n^{2/3})$ values. Hence
$$
\begin{aligned}
 &\sum_{i\le j}\left(|\Delta_{ij}|-\tfrac12\max(m_i,m_j)\right)
  +\frac14\sum_{i<j}|m_i-m_j|\\
 &\qquad=\sum_{i\le j}|\Delta_{ij}|-L
 \le K-L+O_k(n^{2/3})\le M/100
\end{aligned}
\tag{4}
$$
eventually. The identity uses $2\max(a,b)=a+b+|a-b|$. For the inequality, the union has size at most $D+1$, and pairwise intersections cover any overcount. Every term on the left is nonnegative. In particular every $m_i$ is between $.96M$ and $1.04M$ and each list has size at most $.53M$.

Represent shell $i$ by its angle set $A_i$ in the circle group $\mathbb R/(2\pi\mathbb Z)$. Distances for fixed positive radii determine the cosine of an angular difference, with at most two possible residues, so
$$
 |A_i-A_j|\le 2|\Delta_{ij}|\le 1.06M.
 \tag{5}
$$

We recall the difference-set form of the elementary Freiman $3/2$ argument (for the usual small-doubling version see [Tointon, Theorem 2.2.1](https://tointon.neocities.org/Tointon_Approx_Groups.pdf#page=29)). If a nonempty finite subset $A$ of an abelian group satisfies $|A-A|<3|A|/2$, then $A-A$ is a subgroup. For $x=a-b$ the sets $A-a,A-b$ are both contained in $A-A$, so have overlap greater than $|A|/2$. Equivalently, more than half of $t\in A$ have $t+x\in A$. Given $x,y\in A-A$, some $t$ works for both; then $x-y\in A-A$. This proves the assertion and $A$ is contained in a coset. The strict inequality matters: $\{0,1\}$ in $\mathbb Z/4\mathbb Z$ has three differences, not a subgroup.

By (5), $A_i-A_i$ is a subgroup of order $h_i\in[.96M,1.06M]$. The unique subgroup of order $h_i$ in this circle is the grid of step $2\pi/h_i$, since all its elements are annihilated by $h_i$. For $i\ne j$, the representations of a difference $x\in A_i-A_j$ correspond to points in $A_i\cap(x+A_j)$. The two containing cosets meet in a coset of the subgroup intersection, of size $\gcd(h_i,h_j)$. Averaging gives
$$
 \gcd(h_i,h_j)\ge\frac{m_i m_j}{|A_i-A_j|}\ge
 \frac{.96^2}{1.06} M>.53 M.
$$
No proper divisor of either order can be that large. Thus all orders are the same $H$, vacuously so for $k=1$.

Write $A_i\subset t_i+\mathcal H$ for the subgroup $\mathcal H$ of order $H$. Each set has more than half of its coset, so $A_i-A_j=t_i-t_j+\mathcal H$: for each candidate difference the translated sets overlap by their sizes. If this coset differed from its negative then they would be disjoint, and cosine would be injective on the coset. That would give $H>.53M$ distances in $\Delta_{ij}$, impossible. Therefore $2(t_i-t_j)\in\mathcal H$. Subtracting $t_1$ gives precisely the stated offsets. Each list now consists of the inversion orbits of one whole coset, with at most two fixed residues, so
$$
 H/2\le |\Delta_{ij}|\le H/2+1.
 \tag{6}
$$

## 2. A uniform bound on common lengths

In fact allow arbitrary rotations of the polygons in this section, even irrational offsets or different orders. For positive radii $a,b$, consider the distances
$$
 \sqrt{a^2+b^2-2ab\cos u},\qquad e^{\mathrm i u}\in z_0\mu_\infty,
$$
where $|z_0|=1$ and $\mu_\infty$ denotes the group of all complex roots of unity. Compare this set to the one from $c,d>0$ and a possibly different rotation $w_0$. **If the multisets $\{a,b\},\{c,d\}$ differ, there are at most 44 common lengths. If both rotations are roots of unity, there are at most 12.** This includes zero when present.

Indeed set
$$
 \lambda=\frac{ab}{cd}>0,\qquad
 \beta=\frac{c^2+d^2-a^2-b^2}{2cd}.
$$
Then $(\lambda,\beta)\ne(1,0)$ since positive radii are determined as a multiset by their product and sum of squares. A common length gives a pair of roots of unity $(x,y)$ satisfying
$$
 f(x,y)=w_0 y+(w_0y)^{-1}-\lambda\left(z_0x+(z_0x)^{-1}\right)-2\beta=0 .
 \tag{7}
$$
The pair determines the length. This Laurent polynomial is irreducible over $\mathbb C$ up to units. As in §1 of the heavy-circle theorem, make the invertible changes $z=z_0x,w=w_0y$ and multiply by $w$. The discriminant of the resulting monic quadratic in $w$, times $z^2$, factors as
$$
 (\lambda z^2+2(\beta-1)z+\lambda)
 (\lambda z^2+2(\beta+1)z+\lambda).
$$
The two factors have no common root since they differ by $4z$ and have nonzero constant term. A square in $\mathbb C(z)$ would require both factors to have double roots, forcing $(\beta-1)^2=(\beta+1)^2=\lambda^2$, the excluded case. The quadratic is primitive with constant coefficient one, so irreducibility over the field also gives irreducibility in the Laurent ring.

The Newton polygon is the diamond with vertices $(\pm1,0),(0,\pm1)$ and area two, including when $\beta=0$. The [Beukers–Smyth theorem, §4.1, p. 7](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7) applies to complex Laurent coefficients. It bounds the number of cyclotomic points by 22 times the area unless there is a factor $x^i y^j-\omega$ for a root of unity $\omega$ and $(i,j)\ne(0,0)$. An irreducible polynomial of positive Newton area cannot have such a factor, since the factor would be associated to it and have area zero. Thus there are at most 44 pairs. No algebraicity assumption on the radii or rotations has been imposed.

For torsion rotations absorb them into $x,y$ and use $z_0=w_0=1$. A common length lies in
$$
 [|a-b|,a+b]\cap[|c-d|,c+d].
$$
Except at the at most two endpoints of this intersection, neither coordinate is $\pm1$. Such a length supplies four distinct solutions of (7), by independently inverting the two coordinates. Each endpoint realized gives at least one solution. Thus $T$ common lengths yield at least $4T-6$ solutions, and $4T-6\le44$ implies $T\le12$.

## 3. Counting and the missing sites

The offsets from §1 give torsion rotations for all shell-pair differences. There are $N$ lists and distinct labels have different unordered pairs of radii. By (6) and §2,
$$
 \frac{NH}2-12\binom N2-1\le D\le \frac{NH}2+N+k.
$$
The lower bound subtracts all overlaps pairwise and removes zero. The center adds at most $k$ new lengths.

For a single shell, a positive chord length occurs on at most $m_i$ unordered pairs since its graph has degree at most two. For two shells each length occurs on at most $2\min(m_i,m_j)\le m_i+m_j\le n$ pairs. Thus every nonrare distance lies either among the center lengths or in at least two lists, so $D-K\le12\binom N2+k$. This proves (3). Since $NH/2-L=(k+1)(kH-n')/4$, (2) follows.

If (1) fails the claimed unconditional lower bound holds immediately. For the matching order of both minima take $H=\lceil n'/k\rceil$, use aligned polygons and delete fewer than $k$ sites in total. Even without a density hypothesis, any pair of the two allowed grids gives at most $H/2+1$ distances by the full-coset orbit count. Hence this construction yields $D\le L+O_k(1)$. The same upper estimate in terms of $H$, together with the unconditional lower bound, gives the converse stability assertions for any permitted grids; the forward implications follow from (2) since sublinear slack implies (1) eventually for fixed $k$.

**Replay.** Run `python3 -B verify.py` with assertions enabled and compare to [replay.txt](replay.txt). The exact finite checks include the strict subgroup threshold, dense cosets and their offsets, signed and reciprocal orbits, coincident radii within one label, cross-list overlaps and the separate one-shell formulas. They are diagnostics, not a replacement for the analytic theorem or the cited torsion bound.
