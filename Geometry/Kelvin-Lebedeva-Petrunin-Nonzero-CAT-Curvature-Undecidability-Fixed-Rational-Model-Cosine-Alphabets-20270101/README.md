# Undecidability of finite metric embeddability at every nonzero CAT curvature

Lebedeva–Petrunin [arXiv:2612.45714v1](https://arxiv.org/html/2612.45714v1) proved undecidability for CAT(0) with a fixed finite rational squared-distance alphabet. We show how to transfer their word-problem construction to every fixed nonzero curvature parameter.

- Negative curvature: exact complete finite metric inputs encoded by **rational normalized cosh-distances** from a fixed finite alphabet.
- Positive curvature: exact complete inputs encoded by **rational normalized cosine distances** from a fixed finite alphabet.
- The YES witnesses can all lie in one fixed bounded, globally geodesic target for each sign, and the diameter can be chosen arbitrarily small (by choosing an appropriate fixed alphabet).

The key is to replace each nonbasepoint by two radial copies at half and full radius. Exact midpoint comparison equality propagates along both radial geodesics, forcing the original cone metric to appear in the tangent cone of every potential realization. Rational conic parametrizations ensure that the complete hyperbolic or spherical model-distance codes belong to a fixed finite rational set.

This is an exact decision-theoretic transfer, not a new proof of the source CAT(0) result. It does not assert that ordinary nonzero-curvature distances are rational, that the fixed alphabet is minimal, that bounded witnesses are compact, or anything about curvature bounded below or approximate embeddings.

- [Proof](paper.tex)
- [Verification and limitations](VERIFICATION.md)
- Optional arithmetic diagnostic: run `node checker.js` and compare `checker-output.txt`.

## Rejection semidecidability

The [companion](semidecidability-README.md) proves rejection semidecidability for arbitrary real-algebraic hyperbolic model-cosine tables and all principal spherical cosine tables (including orthogonal and antipodal distance degeneracies), by explicit nested finite semialgebraic midpoint systems and a complete metric ultrapower. Consequently the fixed undecidable alphabets here have semidecidable rejection and non-semidecidable acceptance. [PDF](semidecidability-paper.pdf) · [TeX](semidecidability-paper.tex) · [verification](semidecidability-VERIFICATION.md).
