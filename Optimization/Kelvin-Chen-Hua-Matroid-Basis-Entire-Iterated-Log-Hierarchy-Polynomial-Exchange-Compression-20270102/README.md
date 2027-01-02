# Polynomial-size exchange compression of the full matroid-basis logarithmic hierarchy

**Result.** The complete geometric iterated-logarithmic hierarchy for a finite exponential-family flow whose states are arbitrary affine images of matroid bases can be computed from the feasible single exchanges of any one basis lying over the target's minimal face. For an (m)-element matroid of rank (r), this needs at most (r(m-r)) exchange vectors; it does not enumerate exponentially many bases. For rational affine data and target, the entire hierarchy, drift and support subspaces are exactly computable in polynomial independence-oracle/bit time, including preprocessing of the target projection and exposing face. All positive weights, repeated image points, loops, coloops and lower-dimensional images are allowed.

The reason equality persists beyond the first minimum-norm margin is that any full deficit with first margin 1 must equal, after projecting away the minimal face, a **single** active exchange vector. The full and compressed distinct active types are therefore exactly identical, and the support-union and later projection recursion preserve that identity.

A projected graphic matroid example consists of (k) triangles meeting at a single common vertex. It has (3^k) spanning trees, only (k) distinct exchange deficits in the compressed problem, and exact hierarchy depth (k), showing that the compression is not merely for one-term flows. This example uses a chosen linear image and is not a claim about the maximum depth for the prescribed graph-curvature maps.

## Prior work and scope

The general arbitrary-target finite exponential-family flow theorem, including convergence of the residual, all state-probability equivalents and projected velocity limits, is already established in the [December 29 manuscript at an immutable commit](https://github.com/blakestone-x/math/blob/a056b625f70a3713103a34eaa5da4ebe7ef2accf/Analysis/ChenHua-FiniteExponentialFamilyFlow-AllTargets-ExactIteratedLogHierarchy-20261229/manuscript.tex). This companion uses that theorem rather than reproducing it. Explicit earlier single-basis margin compression is Daumé III–Khuller–Purohit–Sanders, [FSTTCS 2015, Lemma 5](https://doi.org/10.4230/LIPIcs.FSTTCS.2015.38). Other classical basis-exchange and inverse-optimization ingredients are credited.

Applications: [Chen–Hua edge-wise Ricci–Foster and frozen-edge flow](https://arxiv.org/abs/2612.01850v2) and [their separate vertex conformal resistance-curvature flow](https://arxiv.org/abs/2612.40625v1) are affine matroid-state families. The theorem computes geometric exponent vectors; it does not assert efficient partition-function computation, constant-offset computation, trajectory integration, new dynamical convergence, or strongly polynomial complexity.

Internal independent mathematical review is recorded in the verification document. External peer review and exclusive priority are not established.

