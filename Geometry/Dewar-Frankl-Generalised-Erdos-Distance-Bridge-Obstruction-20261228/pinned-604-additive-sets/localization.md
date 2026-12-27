# How spread out must equal-radius endpoints be?

Blake Stone research repository · 27 December 2026 · Research draft for independent review

These unconditional tests for strong [Problem 604](https://www.erdosproblems.com/604) use elementary sampling and incidence theorems. They do not rely on the arithmetic proof or the graph drafts.

## Sampling

Let $P$ have $n\ge3$ planar points. Write $D_x$ for the number of positive radii at $x$, $M=\max_{x\in P}D_x$, $\rho=M/n$. Draw a uniform ordered pair $(x,y)$ of distinct points. Reveal $x$ and $r=|y-x|$. We ask how well we can locate $y$. A prediction may use the full set $P$ and any other data conditionally independent of $y$ given $x,r$. In particular one can reveal a first endpoint, then hide a second endpoint drawn independently and uniformly from the same circle around the same pin. We give two restrictions on a sequence with $M=o(n/\sqrt{\log n})$.

* Even knowing the pin and radius, the best choice of $O(\sqrt{\log n})$ disks each containing $O(\sqrt n)$ points of $P$ captures a vanishing probability. A fixed number of disks can even contain $O(\sqrt n\log n)$ points each.
* Normalize $0,1\in P$ by a direct similarity and set $F=\mathbb Q(P,\bar P)$. For number fields of bounded degree, with probability tending to one the rotation matching the first endpoint to the second about the pin **generates the entire field**. If $F$ is transcendental, the rotation is transcendental with probability tending to one. There is also a quantitative estimate for varying degrees.

Both conclusions apply to the last endpoint in a random matched hinge. Choose a uniform injective hinge, then a uniform injective hinge with that record. Reveal the first hinge, the second center, and one second-hinge endpoint. Use the other endpoint for $y$ and its center for $x$. The second hinge is marginally uniform, by summing over first hinges of a given record. Given the revelations, the hidden endpoint is uniform on its circle in $P$ with at most one deletion. Thus for either experiment $(x,y)$ is marginally uniform, and with $h=h(x,r)$ the full circle occupancy, each conditional atom has probability at most $2/h$. These two properties alone suffice. In particular

$$
              \mathbb E[1/h]=\frac{\sum_xD_x}{n(n-1)}\le2\rho .
$$

## 1. Localizing by arbitrary small disks

Fix a family of subsets $S\subset P$ of sizes at most $s$ and $\sum_S |S|\le Cn$. The family is chosen before sampling and may overlap. For a prediction consisting of at most $k$ members of this family the success probability is

$$
 \Pr(y\text{ covered})\ll_C (s^2/n)^{1/5}(k\rho)^{4/5}+k\rho.       \tag{1}
$$

This bound holds for **any** $k$ Euclidean disks chosen after the revelations, subject only to each having at most $s$ points.

For the first claim, for each possible $(x,r)$ take the $k$ blocks with the largest occupancies on that circle, or all blocks if fewer. Whatever the extra revelations, the conditional hit probability is at most twice the sum of these occupancies divided by $h$. The probability of $(x,r)$ is $h/(n(n-1))$. It therefore suffices to bound the sum of those selected occupancies. Each block of size $t$ is selected by some $u$ distinct circles. Across blocks $\sum u\le knM$. By [Pach and Sharir](https://math.nyu.edu/~pach/publications/incidences.pdf), using three degrees of freedom and multiplicity type two, the total selected occupancy is at most

$$
 C'\sum(t^{3/5}u^{4/5}+t+u)
 \ll_C(ns^2)^{1/5}(knM)^{4/5}+n+knM
$$

by Hölder and $\sum t^3\le Cns^2$. Division by $n(n-1)$ proves (1). This also covers choosing balls of any precision for a fixed ultrametric, since maximal traces of size at most $s$ form a disjoint family.

We record an alternative estimate used below. Let $h_S(x,r)$ count circle points in $S$, where $|S|=t$. For positive radii,

$$
 \sum_{x\in P,r}h_S(x,r)^2\ll nt+n^{2/3}t^{5/3}+t^2 .
$$

The diagonal is at most $nt$. Each ordered pair of distinct points of $S$ contributes the pins on its perpendicular bisector. Each bisector has weight at most $t$ since reflection fixes the partner, and the total weight is at most $t^2$. At integer level $j\le t$ apply the real Szemerédi–Trotter theorem to the $m_j$ lines of weight at least $j$. Sum $O((nm_j)^{2/3}+n+m_j)$ using $\sum m_j\le t^2$ and Hölder. This proves the estimate.

Summing over the family and using the uniform marginal gives

$$
 \mathbb E\sum_{S\ni y}h_S(x,r)
 \ll_C 1+(s^2/n)^{1/3}.
$$

The chance of being in any block of occupancy above $T$ on this circle is at most the right side divided by $T$. Blocks of occupancy at most $T$ in the prediction have conditional success probability at most $2kT/h$ in total. Average and optimize $T$ to obtain a second upper bound $O_C(\sqrt{k\rho(1+(s^2/n)^{1/3})})$.

For disks use [Chan and Tsakalidis, Definition 3 and Fact 5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol034-socg2015/LIPIcs.SOCG.2015.719/LIPIcs.SOCG.2015.719.pdf#page=5), on shallow cuttings in three dimensions. Associate to $y$ the plane $z=|y|^2-2y\cdot u$. A disk with center $u$ and radius $R$ is represented by $(u,R^2-|u|^2)$. There are finitely many traces on $P$. Pick one representative query per trace and move its height slightly so membership is strict and no membership changes. General position of planes can now be imposed by a small perturbation.

There are $O(n/s)$ vertices of level $O(s)$ whose upper hull covers these level-at-most-$s$ queries from above. Only the finite query region matters. At a query, take a point vertically above it on a triangular face of the hull, triangulating if necessary. A plane below the query is below at least one of the three vertices by affinity. Thus every requested trace is covered by three fixed vertex lists, each of size $O(s)$. Apply the first result with $3k$. For $s$ comparable to $n$ the single full block also suffices.

## 2. Localizing by proper subfields

Fix a proper conjugation-stable subfield $E\subsetneq F$. Predict at most $k$ sets of the form $x+cE$, with $0\ne c\in F$ chosen using the revealed data. Then

$$
                     \Pr(y\text{ covered})\ll(k\rho)^{2/3}.           \tag{2}
$$

The constants are absolute. Here is the adaptation of [Price, §2.5](https://hexagonmath.org/2612.03581v1) to pinned comparisons.

An affine $E$-line contains at most $2M$ points. Indeed if the line contained all points then $0,1\in P$ would force it to be $E$, contradicting the definition of $F$. If it contains more than $2M$ points, any outside pin sees three of them at equal distance. Move the line to $E$ by similarity. The three points are noncollinear in the Euclidean plane. Subtract their squared-distance equations to get two independent linear equations for the transformed pin and its conjugate over $E$, forcing the pin into $E$.

The number of $E$-lines with at least $j\ge2$ points is $O(n^2/j^3+n/j)$. Take coordinates on the finite-dimensional $E$-span of $P$. Noncollinear triples remain noncollinear over $\mathbb C$ by minors. A generic complex linear map into $\mathbb C^2$ preserves these finitely many conditions and keeps points distinct. The conclusion follows from [Tóth's complex Szemerédi–Trotter theorem](https://arxiv.org/abs/math/0305283), using the pair count at bounded $j$. The proportion of ordered pairs on lines with more than $\sqrt n$ points is $O(n^{-1/2}+\rho)$ by summing over dyadic sizes up to $2M$. This is $O(\rho)$ since two distinct pins and a pair of prescribed positive radii determine at most two points, so $n-2\le2M^2$.

Consider smaller lines of size $m\le\sqrt n$ and a threshold $T\ge 3$. On one such line count incidences $I$ with distinct circles centered at points of that line in $P$ and containing more than $T$ members of the line in $P$. If $m<T^2/4$, the second moment of circle degrees at the $m$ points gives

$$
 I^2\le m\big(I+2(I/T)^2\big).
$$

Indeed at most $I/T$ circles occur and distinct circles meet at most twice. Thus $I\le2m$. If $m\ge T^2/4$, the squared occupancy estimate from §1 applied with both pins and targets in this $m$-point set gives $I\ll m^{7/3}/T$. For dyadic sizes $m$ up to $\sqrt n$ there are $O(n^2/m^3)$ lines per size range. Summing the first bound from $m>T$ costs $O(n^2/T^2)$. Summing the second from $m\ge T^2/4$ costs $O(n^2/T^{7/3})$. Each hit with more than $T$ choices on its predicted line gives such a pin and target incidence since the line goes through $x$.

Hence the success probability is $O(\rho+T^{-2}+kT\rho)$. Take $T=(k\rho)^{-1/3}$ when this is at least 3 and otherwise use the trivial bound. This proves (2).

In particular choose a reference vector $c$ of length $r$ in $F$ from the revealed data. The multiplier $u=(y-x)/c$ has $u\bar u=1$. For either orientation of a matching arm take the first directed arm or its conjugate for $c$. For two matched arms one can also multiply this choice by the already revealed unit multiplier of the other arm, obtaining the ratio of the two rotations. Formula (2) controls all these tests.

## 3. Simultaneous degree bound

If $F$ is transcendental use $E=F\cap\overline{\mathbb Q}$ in (2), where $\overline{\mathbb Q}$ is the algebraic closure of the rationals in the complex numbers. This bounds the probability that **any** of the $k$ predicted multipliers is algebraic.

If $F$ has degree $d>1$, choose a uniformly random embedding $\sigma:F\to\mathbb C$ other than the given inclusion, independently of the experiment. Set

$$
 E_\sigma=\{a\in F:\sigma(a)=a,\ \sigma(\bar a)=\bar a\}.
$$

This is a proper conjugation-stable subfield, whether or not the embedding commutes with conjugation. For any rotation $u\in F$ the equation $\sigma(u)=u$ implies $\sigma(\bar u)=\bar u$ by inversion. Of the $d$ embeddings, exactly $d/[\mathbb Q(u):\mathbb Q]$ fix $u$, by separability. For $k$ reference vectors $c_j\in F$ of the given length, chosen independently of $\sigma$ using the revealed data, write $d_j=[\mathbb Q((y-x)/c_j):\mathbb Q]$. Averaging (2) over embeddings and keeping just the best individual probability at each outcome gives

$$
           \mathbb E\max_{j\le k}\frac{1/d_j-1/d}{1-1/d}
                 \ll(k\rho)^{2/3}.                                   \tag{3}
$$

Consequently if $d$ stays bounded, a proper degree costs probability $O_d((k\rho)^{2/3})$. For $d\to\infty$, the probability of a degree at most $a\le d/2$ is $O(a(k\rho)^{2/3})$. In degree one generation is automatic. The bounded-degree conclusion supplies little information in a quadratic imaginary field, where almost every rotation already generates it.

The first restriction measures concentration of endpoints. The second measures algebraic relations between two arms. Neither excludes many well-separated choices on each circle. These tests alone give no universal sharp bound.
