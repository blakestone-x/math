# The six-hull, six hull-to-hull second-distance sector is impossible

**Claim (computer-assisted).** In a nineteen-point, exactly-nine-distance
counterexample to Erdős–Pach #132 with six strict hull vertices, the
second-largest distance d occurs on at most five hull pairs. This is not a
classification of thirteen-point seven-distance cores or a closure of h=6.

## Contacts and the hull

Let D>d be the two longest distances. By [the fan theorem](../n19-h6-diameter-fan-1198/theorem.md)
all six strict vertices have a nonextreme d-neighbor (a spoke); their
diameter graph is a path forest without isolates, with degrees at most two.
No hull d-neighbor of a hull vertex U is internal in the ordered list of
hull D,d-neighbors of U. Thus each hull vertex has at most two hull
d-neighbors, proving the upper bound six on the number e of hull d-pairs.

Assume e=6. A diameter is rare by the planar diameter-pair bound, so d
occurs on at least 20 pairs. The [cyclic contact theorem](../n19-nine-h6-cyclic-spokes-1031/README.md)
gives no d-pair among nonextremes, and each of the thirteen nonextreme
sites supports zero, one or two spokes. A double contact is a junction
corresponding to an adjacent hull pair, with at most one such site per
pair. We need **at least 14 spokes**. Consequently there is at least one
junction (thirteen singles would not suffice) and at least one single
contact (six junctions would only supply twelve spokes).

The first step of `verify.py` enumerates combinations on the 15 pairs of
six cyclically labelled vertices. In addition to the fan conditions and
crossing of disjoint diameters, it uses the strict diagonal-sum inequality:
if disjoint D,d edges do not cross, both diagonals must equal D; for
disjoint noncrossing d,d edges at least one diagonal must equal D.
Exactly one mask remains: the three opposite pairs at D and all six
step-two pairs at d.

The alternate triples are therefore two equilateral triangles. The
orientation-preserving isometry matching opposite vertices sends the
first triangle onto the second in its cyclic order. It cannot be a
translation since the three disjoint diameter pairs cross. A nontrivial
rotation moves a point a fixed positive distance exactly on a circle
about its center. Thus both triangles have the same circumcenter and
circumradius. Normalize that radius to one; d squared is 3. We do **not**
assume a regular hexagon.

## Two rational parameters

Write (a,b) for the complex number a + i sqrt(3) b; squared norm is
a²+3b². Choose any occupied junction and name its two hull centers U0,V0
in counterclockwise order. The cyclic hull is U0,V0,U1,V1,U2,V2, indices
modulo 3, with U0=(1,0) and each index increment a 120-degree rotation.
Write the argument of V0 as 2s, where 0<s<pi/3. Set
```
 x = tan(s)/sqrt(3),   y = sqrt(3+6x²),   t = (3-y)/(1-x).
 V0 = ((1-3x²)/(1+3x²), 2x/(1+3x²)).
```
Here 0<x<1. Since t=6(1+x)/(3+y) increases from 3-sqrt(3) to 2
(the derivative has sign 3y+3-6x), we have
```
 12679/10000 < 3-sqrt(3) < t < 2,
 x = (t²-6t+6)/(t²-6),   y = 3+t(x-1).
```
The occupied junction J0 lies on the U0,V0 bisector and is (r,rx),
where (1+3x²)r²-2r-2=0 and r=-2/(1+y). The other root has squared
norm 2+2r>1 and is outside the hull. Rotate J0 to obtain J1,J2.
The other three potential junctions come from the U0,V2 bisector and
its rotations: replace x by x'=(1-x)/(1+3x), use y'=sqrt(3+6x'²),
r'=-2/(1+y'), and take (r',-r'x'). This is the same calculation with
half-angle pi/3-s and reversed direction.

Consider any single contact. Using 120-degree rotations and reflection
in the U0,V0 bisector, put its unique supporting center at U0. The marked
junction is now one of Ji, i=0,1,2. Write the single contact as
```
 Q = (1-6z/(1+3z²), (1-3z²)/(1+3z²)).
```
This parametrizes the circle of squared radius 3 about U0, omitting only
(1,-1), outside the unit disk. Its squared distances to U1,U2 are
3(3z-1)²/(1+3z²) and 9(z-1)²/(1+3z²). Both are strictly below 3,
so 1/3<z<1.

## Finite reduction for every single contact

For each i the checker uses ten squared lengths:
```
 U0 V0, U0 V2, J0 U1, J0 U2,
 Q U1, Q U2, Q V0, Q V1, Q V2, Q Ji.
```
In the rotated view the two J0 entries mean the equal lengths obtained
by rotating those pairs to Ji, **not** an assumption that all three
junctions are occupied. All ten values are strictly between 0 and 3:
a single has just one spoke and a junction has just two, and pairs of
nonextremes are shorter than d. Hence there are only seven available
values. The graph of equalities among the ten entries must have rank at
least three (rank = ten minus the number of connected components,
including isolated vertices).

Form the 45 differences as rational functions in z,t and factor their
numerators over the rationals. All original denominators are nonzero
in the parameter range by the displayed formulas. Remove factors whose
vanishing would give a listed value 0 or 3, and t-2. Each remaining
irreducible factor labels all equalities it forces. No one factor has
rank three. At a genuine solution a collection of **two or three**
distinct vanishing factors therefore suffices: take a rank-three forest
of equalities and one vanishing factor per edge. At most one factor can
depend on t alone, since distinct irreducible univariate factors have
no common root.

The checker eliminates z from each pair not both univariate in t.
Every resultant is nonzero, and the minimal polynomial f of any genuine
t divides every resultant of its chosen pairs. Hence f occurs among the
irreducible factors with a real root in the enclosing interval; the
excluded factors t-2 and t²-6t+6 cannot vanish here. For each f the
checker includes the labels of the t-only factor f if present, then
tries one, two or three z-dependent factors whose every pair resultant
is divisible by f. It stops extending a choice once rank three is met;
retaining fewer constraints only enlarges the search. The counts of
candidate f and systems are (15,56), (14,56), (25,86).

For each system eliminate t between f and the first selected z-dependent
factor. This resultant is nonzero and every possible z is a root.
Isolate the real roots of f and of the irreducible z factors with
rational intervals of width at most 10^(-25). Take all pairs in range,
discarding only boxes where a selected factor cannot contain zero or
one of the other five hull distances from Q is certainly at least d.
For the latter check the squared distance interval has lower bound at
least 3. No common-root pairing or realizability is assumed. We retain
20 mutually disjoint t intervals across all orientations.

## Counting spokes, not just individual candidates

For each t interval include all six potential junctions with weight two.
Keep the original marked J0. For every retained (i,z interval), rotate
the Q box back by -120i degrees and also include its reflection in the
U0,V0 bisector, each with weight one. These are the two inverse choices:
there are three rotations and the same three composed with the reflection
fixing J0. This lists every possible single relative to J0. A slot is
used at most once: for fixed t, orientation, group element and isolated
root of a fixed irreducible z polynomial, the location is unique.
Extra coincident slots need not be removed.

Search every subset containing J0, pruning when eight pairwise disjoint
closed intervals of lower squared lengths are present. Include the four
initial hull/junction lengths, every mutual distance between selected
nonextremes and, for each slot of weight w, the smallest 6-w of its six
squared hull distances. The latter are enclosed by sorting the lower
and upper bounds separately, valid by monotonicity of each order
statistic. Selecting disjoint intervals by increasing right endpoint
certifies a lower bound on the number of distinct actual values. More
slots cannot repair such a violation. Unsupported sites are simply
ignored. All box operations use rational endpoints; square roots use
outward integer-square-root bounds. The printed t bins are for display
only.

Run `python3 verify.py` with assertions enabled (tested with SymPy 1.14).
The proof relies on exact polynomial factorization, resultants and real
root isolation in SymPy. See `receipt.txt`. Sixteen boxes give spoke
upper bound 6, two give 8 and two give 12. None reaches 14, a
contradiction. This eliminates e=6; the remaining possibilities are
1 through 5 by the cyclic contact bound.
