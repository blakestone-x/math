# Rank 18: closing ordinary order 20 with one triangle

This is the complete exact witness replay for the ordinary-order-20 lane with one remaining undecorated triangle. It follows the [exact single-triangle rooted-core census](rank-eighteen-ordinary-twenty-one-triangle-census.md) and does not test ordinary order 22.

The unique triangle is undecorated. Contracting it gives a cubic order-18 core with a distinguished center. If the contracted core has a triangle, its two exterior vertices adjacent to the center were adjacent in the expanded seed; their union with the original triangle gives a five-vertex side of a cut of size at most three, already covered by the earlier port results. Thus the witness checker uses only the 120,320 root orbits of the 7,805 triangle-free order-18 cores. Expansion produces exactly one triangle and identifies its six forbidden marked links.

As in the separate census, skip the known bridge, two-cut and 5/7-side cases; keep the undecorated triangle cut. For any nine-side, keep masks with at least five marks on every such side. Apply the square and pentagon rules only with the respective proven interface hypotheses. The exact admissibility count and an increasing-edge mask generator independently agree on the bitset initialization for each scanned seed.

Each witness cube uses a matching template and one new forest audit of the maximal possible selected endpoint graph over all marks consistent with its literals. Exact high/low bitset subtraction counts each mask once. The complete fallback can find any acyclic matching missed by the deterministic greedy trials; the parser stride only samples seed indices, not masks on those indices. This is the same method as the complete ordinary-order-18 and earlier ordinary-order-20 cube checks.

## Pilot

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o20_one_triangle_cubes.cpp -o verify_o20_one_triangle_cubes
./verify_o20_one_triangle_cubes 128
```

The pilot sampled every 128th root through the entire catalogue: 940 sampled indices, 163 known-cut exclusions, 539 active seeds, 1,374,744 admitted marks, and all 1,374,744 witnessed. This includes 266 masks from seeds with a nine-side. It used 27,206 exact audited cubes, 217,648 greedy trials, 14,515,226 word visits, and no fallback. CPU time was 39.3 seconds including complete core-catalog generation. Assertions record these counts. This is exact on the stated sampled seeds, and demonstrates feasibility for the separate full-domain check; it does not extrapolate success to any untested seed.

## Complete exact result

```sh
./verify_o20_one_triangle_cubes
```

The default stride is one, with every rooted core included. Keep assertions enabled. The full output is asserted: 120,320 rooted triangle-free core isotypes, 21,117 known-cut exclusions, and 68,571 active seeds; exactly 204,273,516 residual masks initialized and all 204,273,516 cleared, including all 15,969 masks on seeds with a nine-side three-edge cut. The checker used 3,455,596 audited cubes, 27,644,768 greedy trials, 2,001,017,140 word visits, and zero exact fallbacks. It took 108.3 CPU seconds (112.3 wall seconds) in the authoring environment.

Thus every eligible single-triangle mask has an eight-edge acyclic matching. The earlier cases with two or three triangles, and the certified girth-four, girth-five and higher-girth cases, now cover every ordinary-order-20 seed in the rank-18 reduction. Four or more triangles in a remaining girth-three seed were already impossible by their pairwise nonadjoining, undecorated links. Across the six disjoint ordinary-order-20 runs, 1,062,864,436 residual masks were explicitly covered by audited certificates, distinct from the other masks eliminated by structural transfer. Ordinary order 22 remains; the unrestricted rank-18 maximum is not proved here.
