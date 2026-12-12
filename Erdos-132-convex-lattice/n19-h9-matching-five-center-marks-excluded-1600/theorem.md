# Five center marks are impossible for an induced matching

**Theorem.** Work in the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices H. Suppose there are six second-length spoke centers C
and the diameter graph induced by C consists of exactly three
disjoint edges. Then **exactly five center marks are impossible**.
This is not a count of all unit hull pairs. No particular number
of spokes, support condition on the remaining sites or minimum
gap hypothesis is imposed.

## At least one junction is available

Normalize the second length to one. Let D denote the diameter,
p=D²−1 and m the minimum. Seven lengths are low (below one).
By the [rich-gap bound](../rich-planar-distance-sharp-gap-1319/theorem.md)
consecutive lengths through one increase by at most a factor
two; in particular m≥1/128.

Let I be the ten sites outside H and V=H−C. Use the setup of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
The intersection K of the closed unit disks at C has six
positive short boundary arcs in cyclic center order. Its
junctions have exactly two contacts, between consecutive
centers. Distances touching I are at most one, I-pairs low,
and a unit pair from I to H is a spoke to a member of C.
A mark is a unit hull pair; a center mark has both ends in C.

Write e for the total marks, j for the number of junctions
occupied by I-sites and q for the number of diameter-inactive
hull vertices having two center marks. The latter are also
at junctions since they belong to K. Call these j+q sites
**effective junctions**. The graph check gives e≤9+q.
Since at most 10+j spokes are possible and at least twenty
unit pairs are needed, j+q≥1.

Here are the checks in `masks.py` for the assumed five center
marks. Label H cyclically by 0,...,8, taking V={0,u,v} with
u≤v−u≤9−v since rotations and reflections allow all permutations
of the three spacings. Enumerate diameter edge subsets with
disjoint edges crossing; require the induced matching (opposite
pairs in C order by crossing). Exclude a center intermediate
in a diameter fan by the [fan lemma](../n19-h6-diameter-fan-1198/theorem.md).
For disjoint noncrossing pairs, a mark against a diameter
requires both diagonals to be diameters, and two marks require
at least one, by strict diagonal sum. Enumerate each candidate
mark set in increasing edge order with these tests. Check e≤9+q
and also the following: if each V-site has two center diameter
partners, their three partner sets are alternate sides of C.
Indeed in this case the checker obtains V={0,3,6} with partner
sets {4,5}, {7,8}, {1,2} respectively in H labels.

## The inversion and its strict order

A consecutive center pair cannot be marked: in cyclic center
labels 0 to 5, test 01 against diameter 25 by strict diagonal
sum. Thus five center marks are five of the six step-two pairs.
One alternating triple P₀,P₁,P₂ is equilateral of side one.
Write Qᵢ for the matched mate of Pᵢ, choosing indices so Q₁Q₂
is low and the other two Q-pairs are unit.

Set P₀=0, Q₀=(D,0). By strict convexity and crossing, P₁,P₂
straddle the horizontal axis, with angle 60° at P₀. By
reflection and swapping 1,2 we may write
```
   arg P₁=30°−φ,     arg P₂=−30°−φ,      0≤φ<30°.
```
The clockwise center order C₀,...,C₅ is
```
                P₀, Q₂, P₁, Q₀, P₂, Q₁.
```
Put bᵢ=|Q₀−Pᵢ| for i=1,2. Then
```
  Qᵢ=p (Q₀−Pᵢ)/bᵢ²,      aᵢ=|Qᵢ|=p/bᵢ,
  t=|Q₁−Q₂|=p/(b₁ b₂).
```
Indeed the displayed Qᵢ has distances one to Q₀ and D to Pᵢ
by squaring. The other solution Pᵢ+Q₀ gives parallel disjoint
diameters. These are distinct solutions by the nonzero vertical
components of Pᵢ, and t follows by inversion or subtraction.
In particular p=a₂ b₂≥1/256, because b₂≥1/2 from P₂'s
vertical component.

Write s=sin φ, c=cos φ, g=sqrt(3), A=b₁², B=b₂². Thus
```
    A=2+p−D(gc+s),          B=2+p−D(gc−s),
    AB−p² = D(2Dc−g)(2c−gD)>0.
```
The sign follows from t<1. Since 2Dc>g we obtain
3p+4s²<1. Put L₁=|P₁−Q₂|, L₂=|P₂−Q₁|. The following
strict chains are used even when closed parameter boxes
touch the boundary:
```
        a₂ < b₁ < L₂,       a₁ < b₂ < L₁,       a₁,a₂ < t.
```
The first comparisons use t<1; the last use b₁,b₂<1.
For the others, direct expansion gives
```
   B(L₁²−B) = B(1−B)−p(1−A)
             = D(2c−gD)(g−Dc+gDs),
   A(L₂²−A) = A(1−A)−p(1−B)
             = D(2c−gD)(g−Dc−gDs).
```
Both are positive: D<2c/g and
2c(c+gs)=1+2 cos(2φ−60°)≤3.

## The narrow packing endpoint

Suppose p≥333333/1000000. By the packing argument of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md),
K is strictly inside the center hexagon. Here only that
inclusion is used: it needs p≥.33 and the three matched
diameters with cross distances at most one, no contacts.
Therefore each V-site has at least one center diameter partner.

If T in V has a sole center partner R, consider TR along
with the three matching lines modulo π. Except for the two
arms at R, any pair has smaller angle at least
δ=2 atan(sqrt(p)), by bounding the sum of oriented diameter
vectors by the two cross distances (each at most one).
The arms at R make angle at most π/3 and at least m/D by
the chord bound. All four lines are distinct and at most
one successive gap joins those arms. Therefore
π≥3δ+m/D as in [1457](../n19-h9-six-centers-five-junctions-pivot-required-1457/theorem.md).
But
```
    π/3−δ ≤ 2(1/sqrt(3)−sqrt(p)) < 10^−6
```
by rationalizing and using the derivative of atan; m/D>1/256.
This is impossible.

Every V-site must now have two center partners (at most two
by the fan lemma), so use the alternating triples of sides
from the graph check. For a directed center side AB in
clockwise order write
```
  J_R(A,B) = (A+B)/2 − rot((B−A)/|B−A|) sqrt(R²−|B−A|²/4)
```
where rot is counterclockwise through 90°. The pivot at AB
is J_D(A,B), on the right: on the other side the pivot
would lie on the open hull chain between A,B avoiding all
other centers, and a diameter from it to A could not cross
a matching edge disjoint from AB. For p in the displayed
packing range through 1/3 and s in [0,1/2000] (sufficient
by 3p+4s²<1), a single closed interval test per parity
certifies the squared distance of the first two pivots
strictly between one and D². This is the k<0 test in
`ranks.cpp`. Hence the narrow endpoint is impossible.

## Choosing just one more contact

Let X_k=J_1(C_k,C_(k+1)), indices modulo six. The junction
is on the right of the directed side by the clockwise
arc order: the unit outward normals at the junction turn
clockwise by less than 180°. Take any effective X_k,
preferring X₁ if available. Select a center C_i by
```
              k=0,1,5  →  i=3
              k=2,3,4  →  i=1.
```
This center has at least one spoke, say to Y in I. It is
not incident to X_k, so Y is distinct. If Y is a double
then Y=X_l for l=i−1 or i. Omit k=4,l=1, impossible by
the preference above. Otherwise Y is on the open C_i arc:
rotate X_i−C_i counterclockwise toward X_(i−1)−C_i by
the short turn with chord h. The cosine and sine are
1−h²/2 and h sqrt(1−h²/4). The chord is at most
|X_i−X_(i−1)|. It is not counted as a measured length
unless represented independently by actual sites.

The primary low list in order is t,a₂,L₁,b₁,b₂,L₂,a₁
and the four distances from X_k to noncontact centers;
the checker stores squares. Extend by Y's distances to
all its noncontact centers and to X_k. These are low: in
particular if X_k is a hull vertex it is not a spoke
center. The resulting list covers eleven double charts
and six single charts in the sense that every realization
must enter one of them, not that other sites are constrained
to those charts.

## Exact replay

Use integer endpoints in units 2^−34 with signed 128-bit
products, outward division by positive intervals, and
integer-corrected square roots. The signed shift for
products uses C++20 floor semantics. Values are checked
below 2^61 in magnitude before narrowing, so sums and
differences fit signed 64 bits. Use nonnegative lower
bounds on squares; intersect measured low squares with
[1/16384,1], measured low lengths with [1/128,1], and
unit direction components in the Qᵢ formula with [−1,1]
(horizontal component nonnegative since D>1). Reject
empty intersections or certified violations of the
parameter and chord bounds. For the ordinary charts
start with p in [1/256,333333/1000000], s in [0,1/2],
and h in [0,2] for singles. Bisect all parameters
simultaneously, retaining shared boundaries through depth
24. No strict geometric inequality above is inferred
from equality of rounded interval endpoints.

The two rank tests are run on the primary and extended
lists. Starting with the smallest measured upper endpoint
as upper bound U on the first low square, `ranktest` bounds
the next low square by 4U and by every upper endpoint of an
interval starting strictly above U. Check the seventh bound
covers all measured low squares and four times it covers
one. Independently `split` propagates lower bounds on ranks
starting at one, advancing by one along certified disjoint
ordered intervals and the six strict comparisons in the
displayed chains. A rank above seven rejects; incomplete
propagation is conservative.

Run with assertions enabled:
```sh
python3 masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 414,511 terminal boxes close with none unresolved.
