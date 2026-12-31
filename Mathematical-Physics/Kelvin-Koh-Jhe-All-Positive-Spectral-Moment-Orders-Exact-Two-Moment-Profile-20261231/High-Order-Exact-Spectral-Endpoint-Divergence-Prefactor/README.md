# Sharp high-order spectral moment endpoint and exact divergence coefficient

**Status:** independently audited research manuscript, not externally peer reviewed.

For symmetric probabilities with nonnegative characteristic functions, this paper determines the exact lower moment ratio in either region:

- p ≥ √8 and q > p;
- p ≥ 2 and q ≥ 2p.

The sharp ratio is M_q / M_p^(q/p) = 2^(q/p − 1), with equality only for the symmetric three-point law having half of its mass at zero and one-quarter at each of ±a. Its scale is a = (2M_p)^(1/p).

In the **integrable** nonnegative positive-definite correlation class, the equality law is not admissible. Normalize M_p = 1, set a = 2^(1/p), and let v_* = 2^(q/p − 1). Every v > v_* is feasible, and the infimum integral V(v) diverges at this lower endpoint. The paper determines its exact leading coefficient:

**lim (δ → 0+) √δ V(v_* + δ) = C₂ √L / 2,**

where C₂ is the universal second-moment optimum from Koh–Jhe and

- L = a^(q−2) q(q−p)/4 for p > 2;
- L = a^(q−2) q(q−3)/4 for p = 2 (q ≥ 4).

The proof combines a sharp scalar residual inequality, discrete weak-limit rigidity, smoothing, and a two-scale Fourier limit of three shrinking spectral clusters. A phase adjustment forces the limiting central correlation to dominate the modulus of the outer one; its second moment and integral then give the exact coefficient.

**Prior and limitations:** Dreier (1998) already established the sharp (p,q) = (2,4) moment inequality and cos² equality law; the p = 2, q ≥ 4 threshold is a standard interpolation corollary. We credit those cases and the moment-profile and smoothing machinery of Koh–Jhe. This result concerns a different endpoint from their (1,2) triangular finite-value cube-root law; it does not determine the coefficient of that law or settle the plateau-width equality question. No numerical value or closed form of C₂ is claimed.

- [Manuscript source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Koh–Jhe, arXiv:2612.48498v1](https://arxiv.org/abs/2612.48498v1)
- [Dreier, 1998](https://doi.org/10.1080/02331889808802661)
- [Pinned all-positive-order profile companion](https://github.com/blakestone-x/math/tree/d537d74a1db13d6da5482ff5e8441a82601484b8/Mathematical-Physics/Kelvin-Koh-Jhe-All-Positive-Spectral-Moment-Orders-Exact-Two-Moment-Profile-20261231)
