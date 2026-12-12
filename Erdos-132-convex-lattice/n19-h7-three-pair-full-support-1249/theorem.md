# Seven active vertices and three hull d-pairs: full inner support

**Theorem.** In a nineteen-point exactly-nine-distance counterexample to Erdős–Pach #132 with seven strict hull vertices H, all diameter-active, and exactly three pairs in H at the second-largest length d, **all twelve sites I off H are supported and strictly convex in I**. There are seventeen spokes and exactly five occupied junctions. Of the 115,547 seventeen-spoke labeled rows in [batch 1243](../n19-h7-three-pair-strata-1243/theorem.md), 6,480 survive the tests here. These are necessary labeled data, not geometric realizations. The three-pair sector remains open.

## Witness test

Normalize diameter D to one. Use the notation and conclusions of batch 1243. By the [eighteen-spoke exclusion](../n19-h7-two-pair-closed-1247/n18-transfer.md), only seventeen spokes remain. All seven centers have spokes; every inner site has at most two. Write R for the diameter of I, the third-largest length, and μ for the minimum distance. Every distance except 1 occurs on at least twenty pairs. Since all of I is within d of both ends of a diameter, 1/2<d<1.

We use a variant of the [batch 1247 witness](../n19-h7-two-pair-closed-1247/theorem.md). Let P have diameter partners A,F with AF<d and let X be an occupied junction with AX=FX=d. Suppose Y in I satisfies

    XY=R,    AY≤R,    FY≤R.

We need not initially assume PY=d. Indeed, put P at zero and A,F at (cos v,±sin v), with 0<v<π/6. Then X=(w,0), where

    w = cos v − sqrt(d²−sin²v)
      = (1−d²)/(cos v + sqrt(d²−sin²v)).

The other intersection is beyond d, since cos v>√3/2 and sin v<d/2. In particular

    μ≤w<(2/√3)(1−d),     w²<1−d².

For y the horizontal coordinate of Y, average AY²,FY²≤XY². The |PY|² terms cancel, giving

    2y(cos v−w) ≥ 1−w².

As 0<cos v−w<1−w, we have 2y>1+w. Therefore

    PY²−R²=w(2y−w)>w.

This **forces PY=d**. A mask with the witness but no such contact is impossible immediately. Otherwise

    d²−R²>μ,       1−R>μ.                                      (1)

For the second inequality use 1−R²>2w cos v−w²+w>2w−w². We now show that (1) together with the witness bound on μ is also impossible.

## Supported minimum pairs

For X in I let its support be the centers at distance d from X; for a hull center use its spoke neighbors in I as its support. A minimum pair within either class has comparable supports under inclusion. Otherwise take exclusive contacts U,V of its endpoints X,Y. Then

    2(d²−R²) ≤ UX²+VY²−UY²−VX²
               = 2(U−V) · (Y−X) ≤ 2μ,

contradicting (1). This uses only cross-class distances in the four squares.

Let s be the smooth count, t the unsupported count and m the nonvertex count in I. From batch 1243, s is 3 or 4, t≤1 and m≤t. Deleting all smooth contacts from the seven arc lists leaves two endpoints per center if s=3, and six two-endpoint lists and one singleton if s=4. Two distinct centers share at most one spoke neighbor, a junction. Thus **no** hull-hull pair can be minimum for s=3. For s=4 at most one can: it must involve the singleton center and another center sharing its only contact.

A minimum pair of supported inner sites must share a center. Only consecutive contacts on a given short arc can be at minimum distance by strict chord monotonicity. This gives at most 17−7=10 slots. If t=1 then six of seven junctions are occupied, so five arcs have both endpoints occupied junctions. At most s of those arcs contain intermediate contacts, all of which would be smooth. On each remaining such arc its two consecutive contacts have different double supports, hence are incomparable. This loses at least 5−s slots, leaving at most 5+s.

There are at most seven hull-inner minimum pairs. Indeed, for U in H pick any diameter neighbor V. If UX=μ with X in I, then VX≥1−μ>R, so VX=d. On the circles about U,V of radii μ,d a possible intersection subtends angle θ at U from UV, with

    cos θ=(1+μ²−d²)/(2μ).

The right side decreases up to sqrt(1−d²), and μ≤w<sqrt(1−d²). At w the angle is v by triangle PAX. Hence θ≤v<π/6, so two such points would be at distance at most 2μ sin θ<μ. In particular the unsupported site, if present, cannot form a hull-inner minimum pair.

For t=0 these bounds give at most 10+7+1=18 minimum pairs. It remains to treat t=1, writing T for the unsupported site. The previous counts give at most 15 pairs not incident to T when s=3 and at most 17 when s=4. The following bounds supply the needed strict improvement.

## The unsupported site

At least eleven sites are strict in I. The perimeter of conv(I) is at least 11μ and at most πR: integrate the sum of the absolute projected edge lengths over directions in [0,π], using twice the width for each sum. Thus R>7μ/2 by π<22/7.

Write T as origin. For a minimum neighbor S=μp in I, |p|=1, take a supporting center U with vector u. We have |u|≤R because T is unsupported, and

    2μ p · u = μ² + |u|² − d² < μ²−μ.

By (1), |u|≤R<1−μ. Hence p makes angle strictly less than 60° with −u. Distinct directions p are at least 60° apart, by minimality of μ.

**At most four neighbors when needed for s=3.** If there are no hull-inner minimum pairs at all, even the elementary cap of six neighbors at T suffices. Otherwise the endpoints of any such minimum pair and a diameter partner give d≥1−μ. Also μ<1/5. Indeed d<1−6μ/7 by the witness estimate; if μ≥1/5 then

    49/100 < R² < d²−μ < (29/35)²−1/5 < 49/100.

Thus every selected u satisfies |u|≥d−μ≥1−2μ>3/5>1/√3. No two such directions are separated by 120° or more, since the corresponding centers would have distance greater than one by the cosine law. They all lie in a single arc shorter than 120°: measure signed angles from any one direction in (−120°,120°); a spread reaching 120° but strictly less than 240° would violate the pairwise bound. The directions p therefore lie in an arc shorter than 240°. At most four fit. This gives at most 15+4=19 pairs.

**At most two for s=4.** By batch 1243 all eight nonsmooth sites are R-active in this stratum, including T. Choose C=Rq at distance R from T, with |q|=1. For each neighbor S as above we have |C−S|≤R, so q · p≥μ/(2R)>0. Also |C−u|≤d, |u|≥d−μ and d≤R+μ by triangle US T. Therefore

    2R q · u ≥ R²+(d−μ)²−d² ≥ R²−2Rμ−μ² > 0.

It follows that p makes an angle strictly between 30° and 90° with q: it is within 60° of −u whereas q is more than 90° from −u. Each of the two open 60° intervals admits at most one p. This gives at most 17+2=19 pairs.

In all cases the required twenty minimum pairs are impossible. Thus **no witness of either kind can occur**.

## Exact filter and remaining rows

In each labeled row, the checker uses the endpoint lists of batch 1243. It tests all degree-two P with partners A,F, verifying the strict flank condition. It tries X in the intersection of their lists and every R-neighbor Y of X. Both X and Y are R-active, hence not smooth. Thus absence from a center's endpoint list certifies absence of that spoke. Retain a witness whenever Y is absent from both partner lists. Classify a row as direct if any witness has the P-contact, inferred if witnesses exist but none has it, and residual if neither test fires.

| m | s | t | R-active | Total | Direct | Inferred only | Residual |
|---|---|---|---|---|---|---|---|
| 0 | 3 | 0 | 8 | 61,341 | 53,977 | 1,540 | 5,824 |
| 0 | 3 | 0 | 9 | 20,097 | 19,677 | 0 | 420 |
| 0 | 3 | 1 | 8 | 23,142 | 22,862 | 280 | 0 |
| 0 | 3 | 1 | 9 | 4,284 | 4,284 | 0 | 0 |
| 0 | 4 | 0 | 8 | 5,431 | 5,175 | 20 | 236 |
| 0 | 4 | 1 | 8 | 928 | 888 | 40 | 0 |
| 1 | 3 | 1 | 8 | 324 | 324 | 0 | 0 |

All 6,480 residual rows have full support, hence all twelve sites are strict in I. The occupied junction count is 17−12=5.

Run `python3 verify.py` from the repository with assertions enabled, using Python 3.10+. It regenerates the seventeen-spoke rows from the two batch 1243 scripts. The file `residual-ids.txt` lists one-based inclusive ranges by (m,s,t,R-active count) among the pipe-delimited rows of `strict.py --strict-rows` in their emitted order, excluding headers. No row of the separate nonvertex list survives. Pass `--residual` for the indexed full residual rows before the summary or `--ledger` for all witness lists. The receipt records the residual line digest and a further split by diameter-edge counts. The earlier geometric classification and table checks are inherited, not rerun here.
