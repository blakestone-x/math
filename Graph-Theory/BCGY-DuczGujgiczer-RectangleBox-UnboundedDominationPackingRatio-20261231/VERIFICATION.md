# Source and verification notes

## Open problem and exact prior art

- Bonamy, Csikós, Gujgiczer and Yuditsky, [arXiv:2503.05562v1](https://arxiv.org/html/2503.05562v1), §9, lines 621–624, explicitly ask about bounding `gamma/rho` for intersection graphs of axis-parallel rectangles in the plane and boxes in three dimensions. The paper uses the standard closed-neighborhood packing.
- Dúcz and Gujgiczer, [arXiv:2602.18402v2](https://arxiv.org/html/2602.18402v2), March 16, 2026, §6, line 306, explicitly restate both cases as open. The current v2 was checked, not merely the first version. Their February 2026 v1 contains the same open statement.
- Chen, Pach, Szegedy and Tardos, Random Structures & Algorithms 34 (2009), 11–23, [DOI 10.1002/rsa.20246](https://doi.org/10.1002/rsa.20246): explicit `o(n)` independence examples for rectangle Delaunay graphs, in fact a bound `O(n(log log n)^2/log n)` with high probability on random points.
- Tomon, [arXiv:2609.01439v1](https://arxiv.org/html/2609.01439v1), September 1, 2026, Theorems 1 and 2, lines 38–55: actual **independence** upper bound `n 2^{-c sqrt(log n)}` on the Hasse graph of a permutation; Hasse edges are rectangle Delaunay edges. This is stronger than, and logically not inferred from, chromatic number lower bounds. The December 5 preprint arXiv:2612.09149 gives a subpolynomial upper bound on worst-case chromatic number and leaves Tomon's lower construction relevant.

Focused current, author-source, historical and exact repository searches on December 31, 2026 found the stated open questions and these geometric ingredients, but no earlier transfer to an unbounded rectangle/box intersection domination–packing ratio. Direct AIRR5012 and WRS14045 exact source/topic scans also found no matching solution. Priority is scoped to the geometric transfer, not to Delaunay independence or to the general existence of graph classes with unbounded ratios.

## Mathematical scope

The proof is for standard graph domination and packing (pairwise distance ≥3), not geometric piercing versus disjoint packing of rectangles. All regions have strictly positive widths/heights, and all incidence tests can use integer coordinates. The original squares are disjoint; edge rectangles meet exactly their two endpoint squares; strips and caps meet no original square. Additional edge-to-edge intersections are permitted and cannot invalidate the upper packing bound. Isolated foundation points are removed in the planar construction to guarantee connectivity. The one-cap spatial construction is directly connected since consecutive x-index pairs are Delaunay edges. The rate uses only a known primary independence estimate and the elementary block transfer.

Two independent mathematical reconstructions checked the selection of one point per met block, the exact coordinate incidences, the cap-group packing bound, connectivity, rounding the block size, and the stronger three-dimensional construction. No asymptotic numerical experiment is used as a proof.

## Reproduction

`python3 check.py` (standard library) enumerates all permutations of lengths 2–6. For every proper positive block size, it constructs actual integer-coordinate planar rectangles; for each permutation it also constructs the spatial boxes. It builds intersection adjacency directly from interval overlap, checks positive dimensions and distinct regions, checks each original-point incidence and the connectivity of the full represented graph, verifies the strip-group or single-cap covering structure, and computes maximum packing by exact recursion on the graph-square conflict masks. It also computes the independent-set bounds on the Delaunay and retained foundation graphs exactly. The tests are finite diagnostics supplementary to the proof.

Expected output:

```text
n=2: plane=2; space=2
n=3: plane=12; space=6
n=4: plane=72; space=24
n=5: plane=480; space=120
n=6: plane=3600; space=720
PASS plane=4166; space=872
```

To compile the manuscript, keep `construction.pdf` next to `manuscript.tex` and run `pdflatex manuscript.tex` twice.
