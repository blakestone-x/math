# Exact near-critical robust biclique detection: one-dimensional transport reduction and fixed-side Gaussian window

27 December 2026. Candidate structural companion to the gap/biclique phase theorem and exact finite stochastic-order characterization. Same source research program; no separate named open-problem count, no new null Gumbel theorem. Requires independent review.

## 1. Setup and theorem

Use the exact deletion-adversary model of Elimelech–Huleihel, arXiv:2508.02158v2 §2 Eqs(1)–(6), IEEE Transactions on Information Theory72(9) (2026)6976–6992, DOI10.1109/TIT.2026.3705301. Under H0, G(n,q) then arbitrary edge deletions; under H1, uniform labeled K_{d,b}, each cross-edge independently retained with probability p>q, background Bernoulli(q), adversary may delete only non-planted edges. p,q fixed in (0,1). Risk is worst-case sum of errors. The previous companion proves a sharp multiplicative boundary for d=d_n=o(log n), b=b_n≥1, d+b≤n, where
$$
 \Theta_n=\frac{b p^d}{(n-d)q^d}.
$$
Strict liminf greater than1 gives R*→0, strict limsup less than1 gives R*→1. This note treats **all sequences Θ_n→1** and gives an explicit critical window for every fixed d. No assumption of independence of all host common-neighbor counts.

Let
$$
 M_n=\max_{S\subset[n],\,|S|=d} C_G(S),\quad G\sim G(n,q),
 \qquad Y_n\sim\operatorname{Bin}(b,p^d),
$$
where C_G(S) is the number of vertices outside S adjacent to all of S. The random variable Y_n is the all-ones incidence count of protected planted leaves toward its d-side. Define scalar ordered-coupling mass
$$
 \tau_n=\max_{\text{couplings of }Y_n,M_n}\Pr(Y_n\le M_n).
$$
Under Θ_n→1 and d=o(log n),
$$
 R^*=\tau_n+o(1)
 =\min_{t\in\mathbb Z}\bigl[\Pr(Y_n<t)+\Pr(M_n\ge t)\bigr]+o(1).
                                                                  \tag{1}
$$
In particular one-dimensional threshold scans are asymptotically minimax in the entire near-critical regime, and exact scalar computation of the remaining null maximum law suffices. No explicit universal varying-d limit for M_n is asserted.

For d fixed, put
$$
 c_n=n q^d+\sqrt{2d n q^d(1-q^d)\log n},\qquad
 s_n=\sqrt{n q^d(1-p^d)}.
$$
If
$$
 \frac{b p^d-c_n}{s_n}\to a\in\mathbb R,
$$
then
$$
 \boxed{R^*\longrightarrow \Phi(-a)}.                         \tag{2}
$$
If the ratio tends to ±∞ while Θ_n→1, the same formula with Φ(∓∞)=0 or1 holds. The asymptotic center is at b=c_n/p^d, width s_n/p^d, not the smaller null extreme-value window. The null Gumbel law is an explicit prior, Rodionov–Zhukovskii (below); the new application is the robust minimax reduction yielding the Gaussian risk window.

## 2. Upper bound and scalar duality

For any integer t use the monotone common-neighbor threshold test rejecting iff observed M≥t. Null adversarial rejection probability≤Pr(M_n≥t). Alternative under every permitted deletion has at least Y_n common neighbors for the true planted d-side, so worst-case acceptance≤Pr(Y_n<t). Thus
$$
 R^*\le \min_t[\Pr(M_n\ge t)+\Pr(Y_n<t)].                       \tag{3}
$$
For finitely supported integer-valued scalar laws the quantitative Strassen/max-flow characterization says
$$
 \max_\pi \Pr(Y\le M)
 =1-\max_{U\text{ increasing}}[\Pr(Y\in U)-\Pr(M\in U)].
$$
Every nontrivial increasing set of integers restricted to the finite joint support is a threshold {t,t+1,...}; empty/whole yield zero discrepancy and can also be thresholds outside support. This gives the second expression for τ_n in (1). The proof is the finite order-flow duality in our previous companion; this is classical partial stochastic dominance (Kamihigashi–Stachurski 2020), not a new transport inequality.

## 3. Uniform spare capacity for all non-full patterns

The crucial distinction is that when Θ_n→1, only the all-ones incidence pattern can be tight. Let Q=Bernoulli(q)^{⊗d}, P=Bernoulli(p)^{⊗d}, N=n-d. For any pattern σ≠1^d,
$$
 \frac{bP(\sigma)}{NQ(\sigma)}
 =\Theta_n\left(\frac{q(1-p)}{p(1-q)}\right)^{d-|\sigma|}
 \le 1-\varepsilon                                             \tag{4}
$$
for some fixed ε>0 eventually, since the ratio in parentheses is strictly less than1 and d−|σ|≥1. The means x_σ=NQ(σ) all satisfy x_σ≥N min(q,1−q)^d=n^{1-o(1)}.

For **every** d-set of host centers in G(n,q), ordered by increasing label, let X_{S,σ} count noncenter vertices having incidence pattern exactly σ toward S. For each fixed S and σ this is Bin(N,Q(σ)), independent over candidate leaf vertices, irrespective of cross-dependence across S. The union bound and binomial lower-tail estimate give
$$
 \Pr\{\exists S,\sigma:\ X_{S,\sigma}<(1-\varepsilon/3)x_\sigma\}
 \le n^d\,2^d\exp(-\varepsilon^2\min_\sigma x_\sigma/18)=o(1),
                                                                  \tag{5}
$$
because log prefactor O(d log n)=O(log²n), while min mean n^{1-o(1)}. We may omit the all-ones pattern from (5), although the same estimate is valid. This uniform event allows choosing the maximizing S after seeing the entire host with no conditional-independence assumption.

Independently of how their joint coupling with the host will later be chosen, consider a marginal desired array of b iid incidence vectors with law P. Let Z_σ be their counts. Each non-full σ has mean≤(1−ε)x_σ by (4). A binomial mgf bound as in the strict subcritical phase gives
$$
 \Pr\{\exists \sigma\ne1^d:\ Z_\sigma>(1-2\varepsilon/3)x_\sigma\}
 \le 2^d e^{-c_\varepsilon\min x_\sigma}=o(1).                 \tag{6}
$$
No lower bound on the means of Z_σ is needed. Both (5) and (6) use only the separate marginals, so remain valid under every coupling.

## 4. Achieve the exact scalar coupling asymptotically

Choose a scalar coupling of Y_n and M_n maximizing Pr(Y_n≤M_n); it exists by finiteness. Generate jointly a null host G and a scalar Y as follows. Draw (Y,M) from the optimal scalar coupling, then draw G from its actual conditional G(n,q) law given M_n=M. Its marginal is exactly G(n,q) and its actual maximum equals M almost surely. Then generate the b desired ordered leaf incidence vectors from the conditional iid P array law given Z_{1^d}=Y. This conditional law exists on the support of the binomial Y. Because Y's marginal is the correct Bin(b,p^d), the full desired array marginal is exactly iid P. No claim it is independent of the chosen host.

Choose a d-set S attaining M in G (deterministic tie breaking and increasing-label order). If Y≤M, host supply of the all-ones pattern at S is sufficient. On the simultaneous good events of (5)–(6), all its non-full pattern supplies also dominate the desired counts, with fixed slack. Thus with probability at least τ_n−o(1) an injection of desired ordered leaves to distinct noncenters exists with exact matching incidence patterns. On this success event choose any such injection; on failure choose an arbitrary injection, which exists since b+d≤n. Form H only from the prescribed cross-edges on these assigned labels, no other edges. Form admissible null output O=H on success and empty graph on failure. Always O≤G.

Relabel the entire coupled triple (G,H,O) by an independent uniform permutation of [n]. The relabeled host has the correct G(n,q) law, with O a valid randomized null deletion output conditional on it. Conditional on all original host and desired arrays and the actual selected center/leaf label injection, the random permutation puts these ordered roles at uniform distinct labels with distribution independent of those arrays. Hence the relabeled H is **exactly** a uniform planted biclique with its independently p-thinned protected edges and no background, the output of the allowed alternative adversary deleting all background. This holds unconditionally on success and failure, so no selection bias of thinned patterns or center choices occurs.

The coupled admissible outputs agree with probability at least τ_n−o(1); their TV distance is at most 1−τ_n+o(1). Therefore every test has worst-case error sum at least τ_n−o(1). Combining with (3) proves (1). No stronger restriction of the adversary than the source and no assumption of optimal independent coupling was used.

## 5. Fixed d: prior host Gumbel and actual Gaussian minimax window

Igor V. Rodionov and Maksim Zhukovskii, *The distribution of the maximum number of common neighbors in the random graph*, European J. Combinatorics (2023), arXiv:1804.04430 Theorem1, pp3–4, https://arxiv.org/pdf/1804.04430, proves for fixed positive integer d, fixed q∈(0,1),
$$
 \frac{M_n-a_n}{\sigma_n}\Rightarrow \mathcal G,
$$
standard Gumbel, where
$$
 a_n=n q^d+\sqrt{2d n q^d(1-q^d)\log n}
 \left(1-\frac{\log(d!)}{2d\log n}
          -\frac{\log(4\pi d\log n)}{4d\log n}\right),
 \quad
 \sigma_n=\sqrt{\frac{nq^d(1-q^d)}{2d\log n}} .
$$
This is the actual common-neighbor maximum, including the dependence across overlapping center sets; their theorem's p^d≫(log n)^3/n and 1−p≫sqrt(loglog n/log n) hypotheses both hold for our fixed q (their p). It includes d=1 as the classical maximum-degree case of Bollobás. In particular a_n−c_n=O(√n loglog n/√log n)=o(√n), σ_n=o(√n), and therefore
$$
 (M_n-c_n)/s_n\to0\text{ in probability}.                       \tag{7}
$$

Assume first (b p^d−c_n)/s_n→a finite. Then b p^d/(nq^d)→1, so Θ_n→1 automatically and (1) applies. The binomial mean/variance of Y_n are m_n=b p^d and b p^d(1-p^d)∼s_n². Because b grows linearly and p^d is fixed in (0,1), the central limit theorem gives
$$
 (Y_n-c_n)/s_n\Rightarrow N(a,1).                               \tag{8}
$$
For every fixed ε>0, take integer t=ceil(c_n+ε s_n). Equations (7)–(8) bound the limsup of the threshold risk in (1) by Φ(ε−a). Conversely any threshold t≤c_n−ε s_n has Pr(M_n≥t)≥1−o(1) uniformly over such t; any threshold t>c_n−ε s_n has Pr(Y_n<t)≥Pr(Y_n<c_n−ε s_n)→Φ(−ε−a). Therefore the liminf of the minimum threshold expression is at least Φ(−ε−a). Let ε→0. This yields R*→Φ(−a). The same argument for a=±∞ while Θ_n→1 uses bounded variance ratio and Chebyshev, so the binomial tails tend to their indicated zero/one limits. No convergence of the null maximum's mean or moments is required.

The threshold c_n itself is not claimed to give vanishing null risk, since null extreme fluctuations have a smaller scale and a second-order shift. A threshold c_n+o(s_n) that is still above the null maximum with high probability, e.g. c_n+√n/(log n)^{1/4}, suffices by (7) strengthened from the cited Gumbel theorem (this offset dominates the o(√n) center correction and scale). This illustrates how to attain the limiting risk. The critical window is Gaussian even though the null scan has a genuine Gumbel fluctuation at a smaller scale. We make no new claim for Gumbel behavior at varying d.

## 6. Prior and limits

The two preceding exact companions provide strict phase and general finite minimax/partial stochastic dominance, both credited. The present connection uses the exact Rodionov–Zhukovskii null theorem, not a new proof thereof. Classical binomial CLT and order transport are not novel. The source p16 Example3 robust SDP criterion, and Rotenberg–Huleihel–Shayevitz 2024 vanilla biclique detection, do not give this deletion-minimax Gaussian critical law. Targeted conventional searches located those prior works and the null common-neighbor theorem; no identical robust critical-coupling statement surfaced. Historical priority remains provisional. The theorem does not claim polynomial-time complexity for d growing, exact recovery, adaptive/sparse probabilities, all d comparable to log n, or a numeric universal limit without specifying the planted center scaling. No publication or external acceptance.