# Cold audit: Ahn–Özgür–Pilanci classifier counts

**Mathematical disposition: PASS.** Exact candidate 13290 bytes SHA 3a7ac6a6f36f1c892875a57ec87655cd5292570a8d71343f16e98f213da28595.

Primary source arXiv:2005.10848 §II-B, Eq. (1), p.5 confirms known-class exact output and unfamiliar uniform noise. Outputs conditionally independent given true class; footnote 1 explicitly defines distinct classifiers by distinct class subsets. Uniform prior and fixed average-error threshold stated. After Theorem 3 p.11 explicitly poses elimination of the log K factor. Candidate correctly distinguishes deterministic existence from independent random sampling.

Independent proof check: pair-cover necessity follows constructing identical transcripts for an uncovered pair; sufficiency by ruling out all false survivors with a shared expert. Group partition q=floor(R/2), h=ceil(K/q), h≥2; all pairs of groups cover every internal and cross pair. Padding and deduplication preserve coverage and distinctness. q≥R/3, h≤4K/R, so upper≤8(K/R)^2 and counting lower≥(K/R)^2. R=K handled.

Balanced design: among selected edges containing i not j vs j not i, difference d_i−d_j positive ensures one swap image absent by injectivity; swap decreases sum of squared degrees by ≥2. Finite integer potential gives constructive polynomial algorithm in output size. Minimum degree floor(mR/K), m=ceil(Kt/R) feasible iff t≤C(K−1,R−1), including R=K; otherwise pair cover uses ≤C(K,R)<prospective m. 

Given true z and false x, shared edge excludes x deterministically; absent shared edge every selected edge containing x has independent uniform noise, giving exact R^{−d_x}. Union bound yields ≤ε individually. Thus no ML or independence across survivor events required. Fano lower follows independent entropy and uniform prior, source Thm4; denominator log R≥log2; uniform order asymptotic for fixed ε follows ceiling bound. All claims valid with no assumptions about classification fit, real data or corrupted known-class labels.

Prior credit correctly distinguishes classical pair-cover method and Baranyai almost regular decomposition from source-specific application. No priority claim or external review.
