# Weighted Max–Min Separation: fixed-parameter algorithms and weight-domain boundaries

The weighted question in [Gaikwad et al., STACS 2025, conclusion](https://doi.org/10.4230/LIPIcs.STACS.2025.36) has different answers depending on how weights are encoded and normalized.

For maximum-weight inclusion-minimal vertex s–t separators and odd cycle transversals:

- Positive integers: FPT by lower weight target, via capped false-twin expansion.
- Rational weights at least one: FPT by the ceiling of the lower target; the algorithm also tolerates a parameter-bounded number of vertices of weight below one.
- Zero weights, or arbitrarily small positive rational weights: NP-complete at lower target one, via the source's vertex-participation hardness.
- Given an upper solution cardinality bound, exact arbitrary rational weighted optimization is FPT in that bound, using treewidth reduction and parity-preserving completion.

A three-subdivision construction gives exact equality between the maximum weight of a minimal edge odd cycle transversal and that of a minimal vertex odd cycle transversal in a derived graph. Thus normalized positive rational edge weights also admit an FPT lower-target decision algorithm.

[Read the manuscript](manuscript.pdf) · [TeX source](manuscript.tex) · [Verification and scope](VERIFICATION.md)
