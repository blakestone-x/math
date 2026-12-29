# Verification and priority

Two independent reviewers reconstructed the pair overlap geometry, Chen–Stein dependence neighborhoods, half-tilt joint rate, all admissible k→0 or k/n interior cases, fixed-width bad-vertex clustering, occupancy corrections including width one, growing-width conditional anti-clustering, and multi-level marked convergence. The proof intentionally separates individual-pair counts from vertex clusters, and does not infer convergence of pair factorial moments from high-probability equality.

Exact supplementary tests: 56,131 relative-pair neighborhood checks; 6,480 shared-block joint probabilities; 488 shared-one probabilities; 19,440 rational half-tilt checks; 1,143 cross-level multinomial checks; 1,988,848 occupancy checks; 1,443,575 intersection cases; 1,496 singleton cases; 83 level-one inclusion-exclusion checks; 90 exact covariance checks; 522 growing-width conditional occupancy bounds over 438,635 actual uniform selections; 90 exact size-biased cluster identities. Other independent implementations included 540,316 ordered overlap cases and 2,502,500 local checks over 625,625 omitted-set collections. No discrepancies. Reproduction algorithm in manuscript Section 8: integer incidence sets, direct binomial/falling-factorial ratios, enumerated distinct omitted sets; computations supplement analytical proofs.

## Dated literature gate

Before research and immediately before release: September 30–December 29, 2026 primary literature and proof registries plus older related work, current canonical catalog/main/commit history, alternatives including Kneser/star degree/near-star/critical window/hitting time/Poisson/Gumbel/marked point process/fixed width/clustering. The final root search was repeated December 29.

- [Bollobás, Narayanan, Raigorodskii, 2014 manuscript, Section 5](https://arxiv.org/pdf/1408.1288): explicit question about the precise critical-window size; published 2016. The answer here uses later structural theorems.
- [Balogh, Krueger and Luo, v3 June 6, 2022](https://arxiv.org/abs/2105.02985v3): sharp threshold and balanced hitting-time identities, sparse and near-balanced boundary antecedents. Width-one threshold 3/4 is prior; our contribution is finer scaling/limit law.
- [Jiabao Yang, December 1, 2026 v1, Theorems 1.5/1.6 and Corollary 1.1](https://arxiv.org/html/2612.01800v1): completes prior global structural hitting-time conjecture; higher-level non-star maximum known at the hitting instant only for stated linear intermediate k and levels. We do not re-prove or generalize that assertion.
- Arratia–Goldstein–Gordon 1989 and Barbour–Holst–Janson 1992: classical Poisson approximation; standard Chernoff estimates and occupancy arguments credited.

No exact same all-width fixed-level distributional statement or joint marked law was found in accessible sources. This is not priority certification.

## Build

`pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice. 12-page PDF compiled, all pages visually inspected, no undefined citations or overfull warnings; Git blob `c32b2c8f80be242f63d7ae2402a6f898efc350ef`.
