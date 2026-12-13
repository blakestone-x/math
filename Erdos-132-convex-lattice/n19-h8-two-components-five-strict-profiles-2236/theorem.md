# Five two-component diameter forests on an octagon: the strict minimum gap

**Theorem.** Let nineteen distinct planar points have exactly
eight strict convex-hull vertices and exactly nine distances.
Suppose the diameter graph, apart from isolates, is one of

* a six-vertex tree with degrees $3,2,2,1,1,1$ and a disjoint edge
  (either of the two trees with those degrees);
* a five-vertex path and a three-vertex path;
* a six-vertex path and a disjoint edge;
* two four-vertex paths.

Normalize the two largest lengths to $D>1$ and $1$. If the
minimum $m$ satisfies
$$
           m<w:=\sqrt{D^2-1/4}-\sqrt3/2,
$$
then two distinct realized lengths each occur on at most nineteen
unordered pairs.

This is a computer-assisted result. It does not assume a solution
of the other octagon cases or claim the weak gap $m\ge w$.
We give the changes to the distance-chart argument of
[2229](../n19-h9-two-components-eight-active-strict-2229/theorem.md)
explicitly. In particular there is **no** seven-center hypothesis,
and the new four-site unsupported layer needs a different argument.

## 1. Scale and incidence

Assume the contrary. The diameter occurs six times, so every
other label occurs at least twenty times. The eight diameter
endpoints are all the strict vertices, since a diameter endpoint
is exposed by the disk centered at a mate. Call these eight
sites $A$, and the remaining eleven inactive. Call a unit pair
in $A$ a mark. There are $e\ge4$ marks by
[1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md).
No pair of inactive sites is a unit pair: they are not strict
vertices and such a pair would be farthest from either endpoint.
Each inactive site has at most two unit supports by
[1030](../second-distance-local-degree2-1030/README.md). Let $B$
be those with at least one support, $I$ the rest, $i=|I|$,
$b=|B|=11-i$, and $j$ the number with two supports (doubles).
Hence
$$
                 e+b+j\ge20,\qquad 9-e+i\le j\le11-i.          \tag{1}
$$

Write $p=D^2-1,\ \sigma=D-1$. As in (1) of 2229 the eight
squared lengths through one ascend by factors at most four,
by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Thus $m\ge1/128$ and $p>m^2+\sqrt3m>1/75$.

At a pivot delete strictly intermediate diameter mates from the
cyclic list to form the retained active list $W$. This removes
only leaves, preserving both fan extremes, by
[1964 §§1,3](../diameter-matching-support-budget-1964/theorem.md).
Here $|W|\ge7$ since at most one pivot has degree three. The two
reduced paths include one of order at least four. Call original
consecutive mates that are both leaves a sibling pair. Their
total number $f$ is at most one: for the six-site tree there is
at most one adjacency of leaves at the branch vertex and none at
the degree-two vertices; for the path profiles only the
three-site path contributes.

We use [2221](../strict-gap-matched-seam-geometry-2221/theorem.md)
for local arguments only, not as an assertion about this hull size.

* Its scale proof (§1) uses six diameter edges, two components and
  a four-vertex subpath here. Indeed, setting
  $c=\arccos(1/D), d=\arccos((1+1/D)/2)$, cross-component
  projective gaps are at least $2c$ and disjoint within-component
  pairs have projective separation at least $2d$ by exchanging
  heads. Four cross gaps give $8c\le\pi$. Otherwise the two blocks
  have a disjoint same-block pair at most two steps apart (else
  every successive triple shares a common pivot in a tree, making
  both blocks stars). So $4c+2d\le\pi$ and $D<1.2$; the at least
  two remaining gaps are each at least $m/D$, including those
  from adjacent arms. Exactly as in 2221, $D\ge1.16$ would then
  force $m<\min(\sigma,.165)$. A matching of four gives
  $4c+4d\le\pi$ and $D<1.12$. Thus
  [the mixed theorem](../strict-gap-matched-seam-geometry-2221/mixed.md)
  always applies. For $m\ge\sigma$, $D\le1.16$ and
  $$
                       (L-1)m<1,\qquad Lm<D,                   \tag{2}
  $$
  with $L=8$ for a matching of four, $L=6$ otherwise.
* By the local active comparison in
  [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
  before any extra sibling hypothesis (as in 2221 §1), $D<5/4$
  implies only leaves at the same pivot can be within $w$ among
  active pairs. Thus active minima are sibling pairs.
* The intersection of unit disks at $W$ has all the retained
  circles on positive arcs, in cyclic order. Indeed each retained
  vertex has a retained mate of retained degree one or two;
  $D(D-1)<1$ and there are eleven inactive sites in the intersection.
  These are just the hypotheses in the positive-arc argument of
  2229 §2. The removed disk, if any, is strict there by the
  short-arc test at the pivot. Hence doubles occupy distinct
  consecutive gaps of $W$. For a gap with a common diameter mate
  $P$ (a seam) the span $z$ is below one, since a diameter from
  the other component crosses both arms, ruling out a unit span
  by strict diagonal sum. If occupied by a double $X$, then
  $$
             PX=F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w .       \tag{3}
  $$
  The other circle intersection would be too far from $P$.

## 2. Diameter and double masks

The verifier enumerates the eight active letters in cyclic order.
It chooses all increasing lists of six chords meeting pairwise
(crossing or sharing an end), covering all eight letters and
forming two components. These are forests. It takes the least
list under the sixteen cyclic and reversing permutations and
retains the profiles above: on ordering components by decreasing
size and then decreasing number of nonleaves, the first must
have at least three nonleaves or the second at least two. For
size six and three nonleaves, the nonleaves form a path with
the extra leaf at its end or its middle, giving the two stated
trees. The five diameter lists are, with $xy$ denoting a chord,

    03 04 05 15 16 27
    03 04 05 15 26 37
    03 04 14 15 26 27
    03 04 14 15 26 37
    03 04 15 16 26 37

Try every list of at least four marks consistent with strict
diagonal sums: disjoint noncrossing diameter and mark force both
diagonals to be diameters, and two disjoint noncrossing marks
force at least one diameter diagonal. The same comparison justifies
the diameter crossing test. All 152 mark lists have $e\le7$
(checked by assertion). Thus (1) gives $i\le4$. Take every
subset $J$ of the gaps of $W$ for the occupied doubles and every
$i$ satisfying (1). No condition on which retained letters have
unit contacts is imposed.

### The coupled scale

Whenever $m\ge\sigma$, the only label in $(0,w]$ is $m$.
Indeed $w<1.155m$. On the eleven inactive sites all edges up
to $w$ form a plane graph, since crossing would give two diagonals
below $\sqrt2m$ whereas some angle is at least $90^\circ$.
Every site in $B$ is strictly exposed on this set by its support.
Thus at most $30-b$ such inactive edges exist by triangulation
(as in 2221 §2, one may perturb preserving the strict vertices
and plane drawing). At most one active pair is in the band by
the active comparison and the profile list. For mixed pairs the
closed-threshold comparisons in the mixed theorem allow at most
one active neighbor per inactive site except for leaf siblings.
Omit one such leaf when necessary; there are at most eleven pairs
to retained active sites and at most two more to that leaf.
The total is at most $30-b+1+11+2\le37$ since $b\ge7$.
Two labels would require forty. Thus (3) forces **every**
occupied seam to have one common span $z$ and shift $m$,
since $F$ increases strictly. These statements include
$m=\sigma$.

## 3. Minimum accounting

Use $\varepsilon,q$ for the numbers of minimum pairs within $A$
and between $A,B$, respectively. Let $\ell,\tau$ count edges and
minimum vertex-cover size of the minimum graph of $I$. The mixed
theorem gives injective active-inactive matching and at most
$3i-\tau$ minimum pairs from $I$ into $A\cup B$. On $B$ the
minimum graph consists of paths of consecutive sites in cyclic order;
denote the number of paths, isolates included, by $k\ge1$. Thus
$$
       20\le\mu(m)\le\varepsilon+q+b-k+3i+\ell-\tau.             \tag{4}
$$

### Four unsupported sites

There are 110 masks with $i=4$. For the 37 with a sibling pair
or $j<7$, take just one occupied seam and keep its shift (3)
as a realized low length **without** assuming it is the minimum.
An occupied seam exists since there are at most four other gaps
and $j\ge6$. The verifier picks a span allowing full four-point
completion from just that span, marks and diameters. This choice
does not discard any row. These are the free charts.

For each of the other 73 masks it checks $L=8$, $j=b=7$,
$f=0$, and the following combinatorial property: there are two
disjoint pairs of doubles, each consisting of an occupied seam
site and a site supported at that seam's pivot. In particular the
two sites in each such pair are at distance at least
$1-w>6m$, by (3) and $w<.14$ from $D<1.12$.

Suppose $m<\sigma$. Then $\varepsilon=q=0$; indeed there are
no sibling pairs and no mixed minimum with an active endpoint
by comparison to a diameter mate. The separated pairs imply
$k\ge2$ since a path has at most six steps. The graph on $I$
has $\ell-\tau\le3$, with equality only at $K_4$ minus one
edge: a one-site cover allows at most three edges and four
equidistant planar sites are impossible. Thus (4) requires
$k=2,\ \ell=5,\ \tau=2$ and ten $I$-to-$B$ minimum pairs.

But these four sites of $I$ must be the rhombus formed by two
unit equilateral triangles along a common side, in units of $m$.
All $B$ sites contacting $I$ at the minimum are mutually within
$(2+\sqrt3)m<6m$, so there are at most five of them by the two
disjoint separated pairs. At most four such sites can contact
two members of $I$, and none can contact three. To see this,
put the rhombus at $(\pm1/2,0),(0,\pm\sqrt3/2)$ in those units.
For either diagonal both possible common unit contacts are already
in $I$; each of the other four pairs allows just one outside
apex, at unit distance from only the two indicated ends.
Thus at most $5+4=9$ contacts are possible, a contradiction.
Consequently $m\ge\sigma$ for these 73 masks. Use every occupied
seam with its common span and shift $m$.

### At most three unsupported sites

Since $\ell-\tau\le[i=3]$, (4) implies
$$
                 \varepsilon+q\ge t+k,\qquad t=9-2i-[i=3].
                                                                    \tag{5}
$$
In particular $q\ge1$ by $\varepsilon\le1$, so $m\ge\sigma$.
We spell out the implementation of the 2229 §4 tests; there is
now no extra inactive hull vertex, nor any lower bound on the
number of supports used.

1. Let $S\subseteq J$ be the seams and $r=|S|$. Each such double
   forces a match to its pivot. No other double matches, since
   by part 1 of the mixed theorem every support of a matched
   site must be a diameter mate of its match. Let $E_0$ be the
   possible sibling pairs, excluding any in $S$ if $S$ contains
   a nonsibling seam: in that event $z>m$, since a nonleaf
   endpoint gives a span above $w$ and a deleted intermediate
   mate gives a shorter chord.
2. Try every weak composition of $b-j$ singles over **all**
   retained circles in $W$. Each run is followed by the double
   on the departing gap when it belongs to $J$. The circular
   list reads the $B$ sites in order. Try all choices of $k$
   breaks in this list with
   $$
       1\le k\le\min\{b,\,|E_0|+r+b-j-t,\,8+|E_0|-t\}
   $$
   by (5) and injectivity. Use $d(x,y)$ for unbroken step
   distance, infinity between paths (sentinel 99). Positions
   with supports forming a diameter must have $d(x,y)>2$
   by part 4 of the mixed theorem, applicable since $D\le1.16$.
3. Try every injective assignment of the forced matches and of
   optional matches at singles, the latter to any diameter mate
   of their support. A match at $x$ to $P$ and a support $P$ at
   $y$ require $d(x,y)+1\ge L$. Two matches to the ends of a
   mark require $d(x,y)+2\ge L$, and for a diameter the bound is
   $L+1$ instead; these follow from (2). Choose all subsets of
   $E_0$ as active minima meeting (5). Early pruning only uses
   upper capacities: at least $t+1-|E_0|-r$ matched singles are
   needed, bounded by the number of available letters in the
   union of the fans excluding forced pivots, and also by the
   sum over runs of the lesser of allocated singles and available
   mates there plus the unallocated singles. During assignment
   one can count at most one per remaining position. Masks
   with fixed diameter list, $J,i$ are processed together until
   the mark-dependent tests; each original mark list is restored.
4. Apply the following two local tests of 2221 §§3–4. A chosen
   sibling minimum cannot have its two matches one unbroken step
   apart if a nonsibling seam is occupied. Indeed both matches
   share the leaves' unique mate as support. At that mate the
   angular separation of the leaves is $\alpha=2\arcsin(m/(2D))$,
   and each match is tilted by
   $\theta=\arccos((D^2+1-m^2)/(2D))$ from its leaf. Because
   $2\theta<\alpha$ by $p>m^2+\sqrt3m$, both tilts must be outward
   to reach $2\arcsin(m/2)$. Equality would imply
   $\theta=\arcsin(m/2)-\arcsin(m/(2D))$, whereas the occupied
   seam gives the same formula with $z>m$, impossible by strict
   increase. The check for two such pairs sharing a leaf is
   redundant here since $f\le1$.

   For the second test, suppose some original diameter $UV$
   has both endpoint degrees two with other mates $P,Q$
   respectively, $PQ=1$, and **both** seam pairs $PV,UQ$
   occupied. Call this the calibration condition. The marked-hinge
   identity of 2221 §4 with equal spans gives
   $$
           p=2z^2\cos(2\arcsin(z/(2D)))=2z^2-z^4/D^2.          \tag{6}
   $$
   It uses just the four letters and the crossing of $PU,VQ$:
   with $V=(0,0), U=(D,0)$, write $P=D(1-\cos\alpha_z,\sin\alpha_z)$
   and $Q=D(\cos\alpha_z,\sin\alpha_z)$ up to reflection, where
   $\alpha_z=2\arcsin(z/(2D))$, and expand $PQ^2$. In particular
   $z\ge\sqrt{p/2}$. If the two ends of **any** occupied seam
   are matched to sites with a common support, those sites are
   at least $z/D-2\theta>.70z>m$ apart. This is the same local
   estimate: project to the unit circle about that support,
   use $\theta=\arcsin(z/2)-\arcsin(z/(2D))\le z\sigma/(\sqrt3D)$,
   $D\le1.16,\ m<.181,\ p>m^2+\sqrt3m$. Thus their positions
   cannot be one unbroken step apart.

The verifier checks that every remaining record has $S\ne\varnothing$.
This does not assume a seam is selected before the enumeration.

## 4. Chart verification

Use the signed four-point completion and palette certificate of
2229 §§5–6. Here is the exact interface and the new calibration.

The four initial edge lists on the active octagon are diameters
$\mathcal D$, marks $M$, selected seams $S$ (just one in free
charts), and chosen active minima $U$ (none in free charts).
Take the least simultaneous image under the sixteen dihedral
maps. Seed squared lengths $1+p,1,z^2,F(z)^2$ respectively,
intersecting any overlapping conditions. In nonfree charts the
minimum is $F(z)$; in free charts $F(z)$ is merely a realized low
length. Here low means below one. The linear span $z$ and $p$
are the two parameters except in calibrated charts.

When the four-point completion is not full, we supply an extra
seed as follows.

* **Calibrated.** If the condition in step 4 holds, both equal
  spans in (6) are indeed occupied. Since $z^2<1<D^2$, (6)
  determines
  $$
                       z^2=D(D-1)=pD/(D+1).
  $$
  We may therefore use the second parameter for the **linear**
  length of any one unseeded active pair. That pair consists
  of realized letters; it is low because every diameter and
  mark is already seeded. We do not infer a rectangle from
  symmetry, require a particular orientation of the two components,
  or guess equality with any other low chord.
* **Arc step.** Otherwise a record may contain a double $Y$ at
  $U',V'$ and an adjacent position $X$ in the same unbroken
  path, supported at $U'$ and matched to $P'$ with $P'U'=D$
  and $P'V'=1$. For such a record we may seed $U'V'$ if
  unseeded. These are actual relations, so the argument in 2229
  §5 applies with $x=F(z)^2=m^2$ and
  $$
     d=P'Y^2=x(2+(p-x)/2\ \pm\ z\sqrt{1-x/4}),\quad
     k'=p^2/(4d),\quad b'=\sqrt{1-d/4},\quad
     a'=\sqrt{b'^2+p/2-k'} .
  $$
  Use **both** signs, from the angle of $X$ relative to $Y$
  on their common circle. Then
  $U'V'^2=k'+((p/2-k')/(a'+b'))^2$: opposite heights over
  $P'Y$ would give a length above one since $d<1$, contrary
  to the unseeded pair being low.

The choice minimizes the remaining number of uncomputed pairs
(ties by pair order), using an extra seed only for improvement.
All charts in this replay reach all 28 active pairs. Chart types
in the output are free, base (common minimum with no extra
seed), cal (calibrated) and leg (arc step).

For squared base $t_0$, squared distances $x,y$ and $u,v$ to
its ends from two other letters, and
$G(x,y)=\sqrt{4t_0x-(t_0+x-y)^2}$, the latter letters have
squared distance
$$
            \frac{(x-y-u+v)^2+(G(x,y)\pm G(u,v))^2}{4t_0}.
$$
As in 2229 the plus sign is used exactly when the new edge
crosses the base in the cyclic order. Additional consistency
checks only intersect enclosures of the same edge. For each
selected seam $U',V'$ at pivot $P'$ and double $X$, also include
the low squared distance to each other active letter $Y$,
$$
  P'Y^2+F(z)^2+
     \frac{F(z)}{\sqrt{D^2-z^2/4}}
     \left((U'Y^2+V'Y^2)/2-P'Y^2-D^2\right)
$$
by expansion along the ray from the pivot to the midpoint.

The closed parameter ranges are $[1/128,1]$ for the linear chord
and $[1/75,\beta]$ for $p$, with $\beta=.255$ for four disjoint
diameters, otherwise $.441$ for free charts and $.346$ for
common-minimum charts. These upper limits exceed the required
$.2544,.44,.3456$, respectively. The arithmetic is the same as
in 2229 §6: integer endpoints in units of $2^{-36}$, with floor
and ceiling on products, squares and quotients, positive
denominators checked, and integer square root with one extra
unit at the top. Initial $p$ bounds are rounded down (upper
slack exceeds one unit). Reject empty intervals and entirely
negative radicands. Enclose lows in the closed squared range
$[1/16384,1]$ with the squared minimum lower bound when known.

For completeness, sort intervals for low squared lengths by
increasing upper endpoint. Start $c=1$ and let $R$ be the first upper
endpoint; at each new interval $[l,h]$ increment $c$ and
multiply $R$ by four until $R\ge l$, then clip $R$ down to
$h$ if necessary. As in 2229, the highest processed rank $r$
(counted from the shortest) is at least $c$ and its squared
length is at most $4^{r-c}R$: advancing ranks costs at most
a factor four per rank, and $h$ bounds every processed length
squared. Thus $c>7$ or $4^{8-c}R<1$ rejects. Bisect both axes
at the grid midpoint rounded down, retaining both closed parts,
if the box is not yet excluded. A surviving box at depth 19
would abort with an error.

## 5. Exact replay

Run in this directory with Python 3, standard library only:

```sh
python3 -IB verify.py | cmp - replay.txt
```

The [checker](verify.py) and [replay](replay.txt) give
15,478, 7,876, 2,990, 816 and 110 initial masks for
$i=0,1,2,3,4$ respectively. For $i\le3$ there are 263,921
assignments including marks and sibling choices before the final
hinge test, and 75,889 after it. With the 110 masks at $i=4$,
these give 75,999 records. Each output row lists the four edge
lists, the optional extra pair, the chart type, the record count,
the number of known pairs, box calls and maximum depth.
There are 179 charts, including 34 calibrated and twelve arc-step
charts; 261,567 box calls reach maximum depth eleven with zero
open boxes. This is a cover of necessary data, not a count of
placements. Every hypothetical counterexample would be covered,
which proves the theorem. $\square$
