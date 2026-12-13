# Even regular diameter endpoints: antipodal inner unit pairs

Let A, the exact set of diameter endpoints of n distinct planar sites,
be a regular even k-gon, k≥4, of circumradius R. Scale the second
largest distinct distance to one. Set θ=π/k, c=cos θ, b=sin θ. Assume

    R²+Rc=3/4.                                                (1)

**Theorem.** If the second-largest distance occurs more than n times,
the third-largest distance exists and occurs on at most n unordered
pairs. Thus besides the diameter (k/2 pairs) there is a second rare
length. This is one regime of the [Erdős–Pach question](https://www.erdosproblems.com/132).

The scale (1) is where the unit-disk intersection of A has diameter
one. Its antipodal pairs supply unit edges even though the next
outer chord is *below* the second rank. The hypotheses are nonempty:
adding every junction defined below gives n=2k and 5k/2 unit pairs.
This proof does not assume that all junctions are present, or that
other sites are in the active polygon. It does not address a disk
intersection of diameter greater than one.

## Geometry and the vacancy count

By (1), 1/2<R<7/12 (use c≥√2/2). The longest outer chord below
the diameter D=2R is

    x=2Rc=3/2−2R²,             R<x<1,

with multiplicity k. Thus the third-largest length d exists and d≥x.

Every site outside A belongs to K, the intersection of the closed
unit disks at A. On a ray from the origin a noncentral point's
farthest active vertices are the ones nearest in angle to the
opposite ray. Thus at radius w the maximum squared distance to A
is at least

    R²+w²+2Rwc = (w+1/2)² + (R²−1/4)(1−2w).

The left side increases with w and equals 1 at w=1/2. Hence K
has maximum radius 1/2, attained just at the k gap-midpoint rays
(the set of rays is invariant under taking opposites). These
k points are the junctions, each with two unit contacts in A.
Every other boundary site of K is a single, with one such contact.
Interior sites have none. The only possible unit pairs outside A
are pairs of opposite junctions. Any interior site has its farthest
active distance strictly greater than its distance to any other
site outside A, by the displayed formula for w<1/2. At rank d
such a site therefore contributes only active pairs, at most two
by circle intersection since d>R.

Write j,s,t for the counts of chosen junctions, singles and interior
sites, respectively. Among the k/2 opposite junction pairs let q
have both sites chosen, u have one, and v have neither. There are
G=u+2v vacant junction positions. The heavy second rank gives

    2j+s+q > n=k+j+s+t,       q>G+t,
    j=2q+u > 2G+u+2t.                                         (2)

At d there are no pairs of junctions, since a nonopposite chord
has length at most c<x. There are no junction-to-A pairs either:
after the two unit distances their next length has square
1−4Rc b²<c², by comparing angular separations π−θ and π−3θ.

## Two flanks and their contacts

For each active support P=(R,0), singles on its unit circle occupy
the open arc between the two adjacent junctions opposite P. Split
this arc at the ray directly opposite P into **flanks**. Assign a
point on the splitting ray arbitrarily to one of them. Up to
reflection the single is

    X=(R−cos γ,sin γ),        0≤γ<arcsin(b/2).

Indeed at the arc ends X=(−c/2,±b/2), and these are the only
junctions supported by P. The nearer opposite junction direction
to X (nearest to the ray opposite X) is that of J₊=(c/2,−b/2).
At zero offset the other one J₋=(c/2,b/2) ties. Call J₊ the
target of this flank, using the assignment just made. Every
junction position is the target of two flanks.

Write H=|X−J₊|, L=|X−J₋| and T for the greatest distance
from X to A other than PX. The next active vertex has angle
−2θ, and only at γ=0 is there a tie. We have

    T²=1−4R b²(cos γ−R)+4Rbc sin γ,
    H²,L²=1+|P−J₊|²−(2R−c)cos γ ± b sin γ.

Thus T and H increase strictly while L decreases strictly
((2R−c)tan γ<b). Also H>T throughout the half-open arc:
at its terminal junction both equal one and

    (T²−H²)' = (c−2R cos(2θ))sin γ + (4Rc−1)b cos γ > 0,

since 2Rc<1 and cos(2θ)≤c². At zero offset H>x: the squared
difference divided by b² equals
4R(1−R)(2R−1)/(3−2R)>0 by (1). All junctions other than J₊,J₋
have distance below x from X: the angular deviation from the
opposite ray is at least 2θ and the two radii are ≤1/2, giving
length at most c (use cos(2θ)≥0).

When the target is chosen, H<1 and H is the maximum distance
from X to any point of K. Indeed it is the maximum among
junctions by angular order; a larger or equal maximum at a
nonjunction would be on an open unit arc, and the only local
maximum there of distance to X would be at distance greater
than one, impossible. Here X is not the arc center. Hence any
single whose target is chosen has at rank d only its nearest
opposite junction, with a possible extra tied junction at zero
offset. In particular it cannot have a d-neighbor among singles.

We record two strict inequalities for the borderline d=x. If
sin γ≤b/8 then T<x; if sin γ≥b/8 then L<x. Indeed

    (1−x²)/b²=4R²(5−4R²)/(9−4R²)<2/3.

The expression increases for 1/2<R<7/12 and is still below
2/3 at 7/12. At sin γ=b/8, cos γ>249/250 and

    (1−T²)/b²=4R(cos γ−R−c/8)
                >4R(249/250−R−1/8)>2/3

by checking the two endpoints of the concave quadratic.
Meanwhile (L(0)²−x²)/b²=4R(1−R)(2R−1)/(3−2R)<1/11,
and the change in L² divided by b² from zero to this offset is

    (2R−c)/(64(1+cos γ))−1/8 < −1/11.

Monotonicity proves the inequalities. In particular no single
has both T=x and L=x, and T(0)<x.

## Counting at d>x

For singles with chosen target allow one pair each, and one
extra per support whose two target directions are both chosen:
only a zero-offset single can use this extra. For the singles
with vacant target, all their mutual d-pairs number at most their
population, since d is an upper bound on their mutual distances.
Here and below we use the elementary planar diameter bound:
diameter endpoints are strictly exposed by the opposite disks,
disjoint diameters cross by the strict diagonal-sum inequality,
and in the lexicographic cyclic lift (i,j), i<j<i+a on a cyclically ordered
endpoints the second index cannot decrease by crossing. Both
coordinates together advance by 2a per period, with at least
one advance per oriented diameter, hence at most a unordered
diameters. The cases of fewer than three endpoints are immediate.

On each flank with vacant target, at most one single has T=d by
strict monotonicity and there is no active tie since T(0)<x.
Likewise only one can have L=d, and this contribution requires
the neighboring target to be chosen. If w₀ counts cyclic changes
from vacant to chosen in the junction word then the number of
supports with both targets chosen is j−w₀, and the number of
flanks with vacant target and the other target chosen is 2w₀.
These counts use consecutive junction positions in the cyclic
order and include the all-chosen word. Consequently

    μ(d) ≤ s+(j−w₀)+2G+2w₀+2t
         ≤ s+k+2G+2t ≤ n

by w₀≤G and (2).

## Counting at d=x

The k outer pairs now contribute. Every single has a vacant
target since H>x. Let F count occupied flanks with vacant
target but chosen **own** end junction (the position opposite
the target), and B count occupied flanks with vacant target
and vacant own end. Then

    F≤2u,             B≤2v.

The first bound is immediate. For the second, flanks carried
to one another by a half-turn cannot both contain singles.
Indeed, with offsets γ,δ≥0, their squared separation is

    (cos γ+cos δ−2R)²+(sin γ+sin δ)².

Its derivative in γ equals
2[(2R−cos δ)sin γ+sin δ cos γ]≥0 and likewise in δ.
The separation is therefore at least 2(1−R)>x since
1−R−Rc=(R−1/2)². It cannot be one, as only opposite junctions
give unit pairs within K. This excludes simultaneous occupation,
also with a zero offset. Each doubly vacant pair accounts for
four potential flanks paired by this symmetry.

At most **one** single on each F flank can have a neighbor at x
among singles. Indeed its own terminal junction is chosen. For
any single Y, all singles and this terminal junction are at most
x from Y (no unit pair). The closed disk of radius x at Y cuts
the unit circle at P in at most a short arc of width <π, since
x<1. Between any two distinct points in that cut the shorter
open arc lies strictly in the disk. Thus every single strictly
between the first single and the terminal junction on this
flank has distance strictly below x from all singles.

The x-pairs among singles are bounded by the count of participating
singles, again by the diameter bound. On each F flank with m
singles this costs at most one; active and junction pairs cost at
most m, since T=x and L=x cannot coincide at a single. On each B
flank with m singles the first cost is at most m; active and
junction costs total at most two by monotonicity. Therefore

    μ(x) ≤ k+s+F+2B+2t ≤ k+s+2G+2t ≤ n

by (2). This completes the proof.

The optional command `python3 -B verify.py` checks the rational
identities and margins and tests the vacancy ledger through k=18.
The finite word census is diagnostic only.
