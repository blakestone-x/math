# Local sibling and support bounds from three induced diameters

The component count can be removed from the angular sibling estimates.
This note uses an induced matching, not an ordinary matching. It also
weakens the numerical gap needed for the support calculation. The
conclusions concern specified local classes of pairs, not a sum over
the largest ranks.

## 1. Statement

Take a finite set of distinct planar points with three largest distinct
distances $D>1>d$, and minimum distance $m$. Use the diameter graph:
two vertices are adjacent when their distance is $D$. Write $\rho$
for its induced matching number: the $2\rho$ selected endpoints
induce precisely the $\rho$ selected disjoint edges. Put
$$
 p=D^2-1,\quad \delta=1-d^2,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad
 F(x)=\sqrt3\,x-\tfrac32 x^2+\tfrac12 x^3.
$$
The basic hypotheses are
$$
                      \rho\ge3,\qquad m\le w .                    \tag{1}
$$
There is no hypothesis on the number of components. In particular,
connected caterpillars and graphs with odd cycles are allowed when
(1) holds.

Write $A$ for the diameter endpoints, $B$ for the other sites having
a unit partner, $I$ for all remaining sites. A support means any
unit partner, not necessarily an active vertex. A single is a member
of $B$ with exactly one support. Put $a=|A|$, $b=|B|$ and let $J_B$
count members of $B$ with more than one support. All pair counts
are unordered.

**Support theorem.** Under (1):

* For distinct $X,Y\in B$ at distance $x\le2m$, if $\delta\ge F(x)$ then
  both are singles with the same support.
* Suppose
  $$
                             \delta\ge F(m).                       \tag{2}
  $$
  A minimum edge within $A$ is necessarily between two diameter
  leaves with the same mate. Each active site has at most one
  inactive minimum neighbor, necessarily in $B$, and none if its
  diameter degree is at least three. For a diameter leaf, any such
  neighbor is a single supported by the leaf's mate.

The first assertion uses its test at the actual separation $x$.
The condition $\delta/x+x\ge\sqrt3$ implies $\delta\ge F(x)$
here; the new numerical requirement subtracts $x(1-x)/2$
from the required value of $\delta/x$.

**Counting consequence.** Assume (1)–(2). Let $E_A$ count minimum
pairs touching $A$. At each pivot $v$ with $g_v>0$ minimum chords
between diameter leaves of common mate $v$, keep the leaves incident
to those chords. Their chord graph has $r_v$ path components with
orders $L_{vj}\ge2$; write $M_v=\sum_j\lfloor L_{vj}/2\rfloor$.
Their group consists of the kept leaves plus $v$ itself only when
$g_v\ge2$. Let $U_{\rm free}$ count the active sites outside all
groups with no minimum neighbor in $B$. Sums below are over these
pivots.

Use the angular table of
[2195 §1](../angular-sibling-run-profiles-2195/theorem.md), with
$$
 \alpha=2\arcsin(m/(2D)),\qquad \lambda=2\arcsin(m/2),\qquad
 l=\lambda/\alpha .
$$
When $m\ge D-1$, the normalized tilt $z\in[0,1/2]$ satisfies
$2D\cos(z\alpha)=D^2+1-m^2$. Take the open step threshold $T$
and run weight $G$ of that table, and
$K_v=r_v-1+\sum_j G(L_{vj})$. For $m<D-1$ take $T=2l$,
$K_v=0$ and do not define $z$. Let $e_T$ count pairs of singles
on one support circle with common support and angular separation
**strictly below** $T\alpha$. Then
$$
 E_A+e_T\le a+b-J_B-U_{\rm free}
            +\sum_v\bigl(K_v-r_v-[g_v\ge2]\bigr).                \tag{3}
$$
This includes, with $e_m(B)$ counting all minimum pairs in $B$,
$$
 E_A+e_m(B)\le a+b-J_B-U_{\rm free}
            +\sum_v\bigl(M_v-1-[g_v\ge2]\bigr),                   \tag{4}
$$
the matching bound of
[2159](../minimum-sibling-run-matching-2159/theorem.md).
If $q=2\sin(T\alpha/2)$ and $\delta\ge F(q)$, the term $e_T$ in
(3) counts **all** pairs in $B$ of distance strictly below $q$.
No closed-threshold claim is made.

The proof does not require the separate
[two-edge obstruction analysis](exceptions.md).

## 2. What replaces the component count

Take three induced edges and arrange their unoriented directions on
a circle of length $\pi$. Two have line angle at most $\pi/3$.
Orient their vectors to make that angle and exchange the heads.
Both exchanged lengths are at most one, so
$2D\cos(\pi/6)\le2$. This is the direction argument of
[2106 §3](../minimum-distance-rarity-supported-forests-2106/theorem.md)
on the induced endpoints only. In particular
$$
 D\le2/\sqrt3,\qquad m\le w\le\sqrt{13/12}-\sqrt3/2<.18,\qquad
                 1<l\le D/\sqrt{1-m^2/4}<1.17 .                 \tag{5}
$$

We record three elementary graph facts, also valid when $\rho\ge2$.
Every active site is strictly exposed by the tangent to a mate's
diameter disk. Disjoint diameter edges must cross: otherwise the
two diagonals of the four strictly convex vertices have sum greater
than $2D$. There is no triangle: a disjoint edge cannot cross all
three sides, and two edges meeting the triangle cannot belong to
an induced matching. There is no four-cycle either, since on four
vertices only one pairing crosses.

A vertex has at most two nonleaf neighbors. Indeed its mates lie on
a short arc of its radius-$D$ circle (pairwise angles at most
$\pi/3$, by lifting around any one ray). Only the extreme mates
can have another mate. With the pivot at zero write two extreme
points as $Du,Dv$ for unit vectors $u,v$. For a site $W\ne0$,
$$
       W\cdot u,\ W\cdot v\ \ge |W|^2/(2D)>0 .
$$
An intermediate direction is a positive combination of the two
with coefficient sum strictly greater than one. Hence the
intermediate mate is strictly closer than $D$ to $W$.

Here is the first replacement for a disjoint-component argument.
Call an edge **blocked by** a vertex if an endpoint is that vertex
or a diameter neighbor of it. For an adjacent pair $P,T$, no induced
matching of size three can consist only of edges blocked by $P$
or $T$. If the matching meets $P$, all its other edges avoid $P$
and its neighbors, including $T$. To be blocked by $T$ they need
distinct nonleaf neighbors of $T$ other than $P$. At most one is
available since $P$ itself is nonleaf if the selected edge at $P$
is not $PT$; if it is $PT$ no such edge is possible at all.
Exchange $P,T$ as needed. If the matching meets neither, every
blocked edge uses a nonleaf neighbor outside $\{P,T\}$.
There are at most two such neighbors in total: at most one on
each side if both are nonleaves, or at most two at the nonleaf
side otherwise.

Thus the following two triples are impossible under (1):

* $PT=D$, $Z$ inactive, $PZ=TZ=1$;
* $PT=PZ=D$, $Z$ a leaf at $P$, $TZ=1$.

Indeed the common intersection of the three unit disks at the
vertices has diameter at most one, by the cap calculation of
[2150 §1](../sibling-minimum-overload-payment-2150/theorem.md).
For sides $1,1,D$ the intermediate unit arc at the common vertex
allows insertion of an equilateral triangle; for $D,D,1$ replace
the apex by the unit equilateral apex on the same side, between
the actual apex and the base midpoint. In either case the common
unit disks of the equilateral triangle have width at most one by
their three vertex normal cones and the opposite cones. Every
diameter not blocked by $P$ or $T$ would have both ends in the
original intersection, since $Z$ is inactive or has no other mate.

## 3. The equilateral cap

The second replacement is needed when the two centers are not
adjacent. Suppose $PT=PZ=TZ=1$ with $Z$ inactive. Each edge $XY$
avoiding $P,T$ must be blocked by at least one of them by the same
cap bound. In fact **each is blocked by both**.

Suppose otherwise, say $PX=XY=D$ and $TX,TY\le1$. The points
$P,T$ are strictly exposed even if inactive, by the closed unit
disk at $Z$ containing the entire set. Hence $PT$ must cross $XY$:
if not, strict diagonal sum requires two diagonals with sum
$>1+D$, impossible since one meets $T$ and has length at most one.

Put $P$ at the origin and use angles zero and $\pi/3$ for $PT,PZ$.
Since $TX,ZX\le1$, the ray $PX$ lies strictly between these
rays: its angles from them are at most $\arccos(D/2)<\pi/3$.
The crossing puts $Y$ across line $PT$. As $ZY\le1$, the ray
$PY$ is within $\arccos(PY/2)<\pi/2$ of $PZ$, hence has angle
in $(-\pi/6,0)$. But now
$$
       \angle XPY<\angle ZPY\le\arccos(PY/2)
                <\arccos(PY/(2D))=\angle XPY ,
$$
a contradiction. This proves the two-blocker assertion.

An induced matching of size three must have at least one edge
avoiding $P,T$, and so none of its edges can meet $P$ or $T$.
Then all three would require distinct nonleaf neighbors of $P$,
again impossible. This excludes the equilateral cap.

## 4. Local separation and the improved support test

The active calculation of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
applies before the sibling exclusion there. Its only forest uses
in the separation proof are the absence of triangles and four-cycles,
both verified in §2. With no common mate the lower bounds for a
nondiametral separation are $p$ or $p/D$, both greater than $w$.
With a common mate but one site a nonleaf, use the three-edge path
there: the two short sides at the common diameter have lengths
at most one by absence of triangles, their outer cross distance is
at most one by absence of a four-cycle, and disjoint end diameters
cross. The same strict comparison gives separation $>w$.

Suppose (2) and let an active $X$ have inactive minimum neighbor
$Y$. Since $w^2+\sqrt3w=p$ and $w>D-1$, we have
$(D-1)/m>\sqrt3/2$. Also $\delta/m\ge\sqrt3-3m/2>1.46$.
Thus $D-d>m$, and $Y$ is unit from **every** mate of $X$.
The calculation at $X$ in 2106 §1 gives at most one such $Y$:
the ray from $X$ to $Y$ has cosine at least
$\sqrt{1-1/(4D^2)}>\sqrt3/2$ with any fixed mate ray.
Three mates exclude $Y$ by the two-circle intersection bound.

If $X$ is a leaf with mate $P$, at $Y$ the angle $PYX$ has cosine
$(m^2-p)/(2m)\le-\sqrt3/2$. A further unit support $T$ would
satisfy $XT\le1$. For $XT\le d$ the cosine of $XYT$ is at least
$(\delta/m+m)/2>1/2$, giving $\angle PYT>\pi/2$ and
$PT>\sqrt2>D$. For $XT=1$ the angle $XYT=\arccos(m/2)<\pi/2$,
so $PT>1$ and hence $PT=D$. This is exactly the second forbidden
triple of §2, with $Z=X$.

Now take the distinct pair $X,Y\in B$ of the first assertion, with $XY=x$
and $\delta\ge F(x)$. Put
$$
       A_x=(\delta/x+x)/2,\qquad
       a_x=(\sqrt3-x/2+x^2/2)/2\le A_x .
$$
For incomparable support sets, take a support of each absent from
the other. The two projections along $XY$ starting at $X$ are at
least $A_x$ and at most $x-A_x$, respectively. This gives
separation at least
$$
       \delta/x\ge\sqrt3-3x/2+x^2/2>D
$$
by (5) and $0<x<.36$.

For proper containment suppose $P$ supports $X$ alone of the pair
and $T$ supports both. Then $PY\le d$, since $Y$ is inactive,
whereas $TY=1$. The corresponding angles at $X$ from $XY$ are
at most $\arccos A_x$ and exactly $\arccos(x/2)$. Here $A_x\le1$
is necessary for such $P$. Using the angle difference,
$$
 PT^2\ge 2-xA_x-\sqrt{4-x^2}\sqrt{1-A_x^2}>1-\delta=d^2.
$$
For strictness, $1+xA_x-x^2>0$ and
$$
 (1+xA_x-x^2)^2-(4-x^2)(1-A_x^2)
 =4A_x^2+2x(1-x^2)A_x+x^4-x^2-3 .
$$
This increases with $A_x>0$. At $a_x$ it equals
$$
       x^2(1-x)(2x^2-5x-5+4\sqrt3)/4>0
$$
since the final quadratic decreases to a positive value even at
$.36$. Hence $PT=1$ or $D$, both excluded by §§2–3 with $Z=X$.

Thus the support sets agree. They cannot have two members: the
two distinct intersections of unit circles centered at sites at
distance at most $D$ have separation at least $\sqrt{4-D^2}>D$.
This proves the support theorem.

## 5. Counting interface

The geometric inputs to the ordered-list argument of
[2195 §§2–4](../angular-sibling-run-profiles-2195/theorem.md)
now hold. To specify the transfer:

* Leaf directions about a pivot lift to a short interval of length
  $<\pi/3$ since leaves there are mutually within one. Consecutive
  spacings are at least $\alpha$, and the minimum chords form the
  runs. The groups are disjoint. Each group with $g_v\ge2$ includes
  a pivot with at least three mates.
* Each list of singles about one support lifts to an interval of
  length at most $\pi/3$, with spacing at least $\lambda$. The
  edges counted by $e_T$ thus form paths since $l<T\le2l$.
  With (2) all minimum pairs inside $B$ belong to these paths.
* A leaf witness on that circle has offset $\pm z\alpha$ by the
  cosine law and $m\le w$, with no witness if $m<D-1$. No single
  can be closer in angular units to a leaf than $z$ when defined.
  The witness lift is compatible with the list lift since the
  extended leaf span is at most $\pi/3+\alpha<\pi$. The paths
  and the runs therefore have the same nondecreasing index order
  along the selected leaves.
* The per-run argument of 2195 §3 uses $l>1$, $l<T\le2l$, the
  indicated angular differences $1+2z,2-2z$, and the forbidden
  intervals about the leaves. All hold here; $l<1.17<3/2$ in
  particular keeps the middle threshold above the minimum step.
  No component count or bound $l<1.09$ is used in those word
  estimates. At each pivot they give $S_v-C_v\le K_v$ for the
  number $S_v$ of kept leaves with inactive minimum witnesses and
  the number $C_v$ of paths on this support list. Indeed the
  number of recorded run-path pairs is at most $r_v+C_v-1$, also
  when a path visits successive runs.

The same disjoint count as in 2195 §4 now gives (3): group $v$
contributes $k_v-r_v$ active chords, with $k_v$ the number of its
kept leaves, and misses $k_v-S_v+[g_v\ge2]$ active-to-inactive
incidences; all singleton paths together contribute one fewer edge
than their order per path. Since $G(L)\le\lfloor L/2\rfloor$,
(4) follows. Finally $q\le2\sin\lambda<2m$ and $F$ is strictly
increasing on $[0,.36]$. Thus $\delta\ge F(q)$ applies the support
test to every $B$ pair shorter than $q$, proving the additional
assertion by the chord formula.

This is a local transfer only. In particular no claim is made about
the remaining edges meeting $I$, a bound for the full minimum
multiplicity, or two rare lengths for arbitrary diameter forests.
The proof does not substitute an induced matching for a component
hypothesis in any rank-counting or gap-ordering argument.

## Supplementary checks

Run `python3 -IB verify.py` and compare with `replay.txt`.
The scalar tests include an exact degree-bounded interpolation check
of the containment factorization over the rationals extended by
$\sqrt3$. The graph tests enumerate every edge subset with the
disjoint-crossing property in a labeled cyclic order of sizes four
through ten. The adjacent column counts tests on an edge and a
three-element induced matching. The four case columns count graph
and center-pair tests in the order of [the supplement](exceptions.md);
they do not assert geometric realizability. No finite computation
is used for the general proof.
