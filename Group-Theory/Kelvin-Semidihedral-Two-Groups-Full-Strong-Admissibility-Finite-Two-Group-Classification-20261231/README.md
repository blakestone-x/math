# Every semidihedral 2-group admits strong complete mappings

**Theorem.** Every semidihedral group of order 2^n, n≥4, admits a permutation θ such that both xθ(x) and x⁻¹θ(x) are also permutations.

The uniform construction for orders at least 64 uses an explicit base permutation, a six-unit shift in one rotation lane, four low-coordinate reflection-product label trades, and a graph incidence solve for the remaining binary image choices. The product-pair parity property handles the semidihedral twisting action exactly. A fixed order-32 witness is supplied; order 16 is positive by Akhtar–Charboneau–Gagola (2025).

**Complete finite 2-group classification.** Combining this theorem with previously verified cyclic-index-four, modular, dihedral and generalized quaternion results and earlier ACG/Evans theorems: a finite 2-group is strongly admissible precisely if it is trivial or noncyclic and isomorphic to neither D8 nor Q8. The negative cases and the larger-index and abelian classes are prior. This does not establish a classification of arbitrary finite groups, arbitrary nilpotent groups, or stronger colouring bijections.

See `manuscript.tex` and `manuscript.pdf` for the complete proof. The three checkers independently reconstruct the construction by different graph-solving mechanisms and directly test actual semidihedral multiplication and inversion:

- `checker-author.js` — graph traversal, component forest and incidence-tree choices.
- `checker-independent-incidence.js` — independent low-coordinate/parity forest and direct group-law checks.
- `checker-independent-unionfind.js` — parity union-find, explicit SS bridge and alternating cycle prefix incidence.

Each was executed over 14 groups (order 32, and powers m=16..65536 with group order 4m), 524256 inputs, 1572768 direct output checks; all passed. Run using Node.js. This is not three times the number of distinct cases: the implementations test overlapping group instances.

Two independent complete internal mathematical reviews passed. External priority and peer-review acceptance remain provisional. No formal proof-assistant certification is claimed.
