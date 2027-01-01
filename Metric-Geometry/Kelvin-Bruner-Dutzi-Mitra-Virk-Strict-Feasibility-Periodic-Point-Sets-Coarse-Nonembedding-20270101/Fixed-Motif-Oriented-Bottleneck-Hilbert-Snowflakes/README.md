# Bounded-motif periodic point sets: oriented bottleneck Hilbert snowflakes

For every fixed dimension, density and upper bound K on motif cardinality, the oriented bottleneck metric on periodic point sets is comparable to the explicit Fourier–Bohr discrepancy

\(\rho_F(X,Y)=\sup_{w\ne0}|A_X(w)-A_Y(w)|/|w|.\)

Every snowflake exponent 0<α<1 embeds bi-Lipschitz into a possibly nonseparable Hilbert space using normalized Gaussian features. No packing or covering radius bound is imposed. In particular the original oriented metric coarsely embeds.

This is a capped-motif positive theorem that does not conflict with the earlier [unrestricted-motif nonembedding result](https://github.com/blakestone-x/math/tree/9369318ad7d28e885bc8d08ce5454f5aa2b38b7f/Metric-Geometry/Kelvin-Bruner-Dutzi-Mitra-Virk-Strict-Feasibility-Periodic-Point-Sets-Coarse-Nonembedding-20270101). The [all-lattice positive companion](https://github.com/blakestone-x/math/tree/9369318ad7d28e885bc8d08ce5454f5aa2b38b7f/Metric-Geometry/Kelvin-Bruner-Dutzi-Mitra-Virk-Strict-Feasibility-Periodic-Point-Sets-Coarse-Nonembedding-20270101/All-Lattices-Dual-Discrepancy-Ultrametric-Hilbert-Embedding) was already established for singleton motifs. Garber–Virk–Zava Theorem 2.9 gives boundedness when both covering radius and motif cardinality are capped. We do not claim that their theorem addressed the unrestricted-covering capped-motif problem, nor that the rigid-motion quotient embeds, nor the α=1 endpoint.

The proof uses exact bounded-torsion short-dual comparisons, rational cluster masses, Gaussian theta estimates, and weighted Voronoi-cell matching. See paper.tex and VERIFICATION.md. This is an analytical proof, not a Lean formalization.
