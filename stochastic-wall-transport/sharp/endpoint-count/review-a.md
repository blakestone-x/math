# Referee A: endpoint radius-count equivalence

**Date:** 13 December 2026 (UTC)

**Reviewed artifact:** `Endpoint-Count-Supplement.tex`, including the final
patch recorded in `SHA256SUMS`.

## Verdict

I independently reconstructed both implications of

\[
bR_N(b)=bR_\infty(b)+o(L)
\quad\Longleftrightarrow\quad
\frac{2\pi^2N}{L}-\log L-5\log\log L\to+\infty,
\qquad L=\log b,
\]

and found no remaining contradiction.  The conclusion is conditional on
the inherited results D1--D7 stated in the supplement.  It has not received
external peer review or proof-assistant verification.

## Objections raised and resolved

The first reviewed draft had two concrete presentation gaps.

1. The middle-strip replacement invoked convexity without displaying the
   competitor or inequality direction.  The final source now defines the
   replacement list and states pointwise

   \[
   \frac1{\varepsilon+\sum_jh_j^2q_j}
   \le \sum_j\frac{h_j^2}{\varepsilon+q_j},
   \qquad \sum_jh_j^2=1.
   \]

   It consequently derives

   \[
   \mathcal P_T(\operatorname{repl}(v,m))
   \le \mathcal P_T(v)-J_\beta(v)+J_\beta(m)+o(1)
   \]

   with both middle functionals outside the error term.  The sign and common
   molecular term are correct, and the argument does not assume convexity of
   the count-constrained class.

2. The earlier molecular estimate used (q\gtrsim r) across a transition
   ramp where a fixed base list could have common zeros.  The final source
   instead puts the full inner ramp in (r\le C_{T_0}\varepsilon), uses
   (q\gtrsim r) only on the multiplier-one grid core, and puts the full
   outer ramp where an added frequency-one profile gives
   (q\gtrsim\varepsilon^{1/2}).  The resulting three integrals give a
   uniform bound on

   \[
   \varepsilon\int(\varepsilon+q)^{-2}.
   \]

I rechecked both repairs in the final source and found no new issue.

## Independent checks

- The physical-to-penalty scaling is explicit:
  (v=\sqrt p,w), (q_v=pq_w), and
  (bR_{\rm phys}=pR_1(v)).  No factor (p), (sqrt p), or two-wall
  factor is missing.
- The localized IMS identity and its positive quadratic majorant control the
  projected, remainder, and cross terms without assuming orthogonality after
  multiplication by a cutoff.
- Saturation of the nonnegative Hardy and scalar AM--GM gaps gives the
  normalized convolution error (o(L^{-1/2})) after division by a strip of
  length comparable to (L).
- The full projector rectangles give the factor
  (e^{\pi\Theta/2}\Theta^{-7/2}).  With every fixed additive shift this
  forces the stated divergence of the endpoint count parameter.
- The logarithmic grid uses the same radius set at both walls, so no factor
  two appears in the count.
- The periodic first-order oscillation is controlled by its mean-zero
  primitive; the energy error is (O_{T_0}(1)), not
  (O(T\|\rho_h\|_\infty)).
- The exact Taylor identity cancels both apparently dangerous
  (p\delta) terms when restoring the budget.
- A slow diagonal can satisfy the endpoint, error, and finite-base-count
  conditions simultaneously.

## Claim boundary

The theorem concerns distinct horizontal radii in the asymptotic resistance
problem.  It does not determine finite-budget optimizer support, an explicit
convergence rate, or the minimum number of real stochastic drivers.
