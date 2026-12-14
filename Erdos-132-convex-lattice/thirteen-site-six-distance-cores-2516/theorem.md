# A sharp in-place extension threshold for thirteen-site six-distance cores

Let $P$ be a planar set of $n\ge17$ distinct points with $d\le9$
distinct positive distances. A distance is rare if its multiplicity on
unordered pairs is at most $n$. A core $C\subset P$ here consists of
thirteen sites realizing at most six distances.

**Theorem (computer-assisted, subject to the core classification below).**
If $n\ge18$, **every** such $C$ can be enlarged by a point of $P$ to
a fourteen-site set with seven distances. For $n=17$ this need not
hold: four similarity classes with a core have no fourteen-site subset
at even as few as seven distances.

In fact, sets $P$ containing such a core have exactly the following
124 types under similarity, allowing reflections and forgetting the
choice of core:

| $n$ | $d=8$, four rare | $d=9$, five rare | $d=9$, six rare |
|---:|---:|---:|---:|
| 17 | 3 | 49 | 2 |
| 18 | 1 | 41 | 0 |
| 19 | 1 | 22 | 0 |
| 20 | 0 | 4 | 0 |
| 21 | 0 | 1 | 0 |

All unlisted cases are empty. Only the two six-rare sets are not
similar to triangular-lattice sets.

**Corollary.** For $n\ge17,d=9$, if fewer than five distances are rare,
the graph formed by **any three** different distances has vertex-cover
number at least $n-12$. A smaller cover leaves at least thirteen points
avoiding all three colors, contrary to the table. In particular, for
a hypothetical nineteen-site nine-distance failure of the
Erdős–Pach two-rare-distance assertion this bound is seven.

We use [Amit–Claude v3, Theorem 28](https://hexagonmath.org/pdf/2610.00534v3#page=17),
a computer-assisted classification not re-certified here. It gives
exactly three shapes for $C$, each with six distances: the regular
13-gon, the regular 12-gon with its center, and the triangular patch
$H$ below. [1027][a] already excludes all three in a nineteen-point
nine-distance failure **when all thirteen sites are diameter-inactive**,
and also treats a list of seven-distance cores under that restriction.
We remove the inactivity hypothesis for the six-distance shapes; no
classification of general seven-distance thirteen-point sets is being
used. Compare also the [seventeen-point eight-distance argument][b]
and the [fourteen-point rich-core obstruction][c]. The calculations
below are independent of those exclusions. This is not a solution of
the unrestricted nineteen-point problem.

[a]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n19-nine-h6-core13-1027/README.md
[b]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-grid/rare-distance-core-exclusions.md
[c]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n19-nine-core14-unrestricted-1024/README.md

## 1. Two polygon tests, including the exceptional shifted rings

Write $N=12,13$, $\zeta=\exp(\pi i/N)$ and $c_j=\zeta^j+\zeta^{-j}$.
Place the $N$ vertices at $\zeta^{2j}$ for $j=0,\ldots,N-1$.
The six old squared labels are $2-c_{2j}$ for $1\le j\le6$;
the center at $N=12$ contributes only the already present 1.

There is room for at most three new labels in the whole configuration.
Any noncentral extra point has equal distances to two vertices, since
$N>9$. The perpendicular bisector of any two vertices is a line through
zero at angle $k\pi/N$, including for antipodal vertices. Write this
point as $x\zeta^k$ with $0\le k<N$, $x\ne0$ real of either sign.
The distances squared to the vertices are
$$
                      1+x^2-x c_{2j-k}.
$$
At least six distinct coefficients occur (each covers at most two
vertices), and they give pairwise different values. Take five coefficients
in any fixed order; at least two, say $u,v$, give different old values
$r,s$. Put $a=r-s$, $b=v-u\ne0$. Thus $x=a/b$. The checker uses the
first five coefficients in polynomial-vector order, all ten pairs and
all thirty ordered choices for $r,s$. First require
$a^2+b^2-uab=b^2 r$. For all vertices take $a^2+b^2-c_{2j-k}ab$,
also taking $a^2$ for the center if $N=12$. At most three distinct
results may lie outside the old set multiplied by $b^2$. This covers
every actual noncentral candidate, without assuming positivity of $x$.
Polynomial arithmetic reduces modulo the minimal polynomial of
$\zeta$, namely $X^8-X^4+1$ for $N=12$ and
$\sum_{i=0}^{12}(-X)^i$ for $N=13$.

The 3,900 tests at $N=13$ leave only vertices ($x=\pm1$, with the
adjusted exponent even); a center alone cannot give $n\ge17$.
At $N=12$ the 3,600 tests besides vertices allow only odd $k$ and
$x^2\in\{2+\sqrt3,2,2-\sqrt3\}$. Absorb the sign in the exponent.
The candidate locations now lie on three shifted rings, each with
twelve positions $\rho\zeta^{2j+1}$, $\rho>0$. In the table let
$u=\sqrt3$; step is the smaller cyclic index difference.

| $\rho^2$ | new squared labels to the core | admissible steps | four-index choice up to rotation |
|---|---|---|---|
| $2+u$ | $4+u,4+2u,5+2u$ | $1,2,3$ | $0,1,2,3$ |
| $2$ | $4-u,4+u,5$ | $2,3$ | none |
| $2-u$ | $4-2u,4-u,5-2u$ | $2,3,5$ | $0,2,5,7$ |

Indeed $\rho=c_z$ for $z=1,3,5$ respectively. The checker evaluates
$1+\rho^2-\rho c_{2j-1}$ and $\rho^2$, deleting old values to obtain
the second column. These triples **differ** and each exhausts the
budget, so two different rings cannot occur together, irrespective of
the inter-ring distances. On a single ring test $\rho^2(2-c_{2t})$ for
each step $t$ against the combined palette. All four- and five-subsets
of the twelve indices are checked on all their pairs. There is no
five-subset. Each displayed four-subset and its eleven rotations work,
with no others. Thus each representative is realized and the per-pair
counts in [replay.txt](replay.txt) give six rare distances for each.

Independently, in both examples the minimum squared distance is $2-u$,
but the maxima are $5+2u$ and 4 respectively. This ratio distinguishes
them up to similarity. Neither is similar to a lattice set in the
triangular lattice, since the old squared labels include both 1 and
$2+u$ with irrational ratio. Nor can either contain a fourteen-site
seven-distance set: after deleting three sites, at least nine polygon
vertices remain, still realizing all six chords by cyclic translation.
At least one shifted point remains. Each of its three new values occurs
twice to the full vertex set (odd axis, no singleton level, and center
distance old). Three deletions cannot erase two of these three values.

## 2. The triangular patch

Work in coordinates $(x,y)$ for $x+y\exp(\pi i/3)$ with squared norm
$g(x,y)=x^2+xy+y^2$. Let $H$ consist of the integer points of squared
norm $0,1,3$, with both coordinates between $-2$ and 2 since
$g\ge3\max(x^2,y^2)/4$. It has thirteen sites and squared palette
$O=\{1,3,4,7,9,12\}$.

For any additional point $z$, if three anchors in $H$ have a common
new distance from $z$, the three are noncollinear on a positive-radius
circle and $z$ is their circumcenter. Otherwise at least $13-2\cdot3=7$
anchors use old labels. No five anchors are collinear: along a line
one coordinate is nonconstant, so cannot have more than five values;
to see the strict four-site bound, a five-site line would have four
successive lattice gaps of length at least one, exceeding the diameter
$\sqrt{12}$. Thus three of the old anchors are noncollinear.

Generate all noncollinear triples $a,b,c$ of $H$. Given old squared
assignments $p,q,k$, the linear equations are
$$
 (b-a)^\mathsf T \begin{pmatrix}2&1\\1&2\end{pmatrix} z
                =g(b)-g(a)+p-q
$$
and analogously with $c,k$. These are the subtracted squared-distance
equations. The determinant is nonzero by noncollinearity, so Cramer's
rule and checking $g(z-a)=p$ suffice. The same system with $p=q=k=0$
but **no** check of $g(z-a)=0$ gives the circumcenter. Both branches
use exact rational arithmetic, not a lattice assumption on $z$.
[verify.py](verify.py) obtains 91 distinct candidates including
redundancies such as old points. Filtering by at most three labels
outside $O$ to $H$, then removing $H$ itself, gives the following
24 sites, all checked to have integer coordinates:

| $g(z)$ | new labels to $H$ | number |
|---:|---|---:|
| 4 | 13 | 6 |
| 7 | 13,16,19 | 12 |
| 9 | 13,16,21 | 6 |

Starting with the empty subset, add candidates in increasing
lexicographic order. Maintain the union of the new labels to the core
and all new labels among added sites. Prune only when its cardinality
exceeds three. Every admissible extension has all its prefixes retained
and every retained subset is feasible. Record all nodes of size at least
four, continuing to exhaustion. At sizes $4,5,6,7,8$ the counts are
$531,468,235,60,6$, with none larger. **Every node of size at least five
contains a site in the first row**, checked before quotienting by
similarity. Adjoining just this site to the chosen $H$ supplies a
fourteen-site seven-distance subset, proving the in-place assertion.
At size four the checker tests every fourteen-site subset of the
unmarked seventeen-site sets and finds exactly two lattice types
without such a subset. Together with §1 this proves sharpness.

All lattice configurations have shortest distance one. For similarity
reduction take the lexicographically smallest sorted coordinate list
obtained by translating the least point to zero after each of the
twelve transformations generated by $(x,y)\mapsto(-y,x+y)$ and
$(x,y)\mapsto(y,x)$. These are isometries and cover all possibilities,
since the image of any unit pair fixes the rotation up to reflection,
and all six lattice unit directions are used in this group. The checker
also verifies distinctness of the 122 reduced sets independently by
taking every ordered nearest pair, recording for each site its two
squared distances to that pair and the sign of its side of the directed
line, and minimizing the sorted lists over both global sign choices
and all ordered nearest pairs. This stamp determines a normalized set:
two distances recover a point up to reflection and the sign chooses the
side (including zero when collinear). Finally all pair multiplicities
are counted on each reduced set. The lattice cases have exactly four
rich squared labels $1,3,4,7$, giving the remaining columns of the table.

## Reproduction

Use Python 3.10 or newer with standard library and assertions enabled.

    python3 -IB verify.py
    python3 -IB verify.py --catalogue > lattice.jsonl

The first output is [replay.txt](replay.txt); in its polygon counts
$(a,b)$ denotes $a+b\sqrt3$. The second gives the 122 lattice types as
ASCII JSON lines in increasing order of cardinality then coordinates,
each line listing order, coordinates and sorted pairs of squared lengths
and multiplicities. The LF-terminated file has SHA-256

    b1e23dba618d1cc09257d73fa7522bd6a5d65572f38eba31896a1f0824530195
