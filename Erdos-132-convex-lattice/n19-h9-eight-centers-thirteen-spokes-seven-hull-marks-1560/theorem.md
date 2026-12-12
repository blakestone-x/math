# Three occupied junctions and a chain without a width clip

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices, eight centers and at most thirteen spokes.

* At thirteen spokes there are **exactly seven marks**. Only
  164 necessary labels remain in the census below.
* With **at most twelve** spokes, if the weak gap holds there
  are at most two occupied junctions.

This neither asserts that the 164 labels are realizable nor
restricts the strict gap at twelve or fewer spokes.

## The three-junction census

Use [1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md).
Normalize the second length to one, and label the strict hull
0,…,8 cyclically. Marks are unit hull pairs, spokes unit
pairs to the ten nonvertices. Centers 0,…,7 each have a
spoke, T=8 does not. All pairs among nonvertices are low
(below one). The seven low lengths belong to [1/128,1) with
each successor at most twice its predecessor, including the
step to one. Write D for diameter, p=D²−1, m for minimum,
and assume the weak gap

    m ≥ w = p/(sqrt(3/4+p)+sqrt(3/4)).

By 1538 there are at most three occupied junctions. Consider
exactly three. Each such site is a nonvertex with precisely
the two indicated consecutive centers as supports; the
occupied pairs J are among 01,12,…,67,07 in center order.
Other nonvertices may have one or no supports. At thirteen
spokes [1558](../n19-h9-eight-centers-thirteen-spokes-full-support-required-1558/theorem.md)
gives full support, hence three junctions and seven singles;
the weak gap is then necessary by 1538. Since the unit length
occurs at least twenty times, in our general three-junction
scan we need at least seven marks, at least eight for twelve
or fewer spokes.

Use 1538's local incidence conditions. Generate all diameter
graphs G with crossing disjoint diameters, every center active,
at most two center partners at a vertex and only T possible
as intermediate diameter neighbor in the radial fan. Require
every flank vacant: the two center partners of a pivot have
separation h<1, and their junction would have distance
sqrt(D²−h²/4)−sqrt(1−h²/4)<w from the pivot. Among the
other pairs of successive centers take **all** triples J.
Use entire mark sets of sizes seven to ten under the diagonal
and radial tests of 1538: disjoint noncrossing diameter and
mark need both diagonals diameters, two such marks at least
one; an intermediate marked neighbor among high pairs must be
T. Inactive T with two marks is at a vacant junction.

## Local certificates retained

The first tests use earlier **local** exclusions, not the
earlier conclusions on other numbers of spokes. The program
imports the incidence functions, not their old row iterators
or assertions on residual populations. In particular:

1. Apply the first two functions choose and pick of
   [1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md)
   and the D, unit and EF tests of its third stage. For
   choose this includes the sole-T-partner vacancy test.
   No full perimeter test or flank mode is selected. As in
   1538, matching, path, sparse and broad clips are selected
   by the diameter graph. For choose and the third stage,
   doubly marked inactive T may serve as an extra junction
   with low distances to all nonvertices and other centers;
   it is never simultaneously a measured hull letter.
   Pick uses the actual J. The third stage explicitly
   checks broad packing; D and unit use a center E with no
   shared junction inside the word, EF a real junction
   (possibly the extra one). Unlike 1512, **do not assume**
   that all occupied pairs are low or every double-base
   full pair is covered: skip the third stage on any high
   occupied pair, and pass on all misses.
2. From now on only J supplies junctions. Apply the words of
   [1513](../n19-h9-eight-centers-fourteen-spokes-at-most-seven-marks-1513/theorem.md)
   and [1515](../n19-h9-eight-centers-fourteen-spokes-exactly-six-marks-1515/theorem.md).
   They test strict **hull** sides for their width bounds
   and the same sparse, path and induced-matching conditions.
   The half and chain tests require actual centers with
   unshared contacts inside their words or the specified
   shared junctions. In particular a center with no second
   support inside the word can supply any spoke, regardless
   of the total number of singles.
3. Use [1518](../n19-h9-eight-centers-fourteen-spokes-marked-adjacent-subcases-1518/theorem.md)
   with the two adjacent junctions, F-spoke and indicated
   Q conditions; [1522](../n19-h9-eight-centers-fourteen-spokes-turn-subcases-1522/theorem.md)
   with BP and EF junctions and the stated extra hull
   partners; [1525](../n19-h9-eight-centers-fourteen-spokes-shared-pivot-subcases-1525/theorem.md)
   with AB and BP junctions. Continue with the AF and
   outer0 tests of [1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md),
   mode 2 of [1531](../n19-h9-eight-centers-fourteen-spokes-alternating-path-subcases-1531/theorem.md)
   and modes 0–2 of [1534](../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/theorem.md).
   Each verifies precisely its high hull pairs, required
   junctions, order and any additional letters. In 1534
   modes 1,2 the seventh hull letter is not counted as a
   nonvertex. The broad D<1.155 bound for 1518 and 1531
   holds on every graph by the packing test recalled in
   [1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md).
   The narrower bounds in 1522, 1525, 1528 and 1534 use
   the same induced-edge or leaf tests on G as before.

All finite-palette completion tests count **nonvertices**.
Measuring two (respectively three) of these or substituting
inactive T as above leaves at least eight (respectively seven)
nonvertices, low to the chosen sites and low or unit to the
measured hull letters. No such count requires all ten to be
supported. The tests leave 303 of 20,118 labels: 272 at seven
marks and 31 at eight.

## The two new tests

Up to reflection take six centers B,P,K,F,Q,R in
counterclockwise order with the following entire high list:

    BF=PQ=KR=D,    BQ=PF=PR=KQ=1.

Require the junctions X at BP and W at QR. The two modes
are as follows.

* **Split (0).** No other junction within the six. Take a
  spoke from F to U and from K to V. These two sites are
  distinct, each low to the five other letters, and both
  are distinct from X,W.
* **Lift (1).** The only other junction within the six
  is KF; take that site for U. Require a further hull
  vertex A with FA=D, KA=1 and distances to B,P,Q,R low.
  Then A is low to X,W,U as their supports are specified.

These differ from 1515: **no strict hull side assumption**
on FQ or PK, no width inequalities, no line-angle clip
on p, and in lift the extra diameter goes to F and the
extra mark to K.

Use the frame of 1513. With a=BP, b=FQ, c=PK, d=QR
the full-pair relations give ab=cd=p. For counterclockwise
quarter-turn J₊ and l(z)=sqrt(1−z²/4),

    P=(0,0), Q=(D,0),
    e=((a+b)/2,l(a−b))/D,    f=((c+d)/2,−l(c−d))/D,
    B=P+a e, F=Q−b e, K=P+c f, R=Q−d f,
    X=P+(a/2)e−l(a) J₊e,    W=Q−(d/2)f−l(d) J₊f.

Indeed B,K are on opposite sides of PQ and the junctions
lie to the left of BP,QR respectively by the turn between
the two disk normals. Enter the following seventeen low
lengths, squared:

    BP FQ PK QR BK BR FK FR FX QX KX RX BW PW KW FW XW.

Write T(v,z)=(1−z²/2)v+z l(z) J₊v. Append first U and
then V or A, with independent signed chords z,y:

    U=F+T(B−F,z)/D,
    split: V=K+T(R−K,y)/D,
    lift:  A=F+T(B−F,y).

All chords are in [−1,1]: BU²=(D−1)²+D z²<1, similarly
RV in split, while BA=D|y|<1 in lift. Append all low
distances to previous sites, omitting the defining pair
and in lift requiring both KU and KA intervals to contain
one instead of entering either as low.

## Exact replay

In a checkout containing the cited siblings, with Python
3.10+ and GCC C++20 and assertions enabled:

    python3 -B scan.py > actual.txt
    g++ -O3 -std=c++20 chain.cpp -o chain
    ./chain >> actual.txt
    diff -u receipt.txt actual.txt

Use --ledger for the assignments, --open for the survivors.
Fields: profile of 1512, diameters, **occupied pairs** (not
vacancies), marks, stage, test and witness when applicable.
The new words give BPKFQR and in lift append A.

As in 1515, take h=max(a,b,c,d) in [1/128,1], u,v in [0,1].
The four charts for (a,b,c,d)/h are (1,uv,u,v), (uv,1,u,v),
(u,v,1,uv), (u,v,uv,1), covering ties by ab=cd.
Require huv≥1/128. Bisect the three axes through depth
13, including both endpoints at every split. From primary
depth i≥7 try z to depth i+2; at terminal z intervals try
y to depth 13. Only failure of all extensions rejects the
primary box. The interval and comparison tests are those
of 1515: outward 2⁻³⁴ integer arithmetic with signed 128-bit
products and corrected roots, low and weak bounds, strict
comparison walks and factor-two rank gaps. Slot meanings
are fixed; each chord subdivision restarts from its
pre-extension comparisons. Source G,H denote K,R.

At terminal z and, in split only, terminal y use 1513's
completion test with anchors X,W and third site U or V
respectively. Seven disjoint low squared intervals obtained
by greedy upper endpoint order cover the palette with the
first containing m². Try all 49 radius pairs and both signs
about the anchor line; require low distance to the third
site and low or unit to the six hull letters. Decline with
fewer than seven intervals, no positive first or anchor
lower bound, or any viable box not certified to have
diagonal below m. Otherwise at least seven viable boxes
are necessary. This is not applied to the hull extension A.

Each numerical row gives mode, chart, open, bounds, chain,
rank-gap and extension primary leaves, followed by palette
rejections. All eight charts have zero open primary leaves.
