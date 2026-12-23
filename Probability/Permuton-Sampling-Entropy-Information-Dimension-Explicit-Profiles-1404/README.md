# Sampling entropy, information dimension, and prescribed entropy profiles of permutons

**Status:** complete internally independently audited general theorems; priority provisional; not externally peer reviewed or Lean formalized.

For every d-dimensional permuton (copula), the n-sample Shannon rank entropy equals n times the mesh-1/n discrete entropy minus log(n!), up to a uniform O(dn) error. This identifies both lower and upper n log n coefficients exactly with the lower/upper information dimensions minus one. Explicit binary-digit measure-preserving involutions realize every closed interval of possible normalized entropy limit points in [0,1], and many prescribed sublogarithmic growth profiles, including n log log n and n (log n)^gamma. Higher-dimensional singular examples realize every interval in [0,d−1]. A companion establishes the normalized rank-entropy deficit as KL divergence from uniform volume in any dimension; **the planar deficit theorem was already stated by Kenyon in 2015** and is not claimed as a new result.

- [Paper PDF](paper.pdf) · [LaTeX](paper.tex)
- [Independent mathematical audit](audit-1.md) · [second independent cold audit](audit-2.md)
- [Dated source and prior-art comparison](prior-art.md)
- Verify with `sha256sum -c SHA256SUMS`.

The theorem identifies boundedness of catropy-scale entropy, not convergence or its exact finite value. It does not resolve Maga's random recursive equal-cell question; earlier He work explicitly addresses that. See paper for precise scope, credit and limitations.
