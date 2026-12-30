# Improved Hölder inversion of sliced Wasserstein distance at the noninteger critical moment

For every fixed d≥2 and real noninteger p>1, arbitrary Euclidean probability measures with finite p-th moments satisfy

W_p(μ,ν) ≤ C_(d,p) K^(1−γ) SW_p(μ,ν)^γ, where γ=1/[p+1+(d−2)/min(p,2)].

Here K is the larger p-moment norm and SW_p is the usual uniformly averaged sliced Wasserstein distance. There is no support, density, or higher-moment assumption. The proof combines annular Fourier ridge Taylor cancellation, angular L² interpolation with moment-weighted scale summation, and a nested positive smooth partition transport coupling.

**Scope:** This is a stronger explicit exponent and a different direct proof of our [December 29 noninteger endpoint result](https://github.com/blakestone-x/math/blob/46bece947a150879fa8a432abb1908ffc4e91a92/Analysis/Letrouit-Merigot-Noninteger-Critical-Moment-Sliced-Wasserstein-Holder-20261229/manuscript.pdf), whose exponent was 1/[p(2p+4d+1)]. It is not a first qualitative answer to Letrouit–Mérigot's question. Their integer-order counterexamples are prior. Fixed-ball angular and multiscale results of Zighem and Zhang and higher-moment shell localization of Barrera–Högele are explicitly credited. No optimality claim.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification and prior art](VERIFICATION.md)

Internally independently audited, not peer reviewed or formally verified in Lean. External priority remains provisional.
