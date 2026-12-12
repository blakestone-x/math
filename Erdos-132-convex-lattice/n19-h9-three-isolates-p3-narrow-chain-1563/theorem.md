# Three isolates and a P₃: a narrow chain and the two-slack ledger

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and six second-length spoke centers. Suppose the
induced center diameter graph is a three-vertex path plus three
isolates. Normalize the second length to one. Suppose some
vertex has two center diameter partners at mutual distance
below one and their junction is occupied. Then **at least two
nonvertices have no spoke**. In particular if b=e+j−10=2
(two units of slack from e unit hull pairs and j occupied
junctions) then exactly two have no spoke, and
```
                    D²−1 ≤ m²+2m sqrt(1−m²/4),
```
where D is the diameter and m the minimum. This is consistent
with the strict gap D²−1>m²+sqrt(3)m.

The 771 labels of
[1561](../n19-h9-three-isolates-p3-no-witnessed-one-slack-1561/theorem.md)
reduce to 459. This does not exclude the path or the nine-hull case.

## A narrow-chain obstruction

Use [1559](../n19-h9-three-isolates-p3-cycle-obstruction-1559/theorem.md)
and 1561 for notation. Write H for the strict hull, C for the
centers, F for the three isolated centers, A for the active
vertices, Z=H−A (at most one vertex), I for the ten nonvertices,
Y for its supported sites (those with spokes), J=Y∪Z, t=|I−Y|.
Write S(i) for all diameter partners of i. Recall M₀ is the set
of hull sides with identical singleton diameter neighborhoods,
k=|M₀|+|Z|≤3. Assume the witness of the theorem. By 1559 and
1561 we have D≤2/sqrt(3), the strict gap, m<.18, and
1≤t≤b with b≥2. Write
```
           w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```

Suppose an active vertex f has a minimum to z in Z. By the
inactive-vertex test of 1559 they are adjacent. Take any
diameter partner P of f. We claim that if w(m)≥m, then **on
the open hull chain from z to P avoiding f, every diameter
partner of each vertex is a diameter partner of P**.

Orient axes with f=(0,m), z=(0,0), P=(x,−y), x>0. Since
zP≤1 and w(m)≥m, we have
```
  2my = D²−m²−|zP|² ≥ 2m sqrt(1−m²/4),
  y ≥ sqrt(1−m²/4),          x≤m/2.
```
Let Q=(a,−d) lie strictly between z and P on that chain.
By strict hull order a>0 and xd>ay. In fact d≤y: if d>y,
then |Qf|≤D implies a<x and
```
        d−y ≤ D−(m+y) < x,
```
so |QP|<sqrt(2)x<m, impossible. Thus Q is within x of the
segment zP by horizontal projection (compare at depth d with
abscissa xd/y). For any hull vertex R with PR≤1 the whole
segment is in its closed unit disk, so QR≤1+m/2<D by the
strict gap. This proves the claim.

The script repeats the 1559 enumeration through the mark and
junction tests, dropping witnessed b≤1 by 1561. For each of the
402 remaining witnessed labels, test possible f in F adjacent
to z as in 1559: for each partner P there must be no other R
outside {f,z,P} with zR=1, PR≤1 and fR≤1. On adding the chain
condition just proved **none** passes. Therefore
```
                  w(m)≥m  implies  no minimum F to Z.           (1)
```
For any k=3 label here, the checker finds Z nonempty and at
least one occupied center pair in M₀. If t=1 then 1559 forces
k=3, all M₀ sides minimum and an F-to-Z minimum. But that
occupied pair is a flank of length m at its common partner,
giving w(m)≥m as in 1561. This contradicts (1) and proves t≥2.

## Two unsupported sites

Now take b=2, hence t=2. Call a minimum from A−F to I∪Z a
mixed pair. Each vertex in A−F has at most one. Use the minimum
count in 1559 with its last two terms bounded together by six,
by [1548](../n19-h9-four-isolates-full-support-1548/theorem.md),
Opposite angular cells. This transfer uses that each unsupported
site has at most three minimum neighbors in F∪J, at most one
in F (1559), |Z|≤1, D≤2/sqrt(3) and m<.18. If the two
unsupported sites were mutual minimum neighbors and each had
three more in F∪J, the six support directions would fit into
an arc narrower than 120°. Yet at each base the arc must
contain an entire middle angular cell of width at least 60°
in the semicircle opposite the other base, impossible as
these semicircles are opposite. The cell argument only uses
isolation in C for the selected F-neighbors, not |F|.

Thus
```
       20 ≤ |M₀|+|J|+(|A|−3)+|Z|+6 = 20+k.
```
Count losses against these successive upper bounds for minima
in A, in J, mixed pairs, minima from F to Z and the remaining
minima. The sum of losses is at most k.

If a set B of vertices in A−F cannot have mixed pairs, the
**combined** loss within J and on mixed pairs is at least
```
          L(B)=min(|B|+1, |B ∪ (C−F)|).
```
Indeed either a J-side is lost, or all the sides of J have
length m. In the latter case the projection argument in 1559
applies unchanged: |J| is eight or nine, and no active vertex
can have a minimum to an unsupported site. No center can
have a minimum to J either: its spoke contact belongs to J,
at distance at least 1−m>4m from such a minimum neighbor,
whereas the J-cycle has diameter at most 4m.

Use the following three tests. Let W consist of the occupied
center pairs in M₀. Take P* to be all vertices in A−F having
at least two diameter partners.

1. If w(m)<m, no W pair can be a minimum, since its junction
   would then be too close to the common partner. Require
   `|W|+1+u≤k`, where the one is L(empty), and u is one
   if Z is nonempty and no F-to-Z pair passes the original
   1559 adjacency and disk-margin test, zero otherwise.
2. If w(m)>m, no member of P* can have a mixed pair. Indeed
   the two-disk lower bound w(x) for any two partners of
   mutual distance x≥m is then above m. Require
   `|Z|+L(P*)≤k` by (1). This fails everywhere.
3. If w(m)=m, a member of P* can have a mixed pair only with
   exactly two diameter partners forming an M₀ side, by strict
   increase of w. Three partners cannot all be equidistant
   at m on the radius-D circle (also, all pairs would have
   to be hull sides). The mixed neighbor must be at unit
   distance to both by uniqueness of the nearer intersection.
   Thus their pair must be occupied or both partners must be
   marked to the same z in Z. Let B consist of the members
   failing this test. Require `|Z|+L(B)≤k` by (1).

### Extra equality test

In case 3, among the labels passing the loss test with k=3
and |W|=2 the checker verifies that P* has two members,
their partner pairs are exactly W, and all these six vertices
are distinct. Both flanks have length m. Indeed if either
had greater length, one M₀ side would be lost and its pivot
would lack a mixed pair. This costs at least two further
units by L on that one pivot, and (1) loses one more since
Z is nonempty.

Hence use the ordinary two-flank charts of 1561: w(m)=m,
two occupied flanks at length m, two pivots. Each of the
127 labels at this step has a numbering with diameters
02,03,14,15 and exactly one of the needed mark lists on
the six selected sites. The hit counts in modes 0 through 4
are 50,63,4,4,6. The 1561 interval checks in those modes
use only the six sites and two junctions with these data,
not the slack, t, or any further contacts. All 127 equality
possibilities therefore fail. This need not discard their
other branch.

## Replay

```
 witnessed b=2    neither test left     below only   equality only   both
                        312                 30           26           14
```
Here below and equality refer to w(m) compared with m. The
other 20 witnessed labels have b=3, and 369 labels have no
witness. Thus 459 labels remain. No new interval check is
needed. With assertions enabled:
```sh
python3 -B verify.py | diff -u replay.txt -
```
