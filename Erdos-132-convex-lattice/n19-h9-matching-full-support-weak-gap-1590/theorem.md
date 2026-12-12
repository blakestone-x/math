# A perfect matching forces the weak gap throughout full support

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices H and exactly six second-length spoke centers C,
with the induced diameter graph on C consisting of exactly
three disjoint edges.
If **all ten sites outside H have a spoke**, then
```
                     D²−1 ≤ m²+sqrt(3)m
```
with second length normalized to one, diameter D and minimum m.
No particular junction count is required. We do not exclude
the weak-gap case or treat unsupported sites.

## A nine-vertex graph test

On any strictly convex nine-vertex polygon, suppose all vertices
are incident to diameters, and at least two polygon sides
each join two vertices with identical singleton diameter
neighborhoods. Then there are at most six pairs at the
second-largest distance of the polygon.

Indeed the checker enumerates every subset G of the 36 pairs
in increasing order, requiring disjoint diameters to cross.
A candidate second pair is a nonedge for which, against each
disjoint noncrossing diameter, both diagonals are diameters.
This is necessary by strict diagonal sum: if either diagonal
were shorter than a diameter, the sum could not exceed the sum
of the two tested opposite sides. The same strict sum justifies
the crossing requirement. Of the graphs satisfying the
hypotheses and crossing, all 843 labeled graphs have at most six
candidates, without even checking candidates against one another.
Run `python3 verify.py` with assertions enabled; see `replay.txt`.
For application to H it suffices that any unit hull pair
is at H's second-largest distance.

## Reduction to two extra diameter arms

Use the setup and local tests of
[1588](../n19-h9-matching-four-junctions-weak-gap-1588/theorem.md).
Write I for the ten remaining sites, j for occupied junctions,
A for the diameter-active hull vertices, Z=H−A, z=|Z|, and J
for the strictly convex polygon on I∪Z. Full support gives
10+j spokes, and j≤4 (see
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
for j=6; the independent
[1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md)
exclusion at five occupied junctions holds even without full
support or a gap assumption). The case j=4 is proved there; suppose
j≤3. At least seven unit hull pairs (marks) are required since
each nondiameter length occurs at least twenty times.

Assume p=D²−1>m²+sqrt(3)m. As in that proof, p≤1/3,
m<7/40. We detail which tests transfer. The j-independent
minimum ledger, using no count of singles, gives
```
                 r+L ≤ k−1+d,     k ≤ 3−z−b,
```
where k counts minima within A (necessarily hull sides between
leaves with the same sole diameter partner), r counts A vertices
having no minimum to J, b counts pivots, L counts J-sides
longer than m, and d counts J-diagonals at m. The supporting
normal and lone insertion arguments use only full support, the
diameter bound and strict gap, not the number of vacancies.
Thus z≤2 implies d=0, and z=3 would require d≥2, with all
three inactive vertices unmarked. This last case is impossible:
at least seven marks would be in C, which admits at most the
six step-two pairs by strict diagonal sum against the matching,
as proved there. No rotational vacancy test is needed.

If k≤1 then r=L=0. The final perimeter contradiction of
[1588](../n19-h9-matching-four-junctions-weak-gap-1588/theorem.md) applies directly since z≤2
and all centers have minima to J. Thus k≥2. By the nine-vertex
graph test z cannot be zero. Hence z=1, k=2, b=0 and r+L≤1.
If L=0 the same perimeter contradiction works with at most
one center missing a minimum to J. Thus
```
                 z=1,   k=2,   L=1,   r=0.
```

In the two minimum sides, each nontrivial path component
has a common sole partner and at most one center among its
vertices. Two edges and only two active noncenters force
equality in this charge: every such path contains one center,
and the two active noncenters are both leaves on these paths.
Their respective diameter partners are therefore matched
centers. The full diameter graph consists of just the three
matching edges and these two extra arms. Each matched pair
with extra arms forms a star, since an arm forces its partner's
matched mate to be a leaf. Thus there are three components,
counting a single matching edge as a star.

## Five directions and the perimeter budget

Consider the five unoriented diameter lines modulo π.
Lines from different stars have smaller angular distance at
least δ=2 acos(1/D), since the four cross distances are at
most one. In fact orient the diameter vectors to make this
smaller angle: their sum is a sum of two cross vectors and
has norm at most two. Two arms of a star make angle at most
60° at their common end (opposite chord at most D), and
at least ε=2 asin(m/(2D)). These are also the smaller angles
of their lines. We have δ>ε since sin(δ/2)=sqrt(p)/D.
In particular all lines are distinct, and among consecutive
gaps around this circle of circumference π at least three
change stars. Hence
```
                      3δ+2ε ≤ π.
```
This implies m<.15. Otherwise p≥.15²+1.73·.15>.53², giving
δ=2 atan(sqrt(p))>2·.487 by the alternating series through
the negative seventh-power term at .53. Also
ε≥m/D≥.15 sqrt(3)/2>.129, contradicting π<22/7.

Write P for the perimeter of the polygon on A. Its width
in a given direction is at least D times the cosine of the
angular distance to the nearest diameter line. Integrating
the width over a half turn gives the perimeter (equivalently
integrate absolute edge projections, summing to twice the
width in each direction). A gap of size θ contributes at
least 2D sin(θ/2). Using three changes of star and the
universal bound ε on the two other gaps gives
```
                  P ≥ 6 sqrt(p)+2m.
```
Conversely each vertex of A is within m of J because r=0.
Thus its support in any direction is at most that of J
plus m. As J has eleven sides, all but one at m and the
last at most one, integrating the width gives
```
                  P ≤ 1+(10+2π)m.
```
For m≤.05 the right side is less than two, impossible as
P≥2D. On [.05,.15] the function
```
          6 sqrt(x²+sqrt(3)x) − (8+2π)x
```
is concave (the second derivative of the radical is negative)
and greater than one at both endpoints, using sqrt(3)>1.73,
π<22/7 and respective radical lower bounds .298 and .530.
Since p>m²+sqrt(3)m, the lower and upper bounds for P again
contradict each other. This proves the theorem.
