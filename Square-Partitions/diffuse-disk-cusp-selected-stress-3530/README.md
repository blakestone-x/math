# A tiny stretch makes the disk’s best diffuse partition cheaper

In the original Bogoşel–Oudet scalar phase-field model, the **optimized** partition energy on a disk is not differentiable when the disk is stretched into an equal-area ellipse. Both stretch directions lower it to first order. This is an exact minimizer result for small positive interface thickness, not an inference from a sharp-interface picture or a numerical run.

For every compact range of interior area fractions, the magnitude of the cusp slope converges uniformly to 2/[3(1+k²)], where k is the curvature of the corresponding sharp disk cap. At half area the limiting right and left slopes are −2/3 and +2/3. The proof also gives a uniform linear gap for nearby equal-area ellipses.

The second result identifies which sharp partitions govern the lower limit of the right derivative and the upper limit of the left derivative in the scalar model and the affine multiphase model. It does not require every sharp optimizer to arise as a limit of exact diffuse optimizers, and does not claim that the derivatives always converge or that the disk is globally optimal among all shapes.

- [Full statement and proof](theorem.md)
- [Independent mathematical audit](independent-audit.md)
- [Root mathematical audit](root-audit.md)
- [Fixed-thickness derivative theorem, batch 3529](../bogosel-oudet-hadamard-metric-3529/)

Bogoşel and Oudet gave a numerical nondifferentiability example and discussed the directional derivative issue. This packet gives a rigorous disk example, an exact limiting slope and a general selected-limit formula. Internal mathematical audit is not external peer review.