# Relative Gram spectral-rate improvement

Sharper uniform signed adjacency spectral rates for the arbitrary-seed deterministic Apollonian model:

- $d=3$: $O(3^{-m/4})$, with no polynomial loss.
- $d\ge4$: $O(((d-1)/d)^m)$.

The relative Gram comparison yields linear rather than square-root perturbation of every ordered singular value, including zero weights and rank deficiencies.

This extends the [published base theorem](https://github.com/blakestone-x/math/tree/c2347dad6f247e2c0e8b6fba50b9eed817ccff4f/Graph-Theory/Kelvin-Anando-Apollonian-All-Dimensional-Uniform-Signed-Spectrum-20261231), which had uniform rate $O(((d-1)/d)^{m/2})$ for $d\ge3$. The planar rate is unchanged. The previous MO 516405 second limit and its cutoff mechanism are explicitly credited there and here. No optimality assertion.

[Proof manuscript (PDF)](manuscript.pdf) · [Verification](VERIFICATION.md)
