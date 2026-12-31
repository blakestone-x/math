# Verification

## Analytic audit

Two independent cold reviewers and an independent root reconstruction verified the grouped matching-cut rank lower and tight scalar necessity, including original simple-column lifting, disjoint projected basis selection, Schur pairing, empty matching, leaf/isolated closure, arbitrary finite fields, and the hypercube and triangle-free cactus inductions. The graph class is also hereditary under arbitrary subgraphs and Cartesian products, by restricting or lifting the matching-cut decomposition tree. Classical exact rank-one substitution and the preceding forest rank theorem are used explicitly.

## Exact replay

- `python checker.py`: 160 modular generators on C4, C5, a ladder/grid, Q3, and a two-cycle cactus; 20 singleton scalar membership and 20 mismatch cases (independent incident-image ports, including nonzero attainable scalar), 100 whole-field scalar sets, 20 local-defect cases. 480 block-scaled constructions, 160 zero significance sums, 348,053 exact coefficient checks, all PASS. The checker uses the preceding forest endpoint-share routines to realize the decomposition; on large tensors all low-order entries plus a fixed sample of higher entries are checked. These are constructive upper checks, not independent CP-rank oracles.
- `node rank-bfs.js`: exhaustive actual CP rank across all 65,536 binary four-mode tensor states by breadth-first search using all 81 nonzero rank-one tensors. All 96 combinations of the three labelled C4 graphs, 16 singleton profiles and two scalars have exactly rank four. Zero mismatches.
- The theorem's lower bound is analytic, not fitted or assumed from these small computations. In particular the scalar-mismatch lower for singular edges is proved by the disjoint quotient bases and Schur residual, not by the modular constructive checker.

## Prior and scope

The source is Putievskiy arXiv:2612.48704v1, Remark 7.10 and Conclusion. The standard substitution method is credited to Landsberg–Michałek arXiv:1504.03732v2 Proposition 3.1, Swernofsky ECCC 2018/086 §2.2 and Shitov viXra:2307.0100v1 §4. The exact forest-side formula is an earlier companion. Targeted recent and older searches did not identify an equivalent matching-cut rank formula. This does not prove priority. Graph tensors formed as products of edge entanglements are distinct from this additive anchored pair-interaction model. No claim is made for arbitrary graphs, triangles, or nonzero higher interactions.

Both independent nonauthor reviewers passed the exact integrated TeX, including the hereditary and Cartesian-product extension. The coordinator independently replayed both programs with matching stdout and inspected all five compiled pages. The pinned forest reference and layout edits do not change the mathematics.
