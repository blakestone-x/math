# Projective configuration criteria for exact algebraization of codimension-two PI order defects

## Result
A family of completed prime PI orders, in every characteristic and with smooth algebraic codimension-two defect support of arbitrary positive dimension, has exact isomorphism and algebraization criteria. Their underlying module, hull quotient and annihilator all descend to the algebraic center.

Their finite defect algebra encodes projective point multisets via a hyperbolic bilinear system. Its determinant recovers the points, with multiplicities. The orders are isomorphic over the fixed completed center iff the unordered configurations are projectively equivalent. They algebraize over the fixed henselization iff all frame-normalized ratios are algebraic power series. Repetitions and collisions in reduction are allowed provided one frame survives.

**When reductions of all the points are distinct**, there is also an exact criterion over the original nonhenselian algebraic center: the projective configuration must have a finite étale point-arrangement descent, up to a projective change over the completed support. This follows from an intrinsic commuting spectral algebra, and the converse uses finite étale trace.

This is a scoped advancement of the preceding [cross-ratio defect obstruction](https://github.com/blakestone-x/math/commit/2928426e3c8e2ff3c1c386f5ad8a3eca7c0d55f6), not a classification of arbitrary PI orders or a novelty claim for projective/pencil invariants. The exact original-center iff is not asserted for collision configurations.

## Files
- paper.tex / paper.pdf: theorem, proof, attribution.
- check.js: exact finite-field arithmetic diagnostics, rerun with `node check.js`.
- check.log: recorded exact execution.
- VERIFICATION.md: review and scope.

Internal independent mathematical checks and finite diagnostics are complete; external peer review remains pending.