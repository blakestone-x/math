# The sharp upper conformal-risk extremum for Bernoulli starts

**Result:** For the audit's N independent identically distributed monotone loss paths with Bernoulli(p) starts and terminal zero, determine the exact sharp holdout-total supremum to arbitrary certified additive precision at every fractional threshold d∈[0,N−1), by finite algebraic probability-simplex optimization with error at most N(1/K+1/q). Smooth paths, paths without fixed jumps, and unrestricted right-continuous paths all give the same supremum. The initial hold and stretch in the manuscript preserves Bernoulli starts before upward right-continuous rounding; both cold reviewers verified this correction. No runtime guarantee, general closed formula, or general attainment assertion.

**Exact closed-form regime:** for d∈(0,1), N≥3, write w_K=Pr(Bin(N,p)=K). Whenever w₂≥[(1−d)/d] Σ_{K≥3} w_K binom(K,2)/(K−2), sharp E H=w₁+(1+d)w₂+2d Pr(K≥3). For N=3 this covers p≤d. The user's audit example N=3,p=.5,d=.9 has exact 21/16 (previous exhibited 39/32, fixed-count upper 53/40). Two-stage independent active drop paths attain this in the no-fixed-jump right-continuous class; smooth approximation gives the same supremum. No formula above the sufficient regime claimed here.

**Attribution:** builds on Blake Stone's [December 28 audit question 2](https://github.com/blakestone-x/math/blob/918127263159f2ff0aa3c0668f2f4617820120cb/Mathematical-Audits/2026-12-28/conformal/extrema.md), original [Angelopoulos et al., Conformal Risk Control](https://arxiv.org/abs/2208.02814v4) and [independent-block computational theorem](../Stone-ConformalRisk-IndependentBlocks-ExactEndpoint-And-ComputableMinimax-20261229/README.md). Two separate hard internal audits of both substantive results and initial hold correction. Indexed priority provisional; no external peer review. Existing audit files unchanged.

[Six-page proof](manuscript.pdf) · [TeX source](manuscript.tex).


**Sharp N=3 optimizer transition:** [Two-layer optimizer is optimal iff p≤d](../Stone-ConformalRisk-IIDBernoulliStarts-N3-SharpOptimizerTransition-20261229/README.md), with strict explicit perturbation above. General actual maximum there remains computationally characterized.

**Lean verification:** [19 proof modules and standalone importer, dual fresh pinned replays](lean/README.md), actual deterministic threshold/subset inequality, iid finite and product-law upper, explicit uniform iid two-layer attainment and N=3 finite-pattern derivative. 121 declarations, standard axioms only. General continuous-process measurability, smooth approximation, p>d perturbation-law integration and all-threshold finite algebraic optimization remain prose.
