# Strong complete mappings of all dihedral and generalized quaternion 2-groups

**Theorem.** For every n≥3, the dihedral group D of order 2^n and generalized quaternion group Q of order 2^n are strongly admissible (have a bijection θ with both xθ(x) and x⁻¹θ(x) bijective) if and only if n≥4.

The order-eight negative cases and order-sixteen positive cases are due to Evans (2016). The missing order-thirty-two case is supplied by one explicit shared permutation. The uniform result for all orders at least sixty-four uses a simple base permutation and five deterministic product-label transpositions to repair the unique cycle parity obstruction. The resulting six exponent lists are full parity classes, making the same permutation work in both groups.

Prior source: Akhtar–Charboneau–Gagola, *Strong complete mappings for 2-groups*, Discrete Math. 348 (2025), 114568, Theorem 3.4 and p. 15 Remark leave class C1 outside the main theorem. Evans (2016), Theorems 9–12, is expressly credited. Pogorelov–Pudovkina's earlier half-interval piecewise-quasiaffine classifications are discussed, not claimed new. No claim about semidihedral groups or the full 2-group classification is made.

- `manuscript.tex`: full exact proof, all graph parity and finite case details.
- `manuscript.pdf`: compiled standalone manuscript.
- `checker-dihedral.js`, `checker-quaternion.js`: exact direct checkers. Run `node checker-dihedral.js` and `node checker-quaternion.js`; each checks 14 groups, 524256 inputs and 1572768 output values.

Both mathematical results passed two independent internal analytical reviews. No claim of external priority, peer review, or formal proof-assistant verification.
