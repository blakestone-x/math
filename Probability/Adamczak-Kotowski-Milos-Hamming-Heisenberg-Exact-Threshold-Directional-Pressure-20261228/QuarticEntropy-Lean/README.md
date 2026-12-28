# Critical spin-half quartic pressure and deterministic fourth-tail bound

The source companion is Toth-Penrose-AlonKozma-Bjornberg-Basso-MeanField-Heisenberg-Critical-Window-Exact-ThreeQuarter-LargestCycle-AllLogTail-NoGaussianSquaredMassDust-StrongL2Tightness-Companion-20261228.md, §§3–4. Classical mean-field quartic spin mechanism (including Basso–Bergamaschi–Lin–Ragone–Stubbs arXiv:2607.21798 Appendix D.2.5–D.3) is expressly prior. This standalone Lean module verifies exact analytic entropy bounds and deterministic fourth-tail estimate. It is not a Lean proof of the full probabilistic critical window, Schur–Weyl representation, Riemann asymptotics, Gaussian dust exclusion, or strong ℓ² convergence.

## Exact global quartic bound and uniform remainder

Define the actual binary entropy deficit D(y)=((1+y)log(1+y)+(1−y)log(1−y))/2. Mathlib's real logarithm is used, including zero at boundary multiplied by zero. For −1<y<1, the module derives its derivative and derivatives of the remainder R(y)=D(y)−y²/2−y⁴/12. In particular R''(y)=y⁴/(1−y²). Nonnegativity on 0≤y<1 yields R(y)≥0 by two monotonicity arguments and zero initial values. Continuity of x log x proves the same bound at y=1. The upper bound on 0≤y≤d<1 is R(y)≤y⁶/[30(1−d²)], proved by two derivative comparisons (not an assumed Taylor remainder or numerical approximation).

Consequently the actual pressure excess P(b,x)=b x²−D(2x) satisfies P(b,x)≤(b−2)x²−4x⁴/3 on the entire admissible x∈[0,1/2], including endpoint. In the uniform Stirling region 0≤x≤1/4 it also satisfies P(b,x)≥(b−2)x²−4x⁴/3−128x⁶/45. These exact real bounds directly give the global quartic damping and compact scaled sextic-error control used in the source's N^(3/4) spin saddle.

## Deterministic fourth-tail estimate

For descending nonnegative sequence a:ℕ→ℝ of arbitrary finite truncation length n, put Q=Σ_{i<n}a_i². The theorem `sorted_coordinate_bound` proves (j+1)a_j²≤Q whenever j<n by direct finite sum comparison. The theorem `sorted_fourth_tail` proves Σ_{m≤i<n} a_i⁴ ≤ Q²/(m+1) for every natural m,n, including empty tails. This is the precise quartic error estimate used in the conditional characteristic-function log-cos expansion before Gaussian dust exclusion. No probability law is hidden in the assumptions.

## Reproduction

Rename frozen files QuarticEntropy.lean, Check.lean, build.sh in same directory and run LEAN_BIN=/path/to/lean QUARTIC_DEPS=/path/to/.lake/packages bash build.sh. Script verifies Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 plus eight other exact dependency pins before fresh object build and separate importer. Prebuilt pinned dependencies required. Author fresh replay EXIT0, **15 distinct declarations, 30 total axiom reports** (all propext, Classical.choice, Quot.sound), no warnings, errors, admissions or custom axioms. Local pinned build, not public CI; separate director fresh-source module and importer both EXIT0, 15 standard-only axiom reports each; no warnings/errors/admissions/custom axioms. Independent log SHA256 ce1df58e746d850c6767c7743c55d2e2da3902c262af1c0064e17d313acfcaf2 and 469407a134df4fdd4494d334eb70e4365753836f0d48450576cf78072a391be1.

SHA-256 module b1ffc2adfa0baf2b83dd2c5b315bdb3828f2d4836423da5b00e1130b2f5dfa89 (10,386 bytes), importer 7b8b925dda313c564c0bb9cd3df6cd3550ce988c95e3a71440f98976c85f8935 (1,358 bytes), script 4a6ef795b4d29e578d3620ea4886e0d882a4ea35c31bbed6964ad58e89218b4f (1,637 bytes). Author combined log SHA-256 a1a222dd7448679c6ea9bc0c5611d76ba455c2144d1f151b061694935abdb745.
