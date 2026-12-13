# A one-unit saving at a hinge with two minimum seams

Use the hypotheses and notation of
[S: the separated-hinge sum](../sharp-separated-diameter-hinges-2122/theorem.md)
with **z≥2**: the diameter graph on n distinct planar sites has h≥4
nontrivial components, z paths on four vertices (hinges) and h−z
single edges (regular components). Consecutive hinges in the component
cycle have at least one intervening regular component, also at the
wrap. Isolated sites and unit cuts are allowed. Normalize the three
largest distinct lengths to D>1>d and put

    σ=D−1,   p=D²−1,   δ=1−d²,   w=√(D²−1/4)−√3/2.

Write m for the minimum length and μ for unordered multiplicities.
At a hinge P–U–Q–V write J,J′ for the seam junctions on PQ,UV,
respectively, as in S §1. Call the hinge protected if both junctions
are actual sites and

    UJ = QJ′ = m.

**Lemma.** Suppose μ(1)>n and δ=p−2m². If r hinges are protected,
then, with the same cut excess ℓ as in S,

    μ(1)+μ(d) ≤ 2n+z−ℓ−r.

This is an equality-surface refinement. No assumption is made on
the d-degrees of sites without a diameter or unit partner.

## 1. Scales and the central account

We use the local hinge calculations of
[H](../low-deficit-diameter-single-hinge-2094/theorem.md),
[T](../two-separated-hinges-small-minimum-2130/theorem.md)
and [R](../two-separated-diameter-hinges-rare-distance-2133/theorem.md).
In each application below we specify the local facts, not the
two-hinge conclusions of T or R. Since δ<p we have all accounts
of S. The scale argument in T §1 uses at least two hinges, not
exactly two: the h ordinary turns and two internal turns per hinge
in the projective half-turn give

    π ≥ (2h+√2 z)√p/D ≥ (8+2√2)√p/D.

Thus D<1.045, p<.093, and 1.13σ<w<2σ/√3 as there.

At a protected hinge take H's coordinates

    Q=(0,0),   U=(D,0),   P=D(1−cos α,sin α),   V=D(cos β,sin β),
    x=PQ=2D sin(α/2),     y=UV=2D sin(β/2),   0<α,β<π/3.

The function √(D²−t²/4)−√(1−t²/4) is strictly increasing on
[0,1], by rationalizing. It has values σ,w at the endpoints.
At x,y (both strictly between zero and one) it gives UJ,QJ′ by
H §1. Consequently x=y, α=β and

    σ<m<w,      p=2m√(1−x²/4)+m².

Write X(θ)=(cos θ,sin θ). Then J=X(θ₀), 0<θ₀<β/2, and QJ′
bisects the angle UQV. As in R §2, throughout 0≤θ≤β we have

    1−X(θ)J′² ≥ (p−σm²)/D > p−2m²=δ.                     (1)

Indeed the weakest comparisons are at the two bracket ends,
where the formula follows from UJ′=VJ′=1. The strict difference
multiplied by D is (D+1)(m²−σ²)>0. In particular JJ′<d.

By H §4 the two inner lists have no tie, since distances between
them decrease from J,J′. Thus the central allowance 3−r₀+c of
S §1, with r₀=[PV=1]+[PV=d] and c the number of central singles
here, pays only the two inward slots; PV at d is paid separately.
It saves at least one unless

    r₀=1,    c=0,    both inward slots used.               (2)

No panel saving is needed for the exceptional central payment of
S §4, which requires an inner tie. Under (2) the Q→P use is an
actual point C=X(θ), PC=d, θ>β/2 and θ+β/2<π/2. These are the
slot and angle facts of H §§1–3 and T §1: the ordinary position
has θ≤acos(D/2), and a passing position requires PV=1 and
β<θ<arg(QP)=π/2−β/2. Neither statement uses m>w.

## 2. The unit diagonal: an interval too short to contain an inward use

For PV=1 symmetry gives V−P=(1,0): its first coordinate is
D(2cos β−1)>0. Hence cos β=(D+1)/(2D) and x²=Dσ. The radial
comparison at θ=β is

    PX(β)²−d² = 1−2σ cos β+σ²−(1−p+2m²)
               = σ²(2+1/D)−2m² > 0,

since 2m²<2w²<8σ²/3 and D<1.045<3/2. For a second comparison
rotate J about Q through β. In complex coordinates,

    J=U−m exp(−iβ/2),      C*:=X(β+θ₀)=V−m exp(iβ/2).

This is the perpendicular-bisector formula on PQ followed by the
rotation. Consequently

    PC*² = 1+m²−2m cos(β/2)
         < 1+m²−2m√(1−x²/4) = d²,

because sin(β/2)=x/(2D)<x/2. Both comparisons are within the
same strictly decreasing branch of
PX(t)²=1+x²−2x sin(t+β/2). Indeed x²=Dσ<.048 implies
β<π/4, and β+θ₀+β/2<2β<π/2. Using the angular range of C,
we must have β<θ<β+θ₀. Distance to V strictly increases
on this interval, from σ to VC*=m. Thus VC<m, impossible.
The reference C* need not be a site; C and V are distinct
actual sites since their Q-distances differ.

## 3. The d diagonal: the saving belongs to this hinge alone

If PV=d then C is not passing and

    sin(β+α/2)−sin(θ+α/2)=σ(D+1−x²−δ)/(2Dx)>0

by H §3, so θ<β. It is an outer Q-single before the radial
direction. For any V-position Y of the right panel, including
J′, and for the polygon neighbor N after Q if VN=1, H §3 gives
PY≤d and the order VP,VQ,VJ′,VY with the last two possibly equal.
VC is on the J′ side of VQ, acute to VQ. Since ρ=VC<1,

    cos ∠PVY ≥ 1/(2d) > ρ/(2d) = cos ∠PVC.

Thus VY is at or before VC, giving CY≤CJ′<d by (1). This is
precisely the PV=d comparison needed for the panel saving of
R §4; we used (1), not R's hypothesis δ≤p−2w².

For clarity, that local payment uses only C strict in each pin
disk (by H §2's radial interpolation), C before the radial
direction, and the comparisons just made. If a later outer
Q-position occurs, C is not the last, so pays no L₂ flank or
opposite tie and participates in no transfer. Strike it from
the panel calculation as in S §4, saving one single allowance.
Otherwise it is the sole outer Q-position, since earlier open
positions would see P strictly between d and one. Then opposite
ties and L₂ are zero: use Y=N if VN=1, otherwise use H §3's
strict bracket at N. The remaining V slots and marks fit
2 plus the number of V-singles, by R §4's simultaneous F,S,E,O
checks. These allow a routed junction mark, and count the occupied
half-charge and strict-arm credits on the same side only. In
particular no credit is taken at a neighboring regular component.
The single still pays the inward slot, which was already included
in the central account: only its unused **panel** allowance is saved.

Thus one unit is saved at each protected hinge, either in the
center or on its own right panel. All of S's end routing remains
valid: the panel calculation allows the existing incoming charges,
can forgo an unnecessary outgoing demand, and assigns no additional
one. The chosen panels have distinct incident jumps by separation,
even when the intervening regular component is shared. The central
accounts and their singles are disjoint from these panel allowances.
Summing in S proves the lemma. The proof is analytic.
