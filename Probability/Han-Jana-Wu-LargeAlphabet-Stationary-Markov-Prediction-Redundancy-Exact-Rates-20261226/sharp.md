# Sharp leading constants in the very-large-alphabet Markov regime

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical and primary-source checks: [sharp-prior-audit.md](sharp-prior-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 cce7e8a95f2a6f0cad6501d5c8575e9909573abc54d86a786240b0c56b646565. Historical candidate wording below describes pre-audit state; internal audit complete. Novelty and external review remain provisional. See [priority review](priority-screen.md).

Candidate addendum, 26 December 2026, to the exact Han–Jana–Wu §6 large-alphabet manuscript (21051B SHA256 9efb71f15123cd49d64c743d13aa1d407e01925548b5caff1fad788b45c666e5). Primary source arXiv:2106.13947v2 §6 asks rates up to multiplicative constants; the main manuscript proves those and stronger constant-gap lower bounds. This addendum sharpens the unrestricted and symmetric large-alphabet leading coefficient by tuning the same random-matching/permutation prior. No new named-conjecture count, no new small-alphabet claim, prior attribution same main.

**Theorem.** Fix m≥1. Along arbitrary sequences n→∞ and k^{m+1}/n→∞, define
 r_n=k^{m+1}/n, L_n=log(min{k,r_n}).
For stationary Markov prediction of order at most m and trajectory KL redundancy in the main manuscript's notation,
 R^{(m)}_{k,n}∼L_n,  Red^{(m)}_{k,n}∼n L_n.                (1)
When m=1, both asymptotic identities also hold with model class restricted to strictly positive symmetric kernels (uniform stationary initial distribution). The sharp leading coefficient is 1 in natural-log units. These statements concern unrestricted gap (the lower family gap may tend to zero); the earlier constant-gap lower bounds only claim order, not this coefficient.

Proof. Because r_n→∞, k→∞ and L_n→∞. Choose C_n=e^{√L_n}, ε_n=C_n^{-1/(2m)}, and number of independent random layers
 d_n=ceil(C_n(1+n/k^m)).
Use the exact lower construction in the main manuscript: for m=1 independent random perfect/near-perfect involution layers on k symbols, for m≥2 independent random permutations at each (m−1)-suffix. Replace deterministic teleport probability 1/2 by ε_n; otherwise choose layer uniformly. Still strictly positive and uniform stationary, symmetric for m=1.

At m=1 mean-zero operator norm ≤1−ε_n, so conditional return probability bounds are k^-1+(1−ε_n)^lag, whose correction sum over lags≥0 is 1/ε_n=√C_n. At m≥2 the context chain's all-teleport event over m steps has probability ε_n^m, so Doeblin return bound on full context and suffix is respective uniform base k^-m or k^{-(m−1)} plus (1−ε_n^m)^{floor(lag/m)}; summed correction over nonnegative lags is m ε_n^-m=m√C_n. Thus for every observed prefix ending at time s∈[m,n], probability a randomly chosen layer already revealed at current input (m≥2) or current vertex (m=1) is bounded by
 [C_m(n/k^m+√C_n)]/d_n = O_m(C_n^-1/2).
Here first-order count of both endpoints contributes only factor2 as in main. The expectation of past uses of a chosen layer in current suffix (globally for first order) is at most [n/k^{m−1}+C_m√C_n]/d_n. Markov threshold k/2 in permutation case, k/4 in involution case, gives exhaustion chance O_m(C_n^-1/2). These bounds are uniform over prefixes because n is fixed maximal horizon. Conditional on exploration transcript posterior completions are still uniform: tag probabilities may depend on n but not θ. Thus expected fraction g_s/d_n of good unrevealed layers is 1−o(1), each unknown destination uniform among ≥k/3 vertices. Its mixture mass is ω_s=(1−ε_n)g_s/d_n, so Eω_s=1−o(1).

Apply main manuscript mixture KL inequality and conditional entropy bound (3),(4), now with this weight:
 E D(Pθ(·|C_s)||Q) ≥ Eω_s log(k/(3d_n))−log2,
for any predictor, even with prior-layer oracle. Since
 log(k/(3d_n))=log k−log(1+n/k^m)−log C_n+O(1)
              =L_n−√L_n+O(1)∼L_n,
lower bound is (1−o(1))L_n, uniformly over s∈[m,n]. Choosing s=n gives prediction lower. For redundancy use same horizon prior, information chain rule over s=m,...,n−1; initial context independent of θ, each conditional mutual information the Bayes predictive risk without oracle, hence ≥(1−o(1))L_n. With n−m∼n, gives Red≥(1−o(1))nL_n. Applies to symmetric family when m=1.

Upper bound by uniform prediction/code gives R≤log k and Red≤n log k, and by the main exact pointwise add-one code bound (2) with D=k^m(k−1), u=n−m,
 Red≤m log k+D log(1+u/D)+u log(1+D/u).
Since D/u=(1+o(1))r_n as k,n→∞, first entropy term≤u and second equals (1+o(1))n log r_n. Initial m log k is negligible on the scale n L_n: if r_n≥√k then L_n≥(1/2)log k; otherwise n=k^{m+1}/r_n>k^{m+1/2} and L_n→∞. Thus if L_n=log r_n use that code bound, else uniform-code bound, yielding Red≤(1+o(1))n L_n. For prediction, source's stationary Cesàro reduction as in main with coding length n+1 gives upper bound pointwise redundancy at n+1 divided by n−m+1. Its leading log r_n unchanged since replacing n by n+1 has asymptotically unit ratio. Together with uniform prediction cap yields R≤(1+o(1))L_n. All claims follow. ∎

Discussion. For k≤n^{1/m}, the cutoff min{k,r_n}=r_n up to threshold, and exact leading log(k^{m+1}/n) holds. For k≫n^{1/m}, the natural uniform-predictor log k cap becomes leading. At first order the source conjecture Θ(log(k²/n)) is consistent with this sharper cap up to factor2, but the leading constant distinguishes regimes. No claim of exact second-order additive constants, variable-memory m, nonstationary models, or fixed prescribed spectral gap sharp coefficient. Prior small-state theorems remain essential for the rest of the full rate.