# Fourteen-site cores in planar sets with at most nine distances

Let $P$ consist of $n\ge17$ distinct planar points realizing $d\le9$
distinct positive distances. A **core** is a fourteen-point subset
realizing at most seven distances. A distance is rich if it occurs on
more than $n$ unordered pairs of $P$, and rare otherwise.

**Classification (computer-assisted, conditional on the core list below).**
If $P$ has a core, then $n\le21$. After a similarity with the shortest
distance normalized to one, $P$ lies in the triangular lattice. There
are exactly 1,325 types under similarities including reflections:

| $n$ | $d=8$, 4 rare | $d=9$, 5 rare | $d=9$, 6 rare | total |
|---:|---:|---:|---:|---:|
|17|26|934|10|970|
|18|5|289|0|294|
|19|1|53|0|54|
|20|0|6|0|6|
|21|0|1|0|1|

All other entries are zero. The rich **squared** distances are exactly
$1,3,4,7$, except in the ten six-rare cases where they are $1,3,7$.
Every set contains the eight squared distances $1,3,4,7,9,12,13,16$.
The ninth, if present, is 19 or 21; the latter occurs only for twenty
types of order 17 and two of order 18. The unique 21-site maximum has
multiplicities $45,36,30,42,18,9,18,6,6$ in increasing order. It contains
all but 13 of the 19-site types and all but one of the 20-site types.
The checker emits the complete catalogue with all populations.

**Cover consequence.** In particular, if a nineteen-site, nine-distance
set has fewer than two rare distances, then for **any** two different
distances $u,v$ the union of their pair graphs has vertex cover number
at least six. Otherwise remove a five-site superset of a cover. The
complement is a core and the classification gives five rare distances.
The same reasoning gives the bound $n-13$ for $n\ge17,d=9$ if there are
fewer than five rare distances. Neither statement resolves the
unrestricted nineteen-site case.

### Input and relation to other work

We use [Amit–Claude, *The largest planar seven-distance sets*, v3,
Theorem 22 and the end of §9](https://hexagonmath.org/pdf/2610.00534v3#page=15).
Their computer-assisted list, **not re-certified here**, says every
core has exactly seven distances, and is similar to one of:

* a regular 13-gon with its center, a regular 14-gon, or a regular
  15-gon minus a vertex;
* one of 81 lattice types, each contained in one of the three parents
  $E_1,E_2,F$ specified below.

[1024](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n19-nine-core14-unrestricted-1024/README.md)
already rules out a 19-site extension with **all seven old colors rich**,
giving the joint cover bound for the diameter and any other color in
a nine-distance failure. We use a related triple-anchor approach but
impose no richness condition, keep exact coordinates, and classify the
unmarked sets rather than only excluding rich extensions.
[Bao–Yu](https://arxiv.org/abs/2509.00880) give a 21-site example and
a lattice extremal calculation with the first nine lattice distances.
Here the core condition is essential to our proof; we assume neither a
lattice embedding of the extensions nor a prescribed order of the new
distances. We make no claim about unrestricted $g(9)$ or priority.

## 1. Polygon cores

Write $N=13,14,15$, respectively. Put the full polygon at
$\zeta^{2j}$, $0\le j<N$, where $\zeta=\exp(\pi i/N)$, deleting $j=0$
for $N=15$. Put $c_j=\zeta^j+\zeta^{-j}$. The old squared labels are
$2-c_{2i}$ for $1\le i\le\lfloor N/2\rfloor$, together with 1 for
$N=13$. The single deletion does not erase a chord length since every
one has disjoint representatives.

At most one new point can be the origin. Any nonzero added point has
equal distance to two of the retained polygon vertices, of which there
are more than nine. Their perpendicular bisector through the origin
is a line of angle $k\pi/N$ for some $0\le k<N$, including for an
antipodal pair. Write the point as $x\zeta^k$ with real $x\ne0$ of either
sign. Its squared distances to the retained vertices are
$$
                 1+x^2-x c_{2j-k}.
$$
There are at least seven distinct coefficients, since at most two
polygon vertices give each coefficient. Distinct coefficients give
distinct distances. Among **any four** distinct coefficients at least
two, say $u,v$, have distinct old squared labels $r,s$. Thus
$x=a/b$ where $a=r-s$, $b=v-u\ne0$. The checker takes four by
lexicographic coefficient-vector order, tests their six pairs, and
assigns every ordered pair of distinct old labels. It requires
$$
             a^2+b^2-uab=b^2 r.
$$
It then forms all $a^2+b^2-c_{2j-k}ab$ and for $N=13$ also $a^2$,
and permits at most two values outside the old set multiplied by $b^2$.
This is a necessary test even if a nominal candidate coincides with an
old site: we need only that every actual extra site is tested.

All comparisons are polynomial remainders over the integers modulo
$\Phi_{2N}$, the minimal polynomial of $\zeta$. In increasing $N$
these are $\sum_{i=0}^{12}(-X)^i$, $\sum_{i=0}^{6}(-X^2)^i$, and
$1+X-X^3-X^4-X^5+X^7+X^8$. Thus the cleared equalities are exact.
The 3,276, 3,528 and 3,780 tests in [verify.py](verify.py) give only
$a=b$ or $a=-b$, with $k$ or $k+N$, respectively, even. Hence every
such site is an original full-polygon vertex. Even allowing its center,
the full polygon has at most 16 sites.

## 2. Lattice cores and all possible extra points

Use coordinates $(x,y)$ for $x+y\exp(\pi i/3)$, with squared norm
$g(x,y)=x^2+xy+y^2$. Let $H$ be the integer pairs of norm squared
$0,1,3$; both coordinates lie between $-2$ and 2 since
$g\ge3\max(x^2,y^2)/4$. The three parents in §§1 and 8 of the cited
paper are
$$
\begin{aligned}
 E_1&=H\cup\{(-2,0),(-2,2),(0,-2)\},\\
 E_2&=H\cup\{(-2,0),(0,2),(2,-2)\},\\
 F&=(H\setminus\{(-1,-1),(-2,1)\})\cup\{(2,0),(0,2),(-2,2),(2,1)\}.
\end{aligned}
$$
We use every 14-subset $C$ of each parent, $120+120+15$ choices with
duplication. The checker verifies that each palette is exactly
$O=\{1,3,4,7,9,12,13\}$ in squared lengths.

For any actual extra site $z$, there are two alternatives.

1. At least three sites of $C$ are at a common distance outside the
   old palette from $z$. This is a positive radius as $z\notin C$.
   Three distinct points on this circle are noncollinear; $z$ is their
   circumcenter.
2. Otherwise at most four sites of $C$ use the at most two new labels.
   Among the remaining at least ten, three are noncollinear: on a line
   at most eight sites are possible, by counting distances from an end.
   Thus $z$ has prescribed old distances to a noncollinear triple.

Generate candidates once per parent, using all noncollinear triples.
For a triple $a,b,c$ and squared labels $p,q,k\in O$, the two linear
equations obtained by subtracting the squared equation at $a$ are
$$
       (b-a)^{\mathsf T}
       \begin{pmatrix}2&1\\1&2\end{pmatrix} z
                       =g(b)-g(a)+p-q
$$
and its counterpart with $c,k$. The coefficient determinant is
nonzero precisely for noncollinear triples. Solve by Cramer's rule
and check $g(z-a)=p$ exactly. Also solve the two linear equations
with $p=q=k=0$ as a sentinel for the **circumcenter**, without then
requiring $g(z-a)=0$. All candidates have rational coordinates in
this frame, with no integrality hypothesis. The two alternatives cover
every actual site, even if a distance to one of the anchors occurs
more than once or several additional sites share a new value.

For parent $B$ we may already discard candidates with more than
$2+|B|-14$ distinct squared distances outside $O$ to $B$: removing
$|B|-14$ anchors erases at most that many values. This test counts even
a zero at an omitted parent site, which can likewise disappear. The
three lists go from $333,337,319$ candidates to $39,37,33$ respectively.
For each core remove just its own sites from the list and discard
candidates using more than two labels outside $O$ to that core.

## 3. Compatibility, similarity and counting

Traverse the resulting candidate list in increasing lexicographic
order. With $T$ the chosen extra sites, keep the union of all labels
outside $O$ from $T$ to $C$ and within $T$. On adding $z$ test its
entire core list **and** all its distances to $T$, retaining the branch
exactly when the union still has size at most two. Each valid subset
occurs on its increasing path; no failed prefix can be repaired.
Record every node with at least three extra sites, continuing below it
without any order cutoff. This tests only finite subsets, not repetitions.
Conversely every recorded node really has the core and distance
budget. At these nodes the exact rational coordinate denominators are
all verified to be one. The test is after compatibility: no candidate
was discarded merely for being off the lattice.

There are 14,603 distinct coordinate sets before similarities.
For each set take the lexicographic minimum of its sorted coordinate
lists after the six powers of $(x,y)\mapsto(-y,x+y)$ and their
compositions with $(x,y)\mapsto(y,x)$, each time translating its least
point to the origin. These are genuine isometries. Each set has minimum
distance one, so no scaling remains. Any congruence of two such sets
sends a unit vector to a unit vector. The six lattice unit directions
are one orbit of the rotations, and allowing reflections covers both
orientation signs.

Independently, the checker stamps every representative using each
ordered nearest pair $a,b$ and each choice of sign $\epsilon$. Take the
minimum sorted list over these choices of the triples
$$
 (g(p-a),g(p-b),\epsilon\,\operatorname{sgn}\det(b-a,p-a))
$$
over all its sites $p$. This is intrinsic for a normalized set:
the two distances determine the point up to reflection in the line
$ab$, and the side resolves the reflection (zero covers collinearity,
including $p=a,b$). Thus equal stamps are equivalent to congruence.
They separate all 1,325 representatives, and similarly the 81
lattice cores. The checker counts all unordered pairs of each
representative for the table. Canonicalizing all 19- and 20-subsets of
the sole 21-site set gives respectively 41 and 5 types, each found
among the listed representatives.

## Reproduction

Use Python 3.10 or newer, standard library, assertions enabled:

    python3 -IB verify.py
    python3 -IB verify.py --catalogue > classes.jsonl

Compare the first command with [replay.txt](replay.txt). The second
emits the representatives ordered by cardinality and then by canonical
coordinates, one ASCII JSON line per type, LF terminated. A line gives
the order, the coordinate list, and all pairs [squared length, count]
in increasing squared length. The SHA-256 of this catalogue is

    afcc9e1b89c0e582cdde2c78cef8f92b0a5b5faf0f96dc5818fa17b20f5d75f2

The transcript also lists per-parent extension counts (with marked
core), which need not be distinct unmarked sets.
