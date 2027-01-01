# Exact support phase transition for weighted Gaussian-channel capacity

For any nonzero positive amplitude measure λ satisfying ∫log(1+u²)dλ<∞, the compact-input maximizing prior is unique. It has full support on **every** nonempty compact Euclidean set iff ∫u²dλ=∞. If the moment is finite, every sufficiently small symmetric scalar interval instead has the equiprobable endpoint prior as its unique optimum.

For the all-amplitude integrated MMSE (λ(du)=du/u²), we additionally prove:
- exact common-prior information-radius and integrated minimax identities;
- a quantitative support-ball lower bound;
- explicit cubic Wasserstein stability: C(T)−M(μ) ≥ W1(μ,μ*)³/(3 diam(T)²√d);
- strict monotonicity on proper nested compact sets even with the same convex hull, with elementary product and symmetry consequences.

No claim of absolute continuity, optimal stability exponent, finite support in every finite-second-moment unbounded-gain case, or new sharp Gaussian-correlation comparisons. The classical weighted capacity and KKT mechanism for bounded gains is credited to ElMoslimany–Duman; Smith, Verdú, Guo–Shamai–Verdú, fixed-amplitude minimax theory, and the recent KCA and Zhilova sources are used as inputs.

Build the standalone paper with pdflatex twice. See VERIFICATION.md for proof checks and scope.

- [All-amplitude integrated-MMSE optimizer has no atoms at approximate opposite chord points with o(h/log(1/h)) endpoint errors, in particular nonatomic on every positive-dimensional compact C^{1,α} embedded boundaryless manifold. No general boundary or absolute continuity claim.](No-Atoms-At-Approximate-Opposite-Chords/README.md)
