# Shorter spoke counts: excluding three inner nonvertices

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with seven strict hull vertices
H, all diameter-active and all having spokes. Write d for the
second-largest length, e for its number of pairs in H and n for
its number of spokes from H to the remaining twelve sites I.
Let m count nonvertices of I with respect to its own hull.

* For n=16 and e=5 we have m<=1.
* For n=16 and e=4 we have m<=2. If m=2, only the 14 labeled
  rows below remain, each with four disjoint inner diameter
  pairs and one marked trapezoid.
* For n=15 and e=5 we have **m different from three**. This
  assertion does not exclude four inner nonvertices.

The rows give necessary conditions, not realizability.

## Inner data

Write D for the global diameter, R for the diameter of I,
t for its unsupported count, j for the occupied junction count
and s for its smooth count. By the
[seven-center spoke geometry](../n19-h7-spoke-bound-1234/theorem.md),
each supported site is strict, smooth contacts are single contacts
with occupied flanks on their own arc, and neither these sites
nor nonvertices meet R-edges. We have
```
 n=12−t+j,   j<=7,   m<=t<=19−n,   s>=n−14.
```
We consider only m=2 at n=16 and m=3 at n=15 or 16. In all these
cases I determines all seven lower lengths, so R is third-largest.
Indeed take nine strict sites. If I has at most six lengths,
Lemma A of the [nine-site analysis](../n19-h6-four-hull-cycle-1216/theorem.md)
puts the nine on a circle: in the six-length case each additional
site qualifies with zero exceptions. This is impossible by the
twelve-site extension of Lemma B in the
[three-nonvertex proof](../n19-h7-sterile-fifteen-spoke-three-nonstrict-1267/theorem.md).
That extension uses twelve sites with at most seven lengths,
the global ten-circle cap, and permits all three extra sites
to be nonvertices.

We will use two more inner-only consequences of the latter proof.

1. Suppose seven strict sites have no R-edge and two other strict
   sites each have at most two R-neighbors among the seven. Adjoin
   two nonvertices to the seven to form W. Then W omits R and,
   if it has six lengths, the two other strict sites are qualified:
   the only outside length is R and each site preserves strictness
   of the seven. As in that proof Lemma A gives eight or nine
   circular strict vertices of W. Nine contradicts the twelve-site
   circle exclusion. For eight the relaxed support test of the
   [three-pair analysis](../n19-h7-three-pair-strata-1243/theorem.md)
   puts both further strict sites on that circle, impossible.
   At least seven of the eight remain strict in I. No hypothesis
   on a third outside site is used.
2. When m=3 the entire R-graph cannot consist of three disjoint
   pairs. This is the opposite matching argument of the
   three-nonvertex proof: name the six endpoints as the matched
   sites and the other three strict sites as the fixed sites.
   Each matched endpoint is strict and every other R-edge is
   absent. Choose one endpoint per pair, adjoining all three
   fixed sites and all three nonvertices to maximize the number
   of lengths of the nine-set. This is exactly the setting of
   the rigid and flexible mate tests there: six old strict sites,
   three distinct replacements preserving the nine strict sites
   in I, at most six lengths below R and the same ten-circle cap.
   It does not require the three fixed sites to be smooth.

Neither consequence assumes a sterile center or any specific
spoke count.

## Complete endpoint patterns

Use the short contact arcs in hull cyclic order. After dropping
all smooth contacts, a center's list is its first and last site,
or one singleton written twice. Write B for the distinct sites
remaining in these lists. We record only the cyclic order on B;
omitted smooth sites may be on any compatible arcs.

**Three nonvertices, seven occupied junctions.** This includes
n=16,t=3 and n=15,t=4. Every list spans its two junctions,
all supported singles are smooth, and B consists of the seven
junctions. Label the lists 01,12,23,34,45,56,60. In the
fifteen-spoke case there is also one unsupported strict site.
It is R-inactive: its position among the strict vertices falls
between two successive junctions, hence within a two-site list.
The open-cap argument of the three-pair analysis applies to
the chord between those junctions. Namely the intervening
strict sites are in the short radius-d circular cap, whose
points other than the endpoints are strictly within R of
every site of I by the short arc and strict disk inequalities.
Thus all R-edges are in B in both cases.

**Three nonvertices, six occupied junctions.** This is
n=15,t=3. Rotate the labels so the missing junction is between
centers 6 and 0. Only these two centers may have singleton
lists. Starting at label 0, each list advances by one except
at a singleton; consecutive lists share their meeting endpoint.
This gives four patterns according as neither, one or both
end lists are singletons. Here b=|B| is eight, seven or six.
There is no unsupported strict site.

**Two nonvertices at sixteen spokes.** Choose two smooth sites
and take the eight remaining strict sites. Apply the independent
five-set enumeration of the three-pair analysis on these eight
labels. If such a set exists, some choice has at least two
of the other three vertices each having at most two R-neighbors
in the five. Adjoining the two chosen smooth sites contradicts
consequence 1 above. Otherwise an isolate among the eight
would leave a step-three cycle on the other seven. The cycle
receives at least 16−2−2=12 spokes and each center has at most
two cycle contacts, necessarily consecutive by the short-arc
cap argument. Two imply a common R-neighbor. Thus at least five
centers are good, impossible: a good center has no hull d-pair
by the [two-pair projection](../n19-h7-two-pair-alignments-1237/theorem.md),
and the remaining two could have at most one.

Consequently all eight are R-active and there are no further
smooth sites. Their fourteen spokes require two consecutive
contacts per center. No pair is repeated, by uniqueness of the
circle center on the specified side of the chord. Seven distinct
gaps of the eight-cycle cover every site, so t=2 and j=6.
Rotate as before, obtaining 01,12,23,34,45,56,67.

## Exact enumeration

Enumerate the hull D-graph G with four to seven edges and
degrees one or two by activity and the fan lemma. Require
disjoint D-edges to cross. Add e distinct d-edges M, requiring
each d-entry first or last in the top-two fan at its center.
For disjoint noncrossing D,d sides both diagonals must be D;
for d,d sides at least one must be D. These necessary tests
from the three-pair analysis leave 420 and 161 outer masks
respectively.

Use the [directional flank test and shared-diagonal obstruction](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
as local geometric lemmas. For each potential R-edge on B:

* At a d-pair A,L with L before all D-partners at A, every
  R-neighbor of A's first contact must be in L's list; if after,
  use A's last contact. Only apply from a two-site list.
  The short-arc proof uses a spoke at L, a D-partner at A,
  the two contacts and the palette; the receiving list may
  be a singleton.
* Transfer R-edges between starts of two-site lists to D-edges
  between the centers, likewise for ends, skipping any comparison
  if one list contains both endpoints. This is the three-pair
  transfer, which allows omitted inactive sites.

Take every nonempty subset E of allowed edges with all disjoint
edges crossing. Whenever a list contains two sites with a common
R-neighbor, impose the good-center test: no d-partner and every
D-partner must contact the common neighbor.

For consequence 1, omit 5−m sites of B and take all other strict
sites of I, seven in total. Reject if some such choice has no
R-edge and two omitted sites qualify by neighbor count. For
m=3 reject a three-edge matching by consequence 2. Finally
search for overlapping marked trapezoids. The checker verifies
the exact D- and d-pairs on their six hull and four inner sites,
the two junction separations R, and the opposite-side condition
at the shared diameter. The obstruction uses only this ten-site
pattern and the seven available ranks below d; it is independent
of n and m.

```
 e    n   m    j           before overlap   after
 4   16   3    7                  7            0
 4   16   2    6                 19           14
 5   16   3    7                  0            0
 5   16   2    6                  2            0
 5   15   3    7                  0            0
 5   15   3    6                  2            0
```
The last row combines all four list patterns; the two overlaps
occur with neither end list a singleton. Each of the fourteen
remaining rows has E=04 15 26 37 and one marked trapezoid.

## Replay

Run `python3 verify.py` with assertions enabled, Python 3.10+.
Use `--ledger` to list every pre-overlap row by e,n,m, lists,
E,G,M and the first rejecting tuple (A,B,C,F,P,Q,X,Y,Z,W)
in the shared-diagonal notation, or None. The checker reproduces
the local incidence predicates; the earlier exact mate, circle,
independent-set and trapezoid rank certificates are inherited.

