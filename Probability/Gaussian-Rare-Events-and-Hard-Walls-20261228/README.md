# Rare Gaussian exceedances and hard walls

**28 December 2026 · Proof proposals awaiting independent review.** The main question is how far a fixed-interval estimate for a high crossing can be extrapolated when the probability of no crossing becomes extremely small.

[32-page paper](Gaussian-walls.pdf) · [Editable source](Gaussian-walls.tex) · [Proof review and precise scope](Audit.md) · [Fixed unequal barriers](../Feldheim-Feldheim-Mukherjee-Two-Sided-Barriers-20261228/README.md)

## A spectral test and sharp counterexamples

Take a centered stationary continuous Gaussian signal of variance one. Suppose $r(t)=1-c|t|^\nu+o(|t|^\nu)$ at zero, $0<\nu\le2$, $c>0$. Write $\lambda(u)=c^{1/\nu} H_\nu u^{2/\nu}\overline\Phi(u)$ for the Pickands rate. Theorem 5 proposes that

$$
-\log\Pr\left(\sup_{0\le t\le T} X(t)\le u\right)
=(1+o(1))T\lambda(u)
$$

uniformly on **every** $T\ge T_0>0$ if and only if all three tests pass.

1. The spectral measure has a density $\rho$ with no singular part.
2. Its mass in $[-x,x]$ is $O(x)$ as $x\downarrow0$.
3. Its mass $B_\rho(M)$ on the region where $\rho>M$ is $o(1/\log M)$.

For a centered two-sided wall the origin test drops out, and the rate doubles. For unequal heights $u$ and $u+b/u$ the multiplier is $1+e^{-b}$, with the origin test required for nonzero fixed $b$. Discrete versions apply on lattice boxes in every dimension. For centered constraints and the stated tail condition the discrete approximation is uniform over **all finite sets**.

For $\nu=2$ with the origin test and absolute continuity, let $L_-$ and $L_+$ be the lower and upper limits of $(\log M)B_\rho(M)$. Taking time to infinity first, the normalized rates have lower limit $e^{-L_+}$ and upper limit $e^{-L_-}$. Every closed subinterval of $[0,1]$ is attained as a cluster set, even for smooth paths with compact spectrum and a positive constant density near zero. Thus the big-O tail condition alone does not suffice for the Pickands law.

This extends the [earlier Sire project](../Sire-GaussianPersistence-HighThreshold-Pickands-Rate-20261228/README.md), including signed, infinite-range covariance. The Pickands constant and Sire's smooth-process prediction are prior results.

## Other results in the same proof

| Claim | Argument |
|---|---|
| Theorem 1. For blocks of standard Gaussian coordinates, minus the log probability of no violation is asymptotic to the sum of the block violation probabilities. | [Product bound](Product.tex) and [lower bound on the cost](Selection.tex). Between blocks the correlations have a fixed upper gap from one. The operator norm and largest block size may be $\exp(o(u^2))$. There is no dimension restriction. |
| Theorems 5 and 6. Exact spectral tests and the cutoff near density $\exp(u^2/2)$. | [Local sampling](Local.tex), [transport](Cutoff.tex), [spectral damping](Damping.tex), [endpoint construction](Oscillation.tex) and [lattice version](Discrete.tex). |
| Theorems 11 and 12. Conditional large deviations near, below and above the critical height for a lattice field with a power singularity at zero. | [Statement and low frequencies](Spectral.tex), [conditioning and the wall](Profiles.tex). The rate combines a fractional energy with a Poisson lower-tail cost. One or both walls and a budget of violations are allowed in the critical window. |
| Corollary 16. The Li–Shi harmonic profile in the lattice Gaussian free field. | [Harmonic.tex](Harmonic.tex). The proposal gives a conditional large-deviation principle and the convergence asked for in [Section 0.4(1)](https://arxiv.org/abs/2611.14448v1). The spectral result addresses Section 0.4(5) under explicit hypotheses. |
| Theorem 18 and Corollaries 19–20. A differential refinement of a tilted Gaussian product and a sharp comparison with independence. | [Pressure.tex](Pressure.tex). The optimal uniform power is a quadratic optimization over a simplex. |

For example, if $C$ is the correlation matrix of $n$ distinct standard Gaussian variables, the last result reads

$$
\sup_{h\in\mathbb R}\frac{\log\Pr(\max_i X_i\le h)}{\log\Phi(h)}
=\max\left\{n,\frac{1}{\min_{x_i\ge0,\ \sum x_i=1} x^\top Cx}\right\}.
$$

A zero denominator means infinity. Thus comparison with the independent maximum at every level is equivalent to testing $C-\mathbf1\mathbf1^\top/n$ on **nonnegative vectors**.

## Reproduction

Run `bash verify.sh` in this directory. The [rational identities](check.py) and [selection checks](selection_check.py) use Python's standard library. [Differential probes](pressure_probe.py) and [spectral probes](spectrum_probe.py) use NumPy and SciPy. The tested versions were Python 3.12.14, NumPy 2.3.5 and SciPy 1.17.0. All four outputs are compared to saved text files.

Build with `latexmk -pdf -halt-on-error Gaussian-walls.tex`. Keep the sibling TeX sources together. The document uses pdfTeX, TikZ, Latin Modern and microtype. No finite test verifies the probabilistic limits.
