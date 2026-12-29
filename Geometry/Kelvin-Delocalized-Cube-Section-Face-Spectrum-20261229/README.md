# Deterministic face-spectrum bounds for delocalized central cube sections

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

Let (P=L\cap[-1,1]^n), where (L) has codimension (k), and let (ell) be the minimum ℓ₁ norm of a Euclidean unit vector in its normal space. The number of nonempty faces satisfies

[
N(P)\ge3^n\left[1-(2+\sqrt6)\sqrt{k}/\ell\right]_+.
]

The theorem also bounds the entire weighted face polynomial, each fixed face layer, and bad-face probability exponentially using a convex-distance inequality. A strict support-margin criterion gives the dimension of every surviving face and avoids double counting. Thus sufficiently spread normal spaces satisfy Kalai's (3^d) face-count conjecture, and when (ell/\sqrt{k}\to\infty) almost all parent cube faces survive. Conversely any counterexample must have an approximately concentrated dependence among its facet evaluations.

This is a deterministic sufficient criterion in arbitrary codimension, not a full Kalai proof or a claim to re-prove the prior codimension-one result. The manuscript credits Wu–Peng's central hyperplane sections, Grenfell's other face bounds, random-section and projection literature, classical contraction and convex-distance techniques. Two independent analytic audits and exact projected-zonotope checks passed; no external referee acceptance or Lean formalization asserted.

## Anisotropic and deterministic-anchor extension

[Companion (PDF)](Anisotropic-Anchor.pdf) · [LaTeX](Anisotropic-Anchor.tex)

The new criterion allows a separate free-coordinate probability for every coordinate, including deterministic anchors. It bounds the weighted face polynomial using a covariance-adapted spread, leverage-weighted fluctuation bound, and exact product counting cost. Singular covariance is explicitly handled; no nondegeneracy beyond the stated matrix rank is required. The spread can be evaluated by finite rational arrangement enumeration, and the same convex-distance method supplies an exponential refinement.

A concrete non-coordinate-decomposable rank-two family with one strong localized normal coordinate satisfies Kalai’s bound under the anchored criterion although the uniform spread criterion is ineffective. This is a genuinely broader sufficient condition, not a full codimension-two or unrestricted Kalai resolution. Two independent internal audits with exact rational tests passed.
