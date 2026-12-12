# Two unsupported sites are impossible at fourteen spokes and nine centers

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices, all nine supporting
spokes, and fourteen spokes in total, exactly two unsupported sites
are impossible. This leaves the zero- and three-unsupported rows of
[1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md)
untouched.

## Minimum requirements

Normalize the second-largest length to one. Use the setup and notation
of 1458. The nine hull vertices H are all centers. Among the other
ten sites the eight supported sites Y form a strictly convex polygon
on the center-disk intersection, with six occupied junctions between
consecutive center arcs and two singles on open arcs. Each junction
has just its two displayed supports. The diameter graph G on H has
all degrees one or two, with disjoint edges crossing and each pivot
(degree two) having consecutive partners. Its partner pair is its
flank. The diameter D is below 1.18. Write p=D²−1 and m for the
minimum. By 1458 at least one pivot has an occupied flank (the set
X of such pivots is nonempty), and
```
      p>m²+sqrt(3)m,     m<w(1)<.21,
      w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```

Let M be the minimum edges within H, L the minimum edges between H
and Y, and R the minimum edges within Y. Set k=|M| and r=8−|R|.
Use the local minimum rules of 1458, not its t≤1 counting inequality:

* M consists of hinges (leaf pairs of isolated three-vertex
  diameter paths). R uses only sides. L is a matching.
* At each endpoint in H of an edge in L, the supports of the
  corresponding site belong to the endpoint's diameter partners.
  A pivot in X can use only its own flank junction, at distance
  w(h) for its flank length h. By strict monotonicity of w and
  the unique nearest-point property, if any occupied flank is
  a minimum hinge, hence m≤w(m), only pivots with occupied
  minimum hinges can contribute to L.
* Each unsupported site has at most three minimum neighbors
  in H union Y, by
  [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
  Its hypotheses are checked as in 1458; it does not count
  neighbors among unsupported sites.

Allowing the pair between the unsupported sites as well, at most
seven minimum edges touch them. We therefore need
```
            k+|L|+|R|≥13,      |L|≥5+r−k.                    (1)
```

## A side loss with no condition on the middle flank

Suppose two different junctions U,V used by L share a supporting
center P. Let their mixed hull endpoints be i,j, respectively.
Then **UV>m**. In particular no occupied flank at P is needed,
and we do not assume that w(ij)≥m.

Indeed the diameter path has order A,i,P,j,B, where A and B
are the other supports of U,V. These are five distinct vertices:
the junctions are different, i,j are pivots, and an identification
of either with the other's support would give a diameter triangle.
AB≤1, since another diameter there would give a five-cycle, which
cannot coexist with an outside edge crossing all its edges.
Likewise Aj≤1 since j already has its two partners. Write
h=PA=PB; equality follows from w(PA)=w(PB)=m.
Put q=sqrt(1−h²/4)>sqrt(3)/2, since flank lengths are below one.

Suppose UV=m. Set P at the origin and take
```
           U=(sqrt(1−m²/4),m/2),   V=(sqrt(1−m²/4),−m/2).
```
Since AU=1 and AV≤1 we have A_y≤0, and likewise B_y≥0.
A makes angle acos(h/2)>π/3 with U, whose angle above the
horizontal is asin(m/2)<π/6. Exactly one choice has negative
vertical component. Thus A and B are reflections across the
horizontal. Writing z=AB gives A_y=−z/2. The bisector formula
at this mixed junction gives
```
             i=U+(m/q)(U−A/2)
```
and j is its reflection. Consequently
```
      x=ij=m(1+(m+z/2)/q),    p≤Ai²−Aj²=zx≤x.
```
But p/m=m+2q by w(h)=m. Subtracting the upper bound on x/m,
```
   m+2q−1−(m+1/2)/q ≥ (2/sqrt(3)−1)(1−m)>0.
```
This contradiction proves the side loss.

## The two three-path graphs

First suppose G consists of three isolated three-vertex paths.
Then |L|≤5: at most three pivots can use junctions and there
are only two singles. By (1), |L|≥2, so D≤1+m. As in 1458 the
three-component direction packing gives D<1.14: each turn is
at least m/D, independently of which hinges are minimum, and
the three intervening gaps are at least 2 acos(1/D). Hence
m<w(1)<1/6.

The path-end test of 1458 applies: a site paired by L to a
center must be at least six minimum-side steps from any site
supporting that center, whenever connected by such sides.
This excludes r=0. If r=1 the eight-site path allows at most
four such positions. Then (1) gives k≥2. Also at least
|L|−2≥4−k pivots use junctions, so at least one occupied
flank is minimum. Therefore m=w(m), and as in 1458 m<.142.
Now seven steps are necessary, giving at most two positions
instead of the required |L|≥6−k≥3.

Thus r≥2, |L|≥7−k≥4 and k≥2. At least two pivots use
junctions, so again at least one of their flanks is minimum.
By monotonicity both pivots use minimum hinges and m=w(m).

Here are the precise words for the **two** mixed hinges; no
third mixed hinge is presumed. Use the labels, necessary marks
and two interval charts in 1458. Recall that fourteen spokes
require at least six hull marks, so the mark lists there are
forced. Read each diameter string in pairs.
```
       G           pivots used      word BPFQER     chart of 1458
 030415162728          0,1             014536             0
                       1,2             126758             0
                       2,0             238074             1
 040516263738          0,6             015642             1
                       3,0             348075             1
                       6,3             672318             1
```
For example the last two words are shifts by three and six
modulo nine of 015642. Each row has BF=PQ=BE=OR=D,
BQ=PF=1, other hull distances within the word low, with
(O,T)=(P,Q) in chart 0 and (Q,P) in chart 1. The used pivots
are B,O. In clockwise labeling E precedes F, R follows T,
and the flank sites at EF and TR are present at distance m
from their pivots. These are exactly the eight sites tested
in 1458; the two inherited searches use no additional sites.
They exclude all rows.

## Every other graph

By the sparse matching argument in 1458, k≤1 and four disjoint
diameters induce at most seven edges. This gives D<1.143,
m<w(1)<.163 and D/m>7, by the sparse-four calculation of
[1426](../n19-h9-five-second-pairs-nine-center-fifteen-spokes-1426/theorem.md).
Thus any minimum-edge path between diameter endpoints has
at least eight steps, and one between spoke endpoints has
at least seven. Again r=0 is impossible, and r=1 would
allow only four mixed positions, fewer than 6−k. So
```
        |R|≤6,       k+|L|≥7.
```

Generate G in increasing edge order under the degree and crossing
rules, retaining the least label under cyclic shifts and reflection.
Skip precisely the two three-path graphs. For every three vacant
junctions leaving X nonempty, try every multiset of two single
centers. Number Y from 9 through 16, singles on each arc before
its outgoing junction when occupied. Require every center used.
For every subset M of eligible hinges try no mixed edge or one
allowed edge per hull vertex, without repeating an inner endpoint,
using the support and occupied-hinge rules above. Prune when
k+|L| cannot reach seven. Remove candidate sides by the proved
shared-center loss. For R take every subset of remaining sides
with 13−k−|L|≤|R|≤6. Use shortest paths only in M union L union R.

The 893 graph-vacancy rows give 26,859 layouts including single
positions and M, then 7,333 trials including L,R. Only 36 pass
the path lengths, all with the step-four diameter cycle. Use
the nine-pivot bound and product test of 1426: here m<.157.
For a diameter UV and junction W supported by U,Q with VQ≤1,
```
    p≤UV²−UW²−QV²+QW²=2(U−Q)·(W−V).
```
Minimum paths U to Q and V to W with step counts a,b therefore
require p≤2ab m², impossible when ab≤6 by the strict gap and
11·.157<sqrt(3). Every one of the 36 trials has such a witness.

Use Python 3.10+ with assertions enabled:
```sh
python3 ledger.py | diff -u receipt.txt -
python3 ledger.py --ledger > details.txt
```
The optional output prefixes each of the 36 trials by `product`
and gives its graph, M, support list, L,R. The new enumeration
uses no mark search or numerical boxes. For the inherited charts
replay 1458's marks.py and verify.cpp. This proves the theorem.
