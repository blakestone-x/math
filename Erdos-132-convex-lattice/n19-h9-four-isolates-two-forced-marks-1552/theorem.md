# Four isolates force marks 15 and 48

**Theorem.** Under the hypotheses and full hull numbering of
[1550](../n19-h9-four-isolates-exactly-six-marks-1550/theorem.md),
both 15 and 48 must be marks. This reduces 84 labels to 45.
It does not establish realizability of any remaining label.

Thus in the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices,
six second-length spoke centers and just one diameter between
centers, use the full hull diameters 04,05,16,27,38 and 1550's
three center runs. Normalize the second length to one, and
write D for the diameter, m the minimum, p=D²−1. The six marks
(unit hull pairs) must now be 15,48 and four of 03,06,17,26,28,37.
By [1548](../n19-h9-four-isolates-full-support-1548/theorem.md)
and earlier bounds,
```
 1/128≤m≤1/2,    m≥p/(sqrt(D²−1/4)+sqrt(3)/2),   D≤2/sqrt(3).
```

## Selected octagons

Try omitting full hull vertex 4 or 5 and numbering the remaining
vertices cyclically 0 through 7 with every rotation and reversal.
Reflect the plane if necessary so the resulting numbering is
counterclockwise. The **selected** diameters are 04,15,26,37.
Test the following exact sets of selected marks; unlisted pairs
apart from diameters are low (below one).
```
 mode    marks                  labels    occupied side masks
  1      03 05 14 16 25 27        12      11 56 97 161 176
  2      03 05 14 16 25 36         9      11 22 131 161
  3      05 14 16 25 27 36         6      7 67
  4      03 05 14 16 27 36        12      13 28 52 133 208
```
Each selection keeps three original occupied junctions, at
selected sides. Bit i denotes the side i to i+1 modulo eight.
The script checks this coverage from the 1550 Cartesian product,
choosing first the least mode then the least sorted junction-pair
word, and verifies a hit exactly when 15 or 48 is missing on
the full hull. No new occupancy follows from deletion. Each
measured junction has its original two unit contacts, with all
distances to other selected vertices and junctions low.

## Four parameters

Use the construction of
[1539](../n19-h9-four-isolates-no-step-two-diameter-1539/theorem.md).
Put A_i=P_i and B_i=P_{i+4} for i=0,1,2,3, where P denotes
selected positions. Link i is complete when A_i B_{i+1} and
A_{i+1} B_i are both one. With e_i the unit direction A_i to
A_{i+1}, write
```
 A_{i+1}=A_i+x_i e_i,     B_{i+1}=B_i−y_i e_i,
 z=(x_i−y_i)/2,           f=sqrt(p+z²),     g=sqrt(1−z²),
 x_i=f+z,                 y_i=f−z,          (c,s)=(g,f)/D.
```
Indeed reflection in the first baseline's perpendicular bisector
gives x_i y_i=p, and B_i−A_i=f e_i+g Re_i for R the positive
quarter-turn. In code the (c,s) and length arrays index only
complete links in increasing order, not intermediate gaps.

Fix A₁=(0,0), B₁=(0,D). Link 0 is always complete and
e₀=(c₀,−s₀). In modes 1–3 link 1 is complete, e₁=(c₁,s₁).
Use w=sqrt(p) in [1/128,.578] and z in [−1/2,1/2] for each
complete link; these ranges follow from the low baseline lengths
and D≤2/sqrt(3). In the two-link modes take t in [0,1/2], the
sine of the half-angle specified below. Each such angle is at
most 60° since it is between rays of lengths D and one whose ends
are at most one apart. Write C=1−2t² and S=2t sqrt(1−t²).

* **Mode 1.** The unit direction E from 0 to 4 is
  (2c₀s₀,1−2s₀²) by link 0. Turn clockwise to
  P₃=P₀+CE−SRE using 03=1. On directed 23 take the left
  intersection with radii 1,D for P₇: if l=23, U=(P₃−P₂)/l,
  then a=(l²−p)/(2l) and P₇=P₂+aU+sqrt(1−a²)RU.
* **Mode 2.** On directed 06 take the right unit intersection
  for P₃ by hull order. Put E=P₆−P₃ and turn counterclockwise:
  P₇=P₃+D(CE+SRE).
* **Mode 3.** All three links are complete. Use
  K=(1−2s₁²,2c₁s₁), e₂=c₂K+s₂ RK from 1539 and the third link.
  This direction has nonnegative ordinate since its angle
  2 asin(s₁)+asin(s₂) is below π by p≤1/3 and z²≤1/4.
* **Mode 4.** Turn counterclockwise from 15 to 16:
  P₆=(−S,C). Take P₃ and E as in mode 2. The other complete
  link is 2. For its parameters z,g we have
  E=B₂−A₃=−z e₂+g Re₂, so e₂=−z E−g RE. This recovers A₂
  and B₃ from A₃ and B₂.

## Interval replay

For each required junction on directed side AB take the left
unit intersection by center order, as in
[1550](../n19-h9-four-isolates-exactly-six-marks-1550/theorem.md):
midpoint plus the left unit normal times sqrt(1−AB²/4).
Use the known directions on linked bases. Check marks and list
low hull squares first. Test single junctions by adding squares
to nonincident vertices; for each live mask require the full
triple's list including the mutual squares.

Clip low squares to [m²,1] using the available lower bound,
possibly just 1/128². Start at the least of 1/4 and the listed
upper endpoints. Six times take the least of one, four times
the current bound and every listed upper endpoint whose interval
starts above that bound. This bounds successive squared ranks
by the factor-two length ratios through one as in 1550.
Require the last bound to reach 1/4 and all listed lower endpoints.

Use dyadic step 2^(−34), positive divisors, signed 128-bit
products and integer-corrected square roots on the nonnegative
part. Clip low baselines to [1/128,1] or the applicable squared
range and unit components to [−1,1]. A shorter linked baseline
may be evaluated as p divided by the longer. The rounded-down
endpoint .578 still exceeds 1/sqrt(3). Bisect all four
parameters with closed children through depth 14.
With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 22,668,664 leaves close with zero open boxes.
