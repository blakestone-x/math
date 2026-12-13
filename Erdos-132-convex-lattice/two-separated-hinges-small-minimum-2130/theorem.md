# A short separation forced by simultaneous excess at two separated hinges

Use the setting and notation of
[S: the separated-hinge sum](../sharp-separated-diameter-hinges-2122/theorem.md)
with **z=2**. Thus the whole diameter graph consists of two paths on
four vertices, h−2 single edges and any number of isolated sites, h≥4.
The paths are separated in the component cycle by at least one regular
(single-edge) component in either direction. Write D>1>d for the largest
three distinct distances, μ for multiplicities on unordered pairs, and set

    σ=D−1,    p=D²−1,    δ=1−d²,    w=√(D²−1/4)−√3/2.

Let m be the minimum distance. Here m is not a single count.

**Theorem.** If δ≤p and both μ(1),μ(d) exceed n, then

    m≤w.

Consequently in these circumstances the minimum is rare if
δ/m+m>√3. In particular δ≥p−2w² suffices with strict inequality
or with m<w; the whole closed band p−2σ²≤δ≤p suffices.

The proof does not require that any seam junction be selected.
We use S and its local input
[H: the single hinge](../low-deficit-diameter-single-hinge-2094/theorem.md).
In particular the numerical argument below is not a deduction from
the mere presence of two four-vertex paths.

## 1. Turns and the equality case

At either hinge use H's labels P–U–Q–V; the active cyclic order
contains

    … T P Q R … T′ U V R′ … ,     TT′=RR′=D.

In H's frame put Q=(0,0), U=(D,0),

    P=D(1−cos α,sin α),    V=D(cos β,sin β),
    x=PQ=2D sin(α/2),      y=UV=2D sin(β/2).

Here 0<α,β<π/3, x,y<d, and

    PV²=D²−2xy cos((α+β)/2).

We first prove the stronger scale control

    D<1.045,    p<.093.                                  (1)

In a projective half-turn, each hinge contributes the two turns
α,β between its three successive diameter lines. The h remaining
turns are the ordinary jumps of S. Indeed as the outward supporting
normal rotates, the two antipodal contacts progress in polygon
order: each oriented diameter supplies its own direction as
strict supporting normal at its head and the opposite normal at
its tail. At a shared endpoint the two directions are ordered
by their other endpoints. In particular the local order is
PU, QU, QV with the orientations toward U,U,V, or the reversed
or antipodally translated spelling. Each ordinary turn ω is between
disjoint diameters from distinct components, hence
2D cos(ω/2)≤2 by adding the two oriented vectors and exchanging
their heads. Thus ω≥2 acos(1/D)≥2√p/D. At each hinge PV≤1
gives xy≥p/2, so α+β≥(x+y)/D≥√(2p)/D. Consequently

    (8+2√2)√p/D ≤ π.

At D=1.045 the left side is greater than 22/7 (square using
√2>1.4142), and it increases in D. This proves (1).

Suppose for contradiction m>w. We have

    w²+√3 w=p,    1.13σ<w<2σ/√3,

by substitution using 0<σ<.045. No seam junction J=J(P,Q),
J′=J(U,V) is selected: its common diameter mate would be at
distance ≤w by H §1 or [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md).
By S both sums are tight: μ(1)=μ(d)=n+1 and ℓ=0.
In the simultaneous accounting of S there is therefore no
room to save a single unit. At either center, with no selected
seams, the allowance 3−r₀+b, r₀=[PV=1]+[PV=d], where b
is the number of central singles, counts at most two inward
slots and one tie. The tie requires two singles if present.
No other panel needs this center's allowance, and the exceptional
need in S §4 requires both seam selections. Thus **r₀=1, b=0
and both inward slots are used at each hinge**. The diagonal
at d, if any, is separately charged as in S.

On the right this gives an actual C with

    QC=1,      PC=d.

It is either an outer Q-position on its unit circle or the
passing polygon neighbor after V; the latter needs PV=1.
Write C=(cos θ,sin θ). By H §§1–3 the arc case uses θ>β/2.
The passing case has θ>β by polygon order, since Q sees
the next vertex after V before P. In either case θ+α/2<π/2:
for the arc use θ≤acos(D/2) and α<π/3, and for the
passing case the direction QP has argument π/2−α/2.
If θ=β then CV=σ, impossible. Reflect throughout at the
left slot, interchanging P,V and Q,U and α,β.

## 2. The comparison tilt

We give estimates for the **before-radial** situation
β/2<θ<β. Then C is a single, since the outer junction is
strictly beyond the radial step toward V. Put

    a=β−θ,    ρ=VC,    γ=asin(1/(2D)),
    2D(1−cos t*)=w²−σ²,      0<t*<π/2.

Thus 0<a<β/2≤γ, using y<1. By the cosine law
ρ²=σ²+2D(1−cos a), hence a>t*. On the unit circle at V
take the reference point Y* on the side of VQ toward C
with QY*=w. The angle QVY* is t*, and VQY* is γ:
its cosine is (p+w²)/(2Dw)=√(D²−1/4)/D.
In particular

    sin(t*)=w/(2D),       D−cos t*=w cos γ.               (2)

No selection or disk feasibility of Y* is assumed. We show
that

    CY*<d                                                   (3)

in either of the following cases.

* **PV=d, y≥x.** Now xy cos((α+β)/2)≤p. For fixed x the
  product y cos((α+β)/2) increases with β by the positive
  cosine of α/2+β. Thus x²(1−x²/2)≤p, forcing x<.315
  by (1) and monotonicity up to 1. Here θ<β indeed holds:
  H §3's inward-slot calculation, independent of any seam
  selection, gives

      sin(β+α/2)−sin(θ+α/2)
          = σ(D+1−x²−δ)/(2Dx)>2.73σ,

  since (2−.315²−.093)/(2·1.045·.315)>2.73.
  Hence a>2.73σ. Now
  γ−acos√(D²−1/4)<2.6σ: the difference vanishes at D=1,
  and its derivative is

      D/[√(D²−1/4)√(5/4−D²)] − 1/[2D√(D²−1/4)]
       < (2/√3)/√.157 − 1/(2·1.045) < 2.6.

  Therefore cos(γ−a)>√(D²−1/4)=(p+w²)/(2w).
  This proves CY*²=1+w²−2w cos(γ−a)<1−p≤d².
* **PV=1.** The radial point on QV has squared distance
  1−σ(D+1−x²)/D from P by interpolation. Since PC is
  greater by the angular order, and x>σ by PV=1
  and strict noncollinearity of P,Q,V with QV=D, we have

      δ < σ(D+1−x²)/D < 2σ−σ².                           (4)

  At a=t*, C and Y* would have equal transverse coordinates
  in the QV frame, with distance 2cos t*−D>0 by (2) and
  (1). For a between t* and γ this distance decreases
  since ∠CQY*=γ−a. Thus CY*<2−D<d by (4).

## 3. All panel comparisons, including a reversed ray order

In either case of (3) we claim

    CY<d                                                    (5)

for every actual V-position Y on the right list and also for
Y=N if VN=1, where N is the polygon neighbor after Q.
Indeed PY≤d by H §3: a V-position cannot have P as a
second support, and PN≤d by the scan or cut order. The rays
VP,VQ,VJ′,VY are in that order, and VC lies on the J′
side of VQ. These are the local ray orders of H §3, using
the geometric J′, not its selection: the clipped V-arc
starts at J′; the VN unit if present is beyond the ordinary
positions by active or cut order. All these directions are
acute to VQ. The tilt t=∠QVY satisfies t>t* by QY≥m>w.
Put t_C=∠QVC. For t≤t_C, (3) gives (5), since on the
unit circle at V distance to C decreases as the ray approaches
VC from the VQ side.

For PV=d this already suffices: as ρ<1,

    cos ∠PVY ≥ 1/(2d) > ρ/(2d) = cos ∠PVC,

forcing t<t_C. If PV=1 and ρ>δ, likewise

    cos ∠PVY ≥ (1+δ)/2 > (ρ²+δ)/(2ρ) = cos ∠PVC,

by (1−ρ)(ρ−δ)>0. Here ρ<1 in both cases since C is
an ordinary single with support Q.

We still need PV=1, w<ρ≤δ and t>t_C. Write
A=acos((1+δ)/2). Then t≤A while t_C≥γ: indeed
cos t_C=(p+ρ²)/(2Dρ) decreases up to √p, and at
ρ=w gives cos γ. Therefore ∠CVY≤A−γ. It suffices that

    2w cos(A−γ)>δ+w²,                                      (6)

since ρ≤δ<.093<cos(A−γ) and 2ρ cos(A−γ)−ρ² is
increasing there. To prove (6), its left side minus right
side is strictly decreasing in δ from 0 up to
b=2σ−σ²: the derivative is
2w sin(A−γ)/√(4−(1+δ)²)−1<0. At b multiply by 2D.
Using w²+√3 w=p, the difference becomes

    4Dσ²−(1+σ²)(p+w²)+w√(3−2b−b²).

For 0≤b<.1 the radical is at least √3(1−b/3−b²/3)
by squaring. Thus this is at least

    4Dσ²−2w²−σ²(p+w²)−(p−w²)(b+b²)/3 > 0.

For the final strict sign, w>1.13σ gives
√3 w=p−w²<2σ−.27σ², so w²<(4/3)σ²−.35σ³.
Also p+w²<2.11σ, p−w²<2σ, and b+b²≤2σ+3σ².
Substitution leaves at least .59σ³. This proves (6)
and hence (5) even at ρ=δ.

## 4. A genuine spare before the radial direction

We show that (3)–(5) save one unit in the S account, a
contradiction. This step needs **no selected seam**.
Use the right outer panel notation of H §3 and S §§3–4,
with m₁ V-singles and m₂ outer Q-singles; its allowance is
2+m₁+m₂. If a later outer Q-position occurs, omit C from
the panel list exactly as in S §4. It cannot pay L₂ or
an opposite tie by strict monotonicity and the last-position
rule. It cannot send or receive a transfer, being before
the radial direction; it is strict at pins, by interpolation
on the arc between radial directions. No earlier Q-position
is possible after the geometric seam and before C by its
P-distance. Only the inward slot uses C, so deleting its
unused panel credit changes none of the remaining payments,
including any incident marked junction.

Otherwise C is the sole outer Q-position. No tie in r is
possible by (5), and L₂ is absent: if VN=1 use (5) with
Y=N, otherwise N sees Q,U,V within d, so the radial
comparison gives NC<d. Here m₂=1 and the target allowance
is m₁+2, one below baseline. We give the simultaneous
checks since a leaf mark is no longer excluded by seam
selection.

* L₁≤m₁ and S₀≤1, since J′ is absent and an ordinary
  V-junction on the far end cannot pay L₁. At a saturated
  occupied end this leaves the half-unit. At other occupied
  ends the strict arm losses pay the ordinary mark and
  reciprocal as in H §3; only one ordinary mark is possible
  since C is strict. If V itself is marked its list is
  empty and VN<1 since N is a cut endpoint, so L₁=S₀=0.
* At F or S there is room for one active mark and no
  ordinary mark or transfer. At E, if V is marked then its
  list is empty and VN≤d; again L₁=S₀=0. There is no
  ordinary junction mark at this end then, and no receiving
  V-single. If V is not marked, one further unit fits.
  It covers any one of a junction mark, a V-single mark
  or an incoming receipt. A junction mark excludes a
  single mark toward the jump and all transfers. A
  V-single mark and receipt cannot coexist: a receipt
  on V excludes that mark by the two-circle test in
  H §3 and its local references, while a receipt on Q
  would require C on the opposite wing, beyond QV.
  No sending demand is needed here.

Thus no saving from a neighboring component has been used.
If PV=d, choose the reflected spelling with y≥x. The inward
position is not passing, and the calculation in §2 forces
θ<β, giving the contradiction. At **each** hinge we are
left with PV=1, and both inward slots must use positions
strictly beyond their respective radial directions, whether
ordinary or passing. This is stronger than PV=1 by itself.

## 5. Both positions beyond their rays

Choose y≥x anew at each hinge. At its left inward position Z
we have UZ=1, VZ=d, and in H's frame

    Z=(D−cos φ,sin φ),     φ=α+t,      t>t*.

Indeed φ>α by §4, and PZ>w gives the tilt inequality.
Also φ+β/2<π/2, by the reflected order of §1, including
the passing case. Put s=α+β/2. From PV=1, VZ=d,

    2Dy sin s=p+y²,
    δ=2y sin(s+t)−y²
     =σ(D+1−y²)/D + 2y[sin(s+t)−sin s].                   (7)

Since δ≤p, strict increase gives
sin(s+t*)<sin(s+t)≤D sin s. Hence

    tan s > sin(t*)/(D−cos t*)=tan γ.

Consequently y²−y+p>0 by (7). Also y≥√(p/2) from
the hinge product. The smaller root of the quadratic is
<2p<√(p/2) by (1); the larger exceeds .896 since
.896²−.896+.093<0. Thus y>.896. In particular

    α+β = s+β/2 > γ+β/2 > 7/8,

since asin v≥v and (1+.896)/(2·1.045)>7/8.

We also need numerical room in the other direction.
On y∈(.896,1), (p+y²)/(2Dy) increases, so
sin s<D/2≤1.045/2 and s<.551 (use sin u≥u−u³/6).
From (1),(2) and the bounds on w,

    .54σ < t* < .027,

since 1.13/(2·1.045)>.54 and sin(.027)>.045/√3.
Thus cos(s+t*)>.83 by 1−(.578)²/2>.83. From (7),

    δ > σ+2·.896·.54σ·.83 > 1.8σ,
    d²−y² < p(1+1/y)−δ
           < [2.045(1+1/.896)−1.8]σ < 2.54σ.             (8)

We now charge one particular ordinary turn to this hinge.
Rotate the frame so Q=(0,0), V=(D,0) and
U=(D cos β,−D sin β). Put R′=(D−A,B) with B>0:
the outgoing R′ lies on the opposite side of QV from U,
and R is on the U side, by the lifted order of §1.
Thus the turn ω to the direction R→R′ from Q→V is in
(0,π), with R′−R=D(cos ω,sin ω). Write l²=A²+B².
Since QR′≤1 and VR≤1, respectively,

    A ≥ (p+l²)/(2D) > .97σ,
    −A cos ω+B sin ω ≥ (p+l²)/(2D) > .97σ,

using (D+1)/(2D)>.97. The second sign follows by
squaring VR=|D(cos ω,sin ω)−(−A,B)|. If ω≤π/4 this
forces B>A+1.37σ since .97√2>1.37. But

    UR′²−y² = l²−(y²/D)A+2D B sin β
             > −A+1.55 B > 2.65σ,

as 2D sin β=2y√(1−y²/(4D²))>.896√3>1.55 and
.55·.97+1.55·1.37>2.65. This contradicts UR′≤d
(the two-step active chord) and (8). Therefore ω>π/4.

The local choice of reflection may select the ordinary jump
on either side of each hinge. The two selected jumps must be
distinct because a common one would make the hinges neighbors.
Even when the neighboring regular component is the same, its
two incident jumps are different. Together with the two internal
turns per hinge these are disjoint portions of the projective
half-turn, but their sum exceeds 7/4+π/2>π. This contradiction
proves m≤w.

By S §5 every pin has at least two d-partners. Therefore
[2120](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md),
case 1, gives minimum rarity if δ/m+m>√3. For m≤w the
function √3 m−m² is strictly increasing, and its value at w
is p−2w². Since w>σ the stated band follows. This last
step is conditional on the indicated numerical test; the
argument does not prove minimum rarity for every deficit.

The proof is analytic.
