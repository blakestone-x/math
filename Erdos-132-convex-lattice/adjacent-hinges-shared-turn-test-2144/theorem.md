# Two neighboring three-edge diameter paths cannot charge the same large turn

Suppose a finite planar set has three greatest distinct lengths
D>1>d and its entire diameter graph consists of h≥4 nontrivial
components, each a single edge or a path on four vertices (a hinge),
and any number of isolated vertices. Allow arbitrary adjacencies.
Use σ=D−1, p=D²−1, δ=1−d² and w=√(D²−1/4)−√3/2.
Suppose δ≤p.

At each of two neighboring hinges, choose the spelling P–U–Q–V
so that QV faces the other hinge. That is, the QV lines at the
two hinges are consecutive in the projective direction cycle
across their shared ordinary jump. Write

    Q=(0,0),   U=(D,0),   P=D(1−cos α,sin α),   V=D(cos β,sin β),
    x=PQ=2D sin(α/2),   y=UV=2D sin(β/2).

Local reflections and rotations are allowed separately at the
two hinges. Here is a test involving just the **other** inward
use in each spelling.

**Lemma.** The following conditions cannot hold at both hinges:

1. PV=1 and y≥x;
2. there is a site Z=(D−cos φ,sin φ) with VZ=d, PZ>w and
   α<φ<π/2−β/2.

In particular when the minimum exceeds w, two such hinges with
both inward uses strictly past their radial rays in the angular
range of [T §1](../two-separated-hinges-small-minimum-2130/theorem.md)
and PV=1 cannot both direct the y≥x choice of T §5 at their common
jump. The lemma does not assume any multiplicity, assignment of
ordinary contacts, or selection of seam junctions.

## 1. The two turns and the forced narrow range

Suppose otherwise. We recall the geometry needed from
[H §1](../low-deficit-diameter-single-hinge-2094/theorem.md)
and T §§1,5. Active sites are diameter endpoints. Each hinge's
two rows PQ, UV are consecutive blocks in active order: diameters
in other components cross all three edges and hence cannot split
either row. Keeping just one edge per component gives the opposite
order of the blocks. In particular the local geometry of H §1
applies at either hinge with the **facing** edge RR′ of the other,
in the lifted order …P Q R… and …U V R′…. The active scan or
matching transversal gives 0<x,y<d, 0<α,β<π/3, UR′≤d, QR′≤1
and VR≤1. For these inequalities one can keep this entire hinge
and one edge in every other component, including RR′: the scan
comparisons use upper bounds for subunit lengths in the original
set. In particular UR′ is subunit since across components it lies
past the facing candidate V in the scan at R′. No retention of
the literal third rank in a restriction is used.

By the supporting-normal argument of T §1 each hinge takes two
successive internal turns α,β of the projective half-period;
the remaining h ordinary turns are between disjoint diameters
from different components. This holds without a separation
hypothesis: the two contact rows each advance in polygon order,
so PU,QU,QV are consecutive even next to another hinge. Each
ordinary turn is ≥2 acos(1/D)≥2√p/D by exchanging the heads of
its two oriented diameters. Since PV²=D²−2xy cos((α+β)/2)≤1,
each internal pair takes ≥√(2p)/D. Thus
(8+2√2)√p/D≤π giving D<1.045 and p<.093 as in T §1. We also
have 1.13σ<w<2σ/√3 and w²+√3 w=p.

Let ω be the **same** ordinary turn between the two hinges.
At each use the left position Z, with s=α+β/2 and t=φ−α>0.
Then t>t* where PZ=w at t=t*, equivalently

    sin t*=w/(2D),    D−cos t*=w cos γ,    γ=asin(1/(2D)).

Indeed PZ²=σ²+2D(1−cos t), and the formulas follow from the
identity for w, as in T §2. The equations of T §5 now read

    2Dy sin s=p+y²,            δ=2y sin(s+t)−y²
         = σ(D+1−y²)/D + 2y[sin(s+t)−sin s].                (1)

Their inputs are exactly PV=1, VZ=d and the displayed coordinates.
Since s+t<π/2, we have sin(s+t*)<sin(s+t)≤D sin s; hence s>γ.
It follows that y²−y+p>0. The smaller root is <2p<√(p/2)≤y
by x≤y and xy≥p/2. Thus y>.896 (substitute .896 and p=.093).
In particular 1−y<p/y<1.2p.

For clarity we first reproduce the rough margins of T §5.
Since y>√p, (p+y²)/(2Dy)<D/2. Thus s<.551 and
.54σ<t*<.027 by the formulas above (use sin v≥v−v³/6
at .551 and .027). Then cos(s+t*)>.83 by
1−(.551+.027)²/2>.83. Equation (1) gives

    δ>σ+2·.896·.54σ·.83>1.8σ,
    d²−y² < p(1+1/y)−δ < 2.54σ,                            (2)

since 2.045(1+1/.896)−1.8<2.54.

At either hinge each of γ,β/2 is an arcsine with argument at
most 1/2. The derivative there is at most 2/√3. Hence

    α+β=s+β/2>γ+β/2
        ≥ π/3−[(1−1/D)+(1−y/D)]/√3 > π/3−1.3p,

using 2σ<p and 1−y<1.2p. The two internal pairs and the
**other** h−1≥3 ordinary turns then give

    ω < π/3−6√p/D+2.6p < π/3−4.8√p,                       (3)

because 6/1.045−2.6√.093>4.8. This charged the common turn
only once.

## 2. The row of the large side

Work at either hinge, rotating its coordinates so Q=(0,0),
V=(D,0), U=(D cos β,−D sin β). With RR′ facing this end,
R′−R=D(cos ω,sin ω). The point R′ is on the opposite side of
QV from U by the active order. Put

    R′−V=(−A,B),     l=VR′>0.

Here B>0, and QR′,VR≤1 give

    A ≥ (p+l²)/(2D) > .97σ,
    −A cos ω+B sin ω ≥ (p+l²)/(2D) > .97σ.

In particular A=l sin θ and B=l cos θ with 0<θ<ω: the second
projection is l sin(ω−θ), and ω<π/3 by (3). Direct expansion gives

    UR′²−y² = l²−(y²/D)A+2D B sin β.                       (4)

If ω≤π/4 then B>A+1.37σ by the second projection. As
2D sin β=2y√(1−y²/(4D²))>.896√3>1.55 and y²/D<1,
(4) exceeds .55A+1.55·1.37σ>2.65σ, contradicting (2).
Thus ω>π/4. By (3),

    √p < π/57.6 < √.003,

using π<22/7. Also cot θ>1/√3>tan(β/2). Since
(y²/D)/(2D sin β)=tan(β/2), (4) exceeds l²; hence
l²<2.54σ<2.54·.0015 and l<.062.

In each frame l is the gap length between consecutive active
vertices on the row containing the large side UV. Across this
jump the two ordinary gaps are VR′ and QR. If the two hinges
use **different rows**, both these lengths are <.062. This is
impossible since

    2D sin(ω/2)=|(R′−R)−(V−Q)| ≤ VR′+QR,

and 2 sin(π/8)>.12+.004. If they use the **same row**, both
measure the vector along VR′, in reverse directions. In the
second frame the projection A is the first frame's second
projection: the new V is R′, the new Q is R and the new
outgoing displacement is V−R′. Thus the second sine is
sin(ω−θ); both angles are in (0,π/3), so they sum to ω.
At one end, therefore,

    θ≤ω/2 < π/6−2.4√p,     cot θ>√3+9.6√p,                 (5)

the latter by integrating csc²≥4 up to π/6.

## 3. Strict margins for the same row

We sharpen (2) on p<.003. First w>(2σ−σ²/3)/√3 follows
from w²<4σ²/3. Thus

    t* ≥ sin t* > (σ/√3)(1−p/12)(1−p/2).

Also t*<.35p since sin t*<p/(2√3) and
sin(.35p)≥.35p−(.35p)³/6>p/(2√3). We have

    cos(s+t*) ≥ cos s−t* > √(3−p)/2−.35p > √3/2−.5p,

the final step by rationalizing, since
1/[2(√3+√(3−p))]<.15. Use (1), the strict lower bound
t>t* and integration only up to t*. They give

    δ > σ + 2y t* cos(s+t*)
      > σ + σ(1−1.2p)(1−p/12)(1−p/2)(1−p/√3)
      > (2−4p)σ.

Consequently y>1−1.2p gives 1/y<1+1.4p, so

    d²−y² < p(1+1/y)−δ
           < [(2+p/2)(2+1.4p)−(2−4p)]σ < (2+9p)σ.          (6)

But (4) and (5), with A≥p/(2D)>σ(1−p), yield

    UR′²−y² > σ(1−p)[(1−1.2p)√3(√3+9.6√p)−1]
             > (2+9p)σ.

Indeed the constant-and-p part of the bracketed product
with 1−p is at least 2−5.6p, and the remaining term exceeds
16√p>14.6p for 0<p<.003. This contradicts UR′≤d by (6),
and completes both row cases.

The proof is analytic. This is a local obstruction only; it does
not assert a sum budget, a rule for assigning shared junctions,
or a rare-distance theorem with adjacent hinges.
