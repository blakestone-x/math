# Original pin reserves and protected windows in diameter path forests

Let a set of n distinct planar points have diameter graph consisting of
h≥4 paths of positive edge counts t₁,…,t_h and arbitrary isolated
vertices. Use the three largest distinct lengths D>1>d after scaling
and write μ for unordered multiplicities, m for the minimum. Set

    p=D²−1,    δ=1−d²,    σ=D−1,    w=√(D²−1/4)−√3/2.

The following statistics all refer to the **original configuration**.

* A is the set of diameter endpoints; B consists of the remaining
  sites having a unit partner; I consists of all other sites, called
  pins. Write i=|I|. Let i₀,i₁ count pins with respectively zero and
  one d-partner in the whole set, and put H₀=2i₀+i₁.
* J_B counts members of B with at least two unit partners. Let s₀
  count those with just one unit partner, that partner in A, and
  no d-partner.
* Cuts are unit pairs within B. Use the cut excess ℓ of
  [the path sum, 2171](../path-forest-two-rank-sum-2171/theorem.md):
  at each occupied ordinary jump count the number of connected
  components of its cuts on their participating sites minus one,
  and sum these numbers.
* There are P=Σ(t_j−1) pivots, the active vertices of degree two,
  and M=Σ(t_j−2)₊ windows (three successive diameter edges).
  Write a window as L–U–Q–V. Let u count the windows with LV=1;
  among these let r count those where U and Q each have a neighbor
  at distance m in B. These are counts of windows, not orientations.

**Theorem.** If μ(1)>n and μ(d)>n, then δ<p and

    J_B ≥ i+P−u+1,            H₀+s₀ ≤ M−ℓ−2.                 (1)

If in addition m≤w and δ=p−2m², then

    H₀+s₀+2r ≤ M−ℓ−2.                                       (2)

Even adjacent protected windows in one long path are counted
separately. No separation or even existence of cuts is required.
These are necessary conditions, not a claim that all path
forests have a second rare length.

## 1. Population and deletion

Use 2171 §§1–2. Its high-deficit input excludes δ≥p under
the two strict inequalities. Use o occupied jumps, g and e vacant
jumps with respectively one and zero unit legs, and a missing outer
unit arms among the four per occupied jump. Let j count ordinary
junctions off the polygon of active and cut sites, and ε selected
seam junctions. Subtract the site count from the unit count in
2171 (2):

    1 ≤ μ(1)−n = o−ℓ−g−2e−a + j+ε+u−P−i.

Each of the j+ε sites has two unit partners. Each occupied jump
with all four arms intact supplies a further member of J_B, since
a cut endpoint on an intact arm has a unit partner in A and
another on its cut. These endpoints are distinct across jumps
by the placement of inactive cuts in opposed open gaps. There
are at least o−a such jumps, proving the first part of (1).

Delete simultaneously the i₀+i₁ indicated pins and the s₀
indicated singles. Denote the new order by n′. The diameter
graph on A and all cuts persist. We have

    n′=n−i₀−i₁−s₀,       μ′(1)=μ(1)−s₀>n′,
    μ′(d)≥μ(d)−i₁≥n+1−i₁>0.

Indeed each removed unit pair has one end in the retained A,
and the removed d-pairs are incident to the original degree-one
pins, counted at most i₁ times in total (a shared pair is lost
only once). Thus all three ranks remain literal and unchanged,
and the path sum for the reduced configuration yields

    2n+2−s₀−i₁ ≤ μ′(1)+μ′(d) ≤ 2n′+M−ℓ.

This gives (1). We do not iterate the deletion on newly created
degree-zero or degree-one pins, nor charge any removed single's
unused credit a second time.

## 2. Two unused positions per protected window

On the surface in (2), consider a window counted by r. The
two m-neighbors in B have unit distance to both diameter mates
of their respective pivots. Indeed

    (D−m)²−d² = 2p−2Dm−m² > 0,

using D<1.084 and m≤w<p/√3, p<.172 by 2171 §1.
A B-neighbor is within one of every site, so no other value
above d is possible. These two positions are the seam
junctions J on L,Q and J′ on U,V: the other intersections
of the unit circles are farther than one from the common
diameter mate. By 2171 §1 these are actual two-support sites,
distinct and not deleted. Thus even if the minimum of the
reduced set changes, we retain UJ=QJ′=m and all separations
at least m. The following argument uses only that much.

We record the local calculation from
[2139 §§1–2](../protected-two-seam-hinge-2139/theorem.md)
with the path and scale details explicit. Use 2171's coordinates

    Q=(0,0),       U=(D,0),
    L=D(1−cos α,sin α),     V=D(cos β,sin β),
    x=LQ,     y=UV,         0<α,β<π/3,     x,y<d.

Both UJ and QJ′ equal the same strictly increasing function
√(D²−t²/4)−√(1−t²/4) at t=x and t=y respectively.
It follows that x=y, α=β, σ<m<w and
p=2m√(1−x²/4)+m². The diagonal LV=1 now gives
V−L=(1,0) since D(2cos β−1)>0, so x²=Dσ and
cos β=(D+1)/(2D).

Write X(θ)=(cos θ,sin θ). The seam J=X(θ₀) has
0<θ₀<β/2. Since QJ′ bisects the two mate rays at Q,
on 0≤θ≤β the weakest of the comparisons below is at
either endpoint:

    1−X(θ)J′² ≥ (p−σm²)/D > p−2m²=δ.

The difference after multiplying by D is (D+1)(m²−σ²).
In particular JJ′<d, so 2171 §3's monotonicity excludes
any inner tie.

There is no possible use of the inward slot Q→L. Any use
would give an actual X(θ) with LX(θ)=d and
0<θ<π/2−β/2: an arc position lies between the seam
and the clipped end, and a passing polygon use is strictly
between the rays QV and QL by the scan in 2171 §2.
On this interval LX(θ)²=1+x²−2x sin(θ+β/2) decreases.
At θ=β,

    LX(β)²−d² = σ²(2+1/D)−2m² > 0,

by w<2σ/√3 (substitute in w²+√3w=p) and D<3/2.
On rotating J about Q through β we obtain
X(β+θ₀)=V−m(cos(β/2),sin(β/2)) by the perpendicular
bisector formula. Its squared distance to L is

    1+m²−2m cos(β/2) < 1+m²−2m√(1−x²/4)=d².

Both tests lie on the indicated branch: cos β> .95 by
D<1.084, so 2β<π/2. A use would have β<θ<β+θ₀;
then VX(θ)<m by strict increase from σ to m, impossible
for distinct actual sites (their Q-distances differ).
Reflection gives the same exclusion at U→V. This test
used neither a terminal leaf nor the separated-component
assumption of the earlier global hinge lemma.

## 3. Simultaneous saving

Apply 2171 on the reduced set as in §1. In its §3 each
window has a base 3−[LV≥d] besides separately counted
diagonals and the available single-site allowances.
For every window counted by r this base is two and pays
nothing: no inward slots and no inner tie. Other windows
retain the same directed payments of 2171, using only
their own slots, the single-site allowances and the specified
terminal savings. In particular a doubled polygon passage
touching one of these missing slots is impossible by §2;
no slot is shared between windows. A seam can participate
in two local tests but it is not a single-site credit, and
neither test spends any such credit. Thus the two units
are saved at every indicated window independently.

This lowers the upper bound in §1 to 2n′+M−ℓ−2r and proves
(2). The proof is analytic.
