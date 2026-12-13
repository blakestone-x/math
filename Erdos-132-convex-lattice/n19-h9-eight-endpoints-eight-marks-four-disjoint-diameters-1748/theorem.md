# Eight endpoints and eight marks force four disjoint diameters

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample for Erdős–Pach #132 with nine strict hull
vertices, eight diameter endpoints and eight hull pairs
at the second-largest length, the entire diameter graph
on those endpoints must be four disjoint edges. This
leaves 16 necessary masks, not asserted realizations.

## Five octagons

Use the 34 remaining masks from
[1744](../n19-h9-eight-endpoints-eight-marks-thirty-four-masks-1744/theorem.md).
Set the second length to one. Its hull pairs are called
marks. On the eight diameter endpoints (active sites)
write G for the diameter pairs and M for the marks. The
scan regenerates the previous residuals, then cyclically
labels those eight sites 0 through 7 clockwise, allowing
reflection. Let T be the remaining hull vertex. It has
two marks to i,i+1 and is in the open hull gap j,j+1,
indices mod 8. Minimize lexicographically the tuple of
G,M in sorted digit pairs, the two indices of T's
supports sorted, j, then the original labels in new
order with T last. Each ledger row prints the mode,
original diameter list and full hull mark list,
the minimizing word, i and j.

Excluding the sixteen rows with G=04 15 26 37
(tagged −1), the complete inventory is
```
 mode        G              M              ij alternatives
 0     030405151627     020614172637        16 27 61 72
 1     0304051627       020615172637        05 16 27
 2     030414152627     020513162537        15 27 51 72
 3     0304151627       020514172637        04 27 40 72
 4     0304152627       020514162537        04 40 72 .
```

Each of these five graphs has three disjoint diameters
and no four-cycle. Thus D, the diameter, is at most
1/(sqrt(3)−1)<sqrt(2) by the three-line argument of
[1737](../n19-h9-eight-endpoints-eight-marks-at-most-six-diameter-pairs-1737/theorem.md).
From the local claims there the seven lengths below one
(low lengths) start at or above 1/128 and have ratios
at most two through one. There must be two nonvertices
with two active unit neighbors apiece.

Apply the virtual disk construction of 1737, using
D(D−1)<1. In modes 0 and 1 vertex 4 is the middle
leaf at 0, so its disk is strictly redundant. Omit
it from the cyclic list of transitions. In every
other mode no leaf is removed. All remaining disks
have positive arcs of their common intersection.
T and the two nonvertex doubles must occupy three
distinct transitions between successive disks. They
are the right-hand common unit intersections in
clockwise order, low to each other and to every
nonsupport active site. T is strictly left of the
directed edge j,j+1 on the original octagon.

## Coordinates

Write p=D²−1. Take sites 0 and 2 at (0,0),(1,0).
Site 1 is (x,y) with x,y in [0,1] by strict order and
its two low distances to 0,2. In all but mode 3 there
is a unit equilateral triangle on 0,2,W. Here W is
6 in modes 0,1 and 5 in modes 2,4, and 1W=D. Thus
```
   W=(1/2,−sqrt(3)/2),   y=sqrt(1+p−(x−1/2)²)−sqrt(3)/2.
```
In mode 3 use y itself as a parameter.

For a triple ijk in the following table, place site
k by its known distances to already placed i,j.
If these have squares m,n and site vectors are P,
set f=|P_j−P_i|, e=(P_j−P_i)/f, q=f/2+(m−n)/(2f).
Then for positive quarter-turn J,
```
 P_k=P_i+q e ± sqrt(m−q²) Je.
```
Use plus when (k−i) mod 8 is smaller than (j−i)
mod 8, and minus otherwise, by clockwise order.
Each distance required by this operation is specified
by G or M above.
```
   mode 0    127 073 015 014
   mode 1    127 073 015
   mode 2    126 014 013 237
   mode 3    127 073 015 126 014
   mode 4    126 014 [place 3] 237 .
```
Mode 1 omits site 4 entirely after the disk reduction:
neither T's supporting side nor its gap uses that
site. Forgetting distances incident to 4 is safe.

In mode 4 let θ be the clockwise angle from ray 02
to 03, and z=2 sin(θ/2). Since 03=D and 23 is low,
the first coordinate of site 3 is greater than D²/2,
so θ<π/3 and z in [0,1] suffices. Set
```
 P_3=D(1−z²/2,−z sqrt(1−z²/4)).
```
Its first coordinate is also strictly greater than
that of site 4, by 04=D and the larger clockwise
angle to 04 in (0,π). For the final placement use
23²=(p/(1+D))²+Dz², meaning the squared distance
between sites 2 and 3.

## Exact certificate

Run, with assertions enabled,
```
g++ -O3 -std=c++20 equilateral.cpp -o equilateral
(python3 -B scan.py && ./equilateral) | diff -u replay.txt -
```
Bisect p,x and the additional parameter y or z if
present, all starting in [0,1], through depth 21.
Check every available active pair. From depth three
check the transitions by right unit intersections.
For some listed ij, require the strict side condition
for T and two other possible transitions, each
compatible with T, ignoring their mutual distance.

Use closed children covering the parent. Dyadic
interval scale is 2^34 with widened products,
outward shifts and reciprocals, and root guesses
corrected by exact squares. Unit directions have
components in [−1,1]; coordinates may be clipped
to [−2,2] by diameter. Clip squared lows to
[1/16384,1]. As in 1744, start the squared-rank
bound at the least such upper endpoint, and iterate
six times taking the minimum of one, four times the
previous bound and upper endpoints of intervals
starting above that bound. The result must reach
every low lower endpoint and its quadruple must
reach one. All five modes have zero open boxes.
