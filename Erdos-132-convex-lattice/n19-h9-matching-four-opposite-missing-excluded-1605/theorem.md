# Six matched centers cannot have two opposite missing marks

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, let H consist of
nine strict hull vertices, with exactly six second-length
spoke centers C. Suppose the diameter graph induced by C
consists of exactly three disjoint edges. In cyclic C order
let e_i be the step-two pair {i,i+2}, indices modulo six.
If four center pairs are at the second length and the
two missing step-two marks are **opposite**, e_i and e_(i+3),
this pattern is **impossible**. There is no full-support
assumption or prescribed number of spokes. We first force
the two missing lengths to agree, then exclude that equality
by counting contacts on the six disk arcs. We do not exclude
the other four-mark patterns or the whole matching branch.

## A forced contact

Normalize the second length to one. Write I for the ten sites
outside H, V=H−C, D for the diameter, p=D²−1, e for the
number of unit hull pairs (marks). Seven lengths are low
(below one); each and also one must occur on at least twenty
pairs. By the [rich-gap bound](../rich-planar-distance-sharp-gap-1319/theorem.md)
successive lengths through one increase by at most a factor
two, so all low lengths are at least 1/128.

Use the opening geometry of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
All pairs touching I are at most unit and within I low.
The intersection K of the six closed unit disks at C has
positive short boundary arcs in cyclic center order. At each
junction there are exactly two contacts with consecutive
centers. Each center has at least one unit pair (spoke) to I.
If j junctions are occupied by I-sites there are at most
10+j spokes.

An inactive hull vertex (no diameter partner) is in K; two
marks to centers put it at a junction. Write q for the
number of these inactive doubles. Call the j+q distinct
junctions so obtained from I and inactive vertices effective.
Then e≤9+q by the following test. Consequently at least one
junction is effective by e+10+j≥20.

* In `masks.py`, label H cyclically by 0 through 8 and
  V={0,u,v}, u≤v−u≤9−v after dihedral symmetry (all
  permutations of the three spacings). Enumerate diameter
  subsets in increasing edge order with disjoint edges
  crossing. Require the matching on C (opposite vertices
  by crossing) and exclude a center intermediate in a
  diameter fan by the [fan lemma](../n19-h6-diameter-fan-1198/theorem.md).
* A mark and diameter disjoint and noncrossing require
  two diameter diagonals by strict diagonal sum; two such
  marks require at least one. In particular consecutive
  center vertices cannot be marked (test 01 against 25
  in C labels). Enumerate candidate mark sets requiring
  precisely the center pattern of the theorem.
* Exclude e≥9 with fewer than two inactive vertices by
  [1592](../n19-h9-nine-marks-at-most-seven-diameter-endpoints-1592/theorem.md).
  This affects 29 labels. All other labels satisfy e≤9+q.

## Inversion coordinates and the equality case

Name the alternating triples P₀,P₁,P₂ and Q₀,Q₁,Q₂,
matched at diameter PᵢQᵢ, so that the two missing marks are
P₁P₂ and Q₁Q₂. Set u=|P₁−P₂| and t=|Q₁−Q₂|, choosing the
triples so t≤u. Put P₀=0 and Q₀=(D,0). By strict convexity
the rays to P₁ and P₂ straddle P₀Q₀ and their angle 2β
satisfies u=2 sin β<1; both rays to P₁,P₂ have unit length.
Reflecting and swapping 1,2 if needed, take
```
   arg P₁=β−φ,     arg P₂=−β−φ,       0≤φ<β<30°.
```
Thus the clockwise order is C₀,...,C₅=P₀,Q₂,P₁,Q₀,P₂,Q₁.
Put bᵢ=|Q₀−Pᵢ| for i=1,2, so b₁≤b₂. We have
```
       Qᵢ=p (Q₀−Pᵢ)/bᵢ²,      aᵢ=|Qᵢ|=p/bᵢ,
       t = p u/(b₁ b₂).
```
Indeed the given Qᵢ is unit from Q₀ and at D from Pᵢ by
squaring. The other solution Pᵢ+Q₀, distinct by vertical
sign, would give disjoint parallel diameters. The t identity
follows by subtraction.

Set x=t/u, y=b₁/b₂, b=b₂. All three parameters are in
[1/128,1]. Then
```
  a₁=x b,  b₁=y b,  a₂=x y b,  p=a₁ b₁,
  f=(a₁+b₁)/(2D),    h=(a₂+b)/(2D),
  U=(f,−sqrt(1−f²)), W=(h,sqrt(1−h²)),
  P₁=Q₀−b₁ U,    P₂=Q₀−b W,
  Q₁=a₁ U,       Q₂=a₂ W,       u²=b² |W−yU|².
```
The horizontal components follow from |Pᵢ|=1 and the
signs from the chosen order. If y=1 reflection in the
horizontal axis exchanges P₁,P₂ and Q₁,Q₂. If x=1 we
have f=h and reflection in the perpendicular bisector of
P₀Q₀ exchanges P₀,Q₀ and P₁,Q₂ and P₂,Q₁. In the latter
case the alternating triples are congruent. The direct
isometry sending each Pᵢ to Qᵢ exists by congruence and
their same cyclic orientation. It is not a translation
since the matched diameters cross. Hence it is a rotation,
and the three equal displacements D put all six centers
on a common circle about the rotation center.

We first exclude **x<1**, treating y<1 and y=1 separately.

## Part I. Strict chains for unequal missing lengths

Write g=cos β, v=sin β, c=cos φ, s=sin φ, A=b₁²,
B=b₂² and L₁=|P₁−Q₂|, L₂=|P₂−Q₁|. Then
```
 A=2+p−2D(gc+vs),            B=2+p−2D(gc−vs),
 AB−p²=4D(Dc−g)(c−Dg)>0.
```
The sign follows from x<1. Thus D<c/g, since c>g; in
particular p<1/3. As a function of D>1 the expression for
B increases, so
```
      B < B at D=c/g = sin²(β+φ)/g² < u².
```
Together with the parameter definitions this proves
```
 a₂ < b₁ ≤ b₂ < u,       a₂ ≤ a₁ < b₂,
 a₂ < t,  a₁ < t < u.
```
For a₁<t use a₁=xb and t=xu.

We also have b₁<L₂, b₂<L₁, L₂≤L₁. Indeed expansion gives
```
 A(L₂²−A) = A(1−A)+p(B−u²)
          = 4D(c−Dg)(g−D cos(2β−φ)) + (1−u²)(A D²−p²),
 B(L₁²−B) = B(1−B)+p(A−u²)
          = 4D(c−Dg)(g−D cos(2β+φ)) + (1−u²)(B D²−p²).
```
Both right sides are positive: A D²>AB>p² and
c cos(2β−φ)=g²−sin²(β−φ); use D<c/g and monotonicity
of cosine over the angles in question. Finally
```
       L₁²−L₂² = p(B−A)(u²−A−B)/(AB),
       u²−A−B = 4gD(c−Dg) + 2p(2g²−1)>0.
```

Each of the three weak comparisons above (b₁≤b₂,
a₂≤a₁, L₂≤L₁) is strict if y<1, and becomes equality
at y=1.

## Junction and extension

Let X_k be the junction at C_k,C_(k+1). It lies on the
right of that directed side by the clockwise arc order:
the unit outward normals turn clockwise through less than
180°. For directed side AB with unit direction E use
```
         (A+B)/2 − rot(E) sqrt(1−|A−B|²/4),
```
where rot is a positive quarter-turn. For sides 0,2,3,5
use W,U,−W,−U respectively for E, avoiding cancellation.

Take an effective X_k and choose a center C_i not incident
to X_k, using the rules below. The center must have a
spoke to some Z in I. There are two alternatives:

* A double has Z=X_l with l=i−1 or i.
* A single (l=−1 in the receipt) lies on the open C_i
  arc. Rotate X_i−C_i counterclockwise toward X_(i−1)−C_i
  by the short turn of chord H′, with cosine 1−H′²/2
  and sine H′ sqrt(1−H′²/4). Thus H′≤|X_i−X_(i−1)|.
  The arc endpoints need not be sites, so this parameter
  alone is not counted as a measured length.

Use low squares of the following lengths in order:
```
 t, a₂, L₁, b₁, b₂, L₂, a₁, u;
 X_k to its four noncontact centers;
 Z to its noncontact centers, then Z to X_k.
```
The last distance is low even if X_k is a hull vertex since
it is then not a spoke center.

**If y<1**, prefer k=1 if X₁ is effective. For k in
{0,1,5} choose i=3, otherwise i=1. Test the single and
both double alternatives except for k=4,l=1, impossible
by the preference.

**If y=1**, prefer any effective X₂ or X₃. If neither
is effective, choose i=3 for the available k in {0,1,4,5}.
The double alternative itself would give an effective
X₂ or X₃, so only the single needs testing. If k=2 or 3,
choose i=0 and test both doubles l=0,5 and the single.
This change of extension avoids relying on strict comparisons
that fail at equality.

## Unequal-length certificate

`unequal.cpp` uses integer interval endpoints in units 2^−34
with outward products and positive-interval reciprocals via
signed 128-bit intermediates. Square-root seeds are corrected
by integer comparisons. C++20 signed right shift rounds
down. Narrowing is checked below 2^61 in magnitude; endpoint
sums and differences fit signed 64 bits. Clip low squares
to [1/16384,1], u² also to at least b²'s lower endpoint,
unit-direction components to [−1,1], f,h to [0,1].
Reject empty intersections or certified violations of the
parameter or chord bounds. Strict comparisons apply to
actual configurations and not necessarily to closed box
endpoints.

Two tests are applied to the first eight, then twelve,
then all low squares. `ranktest` starts with the least upper
endpoint as a bound on the first low square. Given a bound R,
the next low square is at most 4R and at most each upper
endpoint of an interval beginning strictly above R. Require
that the seventh bound cover all lows and four times it
cover one. `split` propagates lower rank bounds starting
at one along strictly separated intervals and the eleven
proved strict comparisons for y<1 (eight for y=1, omitting
the three ties). Reaching rank eight is impossible.

Bisect x,y,b together from [1/128,1]³, retaining closed
endpoints to depth eighteen; in the second run hold y=1
on the whole tree. For doubles test the extension
immediately. For singles from primary depth d≥6 try H′ in
[0,2] with bisection to depth d+2. One surviving extension
allows further subdivision of the primary box; rejection
by the extension requires all its branches to reject.

The seventeen modes for y<1 and ten for y=1 close in
1,141,689 terminal primary boxes with 1,362,185 extension
calls and none unresolved.

## Part II. A single far from the junctions

Now x=1. Retain the same C labeling, K, I, marks and
effective junctions. Let a count I-sites with just one
contact (singles) and d=j+q the effective junctions.
We use only the a singles and d effective junctions as
**boundary sites**. The number of spokes is a+2j.

The graph check e≤9+q and e+a+2j≥20 give a+j+d≥11.
By [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
and [1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md),
j≤4. Hence
```
                          a+d ≥ 7.                         (1)
```
There must be a single Z at distance at least 1/256 from
**every** junction of K. Indeed each open ball of this radius
around a junction contains at most one site, and the six
balls cannot cover the boundary sites. Any site left over is
a single. This argument uses also the locations of junctions
that need not be realized.

## Coordinates and comparisons

The two missing lengths t,u agree. Recall the clockwise labels
```
            C₀,...,C₅=P₀,Q₂,P₁,Q₀,P₂,Q₁,
```
where PᵢQᵢ are matched diameters. We retain its two
coordinates y=b₁/b₂≤1 and b=b₂ in [1/128,1]. Put
```
  a₁=b,   a₂=b₁=y b,   p=a₁ b₁,   D=sqrt(1+p),
  f=(a₁+b₁)/(2D),   U=(f,−sqrt(1−f²)), W=(f,sqrt(1−f²)),
  P₀=0,   Q₀=(D,0), P₁=Q₀−b₁ U, P₂=Q₀−b W,
  Q₁=a₁ U, Q₂=a₂ W.
```
Thus t=u=b|W−yU|=|P₁−P₂|. The first eight measured low
lengths have the same order in the list as in Part I:
```
       t, a₂, L₁, b₁, b, L₂, a₁, u,
       L₁=|P₁−Q₂|, L₂=|P₂−Q₁|.
```
We verify the comparisons at equality, rather than assuming
strictness survives the limit. Set A=b₁², B=b², so AB=p².
We have u=(a₁+b₁)/D by squaring b|W−yU|. Then b<u
because (1+y)²>1+yb²=D². Also
```
      L₁=(1−A)/D,          L₂=(1−B)/D
```
by horizontal subtraction, giving
```
      L₁²−B=(1−u²)(D²−A),    L₂²−A=(1−u²)(D²−B)
```
by substitution. In particular b₁<L₂, b<L₁ and
a₂,a₁<t. We have a₂≤a₁, b₁≤b, L₂≤L₁, all three strict
precisely when y<1. The remaining directed comparisons
a₂≤b₁, a₁≤b and t≤u use rank increment zero.
Finally p≤1/3 by the three-direction bound of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md),
which needs no occupied junction.

Compute X_i as in Part I: the midpoint of its directed side
minus the counterclockwise quarter-turn of the side's unit
direction times sqrt(1−side²/4). For sides 0,2,3,5 the
unit directions are W,U,−W,−U respectively. A single on
the C_l arc is represented by a chord h in [0,2] from X_l,
at most |X_l−X_(l−1)|. Rotate X_l−C_l counterclockwise
about C_l toward X_(l−1) by cosine 1−h²/2 and sine
h sqrt(1−h²/4), adding back C_l. The chord need not itself
be a measured length.

Reflection across the perpendicular bisector of P₀Q₀ maps
C_i to C_(3−i), hence X_k to X_(2−k). Normalize one
effective X_k to k in {0,1,3,4}. If y=1, reflection across
P₀Q₀ is also available, sending X_k to X_(5−k), so k in
{0,1} suffices. These normalize the whole configuration;
we do not assume its remaining sites are symmetric.

## Low-rank tests

`equal.cpp` uses the outward arithmetic of Part I: integer endpoints in units
2^−34, signed 128-bit products, C++20 floor shifts and
positive-interval reciprocals. Square roots are integer
corrected, narrowing is checked below 2^61 in magnitude and
endpoint sums and differences fit signed 64 bits. Reject
empty intersections with unit-vector component bounds, the
parameter bounds above, and [1/16384,1] for measured low
squares. Intersect u² also with the lower bound for b².

As in Part I, `ranktest` bounds the first low square above by
the least listed upper endpoint. From bound R it bounds
the next above by 4R and by the upper endpoint of each
listed interval starting strictly above R. At the seventh
rank it requires all measured lows to be covered and four
times the bound to cover one. This uses the
[rich-gap bound](../rich-planar-distance-sharp-gap-1319/theorem.md).
The independent test `split` propagates lower rank bounds
starting at one, advancing by one along strictly separated
intervals and using the directed comparisons above. An
advance of zero is used for equality. Reaching rank eight
rejects. Incomplete propagation only relaxes these tests.

The common list consists of the first eight low squares
and the four squared distances from X_k to noncontact centers.
A single has five low distances to noncontact centers and
any other effective junction has four. Pairs of boundary
sites are at most unit and are low if either site is a
single: all I-pairs are low and an inactive noncenter has
no spokes. In the ordinary test below all additional
sites are in I and hence have low distance also to X_k.

## Ordinary test

For every k as above choose the single Z from (1) on any
arc l, trying all six labels. With y<1 (`sym=0`) bisect y,b
jointly through depth sixteen; with y=1 (`sym=1`) bisect
only b through depth twenty-five. Use closed intervals
even where the comparisons are strict in the actual case.
The only boxes delegated to the special test below are
those for y=1 with b **entirely** inside its stated collar.

At primary depth r≥6 try the chord of Z by binary subdivision
to depth r+1, imposing the arc bound, h≥1/256 and all six
junction clearances, and testing the common list augmented
by Z's five noncontact squares and |Z−X_k|². At r≥10 on
each surviving chord leaf require the following additional
test for every center C_f other than C_k,C_(k+1),C_l:

* There is a spoke from C_f to some I-site P distinct from
  X_k and Z by the contact labels. Try both endpoints X_f,
  X_(f−1), then the open arc at C_f by the same chord chart
  to depth r. No 1/256 clearance is imposed on P.
* Add its noncontact squares, |P−X_k|² and |P−Z|² and
  apply the tests. A surviving alternative suffices for
  this f; different f may use independent choices.

Survival at a secondary depth merely permits further
subdivision of the primary box. Rejection requires exhaustion
of all alternatives for at least one required extension.
In particular we do not count the separate extensions as
different sites.

## The collar near the regular octagon

With S=2³⁴, the collar is the *closed* interval for b with
endpoints floor(.414212 S)/S and (floor(.414215 S)+1)/S
and y=1. It includes b=sqrt(2)−1, where u=L₁=L₂ and the
six centers are six vertices of a regular octagon. No extra
strict comparison is made across this tie. Use the whole
collar at once.

Prefer k=0 whenever some effective junction is in the orbit
{0,2,3,5}. We require at least six **other** boundary sites
by (1). If that orbit is unavailable, take k=1. The test
certifies |X₁−X₄|>1, so X₄ cannot be effective. Then d=1
and a+j+d≥11 with j≤1 requires **at least nine singles**.

Cover the required other sites by interval candidates:

* In both cases take all arcs for singles with closed chord
  bisection through depth twenty from [0,2], testing the arc
  bound but no clearance. In case k=0 include every other
  junction as an additional possible double, whether a
  hull vertex or in I.
* Apply the common tests with the candidate's noncontact
  squares. Its squared distance to X_k must meet [1/16384,1].
  Count this distance as low unless the candidate is a
  double and its squared interval reaches one, in which
  case omit that measurement. This avoids assuming inactive
  hull vertices cannot be marked together.
* Join two candidates when their pair distance squared
  meets [1/16384,1] and the tests allow both sets of
  measurements simultaneously with the common list and
  their mutual squared distance. Omit that last measurement
  if both are doubles and the interval reaches one.

Every candidate enclosure has diameter strictly below 1/128,
checked by subtracting the box from itself. Thus distinct
actual sites would occupy distinct pairwise joined candidates.
Greedily assign each candidate to the first color having
no neighbor there, opening a new color if necessary. This
bounds the number of simultaneous sites by the number of
colors, regardless of overlapping enclosures. At k=0,
157 candidates use four colors, fewer than six. At k=1,
188 candidates use eight colors, fewer than nine.
This excludes the entire collar.

## Replay of both parts

Run with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 unequal.cpp -o unequal
./unequal >> actual.txt
g++ -std=c++20 -O3 equal.cpp -o equal
./equal >> actual.txt
diff -u replay.txt actual.txt
```
All 36 ordinary modes of Part II close in
475,415 terminal primary boxes (including collar referrals),
with 9,071,171 chord visits and 2,997,949 additional contact
tests. As in Part I there are no unresolved boxes. Hence
neither unequal nor equal opposite missing lengths are possible.
