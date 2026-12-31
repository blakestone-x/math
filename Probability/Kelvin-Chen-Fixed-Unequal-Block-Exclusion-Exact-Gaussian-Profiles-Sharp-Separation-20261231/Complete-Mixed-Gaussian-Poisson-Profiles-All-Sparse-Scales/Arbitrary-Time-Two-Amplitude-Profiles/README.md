# Two amplitudes govern arbitrary-time mixing in fixed-block exclusion

This companion characterizes total variation and chi-square distance from equilibrium at arbitrary sequences of times with bounded slow amplitude, in symmetric exclusion driven by within-block and complete-graph averaging.

Two amplitudes:
- slow block-count modes: a = lim sqrt(k) exp(-p t);
- fast microscopic modes: B = lim sqrt(N) exp(-t).

For sparse density and finite B, chi-square tends to exp(a² D+B²)-1, where D measures the starting block imbalance. Total variation is Gaussian when k²/N diverges, a Gaussian times a Poisson comparison when k²/N has positive finite limit, and count-only when k²/N→0 and B stays finite. Even for B→∞ and k²/N→0, total variation has a complete survivor crossover governed by delta = lim k exp(-t), with limit 1-E[min(1,exp(-delta)L_G)]. Dense configurations have squared Gaussian shift a² D+B²(1-rho D). No universal one-window normalization, arbitrary-graph claim, or all-start result when slow amplitude diverges.

This extends the already published [fixed slow-time count and sharp separation theorem](https://github.com/blakestone-x/math/commit/55e3a7f4c9e377c902d5325812177bba2134a181) and the fixed-offset mixed-profile companion to arbitrary time, including fast-dominated windows and a vanishing count displacement. Source [Chen arXiv:2612.48357v1](https://arxiv.org/abs/2612.48357v1). Earlier homogeneous profile and spectral results are credited, including Olesker–Taylor–Schmid, Donnelly–Lloyd–Sudbury and Khare–Zhou. The homogeneous special case is not new.

Both independent analytic reviews passed. External priority and expert review remain provisional. See VERIFICATION.md.

[Paper PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md)
