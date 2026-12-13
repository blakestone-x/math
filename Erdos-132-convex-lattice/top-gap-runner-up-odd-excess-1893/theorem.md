# A forbidden top-gap band and the exact runner-up at odd excess

For n distinct planar sites normalize the second-largest distinct
distance to one, let D denote the diameter and set

    λ = (number of unordered unit pairs) − n ≥ 4,
    k = least odd integer ≥ λ,
    H(x) = 1/(2 cos(π/x)−1)   for real x>3.

Allow n to vary. The [sharp bound](../sharp-odd-rounded-top-gap-1882/theorem.md)
gives maximum diameter H(k), attained. We ask for the largest
possible D **strictly below that value**, with λ fixed.

**Theorem.**

* For odd λ≥5 the second-largest attainable value of D is exactly
  H(λ+2). Every set attaining this runner-up has as its diameter
  endpoints either a regular (λ+2)-gon or such a polygon with
  one vertex omitted. Both types occur.
* For even λ≥4 there is a forbidden band: unless D=H(k),
  necessarily D<H(λ+4(√2−1)). This second bound is not asserted
  sharp.

In both odd runner-up models normalize by the second-largest chord
of the full polygon. Let K be the intersection of the closed
unit disks centered at the retained vertices. Its junctions are
the boundary points on two of these circles. One can add arbitrary
finite sets of distinct nonjunction boundary points. For the
full polygon, select j junctions and t interior points with
j−t=λ; for the truncated polygon use all its λ+1 junctions and
no interior points. These are exactly the choices.

This is a statement about the attainable ratio of the two largest
distances, not about arbitrary distance multiplicities.

## The angular budget

Call diameter endpoints active, and put
g=acos((1+1/D)/2), W=π/g, so D=H(W). Use the
[jump deficit](../second-distance-occupancy-defect-1867/theorem.md)
and the local angle arguments of the
[sharp bound](../sharp-odd-rounded-top-gap-1882/theorem.md).
We recall the accounting to fix the assumptions. By λ≥4 there
are at least three active sites and at least two inactive ones.
List the oriented diameters lexicographically on the unwrapped
cyclic active polygon, with entries (i,j), i<j<i+a for a active
sites. A jump advances just the first or just the second index
(a single X or Y), or both (B), by one. Read d successive jumps,
d the number of unordered diameters, continuing the infinite list
at the seam: shifting by d terms sends (i,j) to (j,i+a), so
X and Y are interchanged.

Write s for the B count, and u,v for the numbers of adjacent
identical and unlike single pairs, respectively, counted by their
second member. Let q count B jumps with an inactive unit chord
across their two hull gaps, and e the number of active unit pairs.
Then

    λ ≤ e−u+q,     e ≤ 2(s−q)+v,
    λ ≤ 2s+v−u−q.                                         (1)

The first inequality follows from the jump deficit (1),(2),
discarding its nonnegative t, and the second is its active-mark
bound. Each active unit must be one of the two cross legs at a
B jump or the end chord of three successive diameters at an
unlike pair of singles. There are at most 2s+v slots, so if
e=2s+v then **every** such slot is a unit chord.

The successive positive angular gaps of the directed diameters
total π over d jumps, with the angular gaps repeating after d
terms. A star is impossible by (1) since it has s=1,v=0, so
each B jump has four distinct endpoints and costs strictly more
than 2√2 g. For adjacent unlike singles with gaps x,y the sharp
bound's local estimates give

    (x+y)/2 ≥ g,       xy ≥ g²,                             (2)

with equality in the first only at x=y=g. In particular W≥v
by charging the two half-gaps at each unlike pair.

## No simultaneous advances

Suppose s=0, so d=a=u+v. The count v is odd by the half-period
interchange. We first show that

    v=k   forces   D=H(k).                                 (3)

Indeed (1) gives u≤k−λ≤1. If u=0, the singles alternate and
the diameter graph is exactly the odd spanning cycle of step
(k−1)/2 by the jump word (each row has two entries, and the
opposite index at the start of an X jump is (k+1)/2 steps ahead,
by counting forward to the reversed pair). At least λ≥k−1
active pairs have length one. This strictly convex k-gon has
diameter D, second-largest chord one and diameter graph exactly
the cycle, so it is regular by
[odd-cycle rigidity](../odd-diameter-cycle-sharp-chord-rigidity-1549/theorem.md).
Hence D=H(k).

If u=1, necessarily λ=k−1 and e=v=k by (1). The sole repeated
change, say XX, passes through a leaf (an intermediate fan
partner) in the jump deficit. More explicitly the neighboring
rows of this part of the list read

    (i−1,j−1), (i−1,j), (i,j), (i+1,j), (i+1,j+1).

The bounding jumps are Y since there are no other repetitions.
Vertex i occurs exactly once as a first index modulo translation.
Every unit incident with i must come from an unlike slot in
which this leaf is an end of the three-edge path. The only such
slots are the two displayed YX and XY, giving (i,j−1) and
(i,j+1), both units since e=v. To see completeness, any
three-edge path with end i must use (i,j); in the opposite
orientation its neighboring jumps are the interchanged ones
and give the same two slots.

Delete i and its unique diameter. In the unwrapped list this
removes the central entry shown (also its reversals and
translates), replacing XX by X and the reverse YY by Y after
reindexing. The remaining diameter word alternates, with exactly
k vertices and k diameters, again the odd spanning cycle. No
other distance has changed, and precisely k−2 unit pairs remain.
These vertices are still strictly convex; their second-largest
chord is one since k≥5. Odd-cycle rigidity again makes this
a regular k-gon. But that gives k unit pairs rather than k−2.
This rules out u=1 and proves (3).

Therefore when D<H(k) and s=0, we have W≥v≥k+2 by (1) and
parity. Equality W=k+2 requires all neighboring singles unlike
(no unused half-gap), each gap g by (2). The active vertices
then form a regular (k+2)-gon by the equality argument in the
sharp bound: the differences of the two diameter vectors in
successive rows are consecutive side vectors of equal length,
turning by 2π/(k+2).

## Paying for a B jump

Suppose s>0. Start just after a B and partition the singles
between B jumps into maximal alternating runs, cutting whenever
two equal singles occur. There is no seam loss: one may end at
the translate of the chosen B. A run of h≥1 singles contributes
h−1 to v. In units of g it costs at least

* h for even h by pairing the gaps;
* h−3+2√2 for odd h≥3, by applying (2) to the first three
  gaps x,y,z to get x+y+z≥y+2g²/y≥2√2 g, then pairing the rest;
* zero as a lower bound if h=1.

Thus with C=2(√2−1), the angular budget gives

    W > 2s+v + Cs + C · 1_{v>0}.                            (4)

This proves the asserted even bound at once: if s=1, (1)
forces v>0; if s≥2, Cs≥2C. For odd λ we seek W≥λ+2.
If s≥2 and v>0 then 3C>2 suffices. If v=0 then 2s≥λ+1
by parity, s≥3, also sufficient. For s=1, v>0, any
2+v≥λ+1 suffices since 2C>1. Only

    s=1,   v=λ−2,   u=q=0,   e=λ                            (5)

remains, by (1).

## The odd one-break path

In (5) all v+1 singles between B jumps alternate. There are
d=λ=2l+1 diameters and a=d+1 active vertices. Start with the
entry just after a B, taking the first single to be X by the
half-period interchange. The d entries are

    (V₀,V₁), (V₂,V₁), (V₂,V₃), …, (V_(d−1),V_d).

These are in path order with each even-indexed vertex first in
its incident entries. All the V's are distinct since the d entries
cover every diameter and thus all d+1 active vertices. The B
jump goes from the last entry to (V₁,V₀), with lifted indices
understood. Its cross legs are therefore V₀V_(d−1) and V₁V_d.
Both have length one, as do all length-three path chords,
by (5) and the slot count.

Scale temporarily to diameter one. Put E_i=V_(i+1)−V_i. The
directed list has vectors (−1)^i E_i. Let the angular gaps
between them along the path be a₁,…,a_(d−1), so consecutive
E vectors have ratio −exp(i a_j) in complex coordinates.
Each a_j lies strictly between zero and π/3 (two path steps
cannot close a diameter triangle). The length-three chord
squares have the common value 1/D² and take the form

    F(x,y)=3−2 cos x−2 cos y+2 cos(x+y),

for successive gaps x,y. This is symmetric, strictly decreasing
in either variable on that interval, since
sin(x+y)−sin x=2 sin(y/2) cos(x+y/2)>0. Hence the 2l gaps
alternate A,B, each occurring l times.

Set z=(A+B)/2. Summing E₀ through E_(2l−1) by consecutive
pairs gives the first cross length; summing E₁ through E_(2l)
gives the second. The factors for the first pair have moduli
|1−exp(iA)| and |1−exp(iB)| respectively, and each sum of
pairs is geometric with ratio exp(2iz). Thus

    1/D = 2 sin(A/2) sin(lz)/sin z
        = 2 sin(B/2) sin(lz)/sin z.

Here 0<2lz<π since there is a positive remaining B angular
gap. So A=B, and F(A,A)=(2 cos A−1)² gives A=g.
Consequently

    sin(lg)=(2 cos g−1) cos(g/2)=cos(3g/2).

Both lg and π/2−3g/2 are in (0,π/2), hence (2l+3)g=π.
This gives W=d+2=λ+2 exactly. The path steps now turn by
π+π/(d+2), a primitive regular-star step of order d+2:
the numerator (d+3)/2 is coprime to d+2. Summing the geometric
progression shows that the d+1 vertices are exactly all but
one of a regular (d+2)-gon.

## Realization and equality counts

Let h=λ+2 be odd and θ=π/h. Take the regular h-gon with
circumradius R=1/(2 cos(3θ/2)); put C₀=cos(3θ/2).
Its diameter is H(h) and its next chord has length one. Use
either all h vertices or omit one. In the latter case the lost
vertex removes exactly two diameters and two unit pairs, and
every remaining vertex still lies on a diameter (the diameter
cycle becomes a spanning path). Thus the number e of retained
unit pairs is h or h−2, respectively.

In either case R<1 and the widest gap between retained directions
is at most 4θ. Every point of K at radius z satisfies

    z²+R²+2Rz cos(2θ) ≤ 1.

In fact z<1/2. Indeed cos(2θ)>2C₀−1, since
sin θ/sin(3θ/4)<4/3<√2 by strict decrease of sin x/x on
(0,π). Substitution of z=1/2 gives, after subtracting one
and multiplying by 4C₀²,

    1+2C₀ cos(2θ)−3C₀² > (1−C₀)² ≥ 0.

Hence all mutual distances in K are below one. The farthest
active vertices in a noncentral direction are precisely those
angularly nearest to the opposite ray. Ties occur opposite gap
midpoints; the maximum distance grows strictly from R to one
along each such ray up to the boundary. There are therefore a
distinct junctions, each touching two vertices, and every other
boundary point touches one. Interior points touch none.

Writing j,t for the selected junction and interior counts gives
λ=e−a+j−t. Thus the full polygon allows j−t=λ; the truncated
one requires all a=h−1 junctions with t=0. In particular both
exist and both realize the precise second value H(λ+2). No
claim about the exact even runner-up is needed.
