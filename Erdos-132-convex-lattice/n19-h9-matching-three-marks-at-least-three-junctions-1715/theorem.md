# Three marks on matched centers force at least three actual junctions

**Theorem.** Assume an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 has nine strict hull vertices
and at least eight diameter endpoints. Exactly six hull vertices
are centers, i.e. have second-distance contacts with nonvertices;
their induced diameter graph consists of exactly three disjoint
edges. Suppose exactly three center pairs have the second-largest
length. Then at least **three** junctions of the six corresponding
disks are occupied by sites of the configuration, counting both
hull and nonvertex occupants.

We remove the ten labels with only two such junctions from the
986 surviving raw labels of
[1709](../n19-h9-matching-three-marks-gap-114-excluded-1709/theorem.md).
The 435 with three and 541 with four are only necessary labels.

## Normalization and incidence

Use [1705](../n19-h9-matching-three-marks-full-support-1705/theorem.md)
and 1709. Normalize the diameter to one. Let d be the second length,
p=1−d², call pairs of length d marks and shorter lengths low.
We have 0<p≤1/4, and all seven lows are ≥d/128>1/256 and >p/2,
with successive ratios through d at most two.

Use the unique clockwise lettering B,P,E,F,Q,A after reflection
if necessary, giving center diameters BF,PQ,EA and marks BQ,PF,BE.
This is possible because the three step-two starts have cyclic
spacing multiset {1,2,3} by 1709. Index slots starting at 0
for BP, then PE, EF, FQ, QA, AB. The fourth field of each label
from the 1705 census specifies occupied slots with nonvertex
occupants. A hull occupant is exactly a noncenter without any
center diameter neighbor and marked to both centers of the slot:
these are the hull sites in the disk intersection at its junctions.
No center itself lies there. By 1705 there are at least two
nonvertex occupants.

Name the noncenters X,Y,Z as encountered clockwise after B.
The ten rows with just two actual occupants have hull orders
BPXEFQYAZ or BPXEYFQAZ. In both, on **omitting Y** the high
pairs are exactly
```
 diameters     BF PQ EA AX EZ
 marks         BQ PF BE FZ QX XZ.
```
The two nonvertex slots are 02,04,23,24 or 34. The ledger
checks these assertions against every label, recording all
pairs including those involving Y.

## A four-parameter core

Put v=BP, t=FQ, let J be positive quarter-turn and c(r)=√(1−r²/4).
Then p=vt and we may take
```
 B=(0,0), F=(1,0), j=(v+t)/2, e=(j,√(1−j²)),
 P=v e, Q=F−t e.
```
In fact along BP the projections of F,Q from B are
(v+p/v)/2 and (v−p/v)/2, by PF=BQ=d and BF=PQ=1.
The perpendicular components agree by clockwise order and
the difference p of their squared lengths from B. Thus t=p/v.
The sign on e follows from B,P,F clockwise.

Use two more free chords h,z:
```
 f=(1−h²/2,h c(h)), g=(1−z²/2)f+z c(z)Jf,
 E=d f,             A=E−g.
```
Indeed BE=d, EA=1, B,E,F clockwise and E,B,A counterclockwise.
The squared lengths EF²=(1−d)²+d h² and AB²=(1−d)²+d z²
are below d², so 0≤h,z≤1. Also E lies angularly between P and
F about B, so f has horizontal component at least that of e
and vertical component at most that of e. A is below BF.

## Two extra hull sites

Set r=EF². The quadrilateral B,E,F,Z has both diagonals of
length one and BE=FZ=d. Measured from E along EF the projections
of B and Z are (r−p)/(2√r) and (r+p)/(2√r), with equal
perpendicular components by the same-side condition and the
difference p of squared lengths. Thus
```
 BZ=p/√r,          Z=(p/r)(F−E).
```
With w=AZ², set
```
 u=(Z−A)/√w,       l=(w+p)/(2√w),
 X=A+l u−√(1−l²) Ju.
```
This follows from AX=1 and ZX=d, with X on the right of AZ
by hull order. Require XQ² to contain d² in the interval test.

Take all squared lows
```
 BP PE EF FQ QA AB EQ FA PA
 ZB ZP ZQ ZA XB XP XE XF.
```
For each slot GH in the specified choices, the occupant is
```
 (G+H)/2−√(d²−GH²/4) J(H−G)/GH.
```
The minus sign comes from clockwise order of the positive arcs
and the clockwise turn of their outward normals at the junction.
For BP and FQ the direction is e and −e respectively. Each
occupant is low to the other four centers, to X and Z and to
the other occupant by 1705. Include all these squared lows.
Every allowed slot pair is tried, without assuming that any
particular pair is forced.

## Exact sweep

Use closed simultaneous bisections of v,t in [1/256,1] and
h,z in [0,1] to depth 11. Clip p to at most 1/4, BZ to at most
d, l to at most one and the components of Z and u to [−1,1].
Use 1−d=p/(1+d) in the squared lengths above. The intervals use
units 2^−34, signed C++20 shifts, 128-bit products, outward
positive reciprocals, checked narrowing and integer-corrected
square roots enclosing the nonnegative part. There are at most
30 entries in the array of 48.

Clip squared lows to the lower bounds 1/65536, d²/16384 and
p²/4 and the upper bound d², using outward endpoints. An empty
intersection rejects. Take the least upper endpoint as an upper
bound on the first squared low rank. From rank bound H use the
least of 4H, the upper endpoint of d² and all upper endpoints
whose lower endpoints exceed H: those intervals must correspond
to at least the next rank. The seventh bound must reach every
listed lower endpoint, and four times it must reach the lower
endpoint of d². Reject an entire box only if all choices fail.

With assertions enabled:
```
python3 -B ../n19-h9-matching-three-marks-full-support-1705/masks.py --left > labels.txt
python3 -B ledger.py labels.txt > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
The digest is over the predecessor's sorted raw labels, LF-separated
without trailing LF. All 3,437,071 leaves close.
