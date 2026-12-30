# Exact causal channel realizations at the maximal row entropy rate

**Research result, 2026-12-30.** For every finite memoryless channel, the optimal entropy of a single precommitted exact causal response tree satisfies

`T h* ≤ C_T(W) ≤ T h* + L* sqrt(T(1+ln 2)/2) + 1 + log₂ e`,

where `h*` is the maximum row entropy and `L*` the largest positive-probability symbol surprise. Thus the asymptotic rate is exactly `h*`. Also `C_T(W) ≤ T log₂ |Y| + log₂ e`, giving bounded excess for every channel with a uniform row.

This answers the asymptotic question in Santiago Maniches, [arXiv:2612.27484v2, Section 10](https://arxiv.org/html/2612.27484v2#S10). In particular its channel W₀ has `C_T(W₀)=T+D*+o(1)`, with `5/4−(3/8)log₂ 3 ≤ D* ≤ log₂ e`. The exact constant and three-use optimum are not determined.

The proof uses finite greedy residual decomposition, a backward adaptive input minimax, and conditional Hoeffding concentration. Every fixed-input path distribution is exact; the seed is selected **before** inputs arrive. The finite construction is not claimed to be computationally efficient or entropy-optimal.

## Files
- `manuscript.tex`: standalone proof and references.
- `VERIFICATION.md`: independent audit scope and diagnostic instructions.
- `check.py`: independent integer-arithmetic residual tests and small exhaustive max-min comparisons.
- `check-author.js`: separate exact-integer author implementation.

Prior greedy ordinary minimum-entropy coupling and remaining-mass bounds (Kocaoglu, Compton, Compton et al.), and game-theoretic support compression (Koller–Megiddo), are explicitly credited. The new scope is the exact causal response-tree constraint and the adaptive rate proof. Independent internal audits are not journal peer review.

## Universal second-order refinement
[Adaptive-surprise envelope and exact second-order theorem](Adaptive-Envelope-Universal-Second-Order/README.md): the adaptive tail profile approximates exact finite-horizon seed entropy to within log₂e bits, even for history-dependent causal kernels. For every finite memoryless channel, C_T=Th+√(2/π)(b−a)√T+o(√T), where a,b are the smallest and largest surprise standard deviations among maximum-entropy rows. This resolves the sharp general second-order behavior, beyond the earlier first-order bounds; external review remains pending.
