# Computable analytic strongly convex norm with near-linear distinct distances

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

A deterministic, terminating construction of a particular computable planar norm, real analytic off the origin, strongly convex with uniformly positive definite squared-norm Hessian, for which every sufficiently large n-point configuration determines at least n−2(3,200,000)^(1/4)n^(3/4) distinct distances. The property is also residual in a specified analytic annulus neighborhood of the Euclidean norm.

This answers the computable-explicit interpretation of the first open question and follow-up in [MacArthur–Sheffer](https://arxiv.org/abs/2611.29686) §1. [Alon–Bucić–Sauermann](https://arxiv.org/abs/2302.09058) already established the generic near-linear bound, including the exponent, and explicitly ask for an efficient explicit construction in §8. The present algorithm uses real quantifier elimination and may be impractical; no efficient procedure, finite familiar formula or first generic existence is claimed. The independent second open question on sublinear nonellipsoidal norms is addressed [here](../MacArthur-Sheffer-Distinct-Distances-Dense-Nonellipsoidal-Norms-20261229/README.md).

Three independent internal audits of the analytic construction plus independent audits of the simpler effective construction. Priority provisional, no outside peer review or end-to-end Lean formalization.
