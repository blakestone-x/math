# Rank 80: ordinary orders 80 through 96

Let K be a simple connected bridgeless cubic graph of girth at least six, of even ordinary order O between 80 and 96. Subdivide any R = 79 − O/2 distinct links once. The resulting graph has at least **39** acyclic matching edges, using the [constructive rank-78 theorem](../rank-seventy-eight-exact-max.md) supplying 38 after an inherited rank-two transfer.

The bare-hexagon transfer handles every ordinary hexagon with no marked links. The [universal marked-cycle transfer](../universal-marked-cycle-transfer.md) handles any ordinary cycle with every link marked, and hence every positive reached-excess case. The remaining decorated graph has girth at least seven and zero excess.

## Exact zero-excess ledger

Use the [rank-78 shore framework](../rank78-o78-o98/README.md#exact-zero-excess-ledger). In a maximum matching maximizing ordinary exposure t, zero excess gives deficiency t with t congruent to R modulo two and t≤floor(R/3). The exposed ordinary set S is independent, no units are exposed, and K−S has no singleton component. Every component is recorded by its ordinary order o, number b of boundary links, and number s of retained units. The sums are O−t, 3t, R. Its matching quotient has n=(o+s)/2 vertices and m=(2o+s−b)/2 links, and factor a=4n−m−1. Tree components contribute all their pairs. Other components contribute the best of AMT, the [uniform literal bound](../linear-high-order-bound/README.md) ceil(5(a+1)/19) except for the singleton and square (which supply one and three), and the applicable proved strict literal scores. No retained edges join distinct shores, so the counts add.

The candidate profiles use the same safe necessary screens as at rank 78, which include connectedness, parity, cubic cut lower bounds, Mantel and the small-shore exclusions at t≤5. The arithmetic recurrence sorts boundary sizes without changing the relative order of tied component choices. For t≥2 the component count bound is automatically enforced by b≥2 and total 3t, and does not need a memo dimension. At t≤1 there is just one component.

Use the [new factor-138 through factor-142 bounds of 39](../rank80-literal-138-142/README.md#strict-literal-factors-138-through-142), the independent [factor-143 bound of 39](../rank80-o98-o102/README.md#strict-literal-factor-143), and the uniform theorem at 144 and higher. The factor-143 lemma is standalone: the adjoining high-order ledger uses this toolkit, but the proof of that literal score does not. The [rank-78 order-sensitive factor-25 bound](../rank78-literal-134-139/README.md#factor-25-at-order-at-least-10) remains restricted to quotient orders n≥10.

The same new factor packet supplies 30, 27, 24 and 21 at factors 105, 94, 83 and 72. These repair the limiting O80 profiles at t=7,9,11,13, respectively: there are three, four, five, or six factor-eleven small unicycles, each costing only one pair, plus a single large complementary shore. The ledger also retains all other necessary integer profiles, not merely these examples.

All **56** rows have minimum at least 39, across **228,196,735,571** ordered integer allocations. Use `node verify.js | diff -u replay.txt -`. The optional argument `node verify.js 80` runs only that ordinary order. The arithmetic verifier generates no ambient hosts or markings.
