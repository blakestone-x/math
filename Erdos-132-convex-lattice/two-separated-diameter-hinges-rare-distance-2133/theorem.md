# Two separated diameter hinges: a rare length beyond the three-rank obstruction

Let n distinct planar sites have whole diameter graph consisting of

* two paths on four vertices, called hinges,
* h−2 single edges, h≥4,
* any number of isolated vertices.

Assume the hinges are **separated**: in the cyclic component order of
[S](../sharp-separated-diameter-hinges-2122/theorem.md)
they are not neighbors, including across the cyclic seam. Equivalently,
choose one diameter from each nontrivial component; in their projective
direction order at least one single-edge component intervenes on each
of the two routes between the hinges. The block description in S §1
shows that this is independent of the choices.

**Theorem.** At least two distinct distances occur on at most n
unordered pairs each. More precisely, if both the second and third
largest distinct distances occur more than n times each, then the
**minimum** occurs at most n times.

The hypothesis of the more precise assertion is realizable:
[S §5](../sharp-separated-diameter-hinges-2122/theorem.md)
uses [2100](../top-three-path-forest-obstructions-2100/theorem.md)
to give examples for every odd h≥5 in this class. No conclusion is
claimed for adjacent hinges, three or more hinges or other tree
components.

## 1. The remaining numerical alternative

Normalize the three greatest distinct lengths as D>1>d and write
μ for multiplicities, m for the minimum. The diameter has
h+4<n pairs, and m is strictly smaller than D. Suppose μ(1),μ(d)>n.
Write

    σ=D−1,    p=D²−1,    δ=1−d²,    w=√(D²−1/4)−√3/2.

The [high-deficit inequality](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
applies to every diameter forest with h≥4 nontrivial components,
with or without cuts or isolated sites. It gives μ(1)+μ(d)≤2n
if δ≥p and μ(1)>n. Thus we have δ<p. The three lengths exist by
the matching transversal of S §1 (also by the high-deficit paper's
scale argument, independent of its deficit condition).

By S, μ(1)=μ(d)=n+1, the cut excess ℓ vanishes, and every site
not incident to a diameter or a unit pair has at least two d-partners.
In particular the sum bound of S is tight, and saving even one
unit within its simultaneous accounts is impossible. By
[T](../two-separated-hinges-small-minimum-2130/theorem.md)
we have m≤w and

    D<1.045,     p<.093,     1.13σ<w<2σ/√3,    w²+√3 w=p.

If δ/m+m>√3, case 1 of the
[mixed-edge theorem](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md)
gives the result. Its other hypotheses hold: there are no sibling
leaves, we have a forest with at least four edge-bearing components
and the stated scale and two-partner facts. **Suppose then that**

    δ ≤ √3 m−m² ≤ √3 w−w² = p−2w².                         (1)

Here the quadratic is increasing on [0,w]. We will exclude (1).
In contrast to the argument for m≤w in T, we must allow actual
seam junctions.

## 2. The radial bracket is strict, even at virtual endpoints

Use [H](../low-deficit-diameter-single-hinge-2094/theorem.md)
and S at one hinge. In H's labels the path is P–U–Q–V, with

    Q=(0,0),   U=(D,0),   P=D(1−cos α,sin α),   V=D(cos β,sin β),
    x=PQ=2D sin(α/2),    y=UV=2D sin(β/2),    0<α,β<π/3.

Take x≤y by reflection. The seams J,J′ on PQ,UV are the geometric
junctions of the corresponding unit circles in the active disk
intersection. In particular UJ,QJ′≤w, by the common-mate formula
in H §1, and the direction QJ′ bisects UQV. Put X(θ)=(cos θ,sin θ).
On the entire bracket 0≤θ≤β, including any virtual positions, we have

    1−X(θ)J′² ≥ (p−σ·QJ′²)/D ≥ (p−σw²)/D > p−2w² ≥ δ.      (2)

Indeed the least left side is at a bracket end, where X is the
unit step to either U or V; both of those centers see J′ at one.
Interpolation gives the first expression. The strict difference
after multiplying by D is (D+1)(w²−σ²)>0. This includes JJ′<d,
since J=X(θ₀) with 0<θ₀<β/2.

By H §4 distances on the two inner lists decrease from their
geometric first positions J,J′. Hence no inner-list tie is
possible. At this hinge the S center allowance besides the
separately paid diagonal is 3−[PV≥d]+b, with b the number
of central singles. It now pays only the two inward slots.
S §4 never needs its extra side saving, since that need would
require an inner-list tie. Thus at each hinge

    PV∈{1,d},     b=0,     both inward slots used.             (3)

Otherwise that hinge alone would save one.

Take the inward Q→P use. As in T §1 it is an actual site C with

    QC=1,    PC=d,     C=X(θ),     θ>β/2,     θ+α/2<π/2.

This includes the possible passing position M, the neighbor
after V in the polygon of active and cut sites; that use requires
PV=1 and θ>β. For θ≤β the position must be an ordinary
Q-single: the geometric outer junction is strictly beyond β.

## 3. With x≤y the inward use must be before the radial direction

For PV=d the calculation of H §3 gives

    sin(β+α/2)−sin(θ+α/2) = σ(D+1−x²−δ)/(2Dx)>0.

Both angles are below π/2, so θ<β.

For PV=1 suppose instead θ≥β and write t=θ−β≥0, B=β+α/2.
The diagonal identity in H §1 gives p=2xy cos((α+β)/2)>x²,
hence x<.305. We have

    2Dx sin B=p+x²,     δ=2x sin(B+t)−x²≥σ(D+1−x²)/D.

By (1) this forces

    x² ≥ 2Dw²/σ−p > .5σ,

since 2·1.13²−2.045>.5. Thus x(1−x)>.695√(.5σ)>p,
using .695²/2>2.045²·.045. In particular

    sin B < 1/(2D),     B<γ:=asin(1/(2D))<π/6.

Take the reference tilt t* of T §2, so
sin t*=w/(2D), D−cos t*=w cos γ. We have
tan B<tan γ=sin t*/(D−cos t*), or
sin(B+t*)>D sin B. But δ≤p gives sin(B+t)≤D sin B,
so t<t* since B+t<π/2.

Consequently VC<w by the cosine law, and ∠QVC≤γ.
For the latter, as VC increases from σ to w the cosine
(p+VC²)/(2D·VC) decreases to cos γ, since w²<p.
Also ∠QVP<π/6: the angle is acute by QV=D, VP=1,
QP=x<.305 and has sine ≤x/D. Both VC and VP point to
the same side of VQ (VC may be along VQ). Therefore
∠PVC<π/6. On the other hand with ρ=VC≥m we have

    cos ∠PVC = (ρ²+δ)/(2ρ) ≤ √3/2,                         (4)

using (1) and ρ<w. This contradiction includes the radial
equality t=0. In both diagonal cases we have proved θ<β.

## 4. The before-radial single leaves a unit unused

We complete the strict comparison underlying the side saving.
Let Y be any actual V-position in this panel, including J′
if selected, or the neighbor N after Q if VN=1. Thus VY=1
and PY≤d by H §3. Its rays VP,VQ,VJ′,VY occur in this order,
with the last two allowed to coincide. The ray VC is on the
J′ side of VQ and acute to VQ, since θ<β and QV=D.
As before let ρ=VC, now with m≤ρ<1 since C is a single.

For PV=d,

    cos ∠PVY ≥ 1/(2d) > ρ/(2d) = cos ∠PVC.

Thus VY precedes VC. Whenever VY is at or before VC we
have CY≤CJ′<d: distance from C to the V-circle decreases
up to its own ray, and (2) applies to C.

If VY follows VC, we must then have PV=1. Inequality (4)
still holds: on [m,1] the concave function √3 ρ−ρ² has
both endpoint values ≥δ by (1) and δ<p<.093. But
cos ∠PVY≥(1+δ)/2>1/2 by PY≤d. Consequently
∠CVY=∠PVY−∠PVC<π/6≤∠PVC, giving CY<CP=d.
Thus **CY<d** for all the listed Y, in either order.

For clarity we verify the saving in the presence or absence
of each seam. Use S §§3–4 and H §3 with m₁ V-singles and
m₂ outer Q-singles. This right panel has allowance 2+m₁+m₂.
C is before the radial direction and is strict in every
pin disk by interpolation; it cannot send or receive any
ordinary-jump transfer. If a later outer Q-position occurs,
omit C for the side calculation just as in S §4. No opposite
tie or flank L₂ can use this nonlast point; no paid position,
mark or transfer changes. The inward slot is separate. This
saves one even if the ordinary junction is marked.

Otherwise C is the sole outer Q-position: earlier open
positions would see P at distances strictly between d and
one. Thus m₂=1. The just-proved comparison gives r=0
in H §3's notation, and L₂=0 as well: use Y=N if VN=1,
and otherwise N sees Q,U,V within d, so the strict radial
bracket in H §3 gives NC<d. It remains to fit m₁+2.

* The other two slots L₁,S₀ cost at most two in total.
  At a vacancy F or S this is enough unless V is marked;
  then its list is empty and L₁=0, so the active mark fits.
* At E, L₁+S₀≤m₁+1 by H §3 (MJ′<MQ≤d). If V itself
  is marked its list is empty and VN<1, so both slots
  vanish. Otherwise there is room for a junction mark,
  a V-single mark or an incoming receipt. These are
  exclusive by S §§2–4: a marked junction excludes
  the single mark and all transfers; a receipt on V
  excludes its single mark by the two-circle comparison;
  and C is before the radial direction, so cannot be
  the receiving Q-single. No sending demand is needed.
* At O the strict-arm credits pay ordinary marks and
  any end reciprocal as in H §3: C is unmarked, leaving
  at most one ordinary mark. A marked V has empty list,
  VN<1 and L₁=S₀=0. At saturation the spare half-unit
  also fits, since L₁+S₀≤m₁+1: when m₁=0 the possible
  exception MJ′=d is excluded by H §3's saturated test.

These are the simultaneous charges, with no separate credit
for either seam and no need for savings from a neighbor.
The one unused panel unit contradicts tightness. This
excludes (1). Hence the minimum is rare when both ranks
are rich, and the diameter and one other length are always
rare in the stated family. The proof is analytic.
