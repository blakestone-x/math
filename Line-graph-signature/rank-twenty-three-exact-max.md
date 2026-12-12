# Exact line-graph adjacency signature maximum at cyclomatic number 23

**Theorem.** The maximum line-graph adjacency signature among finite connected simple graphs of cyclomatic number 23 is **12**. This proves the rank-23 case of Paone–Paone Conjecture 5.4.

## Unrestricted upper bound

Apply the [arbitrary-root cubic expansion](forest-bounds.tex). If an expansion bridge splits into positive ranks $a,b$ with $a+b=23$, the ranks have opposite parity. The [separator formula](separator-signatures.md) gives the upper bound $f(a)+f(b)=12$, using the proved smaller exact values, now including [rank 22](rank-twenty-two-exact-max.md). This treats inherited and synthetic bridges alike, as in the [rank-21 odd step](rank-twenty-one-exact-max.md).

If the expansion is bridge-free, use the [double-pair compression](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness) to a connected simple bridgeless unit graph $U$ with $1+O/2+R=23$. Here $O$ and $R$ are the numbers of cubic and degree-two vertices. A ten-edge acyclic matching in $U$ gives the upper bound $23-1-10=12$ via the cubic-expansion forest bound.

If $O=0$, it is a 22-cycle; pair 20 consecutive vertices. If $R=0$, the cubic graph has 44 vertices and the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) gives at least eleven edges. Otherwise, if we can remove an individual unit and shortcut its two links while preserving simplicity, do so. The resulting connected bridgeless unit graph has rank 22. Its **constructive ten-edge theorem** (the matching part of the rank-22 proof) applies directly. On reinserting the unit, if the shortened edge was not matched, retain the matching; the old graph of selected endpoints can only lose an adjacency. If it was matched, match one old endpoint to the reinserted unit instead. The released endpoint is no longer selected, and the new selected unit is merely a leaf. The matching still has ten edges and its selected endpoints induce a forest.

If no unit can be removed, a unit chain cannot have two or more units, since shortening such a chain between distinct ordinary ends preserves simplicity. A chain returning to the same ordinary end would make its third incident edge a bridge. Every once-subdivided chain must therefore have a direct parallel companion. A triple bundle between two ordinary vertices would have to be the whole seed, with at most two units in this irreducible form; the rank equation instead requires 21 units at ordinary order two. Thus there is a $(0,1)$ doubled bundle. Apply the [rank-19 odd-step local certificates](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness): when the two exterior endpoints are nonadjacent replace the unit triangle by a single link; when they are adjacent replace the corresponding five-vertex module by a one-unit path. These connected simple bridgeless replacements lower fictitious rank by two. The [constructive rank-21 matching input](rank-twenty-one-exact-max.md) gives nine edges, and the local certificate lifts them with a gain of one. This closes the unrestricted upper bound.

## Attainment

Take eleven modules of the same amplifier as in the rank-21 proof. This gives a connected simple graph with 104 vertices and 126 edges, so the cyclomatic number is $126-104+1=23$. Its line-graph inertia is exactly $(69,0,57)$; its signature is $69-57=12$. Rational congruence and an independent integer characteristic-polynomial calculation agree.

```sh
python3 verify_rank23_witness.py
python3 verify_rank23_witness_charpoly.py
```

The polynomial coefficient stream has SHA-256 `b278fd095d56a3fdc75a384e99670f5da42dec8d9fa2da803660e2305370cf9f`.
