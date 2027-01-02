# Inverse spectra of nonuniform rods

Companion to Gregory Berkolaiko, *Non-uniform rods and a family of Fourier quasicrystals with a common spectrum*, [arXiv:2612.06819v1](https://arxiv.org/abs/2612.06819), 4 December 2026.

The mathematical results characterize three complementary inverse regimes for piecewise-constant positive rod weights and constant wave speed, with Dirichlet or Neumann endpoints:

- **Minimal-segment rigidity.** Distinct subset sums of the segment lengths (strictly weaker than rational independence) determine the minimum segment count, ordered lengths and weight ratios from the physical eigenfrequency spectrum, up to overall scaling and precisely specified reversal.
- **Fourier support reconstruction.** Unique nonnegative-integer representations of all singletons and distinct-pair length sums suffice to recover the ordered geometry from support membership alone, regardless of higher-order cancellations or weights. Singleton Fourier amplitudes also recover weight ratios. This condition permits fully commensurate rods, such as lengths 100, 101, 103.
- **Complete equal-cell isospectral fibers.** For fixed cell count and length, the ordered positive weights modulo scale are parametrized by an open simplex of Jacobi spectral masses, with one additional boundary ratio for Dirichlet–Dirichlet endpoints. The exact dimensions are floor(N/2), floor((N−1)/2), floor(N/2) for DD, mixed, NN. Two appropriate first frequency bands recover every equal-cell profile uniquely. Strictly monotone rods with arbitrarily many genuine equal cells can have the same DD spectrum as a uniform rod.

Known endpoint types are essential to the stated inverse ambiguities. Equal-end reversal is ordinary reflection; mixed fixed-labeled endpoint reversal requires reciprocal weights. The Fourier normalization includes artificial zero for DD, actual zero for NN, and none for mixed. There is no unrestricted inverse uniqueness, no claim that spectral support determines weights alone, and no empirical noise or experimental guarantee.

Classical quantum-graph inverse topology methods (Gutkin–Smilansky, Nowaczyk), equilateral graph spectral reduction (von Below), Jacobi inverse theory (de Boor–Golub, Guseinov), and two full vibration spectra (Gladwell–Morassi, with related Sini work) are explicitly credited. The new candidate scope is the particular weaker noncollision criteria, weighted rod fiber conversion and exact finite first-band description, not the first inverse graph or rod theorem.

## Files

- `paper.tex`: complete source and proofs
- `paper.pdf`: compiled manuscript (provided after verified build)
- `diagnostic.js`: independent exact BigInt transfer-polynomial and equal-cell checks, runnable with `node diagnostic.js`
- `VERIFICATION.md`: independent mathematical audit, computational diagnostics, source and novelty notes
- `MANIFEST.sha256`: hashes generated at final packaging

The proof passed independent internal mathematical checks; external review and priority remain provisional. No claim of formal Lean verification is made.
