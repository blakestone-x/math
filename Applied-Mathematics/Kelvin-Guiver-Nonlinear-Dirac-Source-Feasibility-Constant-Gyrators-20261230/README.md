# Exact source feasibility for nonlinear lossless Dirac interconnections

A companion to Chris Guiver, [arXiv:2612.45698v1](https://arxiv.org/abs/2612.45698), §7.4. The source explicitly identifies nonlinear dissipator well-posedness and arbitrary gyrator connections as future directions.

**Results.** For a constant lossless Dirac relation, an exact source-coordinate rank criterion determines when complementary variables can be uniquely reconstructed. The resulting nonlinear equation on a dissipator subspace U has a skew coupling K. For a finite C¹ strictly convex dissipator potential ψ, with r=∇ψ, the exact feasible data satisfy projection of the prescribed effort offset onto ker K belonging to the projection of int dom ψ*. Every feasible tuple is unique and continuous. Positive-definite restricted Hessians give C¹ solution dependence. Separable strictly increasing saturating laws give a projected-open-box linear feasibility test. Arbitrary constant lossless internal port constraints can be eliminated by a Dirac projection without a bipartite swap; a second exact linear kernel test distinguishes full internal uniqueness from external uniqueness.

**Prior and limitations.** Guiver's own linear rank test and bipartite construction are credited. Classical monotone circuit results include Desoer–Wu (1974), even for nonsurjective scalar laws. Brézis–Haraux (1976), §2.2 Theorem 4, gives the related general range-sum identity; Camlibel–van der Schaft (2023) and earlier port-Hamiltonian work treat Dirac/monotone composition. The new scope here is explicit source-interface synthesis, saturation projection and retained-port degeneracy in this model, not first nonlinear circuit theory, range theorem or Dirac composition. No claim about representation of every gyrator by a single weighted hypergraph vertex, arbitrary nongradient saturation, modulated transducers, global ODE flow, or external acceptance.

- `paper.tex`: full standalone proof.
- `paper.pdf`: compiled manuscript.
- `VERIFICATION.md`: independent analytical verification.
