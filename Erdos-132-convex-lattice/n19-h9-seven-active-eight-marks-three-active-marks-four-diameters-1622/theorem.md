# A longest-arm chart for a marked inactive pair

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices with exactly seven diameter endpoints
and eight hull pairs at the second length. If exactly **three**
of these eight pairs join diameter endpoints, there must be
exactly four diameter pairs.

Call diameter endpoints active, other hull vertices inactive,
and pairs at the second length marked. This reduces the
three-active-mark part of
[1618](../n19-h9-seven-active-eight-marks-at-most-four-active-marks-1618/theorem.md)
from eighteen to six necessary labels. It does not test the
272 labels with four active marks. The six residual labels
are listed explicitly in the receipt; no realizability is
claimed.

## Enumeration and guards

Regenerate the incidence scan of 1618: enumerate all diameter
lists covering seven of nine cyclic vertices, then compatible
lists of eight marks, minimizing first the diameter list by
dihedral symmetries and then the mark list under its stabilizer.
Disjoint diameters must cross. For a disjoint noncrossing
diameter and mark both crossing diagonals must be diameters,
and for two disjoint noncrossing marks at least one must be,
by strict diagonal sums. Select three active marks.

For **all eighteen** labels the scan checks the following.
Denote the inactive vertices by X,Y and write B,P for the
immediate predecessor and successor of Y and F,Q for the
immediate predecessor and successor of X in clockwise order.
Then the six distinct vertices occur in cyclic order
B,Y,P,F,X,Q. The pairs

    XY, XB, XP, YF, YQ are marked; BF, PQ are diameters.

The pairs YB,YP,XF,XQ,BQ,PF are low (below the second
length). BP and FQ are not diameters; a marked base is
allowed. In particular, mixed placements where only one
inactive vertex has two active marks are not being included.

At least four diameter pairs are needed for seven endpoints.
For each of the twelve labels with at least five diameter
pairs, three successive placements recover the full hull
from these six vertices. The receipt gives the mode,
diameter and mark words, XYBPFQ, number of placements and
three triples vij. The scan verifies in order that v is new,
i,j are distinct previously placed vertices and both vi,vj
are marked or diameter pairs.

## Local longest-arm chart

Normalize the second length to one and let the squared
diameter be 1+p. The consecutive distance ratios are at
most two as in [1611](../seven-endpoints-double-contact-exterior-1611/theorem.md):
a larger gap would make the relation of being at most the
lower length an equivalence relation. All pairs at that
length would be diameters within their classes, totaling
at most nineteen by the planar diameter bound, impossible
since every nondiameter length is rich. Thus the seven
low lengths lie in [1/128,1).

Write x=|YB|, y=|YP|, z=|XF|, w=|XQ|. Use the symmetries

* exchange B with P and F with Q, reversing orientation;
* exchange X with Y, B with F and P with Q, preserving
  orientation.

Their four combinations let any longest arm be called x.
All four are tried, including ties, and the reflection sign
is carried into the three subsequent placements and the
convexity tests. Take X=(0,0), Y=(1,0) with the renamed
six-cycle clockwise. With l(a)=sqrt(1−a²/4), subtract the
squared distances to X and Y, using B,Q above the axis
and P,F below:

    B=(1−x²/2, x l(x)),     P=(1−y²/2, −y l(y)),
    F=(z²/2, −z l(z)),      Q=(w²/2, w l(w)).

Consequently BP and FQ have lengths x l(y)+y l(x) and
z l(w)+w l(z), respectively, by chord addition on the
unit circles centered at X and Y. Require both ≤1.

The two diameters give a common equation

    p/2 = f(x,z) = f(y,w),
    f(a,b)=ab (l(a)l(b)+ab/4).

This is strictly increasing in each variable in (0,1]
since a l(a) is strictly increasing there. Thus choosing
x largest makes z smallest. Also f(y,w)≤yw by the dot
product of two unit vectors. Hence p≤2yw≤2xy≤2/3, since
BP≤1 implies x+y≤2/sqrt(3). We relax to p≤1 and p≤2x.

Use x,y,w as independent axes and compute p from y,w.
With t=p/(2x), h=t x/2+l(x)², solve for z:

    z=t sqrt(2/(h+sqrt(h²−t²))).

Indeed t−xz²/4=z l(x) l(z). Squaring gives the quadratic
in u=z²

    u²/4−h u+t²=0.

The larger root is at least 2h≥3/2, so only the smaller
root is admissible; rationalization gives the displayed
formula. All denominators are positive. Use z≤min(y,w)
and z≥1/128. No assumption of equal reciprocal arms is
made. The chart itself needs only the six-point incidences
and the stated range of the four low arms.

## Hull completion

Write J for counterclockwise quarter-turn. For a triple vij
let b=A_j−A_i, q=|b|² and let u,v' be the prescribed
squared distances of A_v to A_i,A_j, each 1 or 1+p.
Put a=(u−v')/q. Use

    A_v=(A_i+A_j)/2 + a b/2 ± sqrt(u/q−((1+a)/2)²) Jb,

with minus for clockwise ijv and plus otherwise, accounting
for whether the six-cycle choice reversed the original
order. Use prescribed q directly on high pairs; squared
low denominators are clipped conservatively to [1/65536,1].
If a≠0 then |b|≥D−1 by the reverse triangle inequality,
where D is the diameter, so |a|≤(D+1)/|b|≤384.
The code relaxes this to 512. Coordinates are clipped to
[−1,1] because X is inactive.

Test strict hull orientation at each side, allowing equality
in the interval relaxation, and all 36 squared distances.
Append the direct intervals for x²,y²,z²,w² and the two
base squares **only when low**. For example in mode 2
one base is marked and is not a low value. Duplicate
intervals for the same pair are harmless: they must both
contain its squared distance.

Reject eight strictly disjoint low intervals selected by
increasing right endpoint, or a failure of the factor-two
rank test of 1618. Specifically, propagate zero-based rank
lower bounds in this order. Strict separation costs one
rank, raised to k when the larger lower endpoint exceeds
4^(k−1) times the smaller upper endpoint. Rank seven is
impossible. An interval at rank at least j needs its upper
endpoint times 4^(7−j) to reach **one**, the squared
second length. No nonvertex completion test is used.

## Replay

Use Python 3.10+, GCC C++20 and assertions enabled:

    g++ -O3 -std=c++20 reciprocal.cpp -o reciprocal
    python3 -B scan.py --input > words.txt
    (python3 -B scan.py && ./reciprocal < words.txt) | diff -u receipt.txt -

Use closed halves in all three axes through depth 14,
outward intervals in units 2^−34, signed 128-bit products
and integer-corrected roots. Each mode aggregates all four
orientation choices. The columns count open, initial
bounds, circle failure, orientation or distance failure
and rank rejection. All twelve open counts are zero.
