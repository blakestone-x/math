# A local analytic inverse of the finishing matrix and weighted Hamiltonian-support collisions

The map from a positive complete-support transition matrix to its random-walk finishing matrix has an invertible Jacobian at the uniform complete walk, for every n ≥ 3. Consequently, **every proper Hamiltonian support graph** on n ≥ 4 has a relatively open family of weighted transition chains with nonuniform finishing matrices also realized on complete support. A four-vertex example can be reversible on both supports.

This is a weighted-chain theorem, not a new collision of simple unweighted graphs or a complete answer to [Weiss's MathOverflow question 519774](https://mathoverflow.net/questions/519774). The known uniform cycle–complete collision, biased-cycle computation, and earlier [cycle inverse](../Weighted-Cycle-Inverse-and-Reversible-Spectrum/README.md) are credited.

- `paper.tex`: full analytic proof, including exact Jacobian and all three tangent eigenvalues.
- `checker.js`: exact rational finite-range Jacobian diagnostic.
- `VERIFICATION.md`: independent analytical and diagnostic checks.

[Read the paper](paper.pdf). Independent checker: `node independent-tangent.js`.
