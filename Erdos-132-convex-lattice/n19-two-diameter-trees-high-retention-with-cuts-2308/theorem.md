# Two diameter trees with a cut: a high-retention obstruction

Let nineteen distinct planar sites have exactly two nontrivial
diameter components, both trees. All other sites are diameter
isolates. Assume at least nine **original** active sites (diameter
endpoints). Let
$$
  R_j=1+\text{number of edges in a longest path of tree }j,
  \qquad R_1\ge R_2,\quad R=R_1+R_2,\quad u=a-R ,
$$
where $a$ is the active count. Thus $R_j$ counts vertices, and
$u\ge0$. Normalize the second-largest distance to one. Assume
there is a **cut** (a unit pair of isolates) and that the diameter
$D$ and minimum distance $m$ satisfy
$$
                       m<w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** Suppose both trees have at least two edges and
$$
          R\ge10\qquad\text{or}\qquad R=9,\ u\ge1 .              \tag{1}
$$
Then either the unit distance or the minimum occurs on at most
nineteen unordered pairs. In particular two different distances
occur on at most nineteen unordered pairs each.

**Two separate corollaries under the same cut and strict-gap
assumptions.** The same conclusion holds for each of the following:

* $R_1=R_2=4$, $u\ge1$ (two possibly branched trees of graph
  diameter three);
* $R_2=2$ (one component is an edge), with (1).

These are not all retention-eight or retention-nine cases. In
particular we do not include $(R_1,R_2)=(5,3)$, $(6,2)$ or bare
paths with $R=9$. No claim is made about the weak gap. There is
no additional hull assumption. The argument counts the minimum,
not the third-largest distance, and uses no case theorem for
smaller hulls.

## 1. Original versus retained vertices

Put
$$
 d=\#\{j:R_j\ge3\},\qquad e=\#\{j:R_j=3\}.
$$
Thus $d$ counts components with at least two edges (not a
distance). In the stated ranges $e\le1$, and if $d=1$ then
$e=0$. There are $a-2$ diameter pairs and $a\le17$, so $D$
is rare. Suppose throughout that $\mu(1),\mu(m)\ge20$, with
$\mu$ denoting multiplicity on unordered pairs. Square brackets
around a condition denote its indicator.

Use [1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
on the **original** set. We recall how the count of repetitions
there is identified with $u$. Each active is strictly exposed
by a diameter disk at a mate. Cut endpoints are strictly exposed
by a unit disk at a cut partner. A cut crosses all diameters and
all disjoint unit pairs. Take the two chains of active sites
between the ends of a fixed cut, both ordered forwards around the
hull. Diameters give cells in these two lists, ordered
coordinatewise since disjoint diameters cross by strict diagonal
sum. Every index occurs. Each step advances one or both indices
by one. In a half-period there are two simultaneous steps: one
between components and one at the wrap interchanging the lists.
Indeed a simultaneous step starts a disjoint component while
a single step adds an edge with one shared endpoint. These are
the two **jumps**, each pairing two gaps between active sites.

A pivot is an active site of diameter degree at least two. Each
maximal run of like single steps lists the mates of a pivot. An
intermediate mate occurs only once, so it is a leaf. Setting
aside the intermediate mates leaves each pivot with two mates,
and hence each component becomes an induced path on its original
pivots plus two end leaves. For a component consisting of an
edge there is simply nothing to set aside. In each component a
longest path has exactly the pivots as internal vertices: the
retained path achieves this and no longer one is possible.
Thus the retained sizes are $R_j$, with **$R-4$ pivots** in
all. A pivot of degree $h$ gave $h-1$ consecutive single steps
in the original list, with $h-2$ repetitions. These count just
the intermediate leaves, so the straight-step defect of 1960
is exactly $u$. No site is removed from any multiplicity.

## 2. Uniform diameter scale

If $R_1\ge5$, select the terminal edges of its retained path
and one diameter in the other component. They are an induced
matching: in the long path there is at least one intervening
vertex, and the components are disjoint. Some two directions
modulo $\pi$ differ by at most $\pi/3$. Orient their diameter
vectors at that angle. Exchanging heads preserves the sum vector
of norm at least $\sqrt3D$ and gives two lengths at most one.
Thus $D\le2/\sqrt3$.

Otherwise $R_1=R_2=4$. Take the four disjoint terminal edges,
two in each tree. In cyclic order of their directions modulo
$\pi$, at least two successive gaps are between components.
For an angular gap $x$ orient the vectors at that angle. The
unchanged sum vector has length $2D\cos(x/2)$. Between components
both exchanged lengths are at most one; within a component at
most one exchanged length can be $D$, by acyclicity. If
$D\ge2/\sqrt3$, the between-component gaps are therefore at least
$\pi/3$, and every other gap is strictly greater than $\pi/6$:
$$
 \cos(x/2)\le(1+1/D)/2\le\cos^2(\pi/12)<\cos(\pi/12).
$$
The gaps would sum to more than $\pi$. This gives in all cases
$$
                         D\le2/\sqrt3<1.16.                    \tag{2}
$$

## 3. Unit and minimum budgets

Among isolates write $B$ for the sites with a unit partner,
$C\subseteq B$ for the cut endpoints, $E=B\setminus C$, and
$I$ for the unsupported sites. Put
$$
 i=|I|,\qquad b=|B|=19-R-u-i,\qquad c=|C|.
$$
These count all such sites, including hull vertices. A support
is a unit partner. Each site of $E$ has one or two supports, all
active, by the local degree bound of
[1030](../second-distance-local-degree2-1030/README.md)
(the cut supplies at least two isolates). Let $j$ count those
with two supports. Let $r\in\{1,2\}$ count jumps containing
cuts. Each cut joins the two gaps of just one jump by 1960,
and $c\ge2r$.

The original-set counts of 1960 give at most
$a-d-u-2r=R-d-2r$ active units, at most $4r$ active-to-cut-site
units (the first and last contacts on each shore), and at most
$c-r$ cuts. Every active unit is included, even if incident to
an intermediate leaf. Thus
$$
 20\le\mu(1)\le(R-d-2r)+4r+(c-r)+(b-c+j),
 \qquad 1+u+i+d-r\le j\le b-c .
$$
In particular
$$
 2(u+i)\le18-R-d-c+r\le17-R-d.                               \tag{3}
$$
Throughout the indicated ranges $i\le3$ and $2\le b\le10$.

Let $\varepsilon$ count minimum pairs in $A$, the full active set.
The local pair estimates of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply to a forest with $D<5/4$ before imposing sibling separation:
only leaves at a common pivot can be at distance at most $w$.
They use Ptolemy or projection for sites without a common mate,
and a three-edge path if a pair with a common mate includes
a nonleaf. Thus minimum pairs in $A$ join leaf siblings, and only
consecutive leaves at any one pivot can be minimum, by chord
increase on their short arc. Here all mate rays at a pivot
lie in a sector of width at most $\pi/3$, since the pivot is
strictly extreme and every chord has length at most $D$.

For a component with $R_j\ge4$, its two endpoint pivots are
distinct and both have leaves. Its leaf count is two plus its
number of omitted leaves, so subtracting at least two nonempty
lists bounds the sibling minimum count by its omitted count.
For $R_j=3$ the leaves all have one pivot, costing at most
one more than the omitted count. For $R_j=2$ there is no
sibling pair. Consequently
$$
                         \varepsilon\le u+e .                \tag{4}
$$

Apply case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
to the full set: there are two nontrivial components, (2) holds
and $m<w$ by assumption.

* The $q$ minimum pairs between $A$ and $B$ form a matching.
  Every support of a matched site in $B$ must be a diameter
  mate of its matching active. A cut site has an inactive
  support, so $q\le b-c$. Write $v=b-c-q$ for the number of
  unmatched sites of $E$. At least $j-v$ doubles are matched;
  their matching actives are distinct pivots. Therefore
  $$
                             j-v\le R-4 .                    \tag{5}
  $$
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. Since $2\le b\le10$, it has at most
  $b-1$ edges.
* The number of minimum pairs between $I$ and its complement
  is at most $3i-\tau$, with $\tau$ the minimum vertex-cover
  size inside $I$ for that distance. On at most three vertices
  the internal edge count minus $\tau$ is at most $[i=3]$
  (only a triangle can give positive difference).

Adding these bounds and (4) gives
$$
 20\le\mu(m)
 \le u+e+(b-c-v)+(b-1)+3i+[i=3],
$$
or
$$
                  2R+u+c+v\le17+i+e+[i=3].                    \tag{6}
$$
The terms $u,c,v$ on the left are nonnegative, with $c\ge2$.
This is the obstruction; even at equality it preserves information
on actual matched doubles through (5).

## 4. The thresholds

**Two multi-edge components.** Here $d=2$. For $R\ge10$,
(3) gives $i\le2$, so the right side of (6) is at most
$17+2+1=20$, whereas the left side is at least 22.
For $R=9,\ u\ge1$, (3) again gives $i\le2$, and the left side
of (6) is at least 21. This proves the main theorem, including
the possible single $R_j=3$ component without needing an equality
analysis of its sibling pair.

**Two retained four-vertex paths.** Here $R=8,\ d=2,\ e=0$,
$u\ge1$ and $i\le2$ by (3). Both sides of (6) must equal 19,
so $u=1,c=2,v=0,i=2$ and $r=1$. The unit budget requires
$j\ge1+1+2+2-1=5$. But every double is then matched, and (5)
gives $j\le4$. This proves the first corollary.

**One edge component.** Here $d=1$ and $e=0$.
For $R\ge10$ we have $i\le3$ by (3); the right side of (6)
is at most 21 while the left side is at least 22. For $R=9$
and $u\ge1$ we have $i\le2$; the bounds become 19 and 21,
respectively. This proves the second corollary. $\square$

## Reproduction

The proof is analytic. The optional [diagnostic](verify.py)
enumerates all allowed $(R_1,R_2,u)$, then all unsupported counts,
occupied-jump counts, cut-site counts and double counts in range.
For each unit-budget survivor it enumerates $q$ and grants the
largest permitted internal minimum counts. The [replay](replay.txt)
has 158 size triples in the main case, 9 in the two-four case
and 44 in the edge case. Two integer rows survive the relaxed
budgets, both in the first corollary and both failing (5).
The rows need not be geometrically realizable.

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions.
This diagnostic is not formal proof-assistant verification.
Linked inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
