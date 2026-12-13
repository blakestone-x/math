# Rank-two and rank-three costs of insertions up to the ends of a long spine

Let n distinct planar sites have greatest three distinct distances
D>1>d in decreasing order. Count unordered pairs by μ and set
p=D²−1, δ=1−d², w=√(D²−1/4)−√3/2.

Suppose the positive-edge components of the entire diameter
graph arise from h≥4 paths of edge counts t_j≥1 by adjoining
pendant vertices. On an enlarged path require t_j≥4. At any
chosen nonleaf vertex U of such a path add k_U≥1 neighbors
of degree one; impose no spacing rule. There are no other
modifications and arbitrary isolated sites are allowed.
In particular insertion at one or both **end pivots** of a
long spine is allowed. The spine is the path on the original
nonleaf vertices and must have at least three vertices for
any enlarged component. This theorem does not address an
enlarged one- or two-vertex spine.

On each enlarged path use the **extreme spelling**: at an end
pivot retain the pendant neighbor extreme among its mates on
the side away from its nonleaf mate. This just renames the
original end leaf, without changing t_j or k_U. Use core to
denote the resulting paths. Put M=Σ(t_j−2)₊, their number of
spine edges. A cut joins two inactive sites at one, where an
inactive site has no diameter partner. As in
[R §§1–2](../path-forest-two-rank-sum-2171/theorem.md),
let ℓ be the sum over occupied ordinary jumps of the number
of components in the cut graph on the jump's cut endpoints,
minus one per such jump.

For each spine edge with just one chosen end U, spell the
core window Q–U–P–W. Put g=QW. Count these edges at U by
b_U. Denote by a_U the number of these edges with g<d.

**Theorem.** If δ≤p and μ(1)>n, then

    μ(1)+μ(d) ≤ 2n+M−ℓ−Σ_U (2(k_U−1)+[k_U=1]a_U),            (1)

where the sum is over the chosen vertices. More precisely, on
an edge with one chosen endpoint the contribution to the
last correction, beyond 2(k_U−1), can be taken to be
2−λ if g<d and 1−λ if g=d, where λ counts contacts at 1
or d lost in that edge's one-dimensional array of §1.
We do not infer rarity from (1) in general.

Use the local accounts, not the restricted theorem statements,
of [I: separated insertions](../internal-diameter-path-insertions-2189/theorem.md)
and [B: adjacent insertions](../adjacent-internal-diameter-path-insertions-2192/theorem.md).
We also use the terminal payment of
[A §5](../adjacent-diameter-hinge-account-2146/theorem.md)
in the path setting checked by R §2.

## 1. Suppression and actual losses

Use the row order of the
[forest scan §1](../high-deficit-arbitrary-diameter-forests-2081/scan.md)
through (S1). At an end pivot U its nonleaf mate P is extreme
among its diameter mates: the other spoke at P crosses every
spoke from U to a pendant, so those pendants all lie strictly
on one side of UP. Retain the opposite extreme Q. At pivots
inside the spine the two nonleaf mates are the two extremes.
Thus every deleted site is still strictly between retained mates
along the short arc of its fan, and neither end of either
component row is deleted. Ordinary jumps, cut endpoints and ℓ
are unchanged. The retained n′=n−Σ k_U sites consist of the
core paths and all original isolates.

For the inserted row at U between P,Q use the two-circle count
of I §1 on sites X seeing P,Q within one. It gives at most
two lost d pairs and no lost units outside the arrays of B §1.
The only change is that if Q itself is a core leaf it has no
additional mate beyond U; thus no array at UQ arises. The count
of two is unchanged even there: a witness at unit distance
from Q need not be central, but its intersection with the d
circle about the nearest inserted leaf is unique within D of U
by the same signed height test.

For a spine edge UP with at least one chosen end, the array
contains all pairs between U's mates other than P and P's
mates other than U. Order each list away from its excluded
mate toward its other extreme. As in B §1 each coordinate
increase strictly decreases distance: the relevant diameters
cross and the two mate angles are below π/3. The last pair
QW is retained. With one chosen end there are at most
λ≤min(k_U,2) losses at the two ranks, g≤d, and g=d forces
k_U=1 and the sole loss is a unit. With both ends chosen
there are at most three losses and g<d. Each array loses at
most one unit, and there are at most two incident arrays per
chosen pivot. The diameter and one therefore survive as in B
§1 by μ(1)>n and n≥2q, where q counts chosen pivots.

Let b=Σ b_U and B₂ be the number of edges with both ends chosen.
Thus b+B₂≤M. With original rank labels on the retained set,

    μ(1)+μ(d)−μ′(1)−μ′(d) ≤ 2q+Σ_edges λ+3B₂,               (2)

where λ is summed just on the b one-chosen-end edges.
No retained-unit richness is presumed.

## 2. The sharper saving per window

Reserve

    c(e)=1  for a one-chosen-end edge with g=d,
    c(e)=2  for a one-chosen-end edge with g<d,
    c(e)=3  for an edge with both ends chosen.

We show

    μ′(1)+μ′(d) ≤ 2n′+M−ℓ−Σ_e c(e).                        (3)

If no d pair remains, the unit count in B §2 gives
2n′−ℓ−μ′(1)≥M+b+B₂. This suffices because
Σ c(e)≤2b+3B₂≤2M+b+B₂. Otherwise use the retained low-deficit
path account I §2 and B §2. Its scale and scan hypotheses remain
valid (h≥4, D<1.084, p<.172, δ≤p, core paths and actual ranks).
The bases are 3−[g≥d]; d-diagonals are counted separately. The
other costs at a window are one per inward slot P→Q and U→W
and at most one inner tie. It suffices to pay P→Q separately
whenever U is chosen, the reflected slot separately whenever
P is chosen, and the tie separately whenever either is chosen.

This holds in the upper subrange δ>p−2w² exactly as in B §2.
Indeed use YP=1,YQ=d on P→Q. Then every inserted L at U
satisfies YL≤d by (S1); UY≤1 since only P,Q remain as mates
of U. The short-root calculation I §3 applies without needing
another mate at Q, and forces δ<p−2w². Thus this slot is
unused. Moreover the seam at U cannot be selected by I §5
since a hidden leaf would see it strictly between d and one.
Consequently any inner tie involves a single; pay by that
single using B §2's no-reuse rule with any other seam
overruns. This leaves at most one base charge at a one-chosen-end
edge and none at a two-chosen-end edge.

Take δ≤p−2w². All inner ties disappear by R §4, including
at equality. We now pay every used P→Q as specified, **also
when g<d**. This is the change relative to B.

## 3. The end-pivot test for g≤d

Use the frame of R §1, locally relabeled for Q–U–P–W:

    P=(0,0), U=(D,0), Q=D(1−cos α,sin α),
    W=D(cos β,sin β), Y(θ)=(cos θ,sin θ),
    α,β∈(0,π/3), θ₀=asin(PQ/2)−α/2∈(0,β/2).

Let J be the seam supported at Q,P and J′ the one supported
at U,W. A use of P→Q needs YP=1,YQ=d. A passing assignment
would require g=1 by R §2. The endpoint J sees Q at one.
If P is an interior spine vertex, its other endpoint projects
strictly closer to Q than W does, as in R §3. If P is an end
pivot the outer junction is past PW. The radial step Y(β)
on PW is strictly inside Q's d-disk by convexity on PW since
QP<d and QW=g≤d. Along the feasible arc from J the distance
to Q decreases up to and past this ray while needed:
the P-argument of Q is π/2−α/2>π/3 and the P-ray angles
under consideration are ≤acos(D/2)<π/3 by the U-disk. Hence
the use is by an ordinary single Y=Y(θ) with θ₀<θ<β.

Central singles are available, even on the neighboring half,
since all center ties are absent. It remains to check a terminal
outer single with β/2<θ<β. For each ordinary W-list position
Z, and for the actual polygon neighbor N of P on the outgoing
side if WN=1 (take Z=N), R §2 gives QZ≤d by support or polygon
order, and the rays occur in order WQ, WP, WJ′, WZ.
This comparison uses no selection of J′ or mate at Q beyond U.
The ray WY is acute to WP on the WJ′ side by θ<β, with
0<ρ=WY<1. Therefore

    cos ∠QWZ ≥ (g²+1−d²)/(2g)
               > (g²+ρ²−d²)/(2gρ) = cos ∠QWY,

the strict difference having numerator
(1−ρ)(ρ+d²−g²)>0 over 2gρ. Angles from WQ are measured toward
WP and the W-list as in R §3 (the angle QWP and the two tilts
from WP are acute). Thus WZ precedes WY and
YZ≤YJ′<d by R §4, which bounds the entire interval 0≤θ≤β.
This verifies the hypotheses of the second test in A §5:
the center fits its base before this saving, and the strict
comparison includes the actual next neighbor if required.
The independent terminal allowance pays the slot. Even if the
other end of this window is also chosen there is no second
payment from this panel.

Finally, all such payments are simultaneous. Distinct terminal
panels use the actual shared-jump rules of A §5 as checked
in R §2; no panel has two incident windows. A single used at
two distinct windows would need one support P with chosen
neighbors U,W and the two equalities YQ=YT=d along
Q–U–P–W–T. This is precisely the two-sine obstruction in B §4.
In using B we replace its reservation by the stronger one in §2
above: an edge with g<d and only U chosen now requests the same
single payment as an edge with g=d. We never count the two
budgets additively. Thus even a new request competing with an old
one would require exactly that same two-sine configuration.
The proof of B §4 requires only p<.172, D<1.084, the two short-root
tests, QT≤1, the two diagonal bounds and the ray PY between
PU and PW. All hold here even if Q,T are both terminal leaves:
P is interior and each of its neighbors has two core mates.
In particular no extra turns outside this five-site chain
were assumed. There is no conflict on bisectors because
each single allowance is used at most once.

This gives (3). Adding (2), the correction beyond 2(k_U−1)
is c(e)−λ on each one-chosen-end edge; this is nonnegative
and at least one if k_U=1 and g<d. Hence (1).
