# Global inversion and linear stability for averaged edge-rooted densities

This paper is a quantitative and pairwise extension of Li and Liu's 2026 work, **not** a new solution of the previously resolved constant-clique-root conjecture.

For any finite simple graph or uniform hypergraph (H) with (m) edges, take the averaged unnormalized conditional homomorphism density rooted on an edge (all its local coordinates). The paper proves:

- This average identifies the entire global homomorphism integrand, even if kernels vanish, with an explicit uniform continuity modulus.
- A positive-a.e. reference kernel is identified exactly, without assuming its logarithm is integrable.
- A reference whose averaged rooted density has positive lower bound admits a global linear (L^2) inverse estimate, with no positivity assumption on the competing kernel.
- At fixed positive density, constant-root forcing is quantitatively stable over the entire graphon space.

The results cover graphons, symmetric singleton-coordinate uniform hyperkernels and full dissociated Aldous–Hoover hypergraphons rooted on all nonempty proper-subset coordinates. A triangle example explicitly shows why kernel recovery is not possible unconditionally when there are zeros. All spaces are fixed labelled product spaces, not cut-metric quotients.

## Files
- [Paper PDF](paper.pdf)
- [LaTeX](paper.tex)
- [Independent mathematical audit](COLD-AUDIT.md)
- [Complementary mathematical audit](COMPLEMENTARY-AUDIT.md)
- [Literature and priority comparison](PRIOR-ART.md)
- [SHA-256 manifest](SHA256SUMS)

**Status:** Analytical proof, dual internal mathematical audit, not external peer review or Lean formalization. Priority of the extensions remains provisional. Constants explicit, not asserted optimal.

Prior: [Li–Liu, Forcing quasirandomness via rooted F-densities, arXiv:2608.08679](https://arxiv.org/abs/2608.08679), which already resolves the original clique-root conjecture of [Hladký–Pelekis–Šileikis, arXiv:1903.10570](https://arxiv.org/abs/1903.10570).
