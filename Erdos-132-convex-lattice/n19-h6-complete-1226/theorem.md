# Six strict hull vertices, five hull second-distance pairs: three diameters excluded

**Claim.** No nineteen-point exactly-nine-distance counterexample
with six strict hull vertices has the three-diameter, five hull
second-distance mask of the
[mask reduction](../n19-h6-five-hull-masks-1223/theorem.md).
The proof here addresses that mask alone. It uses an exact
two-parameter projection and an additional contact test.

## Coordinates and strict constraints

Scale the second distance to 1 and label the strict hull H
counterclockwise, starting at 0. The diameter D>1 occurs at
03,14,25 and the hull unit edges are 02,04,13,15,24. The seven
other hull pairs (six sides and 35) are strictly shorter than 1.
There are at most seven squared lengths below 1 in the whole set.

We use these contact conclusions from the mask reduction: every
hull center has a unit neighbor among the thirteen nonextremes;
all distances among nonextremes are below 1 and those from them
to H are at most 1. At most two hull centers can be at unit
distance from a nonextreme, in which case they are consecutive.
This site is the inward unit-circle intersection J_i for centers
i and i+1 (indices modulo six). At least two different junctions
are occupied: the thirteen nonextremes must supply at least
fifteen unit contacts.

In the following coordinates (u,v) means the point (u,sqrt(3) v)
in the ordinary plane. Put 4,0,2 respectively at (0,0),(1,0),
(1/2,1/2) and 1 at (x,y). The inversion formulas give
```
 k = D^2 = x^2+3y^2,    p = k+1-2x,    q = k+1-x-3y,    g = k-1,
 3 = g (x-1,y)/p,       5 = g (x-1/2,y-1/2)/q,          |35|^2 = g^2/(pq).
```
In particular 0<p,q<1 and g>0. The ray from 4 to 1 lies between
those to 0 and 2, so 0<y<x; p<1 implies x<2. Strict orientations
of 012,045,234 give respectively x+y>1, 2y<1 and x-y<1.
Now
```
  0 < p q - g^2 = -3 (x+y-1) (k-x-y).
```
Thus k-x-y and k-3x-3y+2 are negative. These strict constraints
explain all factors dropped by the checker's blocked list:
k-2x=p-1 and k-x-3y=q-1 account for the two other differences.

Reflection in the line u=3v followed by relabeling i -> 2-i
preserves the normalized mask and sends the parameters to
```
 rho(x,y)=((x+3y)/2,(x-y)/2).
```
It exchanges junctions 0,1; 2,5; 3,4. Thus for any particular
occupied junction we can work with one of j=0,2,3. The parameters
can change under this operation; symmetry is not presumed.

## One occupied junction: anchor factors

Use eleven slots for lower squared lengths, indexed from zero:
the six sides in cyclic order starting at 01, then 35, then the
four distances squared from J_j to all centers other than its two
defining centers, in label order. The equality graph on these slots
has rank at least four, where rank is eleven minus the number of
connected components, isolates included.

For consecutive centers (a,b),(c,d) with squared separation s,
set
```
 P=((a+c)/2,(b+d)/2),     T=(3(b-d),c-a),
 r=(1/s-1/4)/3,           J_j=P+sqrt(r) T.
```
This is the inward intersection since T is the left perpendicular
times sqrt(3) and a nonextreme belongs to the hull. Every squared
length has form U+V sqrt(r) over Q(x,y). For a junction radius to
center Z the coefficients are |P-Z|^2+1-s/4 and 2<P-Z,T> in the
scaled metric. Denominators are nonzero in every realization.

For each pair of slots, write u,v for their coefficient differences.
Their equality requires the numerator of u^2-r v^2 to vanish
(use u when v is identically zero). List that edge on each
irreducible rational factor of this numerator, except blocked
factors. Put edges with identically zero numerator in a separate
list I which is always allowed. Write E(F) for the edges listed
on factor F. Extraneous roots from squaring only weaken the test.

Select as anchors all factors that carry a hull-to-hull slot
equality (both indices below seven) or equality of a chosen
junction slot with a hull slot. The chosen slot is 8 for j=0,3
and 7 for j=2. The checker verifies no such comparison belongs to I.
At least one anchor must vanish. Indeed if the seven hull lengths
are distinct they exhaust the lower palette and the chosen slot
must match one of them.

Call an anchor low if I together with E(F) has rank below four.
The exact factor checks give:
```
    j      low anchors       remaining anchors
    0           19            x-3y, B
    2           27            none
    3           25            x-3y
 B = x^4-4x^3+6x^2 y^2+3x^2-12x y^2+x+9y^4-3y^2+3y-1.
```

## Projection for every low anchor F

If F vanishes, some other distinct factor G must vanish by the
rank bound. In the x projection take each such possible G from
the entire edge list, form the resultant of F,G eliminating y
and put E(G) on each irreducible univariate factor of that
resultant. All resultants are checked nonzero; if neither
polynomial uses the eliminated variable their coprimality is
checked instead. Repeat with x and y interchanged.

For a solution, its x and y are therefore algebraic. For each
vanishing G distinct from F, the minimal polynomial of the actual
x divides its corresponding x resultant. Thus at least one x
factor collects enough edges, together with I and E(F), to have
rank at least four. The same holds for y. Keep every factor
passing that test, isolate its roots in [0,2] and check all
Cartesian products of these boxes, not just matched root indices.

## Exceptional factors

Assume no occupied junction has a vanishing low anchor in its
representative labeling. In particular neither J_2 nor J_5 is
occupied. Off the line x=3y, which is invariant under rho, J_3
and J_4 are excluded as well. Both J_0 and J_1 must be occupied,
so B(x,y)=B(rho(x,y))=0. The checker takes both nonzero
coordinate resultants of these quartics and tests all projected
boxes with first junction J_0.

On the line x=3y the reflection is an actual symmetry of H by
the inversion formulas. Write y=t. There are three cases:
both J_0,J_1; both J_3,J_4; or one from each pair. In the last
case we may assume J_0 occupied and the four lower radii of the
other junction agree as a multiset with those of J_3, even if
the other occupied junction is J_4.

For each case select eight lower squared lengths. Start with hull
slots 0,2,3,6 and first-junction slots 7,8,10 for j=0 or 7,9,10
for j=3. For a reflected pair take as eighth the squared distance
between the junctions: for J_j=(a,b) this is (a-3b)^2 by the
reflection formula. For a mixed pair start with j=0 and take the
eighth value from slot 7 of J_3 by the multiset observation.
Some two of the eight must agree. For their difference
u+v sqrt(r)+w sqrt(s), now with two possible junction radicands,
take the necessary equation
```
   (u^2 + r v^2 - s w^2)^2 - 4 r u^2 v^2 = 0
```
or u^2-r v^2=0 when w vanishes identically. Each numerator
is verified nonzero as a polynomial in t. All its real roots
in [0,2] are checked with x=3t.

## Geometric test and final contact

For every box test the strict constraints, all ordered hull
triple orientations and the seven lower hull lengths. Reconstruct
the first inward junction, require its other four hull distances
below 1 and test the bound of seven distinct lower ranks. Then
try every other junction index, adding its four lower hull radii
and the distance between the two junctions to the same test.
These tests deliberately allow overcounts of candidate boxes.

Every surviving visit supplies six or seven pairwise disjoint
intervals for known lower squared lengths. Append the value 1
to these representatives to give the old palette. A hull center A
not incident with either junction needs a nonextreme unit neighbor Q.
Use the following exhaustive tests:

* Seven representatives: the distances squared to the first two
  other centers must be old. Try all 8^2 assignments.
* Six representatives: at most one new rank remains. Among the
  first four other centers either two have old squared radii to Q,
  or at least three have identical new radii. Try every pair and
  both old values with repetition, and the circumcenters of all
  triples. This is 6 times 7^2 plus 4 trials.

For assigned radii to centers C,E the point is determined by
```
  2 <Q-A,Z-A> = 1+|Z-A|^2-|Q-Z|^2,   Z=C,E.
```
Circumcenters use the same subtraction with equal squared radii.
All relevant triples are noncollinear. Check the unit condition,
the upper bound 1 on distances to H and both junctions, and at
most eight distinct squared lengths in those distances together
with the old palette including 1. It suffices to find a single
required center with no surviving assignment for each visit.

## Exact arithmetic and replay

Run `python3 verify.py` with assertions enabled and SymPy 1.14.
The standalone checker uses rational functions, integer polynomial
resultants, factorization and real-root isolation to width at most
10^(-35). For testing whether F can vanish in a box in [0,2]^2
the value at the lower left corner is compared with the sum of
the two widths times a bound on both partial derivatives:
sum |c| (a+b) 2^(a+b) over monomials c x^a y^b. A box with
x^2=3/4 and y^2=1/12 certified by the projected factors is
excluded since k=1; similarly t^2=1/12 on the symmetry line.

Geometric computations use rational endpoint arithmetic in
ordinary Euclidean coordinates, with outward integer-square-root
bounds on a 10^(-25) mesh. Interval denominators are checked
away from zero. A lower bound on the number of distinct values
comes from sorting the closed intervals by right endpoint, taking
the next only if its left endpoint strictly exceeds the previous
selected right endpoint. Overlap never proves equality.

The replay (`receipt.txt`) reports the following visits. The
symmetry rows test every second index after filtering the first
junction, so these and other visits may overlap; they are not
counts of distinct realizations.

```
   projection                 boxes    first junction    two junctions
   low anchors J_0             2717          25                5
   low anchors J_2            10478          23                5
   low anchors J_3             6069          34                7
   two quartics                  20           0                0
   symmetry J_0,J_1              49           5                5
   symmetry J_3,J_4              57           9                8
   symmetry mixed                65           8                5
```

On all 35 two-junction visits the first required center tested
has no surviving assignment. Six visits used six lower
representatives and 29 used seven, for 6 times 298 plus 29
times 64 = 3644 further-contact trials. This exhausts the mask.

