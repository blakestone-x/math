# Two four-vertex diameter paths with cuts: the weak gap at order nineteen

**Theorem.** Let nineteen distinct planar points have at least eleven
strict convex-hull vertices. Suppose the diameter graph consists of
two paths on four vertices each and eleven isolates, with a pair of
isolates at the second-largest distinct distance. Normalize this
distance to one and write $D$ for the diameter and $m$ for the
minimum. Assume
$$
                   m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct distances occur at most nineteen times each,
counting unordered pairs. In fact, if the normalized unit distance occurs
at least twenty times, **the third-largest distance occurs at
most nineteen times**.

The sole use of the weak gap is to forbid an occupied seam, including
at $m=w$. We use the actual diameter paths and original cut lists;
no extra hull vertex is needed in the argument for the stated range.
There is no assertion here for no cuts, for arbitrary diameter graphs
or for the full conjecture.

## 1. The occupied and vacant jumps

The diameter already occurs just six times. Assume the unit length
occurs at least twenty times. Call sites incident with diameters
active, all others inactive. Two inactive sites a unit apart form a
**cut**. Write $A$ for the eight actives, $C$ for the $c$ cut
endpoints, $E$ for the other inactive sites with a unit partner and
$I$ for the $i$ remaining sites. Let $g$ count the connected
components of the cut graph on $C$.

We use the actual-site ledger
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md).
A cut crosses all diameters and every disjoint unit pair. Label the
two active chains on opposite sides of one cut, in forward cyclic
order, $0123$ and $4567$. Each path splits two and two; the perfect
matching on the paths joins the chains in order since its disjoint
diameters cross. In the grid of the two chains all diameter cells
are coordinatewise ordered. Thus each further edge joins successive
matched pairs, since skipping one would make an incomparable cell.
The diameter list is
$$
       04,15,\ \text{one of }14,05;\qquad
       26,37,\ \text{one of }36,27 .
$$
We write two labels for their pair. The two unspecified choices are
the central edges. The possible jumps for cuts are the paired gaps
$34,70$ (occupied by labeling) and $12,56$. Let $q=1$ or $2$ count
the occupied jumps. By 1960 the cut count is $c-g$, $g\ge q$.
Each occupied jump has four possible unit **arms** from actives to
cut sites: the first site on either list with the start of the
opposite gap and the last with the end of that gap. Write $f$ for
the number of missing arms. The active unit pairs (**marks**) can
only be the remaining corner in each of $14,05$ and $36,27$, and
also $16,25$ if the second jump is vacant. These are the switch
and vacant-jump slots in 1960. Write $u$ for the number of missing
marks among the $6-2q$ slots.

Call lengths below one low and the others high. Each consecutive
active span is low by those lists, so the third-largest distinct
length $d$ exists. For diameters $37,40$ all four cross lengths
$34,70,03,47$ are low. Their squared sum is at least $2D^2$ by
the midpoint identity, hence
$$
           1<D\le\sqrt2\,d,\qquad D^2<1+d^2,\qquad d<1.       \tag{1}
$$
No assumption on the sizes of the two top squared gaps is made.

Intersect the eight unit disks centered at $A$ to form $K$.
The midpoint of two distinct inactive sites is strictly inside all
eight disks. Every center is extreme in a mate's fan (at most two
neighbors), so [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
gives eight positive arcs with no triple junction. At any tight
point $Z$ for center $P$, the reversed normal $P-Z$ strictly
exposes $P$ among the centers by the other disk inequalities.
Thus arc order agrees with active cyclic order. Each site of $E$
is a single (one active support) or a double at the junction of two
consecutive centers. Each such slot is used at most once: the two
unit circle intersections for a low span are more than one apart.
Both segments from a double to its supports cross each cut, placing
the two supports on the same side. Therefore the possible double
slots are $01,45,23,67$ (the **seams**) and, only if $q=1$,
$12,56$ (the ordinary slots).

At a seam the two centers have a common diameter mate $P$, the
pivot. Put the centers at $(\pm z/2,0)$ with $0<z<1$ and write
$h_r(z)=\sqrt{r^2-z^2/4}$. Choose the side so $P=(0,h_D(z))$.
The junction of $K$ is $J=(0,h_1(z))$, since the other circle
intersection is too far from $P$. Thus
$$
                 PJ=h_D(z)-h_1(z)<h_D(1)-h_1(1)=w ,
$$
by rationalizing the difference. No actual double can occupy
a seam. We will use its geometric junction even when not a site.

Writing $j$ for the number of doubles in $E$ gives
$$
 20\le(6-2q-u)+(4q-f)+(c-g)+(11-c-i)+j,\qquad
 3-q+i+u+f+(g-q)\le j\le4-2q .
$$
This forces $q=g=1,\ j=2,\ i=u=f=0$. The ordinary doubles
$J_{12},J_{56}$ both occur; all four marks and arms are present.
There are exactly $9-c$ singles. The nonempty lists $X,Y$ of cut
sites lie respectively in gaps $34,70$. Their cut cells run from
first-first to last-last by steps advancing exactly one index, as
the two-list monotonicity of 1960 and connectedness forbid a
simultaneous step. In the strict polygon
$$
                   H=(0,1,2,3,X,4,5,6,7,Y)
$$
the four arms are $7X_f,0X_e,3Y_f,4Y_e$, with $f,e$ here
denoting first and last. Strict exposure follows by the diameter
disks or the unit disks at cut partners.

## 2. Necessary tests for a third-rank pair

We adapt the visible-polygon scan, unit-list erasure and single-arc
bounds of [2276, no-seam §§1–3](../n19-five-vertex-diameter-path-and-edge-with-cuts-2276/no-seam.md).
We do **not** use that topology's terminal count, its unsupported-site
case or a controller test at an ordinary double. Here are the local
arguments for the present graph.

### Flanking in H

Every vertex of $H$ is visible at scale one: a unit disk containing
the entire set has that vertex on its boundary. The cut partner
supplies it at a cut site. For each active use the geometric
junction $J$ of its seam. It covers the actives by $J\in K$,
and for every inactive $T$, its height in the seam frame is at
most $h_1(z)$, whence
$$
                           TJ<TP\le1.                         \tag{2}
$$

Every side of $H$ is low by the lists. Any $E$ site on the closed
exterior side of such an edge is strictly closer to both ends than
the side length. For a seam or successive cut sites with a common
partner, take the inner equidistant witness (pivot or partner),
at radius at least one. With base $(\pm l/2,0)$ and witness
$(0,h)$, the exterior site's squared norm is at most
$1-h^2\le l^2/4$. Both comparisons are strict since the site is
not a base endpoint. For the remaining edges use just
[1963, comparison (1)](../matching-junction-locality-1963/theorem.md):
the two witnesses on the open inner side are at least one from
their respective ends and at most one from the opposite ends, each
other and the tested site. For $12,56$ take the two opposite
matching mates. For each active-cut side take the matching mate
of its active and the opposite cut partner at that first or last
cell; the four arms give both cross bounds. Successive sites on
a cut list always share a partner by the one-coordinate steps.
For the active polygon alone the same comparison holds for all
points of $K$: use the seam witness and, at every ordinary side
(including $34,70$), the two opposite matching mates.

At each pin of $H$, the high neighbors within $H$ form one
consecutive block: a mate block with adjacent extensions, or a
cut interval with possible adjacent arms. The checker also tests
this property for every cut word. At a pin of $E$ the high block
in $H$ is just its support or two consecutive supports. A target
in $H$ at distance $d$ must immediately flank that block, by
[1899, acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md).
Indeed start at a diameter for an active pin or a unit otherwise.
Every $d$ ray is acute to this ray by (1); a visible intervening
subunit target would force a strictly shorter length thereafter.
The ray order is the polygon order for a vertex or interior pin.
For an exterior pin the closed facing sides, including tangent
sides, lose both endpoints as targets of length at least $d$ by
the preceding exterior test. The remaining far chain is in angular
order within a half-plane: a ray from outside enters and exits a
convex polygon at most once each. A pin on a side uses this order
with its two endpoints excluded. Thus no facing-chain exception
to the flank rule is needed. Test both ends of an $H$–$H$ pair.

### Unit-list erasure

All unit rays at an active $W$ are in its angle in $H$ by the
exterior test. In order from the successor ray to the predecessor
ray the unit list consists of these entries, omitting absences:

1. the unit extension before its diameter block in $H$;
2. the ordinary double supported by its predecessor and $W$;
3. all singles at $W$, in their angular order;
4. the ordinary double supported by $W$ and its successor;
5. the unit extension following the diameter block.

In fact on that unit circle the distance to the predecessor
decreases strictly, and to the successor increases strictly.
An active preceding extension sees the predecessor at $D$,
whereas a cut preceding extension sees the cut predecessor at
one. The $E$ sites see the former at most at one and the latter
strictly below one. Reverse the comparisons for the following
extension. These stated extension incidences are checked directly
in every word, and two extensions are ordered by the polygon.
The two ordinary-double positions follow by the same comparisons
against singles.

For each proposed $d$ pair, in every list containing one end erase
the entries high to the other end. The tested occurrence must be
first or last in the remaining list: the $d$-disk at the other end
cuts a short arc on this unit circle ($d<1$), and a strictly
intermediate entry would be strictly inside. The list itself spans
less than $\pi$, so there is no wrap ambiguity. If the other end
is the predecessor the occurrence must be first, and if the
successor it must be last, by the same monotonicity.

### Singles versus E

Each active $W$ has one incident seam. If a single at $W$ ties
another $E$ site $T$ at $d$, the pivot of that seam must be a
support of $T$. To prove this, on the unit arc at $W$ use the
geometric seam junction as the bound on the seam side. It is in
the active polygon angle by the exterior test on $K$ and lies
strictly beyond the single toward that end of the list, by distance
one to the other seam center versus a low distance for the single.
On the other side the ordinary double or the actual arm bounds the
single by the order just proved. The latter bound is within $d$
of $T$ (possibly the same site), since no site of $E$ participates
in a cut. Both bounds lie in the active polygon angle, shorter
than $\pi$. If the seam junction too were within $d$, interpolation
would make the single strictly closer than $d$. Thus (2) forces
$TP>d$, necessarily a unit. Apply this test at each single in an
$E$–$E$ pair.

## 3. Full integer exhaustion

[verify.py](verify.py) enumerates the four choices of central edges,
each $2\le c\le9$, every word of $c-2$ steps $X,Y$ starting with
a first-first cut cell, and every weak composition of $9-c$ singles
over supports $01234567$. Each composition includes the **full**
population in angular order; singles on the same arc are labeled
by that order. The checker uses no truncation, sampling, omitted
interior cut sites or unproved realizability assumptions.

The high lists are exactly the diameter, mark, arm, cut and support
pairs of §1. The checker generates $H$ pairs by mutual flanking,
$E$–$H$ pairs by flanking an $E$ pin, and $E$ pairs by the
single-pivot test. In all three classes it applies every applicable
erasure test at both ends. The number left is an **upper bound** on
the third multiplicity. The total number of codes is
$$
                   4\sum_{c=2}^9 2^{c-2}\binom{16-c}{7}=65536 .
$$
For $c=2,\ldots,9$ the respective maxima are
$20,19,19,19,19,19,18,17$. [replay.txt](replay.txt) lists all
sixteen codes reaching twenty, with both central edges and all eight
single counts. In each there is just one cut, the upper bound is
exactly twenty, and the three pairs
$$
                         03,\quad47,\quad J_{12}J_{56}
$$
are among those twenty. Consequently **if** the third length occurs
at least twenty times, all three pairs must have length $d$.

## 4. Contradictory jump ratios

Write $p=D^2-1>0,\ \delta=1-d^2>0$. Here is an exact
equal-diagonal comparison, related to
[2210 §4](../two-diameter-stars-one-occupied-jump-2210/theorem.md).
Consider four active vertices $B,C,R,S$ in cyclic order with
$BR=CS=D$ and $BS=CR=t$, and low bases $BC=x, RS=y$.
Let the two inward unit junctions of the bases be distance $l$
apart. In our applications $\{t,l\}=\{1,d\}$.

Set $B,C=(\mp x/2,0)$. Squared-distance subtraction puts $R,S$
at opposite horizontal offsets $\pm(D^2-t^2)/(2x)$. Their heights
are equal and positive by their distances and convex order. Thus
$$
    xy=D^2-t^2,\qquad H_0=\sqrt{t^2-(x-y)^2/4}
$$
is their height. Write $F(z)=\sqrt{1-z^2/4}$. Both junctions
are actual inactive sites. They must face inward: $H_0>1/2$
by (1), $t\ge d$ and $|x-y|<1$, so an outward intersection would
be farther than one from the opposite vertices. As $H_0\le1$ and
$F(x),F(y)>\sqrt3/2$, their separation is
$l=F(x)+F(y)-H_0$. Squaring yields
$$
 \delta=(1-t^2)+(1-l^2)
           =xy/2-2\big(F(x)-l\big)\big(F(y)-l\big).            \tag{3}
$$

* **Occupied jump:** use $3470$ with $t=d$ by the forced pairs
  $03,47$. Both arms at each end of the unique cut are present,
  so the two junctions are the cut endpoints, $l=1$. Now
  $xy=p+\delta$. For $0<z<1$,
  $1-F(z)=z^2/[4(1+F(z))]<z^2/6$. In (3) we subtract less
  than $x^2y^2/18<xy/18$, hence
  $\delta>4(p+\delta)/9$, or **$\delta/p>4/5$**.
* **Vacant jump:** use $1256$ with $t=1$ by the marks $16,25$.
  The two ordinary doubles give $l=d$ by §3, and $xy=p$.
  Since $H_0=F(x-y)$,
  $$
       F(x)-l=H_0-F(y)=\frac{x(2y-x)}{4(H_0+F(y))}
  $$
  and likewise with $x,y$ interchanged. Each denominator sum
  $H_0+F(y),H_0+F(x)$ exceeds $\sqrt3$ and both $|2y-x|,|2x-y|$
  are below two. Thus the subtracted term in (3) has absolute
  value less than $xy/6$, giving **$\delta/p<2/3$**.

The two strict inequalities are incompatible. This proves the
third-rank assertion and hence the theorem. $\square$

Run **python3 -IB verify.py** with assertions enabled and compare
to [replay.txt](replay.txt). The public inputs were read at
[commit b1938aa](https://github.com/blakestone-x/math/tree/b1938aa83a8485ebd71c83c6ad68e8078ee57016/Erdos-132-convex-lattice).
This is a computer-assisted finite bound and a geometric exclusion,
not formal verification or a claim of external peer review or priority.
