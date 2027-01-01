# Seven regular tripartite Hsiang triple systems: hole quotients, signed mediality and gauge rigidity

This companion to the immutable [deficiency-one paper](https://github.com/blakestone-x/math/tree/fb3ab5e4c4dcdff74e5da6adc70717eaa5112b2b/Combinatorics/Kelvin-Fox-Tkachev-Hsiang-Regular-D-One-Exclusion-Dual-Pasch-Graph-Tripartite-Classification-20270101) completely classifies the regular tripartite Hsiang PSTS sector in [Fox–Tkachev arXiv:2612.47001v1](https://arxiv.org/html/2612.47001v1).

## Results

- Exactly seven incidence types: four complete binary Latin systems of 3, 6, 12, 24 points; the 9-point grid; the 21-point H21 system; and the ordinary 18-point grid double.
- Each has a unique point-gauge class of Hsiang signs and an injective binary embedding.
- General unsigned decomposition: triangle completion and absence of blind points force positive-deficiency regular tripartite systems into aligned missing-pair holes, a punctured binary Latin quotient, and full binary Latin tiles.
- For three holes, residual-grid completion forces simultaneous medial splitting. A signed abelian group extension has a doubling-map obstruction eliminating every fiber size above two and determines the gauge of the surviving double.
- For seven holes and binary fibers, two explicit Pasch XOR certificates imply all grid parity constraints on the base. All twists are trivial up to fiber relabeling; the source's already-known ordinary-double sign obstruction excludes them.

The individual examples, complete Latin classification, binary grid-twist incidence classification, ordinary H21 double obstruction, and classical generalized bisymmetry are prior. The contribution is the general hole decomposition and all-size signed obstruction, all-twist H21 elimination, and resulting classification/gauge theorem in the regular tripartite sector. No nontripartite classification, full Hsiang algebra classification, external referee acceptance or external first-priority claim.

## Files

- `paper.tex`: exact mathematical proof and prior citations.
- `paper.pdf`: rendering of manuscript.
- `checker.js` and `checker-output.txt`: literal exact BigInt parity diagnostic (42 Pasches, rank 26; 91 grids; both explicit identities).
- `VERIFICATION.md`: independent proof and source review details and novelty limits.

Reproduce the diagnostic with `node checker.js`. The proof itself uses two explicit parity identities, not a finite-search assumption.

## Global high-density tripartiteness

[Read companion](Dense-Collinearity-Graphs-Global-Tripartiteness/README.md): K4-free Hsiang collinearity, exact regular edge codegree; all regular r>5d are tripartite by classical AES/Illingworth plus fiber-size/codegree obstruction, full regular d=1 incidence/gauge classification and global (π,d)=(9,2) exclusion. Source Desargues and graph theorems credited; no lower-density or general nontripartite classification.
