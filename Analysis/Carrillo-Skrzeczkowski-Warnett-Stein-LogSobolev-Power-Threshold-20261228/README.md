# Stein-log-Sobolev: full regularity-gap and sharp power boundary

**Status:** internally independently audited results addressing Carrillo–Skrzeczkowski–Warnett (2024) open directions. Priority provisional. The explicit arithmetic inconsistency was already identified in a 2026 Pith machine review, credited; the positive counterexample and power classification are the new claims.

For Gaussian exponentially weighted finite translation kernels, every continuous positive definite base fails in d≥2 and every differentiable-at-zero such base fails in d=1. For polynomial weights all powers 1≤α<2 fail universally; suitable polynomial Bessel weights work for α≥2. This establishes the existence threshold, **not optimal polynomial degree**. A specific example contradicts the printed all-alpha failure range but not the smaller range used in the source proof. No particle or solver performance claim.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original source](https://arxiv.org/abs/2412.10295)

## Exact degree threshold for radial polynomial Bessel weights

[Sharp companion](Sharp-Polynomial-Degree.md), [Audit A](Sharp-Degree-Audit-A.md), [Audit B](Sharp-Degree-Audit-B.md). For standard Gaussian and w=(1+|x|²)^{B/2}, the inequality holds iff α=2 and B>d/2+1, or α>2 and B≥d/2+α−1. No B works at α<2. This is exact for this Bessel family, not all kernels/weights. The earlier existence result is strengthened, not a separate conjecture count.
