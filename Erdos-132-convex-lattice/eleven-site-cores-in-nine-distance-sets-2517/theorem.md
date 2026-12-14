# Eleven-site cores in planar sets with at most nine distances

For a finite set of distinct planar points, let a $(t,k)$-core mean any
$t$ of its sites determining at most $k$ positive distances. Count
distances on **unordered** pairs; a distance is rare when its count is
at most the order of the full set.

**Theorem (computer-assisted; core counts imported below).** Let $n\ge18$
and let the full set realize $d\le9$ positive distances. Among such sets
containing an $(11,6)$-core there are exactly 392 similarity types
(reflections allowed), distributed as follows:

| order | $d=8$, four rare | $d=9$, five rare | total | also have a $(14,7)$-core |
|---:|---:|---:|---:|---:|
|18|5|326|331|294|
|19|1|53|54|54|
|20|0|6|6|6|
|21|0|1|1|1|

All other cases are empty. All types are triangular-lattice subsets,
after a similarity. With shortest distance one, the rich squared lengths
are $1,3,4,7$ in every case. The eight squared lengths
$1,3,4,7,9,12,13,16$ always occur; a ninth is 19 except in two types
of order 18 where it is 21.

**Core equivalence.** For $n\ge19,d\le9$, having an $(11,6)$-core is
equivalent to having a $(14,7)$-core. This concerns **existence**,
not inclusion of a specified eleven points in a suitable fourteen.
The inclusion assertion can fail at nineteen points. At eighteen points
the $(11,6)$ condition admits 37 further classes, so even equivalence of
existence fails.

**Cover consequence.** For $n\ge18,d=9$ with fewer than five rare
distances, the graph of **any three** distinct distances has vertex-cover
number at least $n-10$. Indeed a smaller cover would leave at least eleven
points avoiding those three lengths, contrary to the theorem. In particular
the bound is nine in a hypothetical nineteen-site nine-distance failure
of the Erdős–Pach two-rare-distance assertion. There is no assumption about
which distances are omitted or which sites meet diameter pairs.
This does not settle the unrestricted nineteen-site question.

**Inputs and context.** We rely on the computer-assisted counts of
[Amit–Claude v3, Theorem 28][ac], not on an independently checked proof
of those counts. The converse in the core equivalence uses [2513][p].
Compare the earlier [seventeen-site eight-distance eleven-core argument][a],
[nineteen-site regular-grid test][b], and the
[diameter-inactive thirteen-core test][c]. The point of the present
test is that the old contacts of a new point can be collinear, and a
full four new distances must sometimes be allowed. The finite extension
and unmarked similarity computations below do not invoke those earlier
tests.

[ac]: https://hexagonmath.org/pdf/2610.00534v3#page=17
[p]: https://github.com/blakestone-x/math/blob/04c602f89f0ecbe3a2d1500664225cfc2d927d38/Erdos-132-convex-lattice/fourteen-site-cores-in-nine-distance-sets-2513/theorem.md
[a]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n17-eleven-point-core/README.md
[b]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n19-nine-circle11-1018/theorem.md
[c]: https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/n19-nine-h6-core13-1027/README.md

## 1. Generating all cores by matching the exact counts

[Theorem 28][ac] gives exactly four five-distance and 64 six-distance
types of eleven sites, with none below five. We explicitly generate
that many distinct examples, so need not import separate coordinate
data or assume a priori that every type fits a chosen parent.

**Lattice types.** Use coordinates $(x,y)$ for
$x+y\exp(\pi i/3)$ with squared norm $g=x^2+xy+y^2$. Take the integer
points $H$ with $g\in\{0,1,3\}$, necessarily $|x|,|y|\le2$ since
$g\ge3\max(x^2,y^2)/4$. Use the three parents of [Amit–Claude §§1,8][ac]:
$$
\begin{aligned}
 E_1&=H\cup\{(-2,0),(-2,2),(0,-2)\},\\
 E_2&=H\cup\{(-2,0),(0,2),(2,-2)\},\\
 F&=(H\setminus\{(-1,-1),(-2,1)\})\cup\{(2,0),(0,2),(-2,2),(2,1)\}.
\end{aligned}
$$
Take all eleven-subsets of each and retain those with at most six
distances. The exact similarity check of §5 gives three types with
squared palette $1,3,4,7,9$, seventeen with that list and 12,
and thirty-two with that list and 13.

**Polygon types.** Use the following regular $N$-gons of circumradius one.
Missing vertices are indexed modulo $N$. A center, if specified, is added
after deleting vertices.

| $N$ | add center | missing vertices | types | old distance count |
|---:|:---:|:---|---:|---:|
|10|yes|none|1|6|
|11|no|none|1|5|
|11|yes|0|1|6|
|12|no|0|1|6|
|12|yes|$0,j$ for $1\le j\le6$|6|6|
|13|no|$0,j$ for $1\le j\le6$|6|6|

More than half the vertices remain, so all chord lengths occur by
translating index sets. The center radius is an old chord just when
$6\mid N$. The circle of at least ten sites is unique: two such
circles would share at least nine sites. The angles of retained vertices
have all $N$ differences modulo a turn, determining $N$. Any congruence
of the normalized circles mapping one retained set to the other acts
dihedrally on the full polygon since it maps at least one vertex to
another. This distinguishes the indicated deletion separations.
These sixteen examples are not similar to lattice sets: the ratio of
step-two and step-one squared chords is $2+2\cos(2\pi/N)$, irrational
since $2\cos(2\pi/N)$ is an algebraic integer strictly between 1 and 2.
Thus the combined counts are $3+1=4$ and $49+15=64$, as required.

## 2. Common extension rule

For a fixed core $T$ let $O$ denote its old **squared** distances and
put $b=9-|O|\in\{3,4\}$. Enumerate finite candidate sites as below.
For each candidate $z\notin T$ form the set $E_z$ of squared lengths to
$T$ outside $O$. The precise budget at a chosen subset $V$ of candidates
is
$$
 \left|\bigcup_{z\in V} E_z \ \cup\
       \big(\{|x-y|^2:x,y\in V,\ x\ne y\}\setminus O\big)\right|\le b .
$$
Traverse by adding candidates in increasing order in a fixed sorted
list, retaining the union and pruning only if its size exceeds $b$.
Every feasible subset has its entire increasing path; every retained
subset is a realization when the candidate coordinates are exact.
No length is assumed to be the minimum or the maximum, and the
recursion continues without a population cap.

## 3. Polygon extensions

Put $\zeta=\exp(\pi i/N)$, $c_j=\zeta^j+\zeta^{-j}$, and represent
vertex $j$ by $\zeta^{2j}$. A noncentral extra site must have two
equal distances to the at least ten retained vertices. Every perpendicular
bisector of a vertex pair is a line of direction $k\pi/N$, also for an
antipodal pair. Thus the site has the form $x\zeta^k$ with $x\ne0$
real, $0\le k<N$. The squared lengths to retained vertices are
$1+x^2-c_{2j-k}x$. The distinct coefficients number at least $b+2$:
each involves at most two vertices, and for $b=4$ there are eleven.
Among any $b+2$ coefficients at least two give old lengths, necessarily
distinct. Use the first $b+2$ in polynomial-vector order; for every
pair $u,v$ and ordered pair $r,s$ of different old squared values, take
$$
                    x=(r-s)/(v-u).
$$
The checker verifies the first equality and label budget after clearing
the nonzero denominator squared, including $x^2$ for a center anchor.
It also supplies the center as a separate candidate. Remove all original
points, including the center when present, and apply §2.

Both coordinates $(z,\overline z)$ are kept, with squared norm their
product. Arithmetic uses rational remainders modulo $\Phi_{2N}$, the
minimal polynomial of $\zeta$. At $N=10,12$ these are respectively
$1-X^2+X^4-X^6+X^8$ and $1-X^4+X^8$; at $N=11,13$ they are
$\sum_{j=0}^{N-1}(-X)^j$. Inversion solves the multiplication system
in the power basis and checks the inverse. Both signs of $x$ are
allowed. At most six extra points are compatible in any row, so no
polygon case reaches eighteen sites.

## 4. Lattice extensions with two old contacts

If three core sites have equal new squared distance from a candidate
$z$, those sites are noncollinear on a positive-radius circle. Include
all circumcenters of noncollinear triples. For $a,b',c\in T$, use the
two subtracted equations
$$
 (b'-a)^{\mathsf T}\begin{pmatrix}2&1\\1&2\end{pmatrix}z
                          =g(b')-g(a)
$$
and its counterpart with $c$ replacing $b'$, solving by Cramer's rule.
Otherwise at least $11-2b\ge3$ core sites are at old distances, but
they need not include a noncollinear triple. Use every **pair** of
anchors $a,a+(u,v)$ and every $r,s\in O$, with repetitions allowed.
Set $L=g(u,v)>0$ and
$$
 x=\frac{r-s+L}{2L},\quad Z=a+x(u,v),\qquad h=\frac{r/L-x^2}{3}.
$$
The full intersection of the two prescribed circles consists of
$$
              Z+e\,(-u-2v,2u+v),\qquad e=\pm\sqrt h
$$
when $h\ge0$ and is empty otherwise. Indeed the displayed offset
direction is perpendicular to $(u,v)$ with squared length $3L$.
Tangency is allowed. If $h$ is a rational square, detected by integer
square roots of its reduced numerator and denominator, keep both
solutions, with duplicates removed.

For the irrational case a fixed sign gives squared lengths to $p\in T$
of the form
$$
   g(Z-p)+3hL+3e\big((p_1-a_1)v-(p_2-a_2)u\big).
$$
Equality of these values is exactly equality of ordered pairs consisting
of the rational part and the coefficient of $3e$; an old label $r$
has pair $(r,0)$. This works identically for either sign. The checker
asserts that **every** such nonsquare pair assignment already uses
too many values outside $O$. Thus no irrational candidate is dropped
without this individual test.

Remove old sites and recompute the full anchor budget on rational
candidates. Between 19 and 29 distinct candidates remain per core.
All distances, including candidate-to-candidate distances in §2, use
exact fractions. Only after obtaining an admissible node of order at
least 18 does the checker verify that every coordinate is integral.

## 5. Unmarking, an independent key, and the two directions

For the initial lattice cores and the final sets take the minimum
sorted coordinate list over the twelve transformations generated by
$(x,y)\mapsto(-y,x+y)$ and $(x,y)\mapsto(y,x)$, translating the
lexicographically first point to zero in each image. These are isometries.
Each set has shortest distance one, verified by the palettes, so scale
is fixed and the images of unit vectors must lie among the six lattice
unit directions. This accounts for rotations and reflections.

The checker verifies the resulting representatives have pairwise
distinct intrinsic signatures as well. Take every ordered pair of
sites at distance one and both choices of a global sign. For every
site record its two squared distances to the pair and the signed side
of the directed line (zero allowed). Take the minimum sorted such
list. This is invariant and complete, since two distances and a side
locate each point in the frame of a unit pair.

The lattice search yields respectively $36413,12656,2462,201$ marked
placements at orders $18,19,20,21$, none larger. A placement means a
chosen subset of extra sites relative to one fixed representative per
core type, before factoring by symmetries or alternative choices of
core. At orders 18 and 19 respectively 1286 and 18 such placements
have no compatible triple of extra sites enlarging that **same** core
to fourteen points with at most seven distances. The checker tests
each triple by the same union as §2 with budget $7-|O|$. In particular
a specified core need not extend at order 19.

After removing the marking the checker counts actual pair multiplicities
in every representative and tests for a $(14,7)$-core among **all**
fourteen-subsets, giving the table. Thus the intersection of the
$(11,6)$ and $(14,7)$ families has sizes $294,54,6,1$ at these orders.
By [2513][p] under the same $d\le9$ bound those are the **entire**
$(14,7)$ family sizes at these orders, with neither family continuing
past 21. The intersection therefore proves containment in one direction,
and the last two columns of the table prove the other for $n\ge19$
and the exact difference of 37 at $n=18$.

## Reproduction

Use Python 3.10 or newer, standard library, assertions enabled:

    python3 -IB verify.py
    python3 -IB verify.py --catalogue > classes.jsonl

The first command reproduces [replay.txt](replay.txt). Its first rows
list polygon order, center flag, missing indices, palette size, candidate
count and the counts by number of added sites. The second emits all
392 unmarked types ordered by size then coordinates, in ASCII JSON lines
listing order, coordinates, and sorted pairs of squared lengths and
multiplicities. The LF-terminated output has SHA-256

    5a2cd82b1c65ad6d9f69fcde6c4f4133d396a21a42ba3f176b543ef4209f0531
