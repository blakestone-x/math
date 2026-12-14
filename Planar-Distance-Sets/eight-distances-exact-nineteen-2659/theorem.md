# The maximum size of a planar eight-distance set is nineteen

**Theorem.** A set of distinct points in the Euclidean plane determining at most eight distinct positive distances has at most nineteen points. Nineteen is attained with exactly eight distances. Thus
$$
                        g_2(8)=19
$$
with either convention (at most eight, or exactly eight).

This is the numerical eight-distance assertion in [Bao–Yu, Conjecture 2][BY]. Their conjecture also specifies the extremal configuration. **We do not prove uniqueness.** The upper bound concerns arbitrary planar sites, not only prescribed distances or lattice pieces. This is a few-distance result, not a resolution of the Erdős–Pach question on how often distances occur.

The argument here is geometric: after the repository reductions specified below, every hypothetical twenty-site set would have nine sites avoiding its two largest lengths. The earlier computer-assisted classification of sets containing such a core gives the contradiction. We use lengths throughout, not their squares, except in checking the lower example.

## 1. Two prior reductions

For a finite set $X$ with at least two positive distances, let $D$ be the largest and $L$ the second largest **in the full set**, both regarded as lengths. Define
$$
 a_2(X)=\max\{|Y|:Y\subseteq X,\ |x-y|<L
                         \text{ for all distinct } x,y\in Y\}.
$$
The diameter graph joins all pairs at distance $D$. Let $A$ be its nonisolated vertices, $W=X\setminus A$ the remaining sites, $w=|W|$, and $h$ the number of vertices of the convex hull of $X$. A point on an open hull edge is not counted in $h$.

We use the following results with their stated computer-assisted inputs, not just their conclusions about multiplicities.

1. By [2649, Theorem A][twenty], the upper bound is twenty. For a twenty-site set with at most eight distances, all eight are present, $h\le15$, and the diameter graph on $A$ is either a single thirteen-cycle or a noncycle on fourteen or fifteen vertices. For the leaf alternative below we also use the fact that this graph has at most one cycle ([Amit–Claude v3, Lemma 8][AC], as in 2649).
2. By the **classification table** in [2533][nine], a planar set of order twenty with at most nine distances containing nine sites with at most six distances cannot have exactly eight distances: the order-twenty row has zero such examples. This uses the core-closure theorem there and its imported [2521][ten] classification. It does **not** require any upper or lower bounds on individual distance multiplicities. For the hypothetical set of item 1 this gives
$$
                         a_2(X)\le 8, \tag{1}
$$
since omitting both $D,L$ leaves at most six distances.

For clarity, the strict upper-bound problem is therefore entirely at order twenty. At that order a putative set with fewer than eight lengths was already excluded in item 1 (every fourteen-site subset must use eight). The derivation of (1) does not infer that a chosen nine-site core extends to a particular marked classification representative. Only existence is used. All these hypotheses are invariant under common similarity, and no comparison of a numerical scale from different classifications is required.

## 2. Basic geometry

An endpoint $x$ of any diameter is exposed in the hull of $X$, since the closed $D$-disk centered at its mate contains $X$ and its tangent at $x$ meets the disk only at $x$. For every $z\in W$, **all** sites are within $L$ of $z$. Consequently if $|z-x|=L$, the point $x$ is likewise exposed, with strict supporting normal $x-z$. In particular if both ends belong to $W$, both are additional hull vertices.

Here are three useful consequences of strict convexity.

* If four distinct points are in strictly convex position and disjoint segments of lengths $D,L$ do not cross, the two diagonals must **both** have length $D$. Indeed the diagonals have sum strictly larger than the sum of the two opposite sides, by the strict triangle inequalities at their intersection. All pair lengths are either at most $L$ or equal to $D$. For two disjoint $D$-edges the same argument forces crossing.
* If $z\in W$, $|z-x|=L$, and $uv$ is a diameter with $u,v$ distinct from $x$ and $|x-u|,|x-v|\le L$, then $z,x$ are on **strictly opposite** sides of the line $uv$. Indeed these four sites are in strictly convex position: $u,v$ are exposed by the diameter disks, $x$ by the $L$-disk at $z$, and $z$ **within this four-point set** by the $L$-disk at $x$. Noncrossing would force two more diameters by the first observation, impossible at $z$. This also precludes any collinear degeneracy in the assertion.
* If the diameter graph contains an odd cycle there is no $L$-pair in $W$. If such a pair existed, both endpoints would be exposed in the full hull. With any $D$-edge they would give four distinct exposed points, hence a strictly convex quadrilateral. The segments must cross by the first observation since neither endpoint of the $L$-pair can be on a diameter. Its line would therefore put the endpoints of **every** cycle edge on strictly opposite sides, a two-coloring of an odd cycle.

## 3. A leaf gives a large subset

**Leaf lemma.** Suppose there is a vertex $p$ of degree one in the diameter graph and that no $L$-pair lies in $W$. Then
$$
                    a_2(X)\ \ge\ \left\lceil\frac{|X|-3}{2}\right\rceil.
$$

Let $q$ be the diameter mate of $p$, and let $T,U$ be the points of $A\setminus\{p,q\}$ on the two sides of the line $pq$. This partitions those points since they are exposed hull vertices. In each of $T,U$ every pair has length strictly less than $L$: a $D$-pair would have to cross $pq$, while an $L$-pair would force two diameter diagonals, one at $p$ other than $pq$.

For $B=T,U$ let $H_B\subseteq W$ consist of the sites at distance $L$ from some site of $B$. We claim
$$
                         |H_T\cap H_U|\le 1. \tag{2}
$$
Suppose $z$ belongs to that intersection, with witnesses $t\in T$, $u\in U$. Put $n_t=t-z$, $n_u=u-z$. Take $pq$ horizontal. Every site other than $p,q$ projects strictly between them on this axis, by the two diameter disks. The two normals have strictly opposite vertical signs: $n_t$ strictly exposes $t$ and its scalar product at $t$ is greater than at the vertical projection of $t$ onto the segment $pq$, a convex combination of $p,q$; similarly for $u$.

Choose positive coefficients canceling the vertical components, and denote the combination by $N$. For $b=t,u$ and every $y\ne z$ in $W\cup\{p\}$,
$$
 2(b-z)\cdot(y-z)=L^2+|y-z|^2-|b-y|^2 \ \ge\ |y-z|^2>0. \tag{3}
$$
Here $|b-y|\le L$ for $y\in W$ by definition, and also for $y=p$ because $p$ has no diameter mate except $q$. Hence $N\cdot(p-z)>0$. Since $p$ is strictly exposed by $p-q$, the nonzero horizontal vector $N$ is a **positive** multiple of $p-q$. By (3), $z$ is the unique minimizer of projection onto $p-q$ among all of $W$. The coefficients may depend on the witnesses, but this direction is the same for every possible shared site, proving (2). No general-position assumption on the isolates was used.

For each $B=T,U$, the set $B\cup(W\setminus H_B)$ avoids both top lengths. Its size is $|B|+w-|H_B|$, also if $B$ is empty. Adding the two bounds, using $|T|+|U|=|X|-w-2$ and (2), gives
$$
 2a_2(X)\ge |X|-w-2+2w-(w+1)=|X|-3,
$$
as required.

In the noncycle alternative of §1 the active graph has a leaf: otherwise each component with minimum degree at least two contains a cycle, so there would be just one component, unicyclic and with every degree exactly two, hence a single cycle. Also $h\le15\le |A|+1$ precludes a pair of additional hull vertices in $W$, so no $L$-pair lies there. The lemma gives $a_2(X)\ge9$, contrary to (1).

## 4. Odd cycles and the remaining case

**Cycle lemma.** If the entire diameter graph on $A$ is a cycle of length $2m+1$, $m\ge4$, then
$$
 a_2(X)\ \ge\ m-1+w-\left\lfloor\frac{(m+1)w}{2m+1}\right\rfloor. \tag{4}
$$

List the active vertices $p_j$ in cyclic convex order with indices modulo $2m+1$. The diameter pairs are exactly the step-$m$ chords. Indeed deleting the two endpoints of any such diameter from the graph leaves a path on $2m-1$ points alternating across its line, by disjoint diameter crossing. The two sides contain $m$ and $m-1$ points. Thus each diameter has step $m$ and each vertex has both possible neighbors of that step.

For each $i$, take the window $B_i=\{p_i,\ldots,p_{i+m-2}\}$ of $m-1$ consecutive vertices. Every pair inside it has length less than $L$. Its step is less than $m$; were its length $L$, it and the disjoint diameter $[p_{i+m-1},p_{i+2m-1}]$ would be noncrossing. One forced diagonal goes from a window site to $p_{i+m-1}$, of step at most $m-1$, impossible.

For $z\in W$ put $I_z=\{j:|z-p_j|=L\}$. Two indices of $I_z$ cannot be at cyclic distance $k$ with $3\le k\le m$. Indeed write them as $j,j+k$ by ordering along a shorter arc. The diameter
$$
                         [p_{j+2},p_{j+m+2}]
$$
strictly separates $p_j,p_{j+k}$. The cyclic steps from $p_j$ to its endpoints are $2,m-1$; from $p_{j+k}$ they are $k-2,m+2-k$. All are positive and less than $m$, so none of the four pairs is a diameter. By §2 the common site $z$ would have to lie strictly opposite each of the two separated vertices, which is impossible.

Thus $I_z$ lies in some three consecutive positions: for a nonempty $I_z$ translate one index to zero and take representatives in $[-2,2]$. If their span were 3 or 4, the extremes would be at cyclic distance at least 3 since $2m+1\ge9$. If those three positions begin at $a$, any window hitting them starts between $a-(m-2)$ and $a+2$, inclusive, modulo $2m+1$. There are $m+1$ such starts, so $z$ is counted in at most $m+1$ windows (and in none for empty $I_z$).

Consequently some $B_i$ has at most $\lfloor(m+1)w/(2m+1)\rfloor$ distinct $L$-neighbors in $W$. Adjoin all of $W$ except those neighbors. No pair in $W$ has length $L$ by the odd-cycle observation in §2. This proves (4).

For the last case of §1, $m=6$ and $w=7$. The thirteen windows of five active vertices use at most $7\cdot7=49$ site-window incidences, so one loses at most three of the seven isolates. Thus $a_2(X)\ge 5+7-3=9$, again contradicting (1). This completes the upper bound.

## 5. Attainment and scope

The known [Bao–Yu construction 3.1.2][BY], also discussed in [2649][twenty], consists of
$$
 (i+j/2,\sqrt3\,j/2),\quad i,j\in\mathbb Z,\qquad
 \max(|i|,|j|,|i+j|)\le2 .
$$
Its row sizes are $3,4,5,4,3$. The differences satisfy the same inequalities with 4 in place of 2. By rotation through multiples of $60^\circ$ a nonzero difference has lattice coordinates $u,v\ge0$ with $u+v\le4$. The squared form $u^2+uv+v^2$ on these pairs takes just
$$
                      1,\ 3,\ 4,\ 7,\ 9,\ 12,\ 13,\ 16.
$$
Each such pair $(u,v)$ occurs as a difference: split its $u+v$ unit increments into two groups of at most two, using the sum of the first group and the negative of the sum of the second as sites. This verifies exact attainment without a lattice restriction on the upper bound.

No additional exhaustive search is used in this step. The earlier classifications, including their computer-assisted dependencies, are essential. The proof isolates the cardinality question only and does not infer a classification of all nineteen-site examples. No priority claim is made.

[BY]: https://arxiv.org/pdf/2509.00880v1
[AC]: https://hexagonmath.org/pdf/2610.00534v3
[twenty]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Erdos-132-convex-lattice/nine-site-six-distance-core-closure-2533/theorem.md
[ten]: https://github.com/blakestone-x/math/blob/94b13d53eca54c136a0f197e276143a1298b4cc6/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
