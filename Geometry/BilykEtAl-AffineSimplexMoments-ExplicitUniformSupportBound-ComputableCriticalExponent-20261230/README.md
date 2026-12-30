# An effective critical exponent for affine simplex energies

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

Following the [full finite-support solution](https://github.com/blakestone-x/math/tree/4f3bbe4dc25f9d81fbc2b2f1e23b947a8ebb00b5/Geometry/BilykEtAl-AffineSimplexMoments-FullDiscreteMaximizerConjecture-ExactEventuallyRegularSimplexPhase-20261230) of Bilyk et al.'s conjecture, this paper proves an explicit uniform bound on the number of support points of every maximizing law, for every power p > 2. The bound uses the conditional negative-type metric and a finite multicolor Ramsey argument.

Consequences:

- For every rational p > 2 the exact maximum and an algebraic optimizing configuration are computable by real quantifier elimination in finite dimension.
- Ball and sphere maxima coincide for all positive powers; every ball maximizer lies on the sphere.
- In every intermediate simplex dimension 1 < j < d there is a computable real critical exponent p_* > 2, above which the unique optimizing law is the uniform centered regular j-simplex. Below p_* and above two, all optimizers are finite configurations and the regular j-simplex is strictly suboptimal. At p_* the regular law is optimal; other configurations are not excluded.

This is an effective characterization, not an efficient algorithm, optimized support bound, closed form for p_*, or complete classification of the intermediate-power configurations.

[Lean 4: abstract finite-support theorem from conditional negative type and controlled norms](Lean/BilykCND/README.md).
