# Algebraic configuration defects: henselian but not original-center orders

For every algebraically closed field, every characteristic and every PI degree n≥7, an explicit formal split prime order over k[[x,y,z]] has a free matrix hull, algebraic codimension-two defect annihilator (x,y), underlying module and quotient descending to k[x,y,z]_(x,y,z), but cannot descend as an algebra over that fixed center. Its simple-root parameter, given by a quadratic or Artin–Schreier equation, does descend over the fixed henselization and an explicit pointed étale neighborhood. The obstruction is a non-invariant Galois orbit of a q-point projective configuration recovered from its radical multiplication determinant pencil. No trace padding is needed even when the characteristic divides n: the support residue-field argument descends the radical intrinsically.

- `paper.tex`: standalone theorem and proof.
- `diagnostics.js`: exact coefficient/matrix diagnostics, run with `node diagnostics.js`.
- `diagnostics.log`: recorded output.
- `VERIFICATION.md`: scope and verification.

The preceding transcendental cross-ratio obstruction (2928426e3c8e2ff3c1c386f5ad8a3eca7c0d55f6) and exact projective-configuration henselian/étale criterion (1c9bb0744c97c66f735f01cc03a803326e104eda) are credited. Poonen's rank-seven pencil construction and field-of-moduli necessity are classical. The contribution is the explicit fixed-center prime-order separation using algebraic parameters and all degrees. No general original-center sufficiency from Galois-invariance or full arbitrary-order classification is claimed. External review and priority remain provisional.
