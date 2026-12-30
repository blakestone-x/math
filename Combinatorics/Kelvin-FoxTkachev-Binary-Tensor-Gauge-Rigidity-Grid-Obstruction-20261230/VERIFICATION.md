# Verification

## Mathematical review
Two independent analytic checks passed for the gauge-rigidity theorem: the generation of the Levi cycle space by 8-cycles and their containment in grids, projection of lifted configurations (including vertical grids at larger fibre size), local Latin decomposition, pointwise gradient integration, and common additive defect using two 4-cycles sharing one edge.

Two further independent analytic checks passed for the parity obstruction: four genuine lifted grids, three genuine vertical Paschs, exact binary indicator equality and odd prescribed sign sum. The regular-base corollary follows from the source's residual-chain and Latin-system classifications. No claim of external peer review or formal theorem-prover certification.

## Exact author diagnostics
Run:

    node checker.js

Nine fixtures consist of the source's three quadrangle models (orders (2,1), (2,2), (2,4)), each with binary fibre size 1, 2 and 4. A single pooled checker verifies:
- 1,386 block--point incidence rows.
- 858 vertical Pasch rows.
- 1,056 vertical grid rows.
- 35,763 lifted base-grid rows.
- 37,677 configuration-row checks of MN=0, all passed.
- Exact binary ranks of N, M and the augmented matrix [M | 1].
- All nine homogeneous quotient dimensions equal zero.
- The affine rank increases by exactly one in each size-four fixture and by zero in each size-one or size-two fixture.
- An explicit independent bitset comparison of the four lifted grids and three vertical Paschs confirms the seven-configuration indicator identity.

The largest fixture has 108 points, 720 blocks, 540 Pasch rows, 720 vertical grid rows and 30,720 projected grid rows. These counts are not summed with the earlier homogeneous-only checker; the pooled checker supersedes it. The manuscript gives the nine rank triples.

## Prior and scope
Primary source Fox–Tkachev, arXiv:2612.47001v1 (29 Dec 2026), Proposition 8.5 defines the quotient, Proposition 8.7 establishes the local Latin homogeneous result, Proposition 8.8 and Table 2 cover the base quadrangles, and Proposition 6.9 constructs their ordinary Hsiang doubles. The present tensor quotient isomorphism, universal seven-equation obstruction and resulting classifications use these prior results. This does not claim the full gauge uniqueness question for every regular Hsiang PSTS. Recent and older source/status searches found no exact prior of the two new structural theorems; no absolute priority assertion is made.
