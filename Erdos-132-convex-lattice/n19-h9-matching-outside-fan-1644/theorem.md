# An outside diameter arm forces a vacant slot

A slot means the open chain of strict hull vertices between
two successive centers, together with its corresponding disk
junction. Vacant below always means **not occupied by a
nonvertex**; a junction occupied by a hull vertex counts as
vacant in this sense.

## Outside-fan lemma

Let a planar set have diameter 1<D≤sqrt(2), with all
nondiameter distances ≤1. Among its strict hull vertices
choose at least three centers C. Suppose K, the intersection
of the closed unit disks centered at C, has interior and
positive boundary arcs in cyclic center order, with exactly
two contacts at each junction. Suppose that each arc,
including its endpoints, contains a nonvertex of the set,
and each noncenter hull vertex is at distance strictly
below one from every nonvertex.

Let U in C have a diameter partner T among the noncenter
hull vertices. If UT lies outside the closed angular sector
of the rays from U to **center** diameter partners, then
the slot containing T is vacant. This includes no center
diameter partners (empty sector) and one (single ray).

**Proof.** We will find P in K with TP>1. With no center
diameter partner take P=U. Otherwise order the rays in
the open semicircle at U (strictness), and take W₁,W₂
the first and last center diameter partners starting from
the T side, possibly equal. In particular
```
   |W₁W₂| < |TW₂| ≤ D,      hence |W₁W₂| ≤ 1,
```
by strict chord monotonicity on that semicircle.

For P=(1−a)U+aW₂ with 0≤a≤1/2, the distance PW₁
starts at D and ends with square
```
   D²/4 + |W₁W₂|²/2 ≤ 1.
```
Choose a>0 with PW₁=1. By angular order on the circle
about U, all center diameter partners of U are at distance
at most one from P, and T strictly farther: the squared
distance to P at angle θ from UW₂ is
D²(1+a²−2a cos θ). For each remaining center L the
interpolation identity gives
```
   PL² = (1−a)UL² + a W₂L² − a(1−a)D²
       ≤ 1−a+a²D² ≤ 1.
```
Thus P is as required.

Now insert T's unit disk, as in
[1405](../n19-h9-four-second-pairs-seven-center-gap-localization-1405/theorem.md),
allowing multiple vacancies. There are interior points of K
strictly in that disk near a specified nonvertex on an arc.
Joining one to P produces a crossing with the new circle
inside K, so the new arc has positive length. Every old
arc retains positive length by its nonvertex witness,
and every junction occupied by a nonvertex keeps a neighborhood
unchanged. The surviving arcs are in cyclic center order:
each positive arc is one interval on its circle by the
short-arc disk inequalities, and its interior outward normals
negated strictly expose the corresponding center. Hence the
new arc inserts in the slot of T, which cannot be one of
the preserved junctions. This proves the lemma.

## Application to matched centers

In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, normalize
the second-largest length to one. Assume the centers (hull
vertices at unit distance from a nonvertex) number six and
the diameter graph induced on them consists of exactly
three disjoint edges. Let k count unit pairs among centers.

**Theorem.** For k=1,2 every noncenter hull vertex having a
center diameter partner lies in a vacant slot. For k=1 the
number of diameter endpoints is 6, 8 or 9, never 7, and
there are either six or seven unit pairs on the hull; the
seven-pair case requires exactly six diameter endpoints. The label counts below are necessary
conditions, not realizations.

Indeed the outside-fan lemma applies even without restricting
k. All disk hypotheses hold by the opening geometry used in
[1632](../n19-h9-matching-augmented-junctions-1632/theorem.md);
every center has a nonvertex contact. The matching gives
D²≤4/3 there, and a single center diameter partner per
center. A distinct T at the same distance cannot be on
that ray.

Use one additional constraint. When exactly seven sites
belong to diameters,
[1324](../n19-seven-active-transfer-1324/theorem.md)
requires a unit pair among the other twelve, independently
of the number of hull vertices. Each endpoint is farthest
from the other, since neither has a longer distance to
anyone. Thus both endpoints are globally strict by strict
convexity of squared distance, and the two inactive hull
vertices themselves must form this pair.

## Census and replay

`masks.py` repeats the k=1,2 enumeration of 1632 through
its augmented tests, with its same labeling convention and
hypotheses. For k=1 only, impose
[1639](../n19-h9-matching-one-mark-low-junctions-1639/theorem.md):
the actual junction sites have all mutual distances below
one, so reject any two hull occupants in J joined by a
diameter or unit pair. The new slot rule requires each
noncenter v with nonempty center diameter-partner set N[v]
to lie in W, the union of vacant slots. Finally apply the
inactive-pair test just proved to the set Z of hull vertices
not incident to diameters.

```
 k    1632     after 1639    slot rule    inactive pair
 1     162         96            45             39
 2   4,217      4,217         2,217          1,399
```

For k=1 the output by e (all hull unit pairs), j (junctions
occupied by nonvertices), h (all actual junctions) and m
(diameter endpoints) is
```
  e j h m   count
  6 4 4 6      8
  6 4 4 8      2
  6 4 5 8     16
  6 4 5 9      1
  7 3 4 6     12
```
The final 39 rows give the noncenter labels, diameters and
hull unit pairs in cyclic hull indices 0,…,8, then vacancies
and actual junctions in center indices 0,…,5. Centers are
listed in increasing hull index; junction i is for centers
i and i+1 modulo six. As in 1632, labels need not be
dihedrally distinct.

Run Python 3 with assertions enabled:
```sh
python3 -B masks.py > actual.txt
diff -u replay.txt actual.txt
```
