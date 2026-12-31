# Explicit height waves for every real affine attachment parameter

For linear preferential-attachment trees with parent weights (r+d^+), (r>0), this paper proves a uniform distribution profile at explicit height scale, including irrational fitness. It also gives joint size and time laws for an independent exponential cutoff conditioned on a tall tree.

## Results
- Let (c>0) solve (rc e^{1+c}=1), (λ=1+1/c), (b=r+1), and (A_j=exp(bcj)j^{3b/(2λ)}). The first population (K_j) reaching edge height (j), divided by (A_j), converges to a positive atomless random variable (U_r). Its characteristic law is an explicit gamma quotient involving the boundary BRW derivative martingale.
- Writing (S_r(u)=P(U_r>u)), the error in (P(h_n<j)=S_r(n/A_j)+o(1)) is uniform over integer thresholds (j≥1). No single nonperiodic centered lattice limit claimed.
- At independent exponential cutoff (0<β<λ), exact tall-event prefactor and joint conditioned size/time law; scaled size density is proportional to ((1-S_r(u))u^{-1-β/b}). The inverse-hit size bias and independent Pareto ratio are also explicit.
- At (β=1) the earlier implicit generating-function scale is evaluated precisely; unit fitness transfers the size and mark results to Fibonacci solitaire.

## Prior scope
Drmota, *The Height of Increasing Trees*, Ann. Combin.12 (2009), 373–402, [author preprint](https://www.dmg.tuwien.ac.at/drmota/increasing.pdf), Theorem 4 Eq(5) already establishes the rational-fitness height profile with implicit scale; the following remark explicitly identifies the irrational extension as beyond those methods. Pittel's leading height and Pain–Sénizergues' tight log-log correction are established prior results. Aïdékon and Mallein supply the BRW estimates. The new work is the all-real explicit-scale deconvolution, continuity and stopped-tree joint laws. Historical priority remains provisional; full journal and book chapter not accessible. No variable-fitness or (β≥λ) claim in this paper.

## Files
- paper.tex: self-contained statements, proofs and references.
- paper.pdf: compiled version when available.
- VERIFICATION.md: scope, internal analytic verification, prior-art caveats.
