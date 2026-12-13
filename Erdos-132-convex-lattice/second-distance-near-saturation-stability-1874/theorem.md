# A finite stability inequality near maximum second multiplicity

Let X be a planar set of n distinct points with at least two distinct
distances. Write N for the multiplicity of the second-largest distance
and M for the multiplicity of the shortest, counting unordered pairs.

**Theorem.** Put h=3n−2N. Then

    M ≤ n + 6h + 360.

In particular if N=3n/2−o(n), then M≤n+o(n).
Neither a matching diameter graph nor a fixed number of distinct
lengths is required. The proof gives the more detailed defect bound
(5) below. This is a stability statement, not an optimal simultaneous
bound or a proof of the two-rare-distances conjecture.

We use the [jump deficit](../second-distance-occupancy-defect-1867/theorem.md),
including its half-period convention. The B-jump argument is motivated
by the exact saturation case; we give its details here since the active
graph need no longer be a matching. The new issue is that a large
part of the graph may consist of single jumps.

## Preliminaries and exceptional slots

Normalize the second distance to one and write D for the diameter,
m for the minimum. By the [planar second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6)
we have h≥0. Every minimum degree (degree in the graph of shortest
pairs) is at most six by angular separation, so M≤3n. We can suppose
n≥180 and h<n/3.

As in the jump deficit, the a endpoints of diameters are called
active. We can suppose a≥3, n−a≥2. Indeed for a=2 the single-diameter
matrix argument gives N≤n+1: any inactive unit pair must cross the
diameter, so the occupied-across matrix bound adds at most one
to the hull count in vertices, and the strict half-lens test
forbids double nonvertices. Without such a pair at most two
inactive sites touch both ends. For n−a≤1 the active mark bound
and the open-semicircle argument give N≤n+2: a sole inactive
site can have at most three active unit neighbors, since any
three in an open semicircle are impossible by the
[degree lemma](../second-distance-local-degree2-1030/README.md)
and four with no such triple would make two antipodal pairs
with a cross distance strictly between one and two.

Use the jump counts u,b,q,ρ,j,p,t of the deficit, **p not a
squared gap**. Thus u counts repeated same-coordinate single
changes, b single changes immediately after a two-coordinate
(B) jump, q B jumps marked across by inactive vertices, and ρ
the missing active marks relative to the candidate capacity
a−b−u−2q. Put J=j+p, counting nonvertex doubles and clean
inactive hull doubles. Write

    λ=a−u−J−2q,     κ=n−a−t−J−2q.

Both are nonnegative and the jump deficit gives

    h ≥ 3u+2b+2ρ+2q+3t+λ+κ,          2a−n=u+λ−t−κ.        (1)

In particular a−u≥(n−h)/2: substitute the second identity and
use u+t+κ≤h. Delete the u intermediate leaves as in the deficit.
The a−u surviving active vertices induce a graph of minimum
degree one and maximum degree two: every fan retains its extremes.
A maximal matching covers at least one edge per four vertices,
as each matched pair has at most two other neighbors. There
are thus at least four disjoint diameters. Their lines include
two making an angle at most π/4. Orient these two diameter
vectors at that angle, and bound their sum using the two cross
distances, at most D and one since diameter four-cycles are
impossible by crossing. Hence

    2D cos(π/8) ≤ D+1,      D<6/5.

By the perimeter bound πD for the active polygon (integrate
its projected width), we have m≤πD/a<.07 and **at most 15**
active sides of length ≥1/4.

Every reduced unit disk contributes a positive arc to the common
intersection K. Indeed, for a reduced center P choose its reduced
diameter mate L. If L has no other reduced mate, L violates just
the P disk. Otherwise for the other mate R take α=1−1/D,
W=(1−α)L+αR. Now WR=1, WL=D−1, WP>1 by the distinct rays,
and for any other reduced T,

    WT² ≤ (1−α)+αD²−α(1−α)D² = 1−α+α²D²<1

since D(D−1)<1. Join this witness to an interior point of K.
The deleted disks are strictly redundant by the jump proof.
Hence the J sites occupy distinct transitions in reduced active
order. At most u of them skip any letters of the original active
order. Of the rest, none occupies a gap at an occupied-across
B jump: the two support letters lie on opposite sides of the
chosen inactive unit chord there, contrary to the half-lens
test of the deficit.

Keep the following good sites from the J:

* At a B jump require **both** opposite marks, and both active
  sides (bases) shorter than 1/4.
* At a single jump require its active side and all the sides
  advanced by either immediately neighboring jump shorter than
  1/4. Both neighbors must change the other coordinate, since
  a repeat of this single change would delete one of the two
  supports. They may individually be B jumps.

In either case the supports must be consecutive before reduction.
For the number g retained,

    J−g ≤ u + 2ρ + 60.                                      (2)

Indeed each clean B jump lacking either mark accounts for at least
one missing capacity slot, so costs at most two sites per missing
slot. This follows directly from the candidate proof: assign each
active mark to its B corner or its unlike single pair, distinct
marks to distinct slots. A side of length at least 1/4 affects
at most four sites: at most two at its own jump, and at most one
single at either neighboring jump. These counts use the actual
continued jump list, with the coordinates exchanged at the seam.

## Local geometry

The active polygon and the polygon of good sites are both strictly
convex, the latter by their unit supports. Minimum pairs within each
are polygon sides. In fact the outward unit normals at the two
ends from diameter mates or from unit supports differ in norm
by at most (D+m)/D or D+m respectively, both below √3.
On the shorter normal turn of width below 120°, successive
side directions and their partial sums lie in the corresponding
tangent sector. Any intervening vertex sees the chord at angle
above 60°, impossible opposite a minimum. For fewer than three
good sites count at most one edge on a pair. The cyclic order
of good sites is that of their slots.

### Single changes

Let a good single have supports B,F, common diameter mate P
and side length x=BF. Its junction Y is on the bisector and

    PY=w=√(D²−x²/4)−√(1−x²/4) ≤ (D²−1)/√3,

because the sum of the two radicals exceeds one, excluding the
other intersection. Consider either adjacent jump. It advances
the coordinate at P by a side of length f, giving the two
active sides at P as we take the two neighbors. Put Δ=D²−1.

* If it is a B jump with other advanced length z, then Δ≤fz
  by Ptolemy: the two diameters are diagonals and neither
  cross leg can itself be a diameter (its entry would be between
  two consecutive rows of the list of pairs). Thus Δ<f/4.
* If it is an unlike single, the three successive diameters
  form a path on four distinct vertices. The two skipped chords
  have lengths x and f, and the chord between the ends is not a
  diameter by crossing (that would give a four-cycle).
  Expanding squared distances, the difference between D² and
  this last squared length is bounded above by 2xf, twice the
  product of the skipped lengths. Hence Δ≤2xf<f/2.

In particular 3w<f on **both** sides and w<1/(8√3).
There is no other active vertex within 3w of P. Otherwise take
outward normals from diameter mates at those two active vertices.
Their difference is at most 1+3w/D<√2. On the shorter normal
turn all the directed polygon sides therefore lie in a sector
of width below 90°, and the length of their sum is at least
the length of the first side, greater than 3w. This is impossible.

It follows that Y has at most one active minimum neighbor, P.
Moreover, if Y is at minimum distance from another good site
having **two** active minimum neighbors, one of those two,
different from P, is within w+2m≤3w of P, again impossible.
Finally whenever either adjacent change is single we also have
w≤2xf/√3<x, so BF is not minimum. There are at most b single
jumps isolated between two B jumps, where we do not claim
this last conclusion.

### Two-coordinate changes

For a good B-jump site Y with supports B,P and corresponding
diameter mates F,Q, the cyclic order is B,P,…,F,Q,… .
Write x=BP, y=FQ. The two bases have four distinct ends:
a repeated end would make the sides a diameter, not short.
The marks PF=QB=1 give an isosceles trapezoid by reflection.
With L=√(1−(x−y)²/4), l=√(1−x²/4), put

    B=(−x/2,0), P=(x/2,0), F=(y/2,L), Q=(−y/2,L).

The turn of the disk normals at the consecutive supports yields
the interior-side unit intersection Y=(0,l). Then

    Δ=xy,      FY²=QY²=y²[1/4+(2x−y)²/(16(L+l)²)] < y²/3.

Thus the opposite active side is not minimum, and only F,Q
can be active minimum neighbors of Y. To see the latter, every
other nonsupport is in the open chain PF or QB. In the first
case it is opposite Y across PF, since the determinant at P
has sign (y−x)l+xL>0 (if y<x then L>l). Take PF as horizontal
unit segment with P at zero, Y=(cos γ,sin γ) above and the
other site V=(v,−z) below. Then cos γ=1−FY²/2>5/6.
If v≤0 then VY>FY; if v>0 then
VY²−VF²=2v(1−cos γ)+2z sin γ>0. Reflect for QB.

Call a good B site full if both F,Q are minimum neighbors,
empty otherwise. Two full sites at successive active sides
sharing the support P cannot be minimum neighbors if the
diameter mate Q used at P is the same. Otherwise the two
junctions and Q form an equilateral triangle of side m, and
the two junctions are unit from P. Thus

    D=√(1−m²/4)+√3 m/2,     Δ>m,

where the other bisector choice is below one. But y≤2m at
either full site and x<1/4 give Δ=xy<m/2.

There are at most b places where consecutive B sides have
different mates for their shared support. Indeed track the
moving coordinate along those two sides on the unwrapped list.
Between the two B jumps the coordinate stays fixed at the
shared support. Different mates require intervening singles,
one run beginning after a B jump, and the same run cannot
specify two fixed supports. This count includes the seam by
the half-period exchange.

## Charging

At least g−b distinct active sides are not minimum: use the
opposite side for each good B site (an involutive slot swap)
and the same side for each nonisolated good single. Thus

    minimum pairs among active vertices ≤ a−g+b.             (3)

Allow two charges per good site. Charge each good-to-active
minimum to its good end. Edges of minimum length within the
good polygon are charged to an empty B end if possible, and
split equally for two single ends. This respects capacity:
a single end has at most one active charge and an empty B
end has none. Single-to-full edges are impossible. The only
uncharged edges are full-to-full, of which at most a−g pass
over an omitted active slot, and at most b have different
mates at a common support. Thus

    minimum pairs within good sites or to actives ≤ 2g+a−g+b.  (4)

When there are just two good sites one may take either directed
gap to count their sole possible edge. The remaining n−a−g
sites cost at most six each by angular separation. From (1)–(4),

    M ≤ 2a + 2b + 6(n−a−g)
      ≤ n + 7u + 2b + λ + 5t + 5κ + 12q + 12ρ + 360.         (5)

This is at most n+6h+360 by (1), as claimed.
