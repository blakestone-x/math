# Ordering hull chords by occupied junctions

**Theorem.** Of the 312 labeled alignments in the
[two-pair reduction](../n19-h7-two-pair-alignments-1237/theorem.md)
only 224 remain after the following path comparison. In particular,
with six inner diameter pairs, at most four alignments remain and
each has exactly five hull diameter pairs.

We retain all hypotheses and indices of that reduction. In a
nineteen-point exactly-nine-distance counterexample, H consists
of seven strict hull vertices, all diameter-active, and exactly
two pairs inside H have the second-largest length d. The diameter
is D, and R is the diameter of the twelve other sites. Of those,
the eight R-active sites B_0,...,B_7 are numbered so H_i has
d-contacts B_i and B_{i+1}, i=0,...,6. The junction between
H_{j-1} and H_j is B_j for j=1,...,6. We use **only occupied
junctions**, never a point at the missing gap between H_6 and H_0.

## A three-edge path

Let A,P,Q,F be four different hull vertices with
AP=PQ=QF=D, AF<=d, AQ<d, and PF<d. Suppose each flank AQ,PF has an occupied
junction, denoted by X_P and X_Q respectively. Thus X_P has
distance d to A and Q, X_Q to P and F, and both are within d
of every hull vertex.

Write 2t=angle APQ and 2u=angle PQF, both strictly between zero
and pi/3 by the strict flank bounds. A and F lie on the **same**
side of PQ since AP crosses QF: the two disjoint
diameters must cross. Set P=(0,0), Q=(D,0) and use that upper
half-plane for both A and F. Then
```
   A = D(cos(2t),sin(2t)),   F = D(1-cos(2u),sin(2u)),
   AF²/D² = 1 - 8 sin t sin u cos(t+u).
```
This decreases strictly in t at fixed u since the derivative
of sin t cos(t+u) is cos(2t+u)>0. The same holds in u.

X_P is on the internal angle bisector at P at distance
```
   w(t)=D cos t - sqrt(d²-D² sin²t) > 0.
```
Indeed the two circle intersections have the indicated minus
and plus radii, and the plus radius exceeds d since
2D sin t<d and t<pi/6. X_P is therefore strictly above PQ
and has horizontal coordinate below D. Put delta(t)=angle PQX_P.
The sine law in PQX_P gives
```
    delta(t)=asin((D/d) sin t)-t,
```
where the inverse sine is the acute branch: at X_P the angle
is obtuse since w(t)<D cos t. This delta is positive and strictly
increasing in t: its derivative is
D cos t / sqrt(d²-D² sin²t) - 1 > 0.

Crucially, delta(t)<u. Equivalently, D sin t < d sin(t+u).
For t+u>=pi/6 this follows from the strict flank bound.
Otherwise AF<=d gives
```
 (d/D)² sin²(t+u) - sin²t
 >= [1-8 sin t sin u cos(t+u)] sin²(t+u) - sin²t
  = sin u [sin u + 2 sin t cos(t+u)(1-4 sin²(t+u))] > 0.
```

Now X_Q is at distance w(u) from Q on the bisector of PQF
by the same intersection argument. At Q the rays to X_P and
X_Q rotate from QP **in the same direction**, by delta(t)
and u respectively. Consequently
```
   |X_P-X_Q|² = d² + w(u)² - 2d w(u) cos(u-delta(t)).
```
At fixed u the junction distance decreases strictly with t.
Comparing any two admissible t values needs only the bound
0<delta(t)<u at the two endpoints.

## Four edges and a shared turn

For a diameter path A,P,Q,F,Z with all five vertices distinct,
apply this calculation to A,P,Q,F and Z,F,Q,P whenever the
hypotheses hold for both. The shared half-angle at Q is u
in each application, and X_Q is the same junction. Thus
```
   sign(|X_P-X_Q| - |X_Q-X_F|) = sign(AF - PZ).
```
This is an ordering of ordinary lengths, not just a one-way
comparison at the maximum.

For example, in rows 2 and 65 of the linked list use the path
0,4,1,5,2 (indices of H). The three junctions are B_1,B_5,B_2
and the consecutive separations both equal R. But 05 is below
d and 24 equals d. In row 40 use 3,0,4,1,5: the junctions are
B_4,B_1,B_5 with both separations R, whereas 13 equals d and
05 is below d. These are the three exclusions among the seven
rows with six inner diameters.

## Exact filter

Replay the linked incidence list in its original order. For
every degree-two center the checker verifies consecutive flank
labels modulo seven and strict flank length below d. It skips
the unoccupied gap. For each diameter edge with two degree-two
ends check that the three-edge chord is not D; retain a comparison
record if both junctions are occupied. Compare records sharing
one middle vertex, checking that the two paths together have
five distinct vertices. A record has two bits:
whether its junction separation equals R and whether its hull
chord equals d. A zero means strictly below the respective bound.
Reject if both junction bits are one but the chord bits differ
(tie failure), or if the junction bits differ and the smaller
junction distance has a d-chord (order failure).

There are 384 comparisons: 36 tie failures, 90 order failures,
258 passes. Count each row once, prioritizing tie failures:
```
  inner R-pairs    tie   order   retained
        4           0      53       143
        5          24       8        77
        6           3       0         4
```
The four retained six-edge rows are 1,3,39,82. Row numbering
is one-based among the 312 triples in the linked checker's
`--rows` output, excluding its header and summary. Passing rows
are not claimed realizable; this does not close the two-pair case.

Run `python3 verify.py` in the repository with Python 3.10+
and assertions enabled. The script imports the preceding
`incidence.py`; `--ledger` adds every row together with its
comparisons (two middle-edge labels each, then the two records'
bits in order, then outcome). See `receipt.txt` for the retained
indices and default replay.

