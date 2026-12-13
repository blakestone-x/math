# Short sibling gaps reduce the cost of pruning diameter leaves

Let a finite planar set have at least three distinct distances,
normalized so the largest three are D>1>d. Write m for the
minimum, μ for multiplicity on unordered pairs and

    σ=D−1,     δ=1−d²,     w=√(D²−1/4)−√3/2.

Assume the diameter graph has at least two nontrivial components.
A pendant neighbor of O is a diameter mate of O having no other
diameter mate. At any chosen parent O with t≥3 pendant neighbors
list them as L₁,…,Lₜ in angular order along their short arc about O.
The list includes **all pendant neighbors** of O; other diameter
mates of O, if any, are not in this list. Put

    e_O = [L₁L₂=m] + [Lₜ₋₁Lₜ=m],
    r_O = number of consecutive m-gaps in this list.

**Lemma.** Prune each chosen list to its two extremes, leaving
every other site untouched. No original unit edge is lost and
at most two original d-edges are lost per list. If also

    m≤w,                  δ/m+m>√3,                         (1)

the d-loss is at most 2−e_O per list, including when m=w.
In particular, with u the number of removed sites and L the
total number of original d-edges lost,

    2u−L ≥ Σ_O [2(t−3)+e_O] ≥ 2 Σ_O max(r_O−1,0).           (2)

The first bound in (2), with e_O dropped, holds without (1).
These estimates concern original lengths; we do not assert that
the third rank is unchanged.

When O and its t pendants form a whole star component and (1)
holds with D<5/4, its contribution to the number of minimum
edges incident to active sites is at most

    t+1+max(r_O−1,0).                                      (3)

Here active means incident to a diameter, and we count each
edge incident to this component once. Thus (2) bounds twice
the possible excess in (3) above the component's site count.

## 1. Pruning at the original ranks

All rays from O to its diameter mates lie within an interval
of width at most π/3 by the diameter bound. In fact any two
such mates have separation <1. Choose a diameter AB in another
component. It crosses each of their spokes strictly, since
diameter endpoints are strictly exposed by the diameter disks
at their mates, and noncrossing disjoint diameters contradict
the strict diagonal sum inequality. The two mates therefore lie
on the same side of AB and both are within one of A and B.
With A,B at (±D/2,0) and the two mates in the upper half-plane,
both horizontal coordinates lie strictly between −D/2 and D/2.
For the higher mate, its distance to the other is strictly
smaller than to its farther endpoint among A,B, proving the claim.
This also gives D≤2.

We recall the angular deletion calculation of
[2086](../diameter-star-forests-all-deficits-2086/theorem.md),
needing no assumption that all O's mates are pendant.
For any site X≠O the squared distance to a point on the
diameter circle about O is

    OX²+D²−2D·OX cos θ,

where θ is the angle measured from OX. For the listed points
the angles are acute in absolute value by the diameter bound
(including θ=0); the full short interval thus lies in the same
open semicircle. This function is strictly convex there. Both
endpoint distances are at most one since the endpoints are
pendant. Consequently every interior distance is strictly
below one, proving the unit assertion.

If XLⱼ=d with 1<j<t, strict convexity between neighboring angles
forces one neighbor to be farther away and hence at one. Only
the extremes can have such a partner. The sole possibilities
are therefore

    XL₁=1, XL₂=d      or      XLₜ=1, XLₜ₋₁=d.

For the first set L₁=(0,0), L₂=(v,0), O=(v/2,H), H>0, and
X=(x,y). Then 2vx=v²+1−d². If y≤0,

    OX²=1+D²−vx−2Hy>D²

since v<1. Thus y>0 and the two circle equations give at most
one such X. The other end reflects. This includes t=3, where
the two tests concern the same deleted leaf. The tests were
on all original sites, so their sum bounds losses for any
collection of parents simultaneously.

## 2. The short-end obstruction

Under (1) let L,L′ be any two pendant siblings at distance m.
If XL=1 then XL′=1 as well. First, X cannot have OX=D by the
strict mate separation in §1. Thus OX≤1. If XL′≠1 then
XL′≤d, since L′ has only mate O. Therefore

    cos ∠XLL′ ≥ (δ/m+m)/2 > √3/2,       ∠XLO ≤ acos(D/2).

But ∠OLL′=π/2−asin(m/(2D)). In fact

    asin(m/(2D)) < σ/√3 ≤ asin(D/2)−π/6.

For the first strict sign, w²+√3 w=D²−1 gives w<2σ/√3
by substitution. Use asin v≤v/√(1−v²) at v=σ/(√3 D)
and 3D²−σ²>3. For the other sign integrate the derivative
of asin(D/2) from 1. Hence ∠OLL′ exceeds π/6+acos(D/2),
contradicting the angular triangle inequality. This proves
the shared-unit assertion with no exception at m=w.

A common unit partner of two siblings is not excluded in
general by this comparison. At a counted end of a pruned
list, however, one sibling is interior and has **no** unit
partner by §1. Thus neither has one, eliminating exactly
that end test from the upper bound on losses. This proves
the 2−e_O bound. Each list deletes t−2 sites. Of its t−1
consecutive gaps, t−3 are not end gaps, so r_O≤t−3+e_O.
Since e_O≤2, we get 2 max(r_O−1,0)≤2(t−3)+e_O,
establishing (2). The two ends refer to different potential
unit arms even if the deleted leaf is the same.

## 3. Minimum charges at a whole star

Active vertices in different components cannot be at m:
choosing their mates, Ptolemy gives separation at least
D²−1>w, as in [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md).
Within the star the only possible minimum edges are between
consecutive leaves since chord length strictly increases on
the short interval. For an inactive minimum neighbor X of an
active site L, a mate O gives XO≤1 and

    cos ∠XLO ≥ (D²−1+m²)/(2Dm)
              ≥ √(1−1/(4D²)) > √3/2,

using m≤w<√(D²−1). Thus L has at most one such neighbor,
regardless of sibling edges. The parent of t≥3 leaves cannot
have even one: D−d=σ+δ/(1+d)>m by (1), since σ/m>√3/2
and m≤w<.28 for D<5/4. Hence its inactive minimum neighbor
would be at unit distance from every leaf, impossible since
the three or more leaves are on a circle of radius D≠1.
There are therefore at most t+r_O minimum edges involving
this star, giving (3).

The proof is analytic. Neither the sharpness of the refined
loss bound nor a general rarity theorem is asserted here.
