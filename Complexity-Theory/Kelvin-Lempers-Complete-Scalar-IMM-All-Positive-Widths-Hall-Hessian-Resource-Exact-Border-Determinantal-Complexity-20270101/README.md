# Exact scalar iterated matrix multiplication at every positive width

For a scalar product of generic independent rectangular matrices, with positive intermediate widths w_i, the ordinary and geometric border determinantal size over every field is exactly

**1 + sum of every intermediate width − number of width-two layers.**

Width two saves one state; width one splits the chain into independent scalar factors, whose exact sizes add. All wider layers contribute their full width. Independent squarefree scalar gates add one unit each.

The proof has three structural parts:
1. A complete width-at-least-two chain yields an integer potential from support-selected affine-leaf directions. A two-track Hessian minor and a localized third-channel obstruction assign every intermediate potential level to a distinct thin layer.
2. An alternating staircase determinant realizes the width-two savings; affine Schur blocks implement the thicker segments.
3. A general independent-factor lower theorem uses iterated simple-component residues and a capacitated minimal-surplus Hall argument. Each factor's contribution is governed by the rational support-difference rank and the largest balanced support weight whose restricted Hessian rank is at most twice that weight. This theorem does not require a local Hessian floor; an alternate argument shows projection saturation when the floor does hold.

The product theorem gives exact additivity for independent complete scalar matrix-product factors and separate individual scalar gates, and other independent factors when matching upper bounds are known. It does not assert universal product additivity, arbitrary sparse higher-layer formulas, or general circuit-class separations.

- paper.tex: full analytical proof, explicit upper and primary references.
- VERIFICATION.md: independent mathematical reviews and exact diagnostic scope.
- checker.js: run `node checker.js` (no external dependencies).
- checker-output.txt: exact output of the author's replay.

Immutable full-frame precursor: [characteristic-free support packing](https://github.com/blakestone-x/math/tree/8b746fb2af41eb3b545340503ad8f3ad544538af/Complexity-Theory/Kelvin-Lempers-Characteristic-Free-Border-Determinantal-Complexity-Weighted-Matching-Cubics-20270101).
Immutable prerequisite for iterated residues: [directed cycle polynomials and independent products](https://github.com/blakestone-x/math/tree/cfcae02b69be32f4d4c30b3ce375a057247c43f9/Complexity-Theory/Kelvin-Lempers-Directed-Cycle-Polynomials-Iterated-Simple-Component-Residues-Additive-Support-Rank-20270101).

