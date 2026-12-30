# Finishing-matrix graph reconstruction

**Internally independently audited. Restricted positive answer to a current open reconstruction question.**

For a random walk on a connected loopless graph with positive bidirected transition probabilities, the matrix of last-new-vertex probabilities determines the entire cut-vertex portion of the transition matrix. This holds even without reversibility.

Two exact global reconstruction classes follow:
- Every connected unweighted graph with at most three noncut vertices, even against all unweighted connected competitors.
- Every bidirected weighted tree with at most three leaves, even against arbitrary loopless bidirected weighted competitors.

A separate coupling rules out preserving the finishing matrix by adding only new conductances incident to one noncut target vertex while preserving all original conductances. The unrestricted graph-collision problem and arbitrary trees with four or more leaves remain open.

- [Full proofs, primary references, verification and limitations](proof.md)
- [Standalone exact-rational regression verifier](verify.js) and [actual output](verification.txt)

The last-new-vertex uniformity theorem of Lovász and Winkler and standard stochastic complementation/Kron reduction are credited. No claim of formal verification, exhaustive priority or external peer review.

[Weighted-cycle inverse and reversible spectral signature](Weighted-Cycle-Inverse-and-Reversible-Spectrum/README.md): complete reconstruction within positive bidirected cycles and exact reversible eigenvalue inertia.
