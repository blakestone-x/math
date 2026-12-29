# The exact degree threshold for the Harangi–Márton correlation criterion

**Internally audited theorem with an exact finite certificate.** Harangi and Márton's [December 2026 paper, Section 6](https://arxiv.org/html/2612.10804v1#S6), asks whether 31 is optimal for their sufficient correlation criterion for asymptotic singularity of the random d-process and the uniform random regular graph. We prove that it is.

For independent uniforms U, V on [0,1], independent of Z with Gamma(d+1,1) distribution, set X=ZU and Y=ZV. For every square-integrable real observable of positive variance, when 2 ≤ d ≤ 30, the correlation is at most 1/λ_d < 1/√(d−1), with explicit rational λ_d. The authors already exhibit a qualifying observable for d ≥ 31. Thus their strict sufficient criterion holds **if and only if d ≥ 31**.

The proof reduces the all-observable bound to a weighted gamma Poincaré inequality, establishes a positivity certificate via a ground-state transform, and verifies its finite interval using exact directed-rounding rational arithmetic. An elementary Riccati barrier handles the entire remaining infinite interval.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Standalone exact BigInt verifier](verify.js)
- [Executed verification output](verify-output.txt)
- [Verification and prior-art receipt](VERIFICATION.md)

**Limitation:** this answers the specific optimality question for the stated sufficient correlation criterion, not actual contiguity or singularity in degrees 2–30. Other distinguishing statistics may succeed. Internally independently audited, not externally refereed. No first-priority assertion.
