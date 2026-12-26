# Mathematical Breakthrough Mission

**26 December 2026 · Session 5 · Active · Candidate proof awaiting fresh review**

[First dated checkpoint](2026-12-26-stable-DR/README.md) · [Manuscript](2026-12-26-stable-DR/paper.pdf) · [Review and reproducibility](2026-12-26-stable-DR/review.md)

## Target and current claim

Resolve the stable survival prediction for the discrete critical Derrida–Retaux recursion. For $m\ge2$ independent inputs, $a=m-1$, $aE[X_0m^{X_0}]=E[m^{X_0}]<\infty$ and $\Pr(X_0=k)\sim c m^{-k}k^{-\alpha}$ with $c>0$ and $2<\alpha\le4$, the proposed theorem gives

$$
 \lim_{n\to\infty} n^2\Pr(X_n>0)=\frac{\alpha(\alpha-2)}{2a^2}.
$$

For $m=2$ this is [Chen, Dagard, Derrida and Shi (50)](https://arxiv.org/pdf/2001.00853#page=12), restated in [Chen, Hu and Shi (1.5)](https://arxiv.org/pdf/2108.05610#page=4). The proposed argument gives a uniform local law and an exact product constant. It also separates weak and local convergence for more general regularly varying truncated moments. [Earlier work and scope](2026-12-26-stable-DR/context.md).

## Next operation

Start with a fresh end-to-end attempt to disprove the claim. Give a reviewer just the hypotheses and conclusion first. Then reconstruct the proof from the assembled files. Record the first unsupported implication, or a precise account of the checks if it survives.

1. Independently recover the limit of the two centered responses in [equations (5) and (8)](2026-12-26-stable-DR/scaling.md). Try to defeat uniformity using a very slowly divergent $T$ at index zero and clustered mass at index one. Check all powers of $N$ in the nonlinear bound.
2. Test the passage from negative real boundary data to a unique [canonical system](2026-12-26-stable-DR/canonical.md) using an independent derivation or a fixed negative spectral shift. Audit the different normalization at $\alpha=3$ and the logarithmic endpoint $\alpha=4$.
3. Reconstruct the [lattice estimate](2026-12-26-stable-DR/lattice.md) at fixed output $k=1$, then the uniform statement and the [sparse-law boundary](2026-12-26-stable-DR/tails.md). Independently check the decisive algebra. Run the three programs in the dated directory using [these commands](2026-12-26-stable-DR/review.md#replay-from-this-directory).
4. Renew the priority search for the exact heavy-tail result, especially preprints and code updates. The [finite-third-moment preprint](https://hexagonmath.org/2612.02330v2) is important prior work with different hypotheses. Do not claim originality for the predicted formula. Assess the significance of proving it for the discrete system.

Repair any failure and retain the original version as history. If the proof survives but questions of scope remain, a substantive follow-up is to characterize which individual spiky laws at $0<\beta\le1$ admit the local limit. Compare the earliest shifted contribution on $K=n+1$ up to time $\epsilon n$ with the late merger sum, then let $\epsilon\downarrow0$. Do not infer a local limit from weak convergence alone.

## Status

Component reviews, finite exact checks and numerical diagnostics are complete for the first draft. Independent end-to-end verification of the assembled manuscript and a fresh novelty assessment remain pending. No Lean verification or external peer review is claimed. Keep the mission active during that review. Preserve concurrent work, follow the repository's publication instructions and record substantive changes with dated links.
