# Two cut components at a single pair of active gaps

Let the largest distinct lengths of n distinct planar sites be D>1 and
one. Assume the entire diameter graph has just two disjoint edges plus
isolated vertices. Write A for the four active endpoints and F for
the other sites. A cut is a unit edge within F. Adopt the
[component notation](../unit-cut-diameter-component-ledger-1960/theorem.md).

**Theorem.** Suppose the cut graph has two nonsingleton components
in one pair of opposite gaps, all four outer unit contacts there
are present, and both active cross legs of the unoccupied gap pair
are unit (q=1,g=2,k=0). Suppose at least one site of F has no unit
neighbor. If μ(1)>n then the third-largest distinct length d exists
and

    μ(d) ≤ n−2.

Here μ counts unordered pairs. This gives a second rare length
besides D. No lower bound on n is needed in this implication.
This concerns the disconnected case, not the one-missing-contact
case.

## Setup

Use the notation of the
[connected case](../two-disjoint-diameters-fully-marked-cuts-1965/theorem.md).
In strict polygon order H comprises the actives and the cut endpoints:

    P, X₁,…,X_s, R, Q, Y₁,…,Y_t, T,

where PQ=RT=D, PR=QT=1, PT=x<1, RQ=y<1 (writing pair names
for distances), and

    QX₁ = TX_s = PY₁ = RY_t = 1.

The component ledger gives all other active-to-cut distances below
one, and shows s,t≥2. Its excess formula reads μ(1)−n=j−i, where
i≥1 counts sites I without any unit contact and j≤2 counts sites
in F with exactly two active contacts and no cut. Thus i=1 and
j=2. Write E for all sites outside H and I; besides its two
junction sites it has S singles (exactly one active contact each).
Put c=s+t, so n=7+c+S.

The cut cells form two monotone staircases in the X-by-Y grid:
the first starts at (1,1), the second ends at (s,t), and there is
one simultaneous advance (a,b) to (a+1,b+1) between them. Indeed
cells are comparable by strict crossing, every coordinate occurs,
and advances in both coordinates separate components; one-coordinate
steps join their successive cells at a shared endpoint.

We detail the transfers from the connected case. In particular we
do **not** use shared unit witnesses at the two broken sides
X_a X_(a+1) and Y_b Y_(b+1).

## The unsupported site and the single arcs

The arguments of §2 of the connected case giving (3)–(6) use only
the active trapezoid, a separating cut, the four outer contacts,
and the first and last cut cells. In coordinates

    P=(-x/2,0),  T=(x/2,0),  R=(-y/2,h),  Q=(y/2,h),
    h=√(1−(x−y)²/4),

the two selected junctions are therefore

    J=(0,√(1−x²/4)),  K=(0,h−√(1−y²/4)).

Here JK≥√3−1>1/√2 and JK≤d since neither has a cut.
In particular the large-radius proof of §2 of the
[sparse staircase result](../two-diameters-sparse-staircase-contacts-1967/theorem.md)
gives at most two contacts in H for the unique site in I. Indeed
every active site still has a unit witness among the cut endpoints
by the four outer contacts; each cut endpoint has a cut witness.
The trapezoid circumradius is below 1/√2. Consequently the two
diameter ends cannot both be tight in an enclosing d-disk, and any
three tight targets would lie on an arc of width ≤π/2, forcing a
unit witness for the middle one to see all three at one. No
connectivity is used in this argument.

Each P-single B lies strictly on the P-unit arc from J to Y₁,
by the cuts at T and X₁. For any site W other than P, strict
angular comparison as in (6) of the connected case gives

    BW < max(JW,Y₁W).

The corresponding statements hold at each active site by relabeling.
Since all arc endpoints are actual sites, this excludes every d-pair
from a single to I, another single, or a junction: neither endpoint
can have a cut to any such target. For a site W in F we also have

    JW < max(RW,QW),      KW < max(PW,TW)

by (5) there. Thus I has no junction contact at d. The only possible
d-pair inside E is JK.

## Localizing E to H across a break

The last displayed comparison, together with JR,JQ,KP,KT<d
by the trapezoid estimate in (3) of the connected case, leaves
only JX₁, JY_t, KX_s, KY₁ as junction-to-H candidates.
For a P-single B the endpoint comparison leaves only T and
the cut partners of Y₁, since Y₁ has just P as an active
unit neighbor (t≥2).

Among the cut partners of Y₁ only X₁ is possible. Indeed these
partners are X₁ through X_m for some m≥1. They lie on the
unit circle about Y₁, with strictly increasing angular deviations
from Y₁P on the same side, each below π/3 because PX_l<1.
But

    ∠PY₁B = acos(BY₁/2) ∈ (π/3,π/2)

by PB=1 and 0<BY₁<1. The ray Y₁B lies on their side:
otherwise its angular distance from Y₁X₁ exceeds that from
Y₁P (the sum is below π), contradicting BX₁<1=BP. Hence
BX_l<BX₁≤d for every 2≤l≤m. This proves both immediate
flanks at every active support without applying a far-chain
argument across the broken sides.

## Polygon count and slots

At a pin in H, the entries above d still form one block of the
cyclic list: for example (R,Q,Y₁) at P and the interval of cut
neighbors at X_l, extended by Q for l=1 and T for l=s. This
uses only that every row and column is an interval. Thus the
[acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
in §3 of the connected case gives the same mutual immediate
flank test. At an active pin use its diameter ray, at a cut pin
a cut partner; all H are visible and the tested deviations acute.

An X–Y candidate is a vacant cell immediately bordering the occupied
cells in both its row and column. Its two neighboring cut cells
therefore differ by (1,1) in increasing order. They either straddle
the single simultaneous step (at most two such vacancies), or have
one cell between them, giving the missing corner at a change of
single-coordinate step. Write c₁,c₂≥2 for the endpoint counts in
the components, c₁+c₂=c. Component l has c_l−2 steps and hence
at most max(0,c_l−3) such corners.

There is at most one candidate among PY₂,QX₂ by the reverse test:
these need X₁Y₂ or X₂Y₁ respectively, and neither occurs if the
first component is a singleton cell. Likewise at most one among
RY_(t−1), TX_(s−1), none if the last component is a singleton
cell. Neither PT nor RQ is possible since s,t≥2. Thus these endpoint
and grid candidates together cost at most

    2 + (c₁−2) + (c₂−2) = c−2.

The other mutually eligible pairs in H are precisely the remaining
flank list PX_s, RX₁, QY_t, TY₁, as is seen at the four active
pins. A pin X_l has no flank in its own list, and likewise for
Y_l. This exhausts all polygon pairs.

Together with E-to-H contacts this last four-pair list costs at
most 4+S by §5 of the connected case. Explicitly, P's two slots
are toward X₁ and toward T, for pairs from a P-single or from
the respective endpoints J and Y₁. Each costs at most one by
strict angular monotonicity. There are four inward-to-active slots
and at most S other single charges. A junction charge JX₁ cancels
the slot Q toward R: ∠TQJ>π/3≥∠TQX₁, so every Q-single on
the arc from K to X₁ would be strictly farther from J than X₁
is, impossible since J has no cut. Also RX₁<JX₁ by the angular
order at P. The reflected cancellations JY_t, KX_s, KY₁ remove
R toward Q, T toward P, P toward T respectively. These
comparisons still use just the actual endpoints and outer unit
contacts; all four canceled slots are distinct.

Summing the grid and endpoint bound, the slots, JK, and the
unsupported-site bound gives

    μ(d) ≤ (c−2) + (4+S) + 1 + 2 = c+S+5 = n−2.

The argument is analytic. It does not presume that any of the
formal occupancy descriptions is geometrically realizable.
