# Bare reciprocal insertions with four or five diameters

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose nine
strict hull vertices, seven diameter endpoints and at least
nine hull pairs at the second distance. Among the twelve
reciprocal labels without a full arrangement of
[1597](../n19-h9-seven-active-exposed-trapezoids-1597/theorem.md),
the three with neither leg marked and at most five diameters
are impossible. This packet does not test the six-diameter
bare label. No assumption on the number of centers is made.

## The three lists

Use the enumeration and classification of 1597, retaining
its no-full0 labels. Number the seven active vertices in
increasing original order as 0,…,6, then the two inactive
vertices in increasing original order as X=7,Z=8. Normalize
the second length to one, writing the squared diameter as
1+p. The scan checks the following table. Digit pairs in
the fourth column are the unit pairs among active vertices.

| Mode | Clockwise order | Diameters | Active unit pairs | B,P,F,Q |
|---|---|---|---|---|
| 0 | 012734568 | 03 04 14 15 26 | 05 13 16 25 | 6,0,2,3 |
| 1 | 012734568 | 03 04 15 26 | 05 14 16 25 | 6,0,2,3 |
| 2 | 017234586 | 03 04 15 26 | 02 05 14 36 | 5,6,1,2 |

The other unit pairs are XB, XP, ZF, ZQ and XZ.
Every unlisted distance is low (below one). In particular
the crossed diameters BF and PQ each admit the construction
below. The six sites B,Z,P,F,X,Q are in that cyclic order.

## Two uses of the same three-edge chain

Take X=(0,0), Z=(1,0). For (U,V)=(B,F) or (P,Q),

    |XU|=|ZV|=|XZ|=1,       |UV|²=1+p.

Then

    p = −2 (U−Z)·(V−X) ≤ 2|U−Z|,

since |V−X|<1. The identity follows by expanding
|U−V|² using the three unit lengths. Set x=|ZB|,
y=|ZP|, z=p/(2x). The rich factor-two argument of
[1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md)
gives minimum at least 1/128 in second-length units.
Thus x,y lie in [1/128,1] and z in [0,1]; require
p=2xz≤2y.

Use (u,s)=(x,+1) for B,F and (y,−1) for P,Q, and
let J denote a counterclockwise quarter turn. Put

    e=(−u/2, s sqrt(1−u²/4)),
    U=Z+u e,        w=u/2−p/(2u),
    V=Z+w e+s sqrt(1−w²) Je.

Indeed U has the prescribed distances to X and Z, with
B above XZ and P below by hull order. Projection onto
e gives w. The triples ZBF and ZPQ are respectively
counterclockwise and clockwise, giving the indicated
signs for V. Evaluate p/(2u) as z or xz/y.

## Three further placements

Write C(v;i,j;a) to place v at common squared distance
a from i and j. For h=A_j−A_i and q=|h|² set

    A_v=(A_i+A_j)/2 ± sqrt(a/q−1/4) Jh,

using minus for a clockwise triple i,j,v and plus otherwise.

For a trapezoid write L(v;i,j,k) for

    A_v=A_i+(A_k−A_j) p/|A_k−A_j|².

This uses parallel bases with product p, by subtracting
squared leg length one from squared diagonal length
1+p as in 1597. The base directions below are chosen
to agree.

| Mode | First | Second | Third |
|---|---|---|---|
| 0 | C(5;0,2;1) | C(1;3,6;1) | C(4;0,1;1+p) |
| 1 | C(5;0,2;1) | L(1;2,5,6) | L(4;5,0,1) |
| 2 | C(0;5,2;1) | L(4;5,0,1) | L(3;2,0,6) |

The three trapezoids used are 1256 with bases 12,56;
0145 with bases 01,45; and 2360 with bases 23,60.
Their diagonals are diameters and legs unit by the
lists. Every base is low, hence the squared denominator
in L is at least p². Every center pair ij in C is
also low. Thus the common clip [1/65536,1] for squared
denominators is conservative. The coordinate clip
[−1,1] holds since X is inactive.

## Replay

Check all hull orientations against successive sides,
all 36 squared distances against the exact high lists
or the low bounds, and apply the disjoint-interval
and rank test of 1595. Its use of 1/4 as a lower
bound on the squared second length is now simply a
relaxation of one. No completion or spoke test is needed.

Use Python 3.10+ and GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 bare.cpp -o bare
    (python3 -B scan.py && ./bare) | diff -u receipt.txt -

The scan gives modes with original diameter and mark
lists, explicitly flagging the omitted six-diameter
label. The charts use closed halves of all three axes
to depth 14, outward fixed-point intervals in units of
2^−34, signed 128-bit products and integer-corrected
roots. The columns after each mode are open, initial
bounds, construction, orientation or distance mismatch,
and disjoint/rank. All open counts are zero.
