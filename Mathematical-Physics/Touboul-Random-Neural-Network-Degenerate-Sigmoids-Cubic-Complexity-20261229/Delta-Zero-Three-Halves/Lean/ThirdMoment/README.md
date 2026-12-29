# Lean verification of the third-moment algebra and profile

[Actual proof](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Root replay](root.log).

13 theorems, 26 standard-only axiom reports. The activation-square and derivative-square convolutions, explicit finite Gaussian moment functional, odd H mean/covariance, variance/determinant correction, exact ψ cubic coefficient, exact 611/96 coefficient and cubic optimizer/sign/subcritical bound are verified. The analytic weighted integrals, uniform remainders and stochastic theorem remain prose. No sorry, admit or new axioms. Fresh root replay against Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; both module and separately compiled importer exit 0. Use pinned cached dependencies specified in build.sh via THIRDMOMENT_DEPS and LEAN_BIN. SHA-256 Full cd69cba66ee4a1702b55412098bb49b45366714a7a3cdf079fe45f37ad12dd29.
