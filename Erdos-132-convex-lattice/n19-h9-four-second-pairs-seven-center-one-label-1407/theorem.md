# Four marks at seven centers: one labeled assignment remains

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
sector of Erdős–Pach #132, suppose there are nine strict hull vertices,
exactly four hull pairs at the second length, sixteen spokes and
seven centers. In the cyclic labels of
[1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md),
the only remaining assignment is
```
   noncenters   0,2
   diameters    05 15 16 26 37 48
   gap          56
   marks        04 06 25 27.
```
In particular every hull vertex is diameter-active. The four marks
all meet noncenters. No assertion of realizability is made.

Normalize the second length to one, write D for the diameter,
p=D²−1, H for the strict hull vertices, C for the seven centers,
I for the ten sites outside H. By 1405 there are six occupied
junctions and four singles on the seven short positive arcs of
the intersection K of the closed unit disks at C. All pairs in I
are low, i.e. among the seven lengths below one. We have
```
                 p ≤ 3−2sqrt(2) < 43/250.
```
The checker reads the 160 labeled possibilities in 1405. Each
case except the displayed one has one of the following local
witnesses. Use either orientation by reflecting the figure.
Each word specifies the **entire** diameter and mark list on
its hull vertices. A continuation always has its other center
outside the word. This makes every unlisted distance from an
occupied junction to the word low, except for its specified
support or supports.

## Full pairs

In clockwise order take B,P,F,Q with BF=PQ=D and BQ=PF=1.
Use the following two cases.

* **Joint, 125.** The word BPFQAU has A,B,P,U consecutive
  centers, with hull order A,B,P,U,F,Q. At most one extra mark
  occurs, AF or UQ. Use the three occupied junctions AB,BP,PU and
  a continuation into A or from U. These are precisely the joint
  inputs of [1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
  As in [1404](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md)
  no spoke involving F or Q is needed: the calculation neither
  requires their adjacency in center order nor uses an intersection
  of their circles as a site. Both added centers A,U and the
  indicated extra opposite-end or same-end continuation are actual.
  In the initial reflection interchanging A and U the optional
  mark choices and continuation choices are exchanged, as allowed
  in that test.
* **Opposed, 26.** In ABPFQ, A,B,P are consecutive centers and
  F,Q consecutive centers, with AF optionally marked. The three
  junctions AB,BP,FQ are occupied, as is a continuation into A,
  from P, into F or from Q. Use the opposed chart of
  [1391](../n19-h9-four-second-pair-nine-center-complete-1391/theorem.md)
  with its enlarged bound from
  [1399](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md).
  Indeed p=BP·FQ here and the `opposed` namespace in 1399 clips
  at 43/250, not 1/6. The matching in 1399 was used to derive
  that bound; the general induced matching in 1405 already gives
  it here. Neither the extra conditional clip of the distinct
  gap chart nor a particular diameter component structure is used.

## A new junction from a noncenter (8)

Write T,W for the two noncenters. In each of these cases T
is diameter-inactive, some i in C has iW=D and no diameter
partner in C, and T has exactly two marks, to W and one member
of C. **Adjoin W's unit disk** to form K′. This is not an
assumption of a spoke at W. Since i lies in K but outside the new
disk, and all of I are strictly inside that disk, the proof of
1405 gives an actual positive arc of W. Every original positive
arc survives and all six occupied junctions stay unchanged. The
eight arcs follow the eight-center cyclic order on C∪{W}.

Now T belongs to K′ by inactivity, with precisely the two marked
disks tight. Their circles cross there since the two centers are
distinct and at distance below two. Thus T is itself a junction
of K′, distinct from all original ones, at the pair printed
in the checker. All its distances to I are low because T has
no spoke. Its distances to all other members of C∪{W} apart
from those two supports are low as well.

Use the single-leg test of
[1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md)
on this augmented cyclic order. The selected word ABPFQ has
A,B,P consecutive and F,Q consecutive, BF=PQ=D, BQ=1, and AF
optionally marked. Use junctions AB,BP,FQ plus a continuation
from P or into F, always on the augmented boundary. One of these
four junctions is T and the other three lie in I. Thus all low
distances in the chart are genuine, even those involving T. The
rotations use cyclic arc order and exactly the stated supports,
not any requirement that T be internal to the original hull
or that W have an original spoke. The single-leg test uses no
perimeter count. This removes the remaining eight assignments
with a center isolated in the graph induced on C.

## Replay

From this directory with Python 3 and assertions enabled:
```sh
python3 ../n19-h9-four-second-pairs-sixteen-spoke-seven-center-993-labels-1402/verify.py --residual |
python3 ../n19-h9-four-second-pairs-seven-center-gap-localization-1405/verify.py --residual |
python3 verify.py
```
The checker authenticates the label stream including its footer
and confirms the exact remaining line. Add `--ledger` to the
last command to print every exclusion with the test, word,
continuation, and for the augmented test T and its pair. This
is an incidence transfer; the three inherited interval searches
are not rerun here.
