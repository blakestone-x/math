# A minimum-distance test for diameter forests and supported layers

Let a finite planar set of $n$ distinct points have three largest
distinct distances $D>1>d$, with second rank normalized to one.
Write $\rho$ for the minimum distance and $\mu$ for unordered
multiplicity. Assume $D<5/4$ and put
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w_*=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Use three disjoint classes:

* $A$: endpoints of diameters (active);
* $B$: inactive sites with a unit partner, active **or inactive**;
* $I$: inactive sites with no unit partner.

Write $a,b,i$ for the sizes, $i_0$ for the number in $I$ without
a $d$-partner anywhere in the set, and $e_A$ for the number of
$\rho$-pairs within $A$. Thus $n=a+b+i$. In particular, a unit
pair of two inactive sites is permitted and supports both of them.

**Theorem 1 (short seams).** Suppose the diameter graph is a
forest. For every pair of leaves with the same diameter neighbor
assume their separation is strictly greater than $w_*$. Suppose
$\rho\le w_*$. This last inequality follows, in particular, if
some two distinct diameter neighbors of one vertex have a common
unit partner among the inactive sites (a selected seam).

Then $e_A=0$ and each active vertex has at most one minimum
neighbor. Moreover $\mu(\rho)\le n$ in either of these cases:

1. $i=0$;
2. $i_0=0$, $\rho<1-d$, $D<1.084$, and $d\ge D/\sqrt2$.

In particular, when the nontrivial components are $h\ge4$ paths
on two or at least four vertices each, all hypotheses on $D,d$ and
the separations of sibling leaves hold automatically. For such a
path forest with full unit support and a selected seam, both the
diameter and the minimum are rare (occur at most $n$ times). In
the second case, still assuming a selected seam or $\rho\le w_*$,
the same conclusion holds without requiring full unit support. Neither case assumes richness at another rank.

**Theorem 2 (separated layers).** For an arbitrary diameter graph,
still with $D<5/4$, suppose
$$
             \rho<\min(\sigma,1-d).
$$
Then $\mu(\rho)\le n$ if
$$
                      i+i_0+e_A\le a+3 .
$$
Here no hypothesis excludes active minimum pairs. For a forest
with the sibling separation of Theorem 1, $e_A=0$ automatically
in this range, leaving just $i+i_0\le a+3$. There is no selected-seam
requirement in Theorem 2.

The proof extends the local minimum-neighbor argument in §5 of
[the odd-cycle analysis](../simple-odd-diameter-cycle-structure-2095/theorem.md).
We give the arguments directly, including the role of inactive
unit partners. There is no contraction hypothesis on the set of
inactive sites and no cycle-wide geometric lemma is used.

## 1. The active minimum test

First
$$
 \sigma<w_*=\frac p{\sqrt{D^2-1/4}+\sqrt3/2}
             <\min(.28,\sqrt p).
$$
The first inequality follows by comparing the denominator with
$D+1$; for the last use $D<5/4$ and the denominator $>\sqrt3$.
If $P,Q$ have a common diameter neighbor $U$ in a forest, then
$x=PQ\le1$ by absence of a triangle. A common inactive unit
partner lies on the perpendicular bisector at distance
$\sqrt{1-x^2/4}$ from the midpoint, on the same side as $U$:
the opposite choice gives distance greater than $D$ to $U$.
Its separation from $U$ is
$$
       \sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}\le w_*.
$$
This proves the selected-seam assertion.

We now prove that all active separations exceed $w_*$ under
the forest and sibling hypotheses. Take distinct active $X,Y$.
If $XY=D$ there is nothing to prove. If they have no common
diameter neighbor, choose $XU=YV=D$. The four vertices are
distinct, and $XV,YU\le1$ by absence of a common mate. For
$UV\le1$, Ptolemy's inequality gives
$$
          D^2\le XY\cdot UV+XV\cdot YU\le XY+1,
$$
so $XY\ge p>w_*$. If $UV=D$, project onto the line from
$U$ to $V$ with coordinates $0,D$. The coordinate of $X$ is
at least $D-1/(2D)$, that of $Y$ at most $1/(2D)$.
Thus $XY\ge p/D>w_*$.

For a pair with common diameter neighbor, unless both are
leaves, there is a path $P,U,T,V$ in the diameter graph with
$P,T$ our pair. The four active sites are strict vertices
(each is exposed by its mate's diameter disk), and disjoint
diameters cross: otherwise the crossing diagonals would have
sum strictly greater than $2D$. In particular $P,V$ are on
the same side of $TU$. Put $x=PT,\ z=UV$, both at most one
as there is no diameter triangle. Place $T=(0,0), U=(D,0)$,
$P=D(1-\cos\alpha,\sin\alpha)$ and
$V=D(\cos\beta,\sin\beta)$, so $x=2D\sin(\alpha/2)$,
$z=2D\sin(\beta/2)$ with $\alpha,\beta\in(0,\pi/3)$.
Since $PV\le1$ by absence of a four-cycle,
$$
 p\le D^2-PV^2=2xz\cos((\alpha+\beta)/2)
 <2x\sqrt{1-1/(4D^2)}
 <x(\sqrt{D^2-1/4}+\sqrt3/2).
$$
Indeed $z\sqrt{1-z^2/(4D^2)}$ increases up to $z=1$, while
$(2-D)\sqrt{1-1/(4D^2)}$ decreases for $D>1$ in our range
(the derivative has sign $2-4D^3$). Thus $x>w_*$ and only
the explicitly excluded close siblings could fail this test.

Finally for an active $T$ with mate $U$ and inactive $X$ at
minimum distance from $T$, use $XU\le1$. If $\rho\le w_*$,
$$
 \cos\angle XTU\ \ge\ \frac{p+\rho^2}{2D\rho}
 \ \ge\ \frac{p+w_*^2}{2Dw_*}
 \ =\ \sqrt{1-1/(4D^2)}>\sqrt3/2 .
$$
Two such $X$ would be separated by less than $\rho$. This is
the asserted active incidence bound, independent of the kind
of inactive site.

## 2. A supported layer

Let $L$ be a subset such that for each $X\in L$ some site
$T_X$ is at distance $r$ from $X$ and within $r$ of all of
$L$. If $0<\rho<r$ and
$$
                r^2+(r-\rho)^2+r(r-\rho)>D^2,             \tag{1}
$$
then the minimum graph induced by $L$ has maximum degree two.

Otherwise three neighbors of $X$ in this layer at $\rho$
lie in an open semicircle of directions about $XT_X$, since
they all lie within $r$ of $T_X$. Write their directions
$0,\beta,\theta$ in that order, $\theta<\pi$. The gaps are
at least $\pi/3$ by minimality. The direction of $XT_X$ is
in $[\theta-\pi/2,\pi/2]$. For the middle neighbor $Y$, the
direction opposite to $XT_Y$ is in
$[\beta/2,(\theta+\beta)/2]$: $Y$ is farthest from $T_Y$
among the three equal-radius neighbors, and this interval is
the angular nearest-direction cell of the middle ray.
Here $XT_Y\ge r-\rho>0$. The largest difference between
the two indicated intervals is at most $\pi/3$, from
$\beta,\theta-\beta\ge\pi/3$. Consequently
$\angle T_XXT_Y\ge2\pi/3$, contradicting (1) by the cosine
law.

Apply this first to $B$, with $r=1$: all inactive sites are
within one of every site, even if the chosen support is itself
inactive. When $\rho\le w_*<.28$, (1) follows from
$1+.72^2+.72>(5/4)^2$. Thus $B$ contributes at most $b$
internal minimum edges. In Theorem 1 case 1, adding at most
$a$ from §1 proves the bound.

For case 2 apply the test also to $I$, with $r=d$; by
$i_0=0$ every member has a witness, and every member lies
within $d$ of every site. Now $w_*<.102$ by
$D<1.084$ and $d\ge D/\sqrt2>.7$, so $\rho<d/5$,
and (1) follows from $1+.8^2+.8>2$ and $2d^2\ge D^2$.
No $B$–$I$ minimum edge exists: a unit witness for the
$B$-endpoint is within $d$ of the other endpoint, giving
separation at least $1-d$. Hence the total is at most $a+b+i$.

## 3. Numerical hypotheses for four or more components

Take one diameter from each of $h\ge4$ different nontrivial
components. They cross pairwise, and all cross-component
lengths are at most one. Two of their unoriented directions
make angle at most $\pi/h$. Orient those two diameter vectors
to make that angle. The norm of their sum is at least
$2D\cos(\pi/(2h))$ and at most two by exchanging the heads
and using the two cross distances. Thus
$D\le\sec(\pi/8)<1.084$ (square using
$\cos^2(\pi/8)=(2+\sqrt2)/4$).

For $d$ take any four such edges. Pairwise crossing puts
the eight ends in cyclic order $1,2,3,4,1',2',3',4'$,
each numeral paired with its primed copy. No segment joining
an end of edge 1 to an end of edge 3 can be a unit: it is
disjoint from and does not cross one of edges 2,4, and
the crossing diagonals on those four sites would then have
sum $>1+D$ although both join distinct components. Hence
all four such cross distances are at most $d$; Ptolemy gives
$D^2\le2d^2$. Finally in paths only a three-vertex component
could have two sibling leaves. This proves the remaining
specialization.

## 4. The interior count

Under the separation hypothesis of Theorem 2, no minimum
edge joins $B$ to $I$ by the preceding witness argument, nor
does any join $A$ to an inactive site: its active mate would
give separation at least $D-1$. Thus the only contributions
are $e_A$, at most $b$ from §2, and the internal edges in $I$.

If $i\le2$ or $I$ is collinear, it contributes at most $i$
edges (at most $i-1$ for a nonempty collinear set). This
suffices since $e_A\le a$: apply §2 to the layer $A$ with $r=D$ and any
diameter mate as witness, since (1) is strict for $\rho<D$.

For $i\ge3$ noncollinear, the graph of minimum edges on $I$
is straight-line planar: two crossing minimum segments would
yield a strictly shorter pair by the triangle inequality,
and no site can lie inside such a segment. Each of the
$i-i_0$ sites having a $d$-partner is a strict hull vertex
of $I$ by the closed radius-$d$ disk at that partner.
Completing the planar segments to a triangulation on these
$i$ points gives at most $3i-v-3$ edges, with $v$ the
number of strict hull vertices (additional collinear boundary
sites only improve the bound). Therefore
$$
       \mu(\rho)\le e_A+b+2i+i_0-3\le a+b+i=n.
$$
This proves the second theorem. The tests do not assert that
the minimum is rare in every forest, or when the unsupported
layer is unrestricted.
