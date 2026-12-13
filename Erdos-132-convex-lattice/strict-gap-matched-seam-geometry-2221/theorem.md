# A common seam span and matched shifts in the strict nonagon gap

This is a geometric filtering theorem, not a full rarity theorem.
We first prove a scale and a single-label estimate. The resulting
constraints on **which** minimum edges can coexist are described
in §§3–4. A [separate mixed minimum theorem](mixed.md) has more
general hypotheses and no nine-distance requirement.

## 1. Setting, centers and scale

Suppose nineteen distinct planar points determine exactly nine
distances, have exactly nine strict convex-hull vertices, and form
a counterexample to Erdős–Pach #132: fewer than two distinct
distances occur on at most nineteen unordered pairs each. Suppose
their diameter graph is a forest with **two** nontrivial components.
Normalize the largest and second-largest lengths to $D>1$ and $1$.
Put
$$
 p=D^2-1,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad m=\text{minimum}.
$$
Throughout assume the **strict gap** $m<w$. The diameter is rare by
the forest assumption, so every other realized distance occurs on
at least twenty pairs.

Use $A,B,I$ as in [mixed.md](mixed.md): the active sites (endpoints
of diameters), inactive sites with a unit partner, and inactive sites
without one, respectively. Use lower-case letters for cardinalities.
A mark is a unit pair of strict hull vertices. A center is a hull
vertex at unit distance from some **nonvertex** (a site other than
the nine strict vertices). Since an inactive site has no distance
above one and no nonvertex can be farthest from any site, centers
are active. A double has two unit supports; contact always refers
to an actual site, not a formal intersection of circles.

We use the following common inputs, which do **not** require the
weak gap: by the [1589 roll-up](../../notes/Fathom-proof-batch-2026-12-12-1589utc.md)
and [1857](../n19-h9-seven-marks-weak-gap-excluded-1857/theorem.md)
there are exactly seven centers. By
[1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md)
$a\in\{8,9\}$, and by
[1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md)
and [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md)
there are at most seven marks. At most one hull vertex $T$ is
inactive, so no two inactive sites are a unit pair. Each has at
most two active unit partners by
[1030](../second-distance-local-degree2-1030/README.md).
If $i_*$ of the ten nonvertices have no unit contact, at most
$7+2(10-i_*)$ pairs are unit. Thus
$$
         i_*\le3,\qquad i=i_*+[T\text{ exists and is in }I].       \tag{1}
$$

In each diameter fan delete its strictly intermediate mates in the
cyclic order about the pivot. Write $H$ for the number deleted and
$A'$ for the survivors. These are leaf deletions giving two paths
with extreme mates preserved, by
[1964 §§1,3](../diameter-matching-support-budget-1964/theorem.md).
The unit disks at deleted sites contain the intersection of the
surviving disks strictly: the two extreme mates on the pivot's
radius-$D$ circle belong to a unit disk centered at any point of
the intersection, so the intervening short arc is interior except
possibly at the ends. In particular the seven centers survive, so
$H\le a-7$. One of the paths has order at least four.

Call consecutive diameter mates which are both leaves a **sibling
pair**, using the original fan and its short arc. Write $f$ for
the total number of such pairs. In a component reducing to a path
of order at least four each pivot has a nonleaf mate at an extreme,
so its leaf-leaf adjacencies are at most its deletions. A component
reducing to a path of order three is a star, and contributes one
more than its deletions. A single edge contributes zero. Hence
$$
                       f\le H+1\le a-6 .                          \tag{2}
$$
By the local pairwise argument in
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
**before** imposing its extra sibling-separation hypothesis, for
$D<5/4$ every active separation exceeds $w$ except possibly between
leaves of the same pivot. In particular active minimum pairs must
be sibling pairs: a skipped mate would produce a shorter chord.

**Scale.** There are $a-2$ diameters. Arrange their unoriented
directions on a circle of length $\pi$. Two disjoint diameters
whose smaller line angle is $\omega$ can be oriented at angle
$\omega$ and have heads exchanged; the norm of their vector sum is
$2D\cos(\omega/2)$. The sum of exchanged lengths is at most two
between components and at most $D+1$ within one component (two
extra diameters would form a cycle). Thus each successive
cross-component gap is at least $2c$ and each gap between
disjoint same-component edges at least $2d$, where
$$
          c=\arccos(1/D),\qquad d=\arccos((1+1/D)/2).
$$
For intersecting edges sharing a site the smaller angle is the fan
angle, at least $m/D$, since the opposite side is at least $m$
and the fan angle is at most $\pi/3$. These arguments also show
the directions are distinct.

There are at least two cross-component gaps. If there are at least
four then $8c\le\pi$, giving $D<1.16$. Otherwise there are exactly
two and each component is contiguous in this order. The component
containing a four-vertex path is not a star. Within its block there
are two disjoint edges at most two steps apart: otherwise every
three successive edges meet pairwise, hence share a common pivot
in a forest, and these pivots agree by overlap of two edges.
So $4c+2d\le\pi$ and $D<1.2$. The last comparison follows because
at $D=1.2$ we have $c>.585,d>.411$. Now every remaining gap is at
least $m/D$: $2d\ge2\sqrt{\sigma/D}>m/D$ by
$m<w<2\sigma/\sqrt3$. The two cross gaps and the interval between
the selected disjoint edges consume at most four of the $a-2$
gaps, so
$$
                     4c+2d+2m/D\le\pi
$$
in the two-cross-gap case. At $D\ge1.16$ we have $c>.531,d>.373$,
so $2m/D<.272$; this gives both $m<.165$ and $m<\sigma$.
It follows that **one of (a),(b) in mixed.md always applies**.

With four disjoint diameters (an ordinary matching) we have
$4c+4d\le\pi$, since at least two of their four cyclic gaps
are cross-component if both components are represented. If all
four lie in one component, replace any one by an edge in the
other component. Thus $D<1.12$ since there $c>.466,d>.327$.
In particular, setting $L=8$ if a matching of four exists and
$L=6$ otherwise, when $m\ge\sigma$ we have
$$
                       (L-1)m<1,\qquad Lm<D.                     \tag{3}
$$
Use $m<w<.181$ and $D\le1.16$ for $L=6$, $m<w<.14$ and $D<1.12$
for $L=8$, and $m/D<2(1-1/D)/\sqrt3$ for the second comparison.

## 2. The closed band has only one length

**Theorem.** Under the assumptions of §1, if $m\ge\sigma$ the only
realized distance in $(0,w]$ is $m$.

Indeed we have $D\le1.16$ and $w<1.155m$. Edges of length at most
$w$ on the inactive sites form a straight-line planar graph.
There is no intervening site on an edge since $w<2m$, and crossing
edges would give a convex quadrilateral with both diagonals below
$\sqrt2m$, impossible at an interior angle at least $90^\circ$.
Each $B$ site is exposed against the inactive sites by any of its
unit supports; $T$, if present and in $I$, is also strictly extreme.
Thus the number of such edges is at most
$$
        3(19-a)-3-b-[T\text{ exists and is in }I]
                         =2(19-a)-3+i_* .
$$
This is the planar triangulation bound with the indicated lower
bound on hull size. One may perturb slightly to general position
preserving all strict extreme sites and the plane drawing, since
no edge passes through a third site.

There are at most $f$ active pairs in the band. Indeed the pairwise
test of §1 applies, and two fan steps would span a chord at least
$2m\sqrt{1-m^2/(4D^2)}>w$. At each pivot with leaf mates retain
just one of its leaves for the next count. The other leaves number
at most $f$: in the fan any nonleaf mates are extremes, leaving a
single leaf block. Isolated diameter edges need no deletions.
The closed-threshold comparison in [mixed.md §2](mixed.md) now
gives at most $19-a$ active-inactive pairs within $w$ using retained
active sites: any conflict would require two leaves with the same
mate by the pairwise test. Each omitted leaf adds at most two.
The total number of pairs at distances in $(0,w]$ is therefore at most
$$
                 3(19-a)-3+i_*+3f\le39
$$
by (1)–(2). Two distinct labels there would require forty pairs.

## 3. Matched shifts

Continue with $m\ge\sigma$. Call a pair of consecutive mates on
the **reduced** fan a seam. It is occupied if a site in $B$ has
both of those supports. A reduced pivot has just two mates left.
Its seam has span below one: a diameter from the other component
crosses both arms, leaving the two mates strictly on the same
side. A unit between them would force both cross diagonals with
this disjoint diameter to be diameters by strict diagonal sum,
contrary to the component split. A diameter between them would
form a triangle.

For an occupied seam of span $z$ its selected site is at distance
$$
                   F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
$$
from the pivot. Indeed the other intersection would be more than
$D$ away. Since $F$ increases strictly up to $F(1)=w$, §2 shows
that all occupied seams have **one common span** $z$ and that their
sites are matched to their respective pivots at $m$. In particular
when an occupied seam includes a nonleaf or spans more than one
original fan step, $z>m$ by §1 and the strict chord ordering; no
occupied seam can then be an active minimum edge.

More generally suppose $P\in A$ is matched at $m$ to $X\in B$
supported at $U$. By part 1 of [mixed.md](mixed.md) we have $PU=D$.
The unsigned tilt between $UP$ and $UX$ is the same for all such
matches:
$$
       t=\arccos((D^2+1-m^2)/(2D)),\qquad
       0\le2t<\alpha_m:=2\arcsin(m/(2D)).
$$
The strict inequality is equivalent by squaring to
$p-m^2>\sqrt3m$. If an occupied seam exists, the circle intersection
there gives
$$
             t=\arcsin(z/2)-\arcsin(z/(2D)).                     \tag{4}
$$
Here the two angles are measured at a seam support from the common
perpendicular direction to the chord. The right side increases
strictly in $z$ on $(0,1)$.

Now suppose a sibling pair $P,Q$ is a minimum pair, both leaves
matched to $B$ sites $X,Y$. Both sites are supported on the circle
of the unique mate $U$. Their angular separation must be at least
$\lambda_m=2\arcsin(m/2)>\alpha_m$. Since $2t<\alpha_m$, the
only possibility is outward tilts on both sides of the sibling
gap; the separation is $\alpha_m+2t$ (no wrap, since this is less
than $2\alpha_m$). Thus three successive sibling leaves spanning
two minimum steps cannot all be matched to $B$. Moreover $XY=m$
would force $2t=\lambda_m-\alpha_m$, and hence by (4) **every**
occupied seam would have span $m$. This last implication needs
no assertion that a seam must exist.

## 4. A noncontact test from a marked hinge

Suppose some diameter edge $UV$ has original degrees two at both
ends, with other mates $P,Q$ respectively. If $PQ=1$, call this
a marked hinge. Its two seam spans $x=PV,y=UQ$ satisfy
$$
 p=2xy\cos((\alpha_x+\alpha_y)/2),\qquad
                  \alpha_s=2\arcsin(s/(2D)).
$$
Indeed the disjoint diameters $PU,VQ$ cross, so in coordinates
$V=(0,0),U=(D,0)$ we can use
$P=D(1-\cos\alpha_x,\sin\alpha_x)$ and
$Q=D(\cos\alpha_y,\sin\alpha_y)$ up to reflection; expand $PQ^2$.
The expression increases strictly in either angle on $(0,\pi/3)$,
since the derivative with respect to $\alpha_x$ has the sign of
$\cos(\alpha_x+\alpha_y/2)$, and conversely.

If there is a marked hinge with both seams occupied, then
$z\ge\sqrt{p/2}$. Further, **every** marked hinge with one seam
occupied has both spans equal to $z$, by comparison to the first
hinge and strict increase. This does not assert the other seam is
occupied.

For any pair $P',Q'$ at this same span $z$, matched to $B$ sites
$X,Y$ with a common support $U'$, the latter two sites cannot be
at minimum distance. In fact $U'P'=U'Q'=D$. The chord between the
unit projections of $P',Q'$ about $U'$ is $z/D$. Each actual match
lies at most $t$ from its projection by the chord-arc inequality.
Equation (4) and the derivative bound for arcsine up to $1/2$
therefore give
$$
 XY\ge z/D-2t
   \ge z(1-2\sigma/\sqrt3)/D
   >.70z\ge .70\sqrt{p/2}>m .
$$
Use $D\le1.16,\ p>m^2+\sqrt3m,\ m<.181$.
All four statements are necessary conditions; they make no claim
that a profile passing these tests can be realized.

## Reproduction

Run `python3 -IB verify.py | cmp - replay.txt` in this directory.
The checker reproduces rational guards (using
$3.1415<\pi<3.1416$, alternating Taylor bounds and integer square
roots) and independent rational tests of the hinge and chord
identities. These checks supplement the proofs; there is no
enumeration of nonagons in this note.
