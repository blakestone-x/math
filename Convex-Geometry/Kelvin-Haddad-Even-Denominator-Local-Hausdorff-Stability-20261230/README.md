# Sharp local Barker–Larman stability at even-denominator rational angles

**Status:** analytical theorem, independently checked by two internal reviewers. Priority provisional; not externally peer reviewed or Lean-verified.

In dimension four, fix an angle \(\alpha=p\pi/q\) in lowest terms with even denominator, \(0<\alpha<\pi/2\), and the origin-centered ball of radius \(R=\sec\alpha\). The tangent-section volume of that ball is \(\lambda_0=4\pi\tan^3\alpha/3\).

For every origin-symmetric convex body of revolution sufficiently close in Hausdorff distance to that fixed ball, the uniform tangent-section volume error \(\varepsilon=\sup_x|A_K(x)-\lambda_0|\) controls Hausdorff distance by \(d_H(K,RB^4)\le C_\alpha\sqrt{\varepsilon}\). Thus exact equality at that section volume implies local uniqueness. The exponent is optimal even for smooth strictly convex examples, and the upper estimate requires no smoothness.

This extends Haddad's known injectivity of the even-denominator linearization to a nonlinear Hausdorff stability theorem by controlling the residual in an antiperiodic primitive norm. It is not a global result, a two-body injectivity theorem, or a claim at odd-denominator or irrational angles.

- [Manuscript PDF](manuscript.pdf) and [LaTeX](manuscript.tex)
- [Verification and scope](VERIFICATION.md)

Primary source: [Haddad, arXiv:2612.37667v1](https://arxiv.org/abs/2612.37667v1). [Earlier section equation](https://arxiv.org/abs/2609.10257v2), [odd-angle counterexample](https://arxiv.org/abs/2612.32525v1), and [irrational Diophantine global result](https://arxiv.org/abs/2605.00299v1) are credited.
