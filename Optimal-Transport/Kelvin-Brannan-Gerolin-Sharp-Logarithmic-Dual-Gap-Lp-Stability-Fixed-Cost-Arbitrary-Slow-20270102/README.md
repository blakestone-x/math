# Sharp logarithmic dual-gap stability for entropic optimal transport with integrable costs

Companion to Brannan–Gerolin, [arXiv:2612.50181v1](https://arxiv.org/abs/2612.50181v1), posted December 31, 2026, which proves qualitative strong convergence of normalized arbitrary dual maximizing sequences for integrable costs.

## Main results

At a fixed positive entropic regularization parameter, let `δ` be the duality gap divided by that parameter, and let `E` be the sum of the gauge-normalized marginal L1 potential errors, divided by the same parameter.

- **Explicit fixed-cost tail modulus:** with h=(-log P)_+ for the positive optimal Gibbs density P and K=(1/2)log(1/δ), E is bounded by a universal constant times δ^(1/4) + the integrated tail of h above K + m{h>K}log(1+2/m{h>K}).
- **Sharp finite Lp moment law:** for 1<p<∞ a bounded cost Lp moment gives E=O((log(1/δ))^(1−p)), uniformly over spaces, marginals and costs. A fixed cost enjoys little-o of the same rate. Explicit two-point examples prove the logarithmic exponent sharp at every sufficiently small positive gap, including fixed arbitrary positive moment budgets.
- **Endpoint:** a bounded L1 cost moment alone gives no uniform vanishing modulus. Bounded costs give the classical sharp square-root order.
- **One fixed cost, arbitrary proposed improvement:** for every finite p≥1, every positive moment budget and any positive function ω(δ)→0, a single countable finite-valued nonnegative Lp cost admits normalized near-optimal potentials with E/[log(1/δ)^(1−p) ω(δ)]→∞. At p=1 this is arbitrary slowness. At p>1 it demonstrates that no universal extra factor improves the fixed-cost little-o statement. The fixed cost can depend on the proposed ω; all examples still have E→0 and a positive optimal kernel.

The source's exact generalized KL objective-gap identity and its Jensen potential envelopes are credited as prior, together with standard entropic duality. Our new contribution is the quantitative sharp modulus and its matching limitations, rather than the qualitative convergence theorem or a rate for the number of Sinkhorn iterations.

## Files

- `paper.tex` — complete standalone analytical manuscript.
- `paper.pdf` — compiled and visually inspected eight-page manuscript.
- `VERIFICATION.md` — independent mathematical checks, priority scope, dependencies, and reproducibility status.

External peer review and absolute priority remain provisional. No claim on singular kernels, nonintegrable data, unregularized transport, or iteration complexity.

