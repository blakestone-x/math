# Reciprocal insertions with one marked leg and four diameters

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose nine
strict hull vertices, seven diameter endpoints, and at least
nine second-length hull pairs (marks). Among the twelve
reciprocal labels without a full arrangement of
[1597](../n19-h9-seven-active-exposed-trapezoids-1597/theorem.md),
the four with exactly one marked leg and four diameters
are impossible. No center count or spoke test is used.

## Relative order

Repeat the 1597 scan, taking its no-full1 labels with
four diameters. Label the active vertices locally as 0,…,6
in increasing original order, then the inactive ones 7,8
in increasing original order. The scan checks these lists.
In every case the diameters are 03,04,15,26.

| Mode | Clockwise order | Active-active marks | B,P,F,Q,X,Z |
|---|---|---|---|
| 0 | 012734568 | 02 05 14 16 25 | 2,3,6,0,8,7 |
| 1 | 012734568 | 05 14 16 25 36 | 6,0,2,3,7,8 |
| 2 | 017234586 | 02 05 14 16 36 | 1,2,5,6,8,7 |
| 3 | 017234586 | 02 05 14 25 36 | 5,6,1,2,7,8 |

The other marks are XB,XP,ZF,ZQ. All unlisted pairs
are low, i.e. shorter than the second distance. We have
chosen B,P,F,Q so that BQ is the marked leg; PF is low.
The six vertices occur in clockwise order B,Z,P,F,X,Q.

## Three axes

Normalize the second distance to one; denote the squared
diameter by 1+p. Use x=BP, y=FQ, z=p/(2x). The rich
factor-two argument of [1595](../n19-h9-seven-active-nine-marks-two-supports-1595/theorem.md)
gives x,y in [1/128,1]. Since PQ≤1+x by the triangle
inequality, z≤1+x/2≤3/2. Take z in [0,3/2].
Write J for counterclockwise quarter turn and
l(t)=sqrt(1−t²/4).

Put B=(0,0), Q=(1,0). Both P and F are above BQ
by cyclic order. Subtracting the squared distances
to B and Q using diameters PQ,BF gives

    u=x/2−z,                 v=y/2−xz/y,
    e=(u,sqrt(1−u²)),        w=(v,−sqrt(1−v²)),
    P=x e,                   F=Q−y w.

Use the clockwise triples BPX and FQZ to select
the unit circle intersections

    X=(x/2)e−l(x) Je,     Z=Q−(y/2)w−l(y) Jw.

## Remaining three vertices

Write C(v;i,j) to place v at unit distance from i
and j. With h=A_j−A_i and q=|h|² this is

    A_v=(A_i+A_j)/2 ± sqrt(1/q−1/4) Jh,

using minus for a clockwise triple i,j,v and plus
otherwise. Use L(v;i,j,k) for

    A_v=A_i+(A_k−A_j) p/|A_k−A_j|².

This is the parallel-base formula of 1597, since
each relevant trapezoid has diameter diagonals and
unit legs, so the product of its bases is p.

| Modes | First | Second | Third |
|---|---|---|---|
| 0,1 | C(5;0,2) | L(1;2,5,6) | L(4;5,0,1) |
| 2,3 | C(0;5,2) | L(4;5,0,1) | L(3;2,0,6) |

The corresponding trapezoids are 1256 (bases 12,56),
0145 (bases 01,45), and 2360 (bases 23,60), using
each only in its listed modes. Each base is low,
so the squared denominator of L is at least p².
The center pair in C is marked in modes 0,3 (use
q=1 directly) and low in modes 1,2. Thus all squared
distance denominator clips to [1/65536,1] are
conservative. Coordinates are clipped to [−2,2]:
the origin is an active site and the diameter is
at most two by the rich factor-two bound.

## Replay

Test all side orientations of the strict hull, all
36 squared distances, and use the disjoint-interval
and factor-two rank tests of 1595. In this normalization
the retained bound 1/4 for the squared second distance
is a relaxation of one.

Python 3.10+, GCC C++20, assertions enabled:

    g++ -O3 -std=c++20 half.cpp -o half
    (python3 -B scan.py && ./half) | diff -u receipt.txt -

The scan prints modes and original diameter and mark
lists. The checker bisects closed halves of the three axes
to depth 14, using outward fixed-point intervals in units
2^−34, signed 128-bit products and integer-corrected roots.
Columns are open, initial bounds, construction,
orientation or distance mismatch, disjoint/rank. All open
counts are zero.
