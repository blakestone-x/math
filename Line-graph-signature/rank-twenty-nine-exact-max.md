# Exact line-graph adjacency signature maximum at cyclomatic number 29

**Theorem.** Among finite connected simple graphs with cyclomatic number 29, the maximum adjacency signature of the line graph is **15**. This verifies the rank-29 case of Paone–Paone Conjecture 5.4.

Apply the [cubic expansion and bridge separator](forest-bounds.tex), as in the [rank-27 proof](rank-twenty-seven-exact-max.md). An expansion bridge splits 29 into opposite-parity positive ranks, whose proved maxima sum to 15. For a bridge-free expansion, compression gives a connected simple bridgeless unit graph with $1+O/2+R=29$. Thirteen acyclic matching edges suffice, giving $s(L(G))\le29-1-13=15$.

For $O=0$ it is a 28-cycle; pair 26 consecutive vertices. For $R=0$ use the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) on the cubic graph of order 56. Otherwise, the [rank-27 odd-step argument](rank-twenty-seven-exact-max.md#exact-line-graph-adjacency-signature-maximum-at-cyclomatic-number-27) applies. A single removable degree-two unit reduces the rank to 28, where the [constructive thirteen-edge witness](rank-twenty-eight-exact-max.md) applies; reinserting the unit preserves the matching size and forest endpoints. If no such unit is removable, the default $(0,1)$ doubled bundle uses a certified rank-drop-two replacement. The [rank-27 constructive twelve-edge matching proof](rank-twenty-seven-exact-max.md) supplies the replacement witness and the verified local lift gains one edge. Returning unit chains and the isolated triple-bundle exception cannot arise for the same bridge and rank reasons as in the earlier odd step.

For attainment use fourteen modules of the amplifier family. The graph is simple connected with 131 vertices and 159 edges, so its cyclomatic number is 29. Its line graph has inertia $(87,0,72)$ and signature 15, verified independently by exact rational congruence and by characteristic-polynomial root counting.

```sh
python3 verify_rank29_witness.py
python3 verify_rank29_witness_charpoly.py
```

Coefficient stream SHA-256: `de80c7be903fc0f7fdc02f4b8819e684be97af930627fe51278802ff6a4990b3`.
