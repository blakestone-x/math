# A pinned multiplicity bound for visible sites

For a finite set S of distinct planar sites put D=diam(S). Call
a site Q **visible at scale L** if there exists a point W, not
necessarily in S, with

    |WQ| = max_{Y∈S} |WY| ≤ L.

Write V_L for these sites. Such a W will be called a witness.
Every visible site is a strict hull vertex: its tangent line to
the enclosing disk exposes it alone. We assume |S|≥2.

**Theorem.** Take any sites X,P with |XP|=L>0. For each
0<d<L satisfying

    D² < L²+d²,                                               (1)

at most two members of V_L are at distance d from X. There is
at most one on either side of the line XP. More precisely,
on each side, scanning from XP in increasing absolute angular
deviation in the acute sector, after a visible site Q with
|XQ|<L all later sites are strictly closer to X than Q.

In particular, for **any** diameter endpoint X and any d strictly
between zero and D, at most two sites of V_D have distance d
from X. This includes all diameter endpoints and all sites
farthest from any site of S. No regularity, size or multiplicity
assumption is required.

## Proof

Translate X to zero, and write p,q,r for the vectors from X to
P,Q,R. If Q is visible, Q cannot be strictly between X and P
on a line segment. Consider a site R farther around the same
side with

    0 < ∠PXQ < ∠PXR < π/2.

Suppose |q|<L and |r|≥|q|. The angular inequalities give

    q = αp+βr,       α,β>0,       β=|q| sin(∠PXQ)/(|r| sin(∠PXR)) < 1.

Since Q is a strict hull vertex, it cannot belong to triangle
XPR, so α+β>1. These statements are just for this triangle;
we do not need X in the interior of a polygon or a cyclic list
starting at a particular site.

Take a witness W for Q and set v=W−X. Using |WP|≤|WQ|≤L
and |WR|≤|WQ|, subtraction of squares gives

    2v·p ≥ |v|² ≥ 0,
    2v·(p−q) ≥ |p|²−|q|² > 0,
    2v·(r−q) ≥ |r|²−|q|² ≥ 0.

As α>1−β>0, these inequalities imply

    v·q = α v·p + β v·r
        ≥ (1−β) v·p + β v·r > v·q,

a contradiction. In particular, **no sign for v·q is needed**.

Every site Q at d under (1) makes an acute angle with XP or
lies on the forward ray, because 2p·q≥L²+d²−D²>0. In the
forward-ray case it is not visible. Distinct sites at d have
distinct rays. Thus on either side at most the last ray among
the sites at d can give a visible site. The two sectors are
defined by signed angles relative to XP and so work unchanged
across any angular coordinate seam. Taking L=D proves the
diameter-endpoint specialization.

## Third-rank application

Scale the second-largest distinct length to 1, and suppose the
third-largest length d exists with D²<1+d². Write A for diameter
endpoints, C for all endpoints of unit pairs having **both**
ends outside A, and H for all endpoints of diameter or unit
pairs. If A⊆V₁ then

* C⊆V₁, since the other end of such a unit pair is within one
  of every site;
* every X∈H has at most two neighbors at d in V₁: take a unit
  partner if possible, or a diameter partner and use V₁⊆V_D;
* on H∩V₁, the graph at d therefore has maximum degree two and
  at most |H∩V₁| unordered edges. In particular the induced
  graph on A∪C has this degree bound. If H∩V₁=S, then d occurs
  at most |S| times, so it is rare as is the diameter.

Here a diameter occurs at most |S| times even without the theorem:
disjoint diameters must cross by the strict diagonal-sum inequality,
so in the cyclic lexicographic lift (i,j), i<j<i+a, on the a
diameter endpoints, the second coordinate cannot decrease. The
total coordinate increase per period is 2a, and at least one
coordinate advances at every step. Thus there are at most 2a
oriented diameters (the two-endpoint case is immediate).

Two sufficient conditions for the premise A⊆V₁ are useful.

1. Each diameter endpoint Q has a diameter partner P of degree
   one in the diameter graph, and D≤(1+√5)/2. In particular this
   applies to a matching under this size bound. Put s=(D−1)/D
   and W=P+s(Q−P), so |WQ|=1. For any site T≠Q we have |PT|≤1
   and |QT|≤D, giving
   2(Q−P)·(T−P)≥|T−P|². Thus

       |WT|² ≤ (1−s)|PT|²+s²D² ≤ 1−s+s²D² ≤ 1,

   since sD²=D(D−1)≤1.

2. The diameter endpoints form a regular even polygon of
   circumradius R<1. For Q∈A take W on the segment from the
   center to −Q, in centered coordinates, at radius 1−R.
   This is possible since D=2R>1. Then W is within one of all
   of A by the triangle inequality, with equality at Q. Every
   other site is within one of all of A, hence of W by
   convexity.

The premise D²<1+d² automatically implies the size bound in
item 1. The more general diameter-endpoint specialization uses
no such bound.

The third-rank application is a statement on visible sites, not
a reduction of general sets to that case. In particular, having
a unit partner only in A is not here a proof of visibility at
scale one. Sites without any diameter or unit partner are also
not covered as sources. This does not resolve the general
[Erdős–Pach question](https://www.erdosproblems.com/132).
