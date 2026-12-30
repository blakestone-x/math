# Exact exclusion of the remaining two-quad T5 boundary graph
For the specified origin-containing 13-edge inscribed seven-vertex polyhedron, surface area is at most **7.5603**, strictly below the conjectured pentagonal bipyramid area 7.560546… . This eliminates the final two-quadrilateral pattern in the previously audited T5 boundary classification.

The shared hyperbolic mean of adjacent facet heights yields exact face-cycle cancellation. Rational dual coefficients and eight outward BigInt interval checks certify the bound. The value 7.559104 is the conditional modified bound only, not an unconditional theorem.

- [Manuscript](manuscript.tex) / [PDF](manuscript.pdf)
- [Exact checker](verify.js), run `node verify.js`
- [Verification](VERIFICATION.md)
- Primary: [Freeman et al., Conjecture 1.2](https://arxiv.org/abs/2212.12778v2)
- Two independent nonauthor FULL PASS audits; all eight exact checks completed. No external review.
- Does not resolve strict T5, one-quad limits, or T4.
