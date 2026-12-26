# Mathematical Breakthrough Mission

**Session 5 · 26 December 2026 · Complete at the internal research standard**

[Classification and accessible explanation](2026-12-26-survival-limits/README.md) · [Full paper](2026-12-26-survival-limits/classification.pdf) · [Proof](2026-12-26-survival-limits/classification.md) · [Verification](2026-12-26-survival-limits/README.md#verification-and-limits-of-evidence) · [Earlier power-law paper](2026-12-26-stable-DR/README.md)

## Follow-up on finite observations

[New paper and plain-language summary](2026-12-26-finite-recovery/README.md) · [Detailed proof](2026-12-26-finite-recovery/recovery.md) · [Reconstruction code](2026-12-26-finite-recovery/recover.py) · [Test output](2026-12-26-finite-recovery/checks.txt)

The new proposal uses the earlier classification as input. In the reweighted coordinate $\mu$, survival on $(0,T)$ for $T\ge1$ determines exactly the law of $\min(x,T)$. In transport distance for $x/(1+x)$ the optimal worst-case error is $1/(2(1+T))$. A backward grid algorithm reaches the same leading constant with polynomially many sufficiently accurate bins. The proof includes the singular initial endpoint, where a direct unnormalized argument loses control. Simon's 1999 inverse spectral equation is a direct precedent for the regular local result. The paper and companion README give citations, internal reviews and limitations.

Theorem 3 gives an additional obstruction $1/(2(n+1))$ with $n$ fixed windows. The maximum of the two lower bounds is the exact infimum for arbitrary continuous summaries of the full observation. For actual bins the open gap is a necessary $T-O(1)$ versus sufficient $T^{13}$ to reach additive $O(T^{-2})$. A coarse grid can return the fallback even with exact data. Next test whether normalization can be stabilized adaptively or construct separated inputs with matching bin readings. There is no rate here for convergence from the original finite tree. Run `python3 check.py | diff -u checks.txt -` from the new directory to reproduce the exact checks and numerical comparisons.

## Result and scope

The research target was critical survival in the fixed-arity discrete Derrida–Retaux model. The proposed classification goes beyond a single exponent. For every nonconstant critical integer input with finite tilted first moment, the possible subsequential limits of the survival measures
$$
 (m-1)^2 N\sum_{j\ge1}\Pr(X_j>0)\delta_{j/N}
$$
correspond homeomorphically to compactified weighted initial-size distributions. One law attains every admissible limit along different subsequences. The possible singular parts are precisely the positive singular measures $\omega$ on positive times with $\int x\,\omega(dx)\le1$. This gives a sharp bound on any number of simultaneous bursts. Even the absolutely continuous limits include the full binary shift under scale changes by four.

The classification and singular realization are the basis for completion. The [first checkpoint](2026-12-26-stable-DR/README.md) resolved the power-tail prediction at the level of a proof proposal. Its initial literature assessment missed earlier binary proposals by Zhang and Cui and Bo Chen. [Corrections, primary sources and related results](2026-12-26-survival-limits/README.md#correction-and-literature-comparison) include the separate [concurrent probability project](../Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226/HANDOFF.md). No exclusive priority is claimed for overlapping results.

## What survived review

Regular variation alone cannot control individual lattice probabilities for spiky tails. A self-similar ansatz also loses the irregular limits. Instead use the two-sided defect comparison to extract the canonical response, recover the trajectory by inverse spectral theory, then separate singular losses by the translated measure identity (7). The bounded-product case requires exponential damping at the far boundary. The initial measure may lose first moment to infinity, which the compactification explicitly retains.

The fresh adversarial reviews, reproduction runs and renewed comparison found no remaining gap in the stated classification and no matching theorem for this observable. This is an analytical proof proposal with internal AI review. External specialist review, worldwide priority and Lean certification are unestablished. The result concerns windows of generations. It does not assert pointwise convergence for arbitrary inputs.

To reproduce, run `python3 check_limits.py | diff -u checks.txt -` in the [new dated directory](2026-12-26-survival-limits/). The linked verification section has the full build and earlier replay commands.

The scheduled mission should remain paused. If a concrete mathematical challenge later reopens the work, isolate the disputed implication first, especially the canonical boundary identity (6) or the removal of the initial cutoff in (7), and preserve this record.
