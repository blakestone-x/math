# Eight diameter endpoints and eight marks: 61 remaining masks

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132 assume nine
strict hull vertices, eight diameter endpoints and eight
marks (second-length hull pairs). Of the 97 dihedral
masks left by
[1737](../n19-h9-eight-endpoints-eight-marks-at-most-six-diameter-pairs-1737/theorem.md),
only the 61 marked `other` in the replay remain candidates
after the exclusions here. No realizability is asserted.

## Inputs and coverage

Normalize the second length to one and call the diameter
D. We use 1737 for the palette of seven low lengths below
one (least at least 1/128, consecutive ratios including
the step to one at most two), at least two double contacts
among the ten nonvertices, the bound of six diameter
pairs, and the elementary diagonal tests. Repeat its scan
for 4,5,6 diameter pairs G on eight active sites and eight
marks M, writing a digit pair per edge. Each printed chart
word gives original labels in clockwise chart order
0 through 7 (reflecting if needed), then the sole inactive
hull vertex T. Match by exact equality of G and of marks
between active sites. No contact at every active site is
assumed.

The following definitions refer only to the active octagon:
```
  L = 04 15 26 37,          U = 03 05 14 16 25 27 47,
  P = 03 04 14 15 26 37,    V = 05 13 16 25 27 36 47.

  tag               G           active marks     count
  path              P           V                 6
  dropij            P           V minus ij       14 (13:2, 27:4, 36:4, 47:4)
  full              L           U plus 36         1
  links0            L           U                 8
  links1            L plus 36   U                 7
```
All these graphs contain the four disjoint diameters L
and at most two additional diameters. Put
g=2 acos((D+1)/(2D)), h=2 acos(1/D).
The four directions modulo π have consecutive gaps at
least g, improved to h unless the corresponding pair
has a connecting diameter. This follows from the oriented
sum argument of 1737 as there is no diameter four-cycle.
In particular D<2/sqrt(3): at that value h=π/3 and
g>π/6 (cos g=(4 sqrt(3)−1)/8 < sqrt(3)/2), so
2h+2g>π. The numerical bounds below use stronger clips
for L and L plus 36 as in
[1589](../n19-h9-eight-centers-low-spokes-excluded-1589/theorem.md).

All eight active disks are positive on their common
intersection by the insertion argument in 1737:
D(D−1)<1 and no vertex has more than two partners.
Each nonvertex double is therefore a junction on one
of the eight successive pairs, on the right of that
directed side and low to the other six active sites.
The two required junctions are distinct and mutually
low. T lies in all eight active disks but strictly
outside the octagon. When twice marked it is itself
another junction low to the other six active sites
and to both nonvertex doubles. For each drop label
the scan checks that T is twice marked and inserted
in the opposite gap: if between i−1 and i, then its
supports are i+3 and i+4 modulo eight.

## Two exact transfers

We apply local certificates of 1589, not its global
center or mark-count hypotheses. For path the
P6 certificate uses the displayed active octagon,
D<2/sqrt(3), and a **single** junction on any side
with its six nonsupport lows. For full its chain1
certificate uses the indicated four full trapezoids,
D²−1<.172 from 4h≤π, T in the disks but exterior to
the octagon, and one such junction. No marked support
of T is needed for either. This accounts for seven
masks without new interval runs.

## New drop test

Divide by D and let A=1/D² in [3/4,1] be squared mark
length. Use the third-step formulas and notation H,c,R
of 1737. On the diameter walk 7,3,0,4,1,5 the four
pivot angles are parametrized by chords w as follows,
where H(a,b)=1−A:
```
   drop36 or drop27     a b a b
   drop47               z b a b        z>a
   drop13               x z a b        H(x,z)=H(a,b), z>b, x<a .
```
Indeed the three consecutive third steps are 47,13,05.
Every retained one has squared length A and a dropped
one is low. Equal overlapping spans give alternation
and the inequalities follow by strict monotonicity.
For drop13 solve x using the positive inverse in 1737.
With point 0 at the origin and point 4 at (1,0),
walk forward and back by −R(v,−w) and −R(v,w)
respectively on directed unit steps v. These signs
follow since 730,304,041,415 are counterclockwise.

To place a new point i from k,l, let f be their
distance, u the unit vector from k to l and J positive
quarter-turn. Place
```
   i=k+r u+sqrt(B−r²) Ju,    r=(f²+B−A)/(2f)
```
when ki²=B, li²=A. Use (k,l,i)=(7,5,2) and (3,1,6)
with B=A unless one needed mark was dropped. For
drop27 place 6 first and then use (6,5,2) with B=1;
for drop36 place 2 first and then use (2,1,6) with B=1.
All four triples are counterclockwise; each baseline
has length at least 1/256. Check all 28 active pairs
and include also the four squared pivot chords as lows.
From depth four try all sides for T. Require its strict
left sign at the opposite edge, and two other junctions
each separately compatible with T by the required low
pairs, even ignoring their mutual pair.

## New three-link test

Work in second-length units. Use the exact chain0 and
chain2 **active** shapes of 1589 in links0 and links1
respectively. These use no contact assumptions. In
clockwise order B,P,K,Y,F,Q,R,A with A now a point,
the only difference is YR low versus diameter.
With p=D²−1 use p≤.172 in links0 and p≤.210 in links1,
by 4h≤π or 3h+g≤π as proved in 1589.

Take a=BP,b=FQ,c=PK (named g in the program), q=QR.
The first two full trapezoids give p=ab=cq. Write
l(t)=sqrt(1−t²/4) and j(U,V) for the right unit
intersection on directed pair U,V. The formulas are
```
 B=(0,0),     P=(a,0),     F=((a+b)/2,−l(a−b)),     Q=((a−b)/2,−l(a−b)),
 v=((c+q)(Q−P)/2+l(c−q) J(Q−P))/(1+p),
 K=P+cv,     R=Q−qv,       A=j(K,F),      Y=F+(B−A)p/|B−A|² .
```
As in 1589, K is left of PQ, KFA is clockwise,
and the Y formula uses parallel bases in the third
full trapezoid ABYF. Include the eight initial
squared lows
```
 a²,b²,c²,q², a²+c²+2ac v_x, b²+q²+2bq v_x, 1−p−2aq v_x, 1−p−2bc v_x,
```
then those from A to B,P,Q,R and from Y to P,K,F,Q.
Check the indicated class of YR.

Unlike the chain0 and chain2 tests of 1589, we do
**not** have a twice-marked T. Instead, from depth
five try the following protrusion test. Some clockwise
side UV has N=J(V−U) with N·(T−U)>0. For either
opposite endpoint C,E four steps away from U,V
we have N·(U−C)<|N| and likewise for E. Moreover,
adding the two disk inequalities gives
```
  |T−(C+E)/2|² ≤ 1−|C−E|²/4,
  N·(U−(C+E)/2) < |N| sqrt(1−|C−E|²/4).
```
Require one such side, and independently try all
unordered pairs of distinct junctions, each low to
the six nonsupport letters and mutually low.

## Exact replay

Run
```
g++ -O3 -std=c++20 drop.cpp -o drop
g++ -O3 -std=c++20 links.cpp -o links
(python3 -B scan.py && ./drop && ./links) | diff -u replay.txt -
```
Keep assertions enabled. Drop bisects a,b and if
needed z in [1/256,1] together through depth 14.
Links bisects a,b,c in [1/128,1] through depth 17.
Right junctions at squared radius W are
(U+V)/2−sqrt(W−f²/4) J(V−U)/f where f=UV.
Walk points in drop and directions have coordinates
in [−1,1]; Y in links has coordinates in [−2,2]
by diameter. Closed halves cover the box. Endpoint
integers in units 2^(−34) use widened products,
outward shifts and reciprocals and square roots
corrected by exact squares. Use 1737's seven-rank
bound: clip squared lows to [1/65536,upper(A)] or
[1/16384,1] in the respective units; start with
the smallest upper endpoint and iterate six times
taking the minimum of one, four times the previous
bound, and upper endpoints of all intervals starting
strictly above that bound. All lower endpoints must
be reached, and four times the final bound must
reach 3/4 or one respectively. Every chart ends
without open boxes.
