# A path through six centers cannot survive the one vacancy

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict hull
vertices H and exactly six spoke centers C, with fifteen spokes
at the second length. The diameter graph induced on C cannot
be P₆, the path on six vertices. No prescribed count of
second-length hull pairs is used. Other induced graphs are
not excluded here.

Normalize the second length to one, let D be the diameter,
m the minimum and I the ten sites outside H. By
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
and the contact equation there, exactly five junctions of
the center disks are occupied and all ten sites in I are
supported. Five sites are singles on open arcs. Every pair
within I is below one, and the polygon I is strictly convex
by the disks, so m<π/10<.315.

## Reduction to two gaps

Suppose the induced graph is P₆. Each center has one or two
center partners, so the crossing census on C in 1430 applies
without needing all the junctions. In particular a center side
cannot be a diameter by the same endpoint-capacity argument.
Thus we may take the centers counterclockwise with
```
                  diameters 02 03 13 14 25
```
on C (graph 3 there). Write X_i for the junction of centers
i and i+1 modulo six, and g for the missing junction index.
If g=4 or 5, the five-center word 01234 has the four original
occupied junctions X₀,X₁,X₂,X₃. This is precisely the local
mode 2 gap 4 exclusion of 1430, which needs no other junction,
mark or strict-gap hypothesis. Reflection i↦3−i modulo six
preserves this diameter list and exchanges g=3 with g=5 and
g=2 with g=0. Thus g=0 or 1 remains.

In either case 23 is below one: if unit, the disjoint
noncrossing diameter 14 would require both 13 and 24 to be
diameters by strict diagonal sum. X₂ is occupied, so by the
bisector formula
```
 m ≤ sqrt(D²−23²/4)−sqrt(1−23²/4)
   < sqrt(D²−1/4)−sqrt(3)/2.
```
The middle function increases strictly with chord length.
Hence D²−1>m²+sqrt(3)m, giving D>1+.86m.

We also have D≤1+m. For detail, 14 and 25 are disjoint
diameters with no further diameter on their ends, so D≤sqrt(2)
by the vector sum of 1430. Every diameter triangle would
have to meet all three disjoint diameters 03,14,25 since
a disjoint diameter cannot cross every edge of a triangle.
It would therefore be entirely on C, impossible. A diameter
four-cycle is impossible by crossing.

Let A be the active hull vertices and J be I augmented by the
inactive vertices, which belong to all center disks. The sites
of I remain exposed, as do the inactive vertices, so J is
strictly convex. Use just the following local tests of
[1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md)
and [1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md):
under the strict gap above and no triangles or four-cycles,
minimum pairs in A are hull sides with identical singleton
diameter neighborhoods. In J all minimum pairs involving I
are sides by the supporting normal test, since D+m<sqrt(3)
and the exposing normal at an inactive vertex at distance m
from a supported site has dot product with the latter's unit
support normal greater than −m. Neither test uses occupation
of the missing junction or a number of insertions.

The four centers 0,1,2,3 have multiple partners. Thus minimum
pairs in A number at most |A|−4, by the hull side bound on
the remaining vertices. In J allow |J| sides plus all three
possible pairs of inactive vertices. These bounds total
at most 19−4+3=18. A mixed minimum between A and J is needed
since m occurs at least twenty times. Its active endpoint has
a diameter partner within one of the mixed neighbor, giving
D≤1+m as claimed.

## Primary chart

Use mode 2 of 1430 on 01234, **omitting** the vacant
junction. Write J₉₀ for counterclockwise quarter-turn.
Set P₀=(0,0), P₁=(q,0). The rays 02 and 03 make acute
angles α<β above the positive horizontal since 12,13≤D.
The ray 14 makes an acute angle γ above the negative
horizontal since 04≤1. Use variables D,a,q,c with
```
 a=sin(α/2),     c=sin(γ/2),     dir(s)=(1−2s²,2s sqrt(1−s²)),
 A=dir(a),       T=dir(c),       h=q/(2D),    B=(h,sqrt(1−h²)),
 P₂=D A,         P₃=D B,         P₄=P₁+D (−T_x,T_y).
```
The cosine h of β follows from 03=13=D. Require h in [0,1],
B_y≥A_y and A_x≥B_x.

Take X₂,X₃ and the occupied one of X₀,X₁. For successive
centers U,V with d=|V−U| the junction is on the left of UV
by the positive turn of its outward normals in center order:
```
       X=(U+V)/2+sqrt(1−d²/4) J₉₀(V−U)/d.
```
At a flank whose ends are both at D from a pivot P, use
the equivalent rationalized bisector
```
 f=d²/4,    l=sqrt(D²−f),    t=(D²−1)/(l+sqrt(1−f)),
 X=P+(U+V−2P)t/(2l).
```
Indeed the two radii from P along the midpoint direction
are t and l+sqrt(1−f)>1. For X₂,X₃,X₀ the respective
pivots are 0,1,3.

## Sixth center and the single-site capacity test

The ray from P₂ to P₅ precedes that to P₀ in the hull
angle at P₂. Both have length D. Let z be the sine of
half their separation, so 05=2Dz≤1. Hence
```
        P₅=2z²P₂+2z sqrt(1−z²) J₉₀(P₂).
```
This rotates −P₂ clockwise about the ray origin and adds P₂.
Compute X₅ by the flank formula with pivot 2, and X₄ by
the ordinary junction formula.

For each center i choose its occupied arc end X_i, or if
i=g the occupied start X_(i−1). Write X for that point,
u=X−P_i, and ε=−1 for an end or +1 for a start. Any
single Y supported on the arc has d=|Y−X|<1 and
```
        Y=X−(d²/2)u+ε d sqrt(1−d²/4) J₉₀(u)
```
by rotation along the short arc. Every distance from Y to
the other five centers and all five occupied junctions is
low (strictly below one).

On a fixed arc, two different singles have chord parameters
separated by at least sqrt(3)m/2. In fact the angular
parameters from the chosen endpoint are in [0,π/3] since
their chords are below one, and differ by at least m since
the arc distance dominates their mutual chord. The chord
function 2 sin(θ/2) has derivative at least sqrt(3)/2 there.
The checker uses only the weaker threshold 3m/4.

At the finest single test depth, keep every d-interval not
yet excluded. An arc with no such interval is unavailable.
If the full span of the retained intervals is strictly below
three quarters of the computed lower bound for m, this arc
can hold at most one single. The checker traverses in increasing
d, recording the first surviving lower endpoint. A span
reaching the threshold permits that extension to survive
without any further test. Otherwise there must be at least
five available arcs for the five singles. This uses only
necessary conditions, not simultaneous feasibility.

## Arithmetic, indexing and replay

Use the seven low lengths m=d₀<...<d₆ and d₇=1. Each low
length occurs at least twenty times, giving d_(i+1)≤2d_i
by the planar diameter argument of 1430, hence m≥1/128.
Start D in [1,1.316], q in [1/128,1], a,c in [0,.708].
Enclose m in [D−1,50(D−1)/43] intersected with
[1/128,.316]. Decimal upper endpoints round down to the
mesh with slack since m<.315 and sin(45°)<.7072.
Use z in [1/512,1/2] since 05≥1/128 and D<2. Clip
nondiameter distances to [m,1] using the enclosing lower
bound for m, and use unit-component bounds for normalized
perpendiculars. All occupied-junction and single comparisons
exclude the specified unit contacts. Among the other tested
pairs only nondiameter center pairs might be marked; list
their squares as low only when strictly below one. All
other tested squares are low.

For listed intervals [a,b], bound d₀² above by the minimum
of the upper endpoint for m² and all b. From a current
upper bound U on d_j², an upper bound on d_(j+1)² is the
minimum of 1, 4U and all b with a>U, since these intervals
require larger ranks. After reaching d₆² reject if a listed
lower endpoint exceeds its bound or four times the bound
is below one.

The checker uses slots 0 to 4 for the first five centers,
5 to 8 for X₀ to X₃ (omitting 5+g), and 9,10,11 for
P₅,X₅,X₄. At most 18 primary intervals, 22 additional
sixth-center and junction intervals, and 10 single intervals
are needed. At primary depths j≥7 try z by bisection to
depth j+1; at its final depth try the single chord scans
to depth twelve. Only failure of every z trial rejects a
primary box on extension. The four primary parameters are
bisected simultaneously to depth fourteen starting at zero.
All children are closed. The outward arithmetic uses integer
intervals in units of 2^(−34), signed 128-bit products,
integer-corrected square-root seeds on the nonnegative part
and asserted positive denominators.

Use GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
The two new gaps have 3,887,807 primary leaves altogether,
none unresolved. The replay also counts extension and
single trials, including internal nodes. This excludes P₆.
