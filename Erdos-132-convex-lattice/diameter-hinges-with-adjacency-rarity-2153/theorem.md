# Rare distances for diameter hinges with arbitrary adjacency

Suppose the entire diameter graph of n distinct planar sites has
h≥4 nontrivial components, each a path on four vertices (a hinge)
or a single edge. Allow arbitrary isolated vertices and every cyclic
order, including all h components being hinges.

**Theorem.** Two distinct distances occur on at most n unordered
pairs each. More precisely, if both the second and third largest
distinct distances occur more than n times, then the minimum
occurs at most n times.

The subfamily of separated hinges already has examples with both
excesses; see [2122 §5](../sharp-separated-diameter-hinges-2122/theorem.md).
The point of this synthesis is to allow arbitrary adjacencies, not
to infer the conclusion from a two-rank bound alone.

## 1. Quantities and local tests

Normalize the largest three distances as D>1>d. These ranks exist
by [2106 §3](../minimum-distance-rarity-supported-forests-2106/theorem.md).
Let z be the number of hinges, μ the unordered multiplicity,
m the minimum, and put

    σ=D−1,   p=D²−1,   δ=1−d²,   w=√(D²−1/4)−√3/2.

Suppose μ(1),μ(d)>n. By [2081](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
we have δ<p. If z=0 this is impossible by
[2057](../pure-diameter-matchings-four-or-more-2057/theorem.md).
If z=1 it is impossible by the [adjacent account L](../adjacent-diameter-hinge-account-2146/theorem.md),
which for z≥1 gives

    μ(1)+μ(d) ≤ 2n+z−ℓ−k,

with ℓ≥0 the cut excess and k the number of hinges saving one unit
by L §5. So z≥2 and at most z−2 hinges can save.

We use the notation of [C: the separated case](../separated-diameter-hinges-rare-distance-2140/theorem.md),
and the local inequalities of [T](../two-separated-hinges-small-minimum-2130/theorem.md),
[R](../two-separated-diameter-hinges-rare-distance-2133/theorem.md)
and [P](../protected-two-seam-hinge-2139/theorem.md).
We verify how the previous uses of separation are replaced. At each
hinge P–U–Q–V, use J,J′ on PQ,UV, x=PQ and y=UV as in T §1.
The faced ordinary gaps at the right are QR,VR′, with RR′ the
facing diameter of the next component; M,N are the immediate
polygon successors after V,Q in the list of actives and cut sites.

The angle computation in C §1 still yields

    D<1.045,    p<.093,    1.13σ<w<2σ/√3

by the projective half-period count (h ordinary turns and two
internal turns per hinge), also given without separation in
[the shared-turn test W §1](../adjacent-hinges-shared-turn-test-2144/theorem.md).
The local prerequisites are L §§1–2: the same pivot clipping,
passage through a unit diagonal, inward use C₀ on the Q-circle,
and the order VP,VQ,VJ′,VY when Y is an ordinary V-position or
Y=N with VN=1. In particular PY≤d for those Y by the support or
polygon scan, including when N belongs to another hinge.
Hereafter a comparison C₀Y<d at every such Y for a before-radial
inward single is used by **L §5 test 2**, not by an assumption
that an adjacent panel is regular. An unused central unit is
L §5 test 1. Those tests pay existing marks on their own panels
and allow simultaneous savings even across the same jump.

## 2. The minimum-scale tests

If m>w, no seams are selected, and C §1's center count gives
a saving unless PV∈{1,d}, both inward slots are used and no
central singles occur. In this remaining case choose x≤y.
At PV=d, T §§2–3 force a before-radial inward single at Q→P
and give the full strict comparison for L §5 test 2. At PV=1
either before-radial use gives that comparison, reflecting if
necessary. These calculations use only the numerical bounds,
inward use and order specified in §1. A use at the radial step
would give separation σ<m. Every nonsaving hinge therefore has
PV=1 and both uses strictly past radial. As in T §5 the two
internal turns sum to more than 7/8 and the ordinary turn at
the y-end exceeds π/4. Indeed T (7)–(8) use the position Z
with UZ=1, VZ=d and PZ≥m>w. The outgoing projection uses
QR′,VR≤1 and UR′≤d, which hold in L §1 for the facing edge
even at an adjacent hinge.

Take two nonsavers, which exist since k≤z−2. If their chosen
ordinary turns are distinct, disjoint portions of the projective
half-turn exceed 7/4+π/2>π. If they are the same turn, the
hinges are neighbors facing one another at their chosen ends.
Both satisfy W: at each use the x≤y spelling and the opposite
inward position Z just described, with α<φ<π/2−β/2 by passage
or outer arc order. W excludes both the same-row and the
different-row possibilities. Thus m≤w.

Next, if δ/m+m≤√3 then δ≤p−2w². The bracket of R §2 gives
JJ′<d even at virtual positions, so there is no inner tie.
Unless the center already saves, the two slots are used with
no central singles and PV∈{1,d}. Choosing x≤y, R §§3–4 give
a before-radial Q-single and the strict comparison with every
Y specified in §1. This uses no rank-count equality, only the
bracket, scale and local order. L §5 again gives the saving
at every such hinge, impossible. Hence

    m≤w,        δ/m+m>√3.                                   (1)

## 3. Equality surface, deletion and final count

If δ=p−2m² let r be the number of hinges where both seams are
selected with UJ=QJ′=m; otherwise put r=0. In the equality
case each such hinge saves by L §5. Indeed P §1 gives JJ′<d
and P §2 excludes the inward use with PV=1. In the only
remaining case needing a panel comparison, PV=d with both
slots used and no central single, P §3 gives that comparison
for the before-radial single, including Y=N if VN=1. Use
L §5 for payment; no separation hypothesis in P's **numerical**
comparisons is needed, and two savings on a shared jump have
different owners by L §5.

Let A be the diameter endpoints, B the other sites with a unit
partner, I the remaining sites. Let i₀,i₁,i₂ count sites of I
with zero, one and at least two d-partners, and J_B the sites of B
with at least two unit partners. C §2 now gives exactly

    J_B ≥ |I|+z+1,             2i₀+i₁≤z−ℓ−2−r.              (2)

For the first, use L (2), identical to the counts in C, and
the two disjoint end lists of each occupied jump. For the second
delete only the first two classes of I. No unit or diameter is
lost and at most i₁ pairs at d are lost, so d remains literal
and the unit count remains rich. If r>0 the protected active
and seam pairs still realize the original minimum; the same
local tests apply with the same original D,1,d,m and still
save r in L. If r=0 use only its baseline. This proves (2)
on the original classes as in C, even with adjacent hinges.

Finally C §§3–4 apply on the **original** configuration.
Their hypotheses for the local minimum graph are (1), the scale
bounds of §1, h≥4 and absence of sibling leaves; the seam
support and uniqueness facts follow from L §1. These steps
use no orientation or end assignment of a jump. Explicitly,
with E_A the minimum edges incident to A and E₂ those from B
to the last class of I, they give

    μ(m) ≤ n+4i₀+2i₁−[(|A|−E_A)+(J_B−E₂)],     E₂≤i₂.

Off the equality surface each of 2z distinct pivots contributes
a missing minimum incidence or a different unused seam to the
bracket, enough by (2). On the surface the first term is ≥z−r
from the unprotected hinges, and the second ≥i₀+i₁+z+1
by (2), again enough. This proves μ(m)≤n. The diameter has
h+2z<n pairs, proving the theorem in all cases.

The proof is analytic. No restriction was placed on the unit cuts,
but a three-vertex path, longer path or another type of nontrivial
component is outside this assertion.
