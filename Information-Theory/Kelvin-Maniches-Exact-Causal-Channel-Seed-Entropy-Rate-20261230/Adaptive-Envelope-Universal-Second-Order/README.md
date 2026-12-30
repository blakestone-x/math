# Exact second-order entropy of causal channel realization

This is a same-source companion to the [earlier all-channel rate theorem](https://github.com/blakestone-x/math/tree/main/Information-Theory/Kelvin-Maniches-Exact-Causal-Channel-Seed-Entropy-Rate-20261230), which already resolved the asymptotic rate asked by Maniches in [arXiv:2612.27484v2, §10](https://arxiv.org/html/2612.27484v2).

For finite memoryless channels, let h be the maximum row entropy and a,b the minimum and maximum standard deviations of symbol surprise among rows attaining h. The new exact asymptotic is

`C_T(W)=T h + sqrt(2/pi)(b−a) sqrt(T) + o(sqrt(T)).`

There is also a finite-horizon variational approximation: integrate the supremum of the surprise survival function over all deterministic adaptive input policies to obtain A_T. Then A_T ≤ C_T ≤ A_T+log₂ e. This constant-gap result holds even for arbitrary finite-horizon history-dependent causal kernels. The second-order formula assumes a fixed finite memoryless channel.

An explicit rational two-row channel with row entropy 2 has C_T=2T+sqrt(2T/pi)+O(1), proving the earlier general O(sqrt(T)) excess order sharp. If all entropy-maximizing rows have zero surprise variance, the excess is bounded; equal positive variances imply only o(sqrt(T)) here.

The two-phase Gaussian uncertain-volatility profile is directly credited to Peng–Zhou (2020), DOI 10.1016/j.spl.2019.108623, and ordinary minimum-entropy coupling profiles and the earlier exact causal greedy method are credited. The contribution is the adaptive causal envelope and seed-entropy transfer (including lower entropy rows and zero minimum variance), not discovery of the classical nonlinear heat profile.

Files: manuscript.tex and VERIFICATION.md. No efficiency, optimal finite greedy strategy, exact universal additive-gap optimality, or external peer review claimed.
[Compiled manuscript](manuscript.pdf) · [Verification](VERIFICATION.md).
