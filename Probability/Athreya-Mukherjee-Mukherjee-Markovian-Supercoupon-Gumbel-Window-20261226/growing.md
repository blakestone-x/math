# Markovian supercoupon collector with growing subset sizes: uniform spectral window and sharp normalization obstruction

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [growing-prior-audit.md](growing-prior-audit.md). Frozen pre-status SHA-256 7a97cac96861064b8e8724401b1e1c4b2be1f20d1c484a24decc4e665dc048c3. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Companion candidate, 26 December 2026. Same program as fixed-r,s exact12652B SHA479d9aca422aa1e81daa6e2f9f721975f96fa6775a98575d63187b0d68e10d5a. Primary Athreya–Mukherjee–Mukherjee arXiv:2304.01145 Conj2.4; their fixed-r=s mean and independent-draw Gumbel prior credited; exact fixed-r,s full mean asymptotic already proved in Lean by @alireza-karimi Dec2, PR172158, https://lefttosolve.com/p/arxiv-2304.01145. No original solve claim. This companion proves growing-size sufficient regime with uniform gap/flux error, plus demonstrates the actual necessity of a normalization restriction on the s=1 slice. Conventional new topic searches found original or fixed-size prior, no matching growing all-s dependent critical law; priority provisional.

## 1. Theorem

For every n let 1≤s=s_n≤r=r_n<n, M=binom(n,s), L=log M, a=r/n, p=binom(r,s)/M, β=(s/r)p. The actual non-lazy replacement walk on r-subsets observes all s-subsets each round, W_t number missed after t rounds, T full coverage round. Assume
\[
 aL\longrightarrow0.                                                       \tag{1}
\]
Then for βt−L→c real,
\[
 W_t\Rightarrow{\rm Poisson}(e^{-c}),\qquad \beta T-L\Rightarrow {\rm Gumbel},
 \qquad ET\sim L/\beta .
\]
The W_t,T laws are same for any initialization by transitivity as in parent. Furthermore for fixed m>0, if the stronger explicit condition
\[
 a L^{m+1}\to0,                                                              \tag{2}
\]
holds, convergence occurs in mth absolute moment (and signed integer moment when m integer). In particular ET=β^(-1)(L+γ_E+o(1)) under aL²→0, and Var(T)~β^(-2)π²/6 under aL³→0. No general second-order moments claimed under (1) alone. For s fixed, (1) permits r=o(n/log n); when s grows, aL rather than an arbitrary fixed dimension is the precise sufficient condition proved here.

At s=1 there is also an exact complete range statement with r arbitrary below n. Write N=n−r. Then T is distributed as one plus the classical N-type coupon collector time. Thus when N→∞,
\[
 ET=1+N H_N,\qquad (T-1)/N-\log N\Rightarrow {\rm Gumbel}.
\]
Indeed equality in law holds for every n,r, N≥1, and Var(T)=N² Σ_{j=1}^N j^(-2)−N H_N. Consequently if s=1, a→0 and a log n→ℓ∈[0,∞), then βT−log M⇒Gumbel−ℓ. If a→0 and a log n→∞, it tends to −∞ in probability. This demonstrates sharpness of restriction (1) for the original uncorrected centering uniformly over all s including one, not an optimality claim for each larger s. No literal fixed-size source contradiction.

## 2. Uniform flux estimates

Condition (1) entails a→0: M≥n for 1≤s≤r<n so L≥log n. Eventually r<n/2 and the Johnson spectrum in the parent is applicable. Its largest nonconstant eigenvalue is ≤1−1/r, all eigenvalues ≥−1/(n−r). Unlike fixed r, the upper spectral gap is not treated as a constant.

Fix h distinct target s-sets U_j, h not growing. Use their union of stars A, complement B and uniform π. The measure of a single star is p=∏_{j=0}^{s−1}(r−j)/(n−j)≤a^s. For two distinct s-sets their union contains a new specified element beyond one of them. Given containment of the first, probability of containing this additional element is (r−s)/(n−s)≤a (when r=s, zero). Hence intersection measure≤pa. Bonferroni and union bound give
\[
 \pi(A)=hp+O_h(pa), \quad \pi(\text{multiple-star states})=O_h(pa).
\]
For x∈B, to enter any star it must currently be missing exactly one of its target points and that missing point must be inserted. Consequently sup_{x∈B} P(x,A)≤h/(n−r).

The stationary flux F between A,B is estimated with a crucial refinement for growing s,r. At any x∈A choose one contained star; leaving A requires leaving that star, which has probability exactly s/r. Thus P(x,B)≤s/r even at multiple-star states. At a state containing exactly one target, the single-star exit probability s/r can fail to be an exit of A only by simultaneously entering a different target star, probability ≤h/(n−r) from the necessary insertion of a missing point. Therefore summing over states with exactly one star yields
\[
 \frac{s}{r}\,[hp-O_h(pa)]-\frac{h}{n-r}\,hp
 \ \le F\le\frac{s}{r}\,\pi(A).
\]
The second loss relative to hβ is O_h(r/[s(n−r)])=O_h(a), since s≥1 and a→0. Multiple-star loss also O_h(a) relative. Reversibility therefore gives, uniformly with absolute h-dependent constants,
\[
 F=h\beta(1+O_h(a)),\quad \pi(B)=1-O_h(p),\quad p\le a^s\le a .
                                                                            \tag{3}
\]
This avoids an incorrect multiple-star error O(pa) lacking the s/r factor.

## 3. Uniform killed principal deficit

Use exact compression K=P restricted to B and Rayleigh vector v=1_B/√π(B) as parent. Its quotient q=1−F/π(B). The gap between q and the second eigenvalue is at least 1/r−F/π(B). This is ≥1/(2r) eventually: indeed rF/π(B)=O_h(s p), and s p≤s a^s≤a/(1−a)^2=O(a). This also covers r=s and s=1.

As in parent, residual variance is at most R≤[h/(n−r)] F/π(B)=O_h(β/n). Temple inequality θ−q≤R/(q−θ_2) therefore gives correction O_h(rβ/n)=O_h(aβ). In particular top eigenvalue θ is simple, positive, and
\[
 1-\theta=h\beta(1+O_h(a)),\qquad
 \log\theta=-h\beta(1+O_h(a)),                                                \tag{4}
\]
where β≤p≤a was used in the log expansion.

The squared projection of v onto secondary eigenvectors is ≤R/(q−θ_2)^2=O_h(r²β/n)=O_h(a s p)=O_h(a²). This is small uniformly even if r grows; no fixed lower bound on gap used. Every secondary eigenvalue has absolute value ≤max(1−1/r,1/(n−r))<θ eventually, by min-max interlacing, q−θ_2>0, and the lower eigenvalue bound. Consequently, for every t≥1 (including short times),
\[
 \Pr_\pi(\text{all h targets missed through round }t)
 =(1+O_h(a))\theta^{t-1}
 =(1+O_h(a))\exp[-h\beta(t-1)(1+O_h(a))].                                    \tag{5}
\]
Proof is the stationary quadratic form ⟨1_B,K^(t−1)1_B⟩; principal squared weight π(B)(1−O_h(a²)); secondary absolute contribution ≤O_h(a²) θ^(t−1), even if eigenvalues negative. Every constant in (3)–(5) is uniform in r,s,n as a→0, for fixed h. The exact source walk is non-lazy; no artificial holding probability inserted.

## 4. Critical window and growing-size moments

Under (1), rate error O_h(a) times β(t−1)~L tends to zero, so (5) is (1+o(1))M^(−h)e^(−hc) for βt−L→c. Since M≥n→∞, factorial moments of W_t converge to those of Poisson(e^(−c)). The stationary distribution is only needed for the specified targets; W_t,T law from any other initial state identical by global permutation symmetry. Integer order rounding negligible since β≤a→0. These prove window and Gumbel.

For x≥0, union bound and h=1 formula (5) give, with t=floor((L+x)/β),
\[
 \Pr(\beta T-L>x)\le C\exp(Ca L)\exp[-(1-Ca)x]\le C'e^{-x/2}.
\]
Uniform for all x≥0 once (1) holds. The normalized variable βT/L tends to1 in probability by Gumbel convergence and L→∞. Its nonnegative right tail beyond1 is bounded by the preceding inequality at x=L u, so it is uniformly integrable; negative side bounded between0 and1. This proves the first-order mean under (1).

For x≥0 with t=floor((L−x)/β)≥1, the uniform h=1,2 survival formulas (5) give multiplicative error 1+O(aL) against e^(−hβ(t−1)). Therefore E W_t≥C^(-1)e^x, and E(W_t)_2≤(E W_t)^2(1+C aL). By the second-moment bound,
\[
 \Pr(\beta T-L\le-x)\le C e^{-x}+C aL \qquad(0\le x\le L).
\]
If t<1 the event is impossible. For m>0 the constant-error contribution to the centered negative tail integral against m x^(m−1) up to L is O(a L^(m+1)), vanishing under (2); right tail uniformly exponential. Truncated moment boundary terms handled by the same bound (at fixed cutoff and n→∞ before cutoff→∞). Thus all asserted moment convergences are rigorous under the indicated respective conditions. No claim that these stronger sufficient moment conditions are necessary.

## 5. Exact slice s=1 and normalization obstruction

At the first round r distinct individual coupons have been observed. Whenever m unseen coupons remain, all lie outside the current r-subset, so the next step inserts an unseen coupon with probability m/(n−r), independent of the full past in this conditional-probability sense. Such a step decreases m by exactly1. Until it occurs, m is unchanged and the same probability applies each trial; hence conditional first successful waiting time is geometric on {1,2,...} with parameter m/N, N=n−r, regardless of the history at the stage start. By conditional multiplication of the distributions at successive stopping times, these stage waiting times are independent. The sum for m=N,...,1 is exactly the classical N-coupon collector time, with first round counted separately. This proves exact distribution and the standard geometric mean/variance formulas. The familiar N-coupon collector Gumbel follows, for example, from factorial moments of missing labels: fixed h survival=(1−h/N)^t at t=N(log N+c), giving hth factorial moment→e^(−hc). No new novelty claim for that elementary classical identity.

For s=1, M=n and β=1/n. Let G_N=(T−1)/N−log N; when N→∞, G_N⇒Gumbel. Exact rearrangement yields
\[
 \beta T-\log M =
 1/n-a\log n+(1-a)\log(1-a)+(1-a)G_N .
\]
If a→0 and a log n→ℓ finite, the limit is Gumbel−ℓ; if a log n→∞ while a→0, diverges to −∞ in probability. Thus the all-s assertion with original center and scale cannot hold for all a→0 without a further condition; (1) is sharp on s=1 for an unshifted standard Gumbel law. If a→a_0∈(0,1), first-order ET~(1−a_0)n log n rather than n log n, so unrestricted growing-r extrapolation of the fixed-size conjecture is false. This is only a warning about an extrapolation, not a disproof of the actual fixed-size audited statement.

## Attribution and limits

Same prior-aware program; no extra named conjecture solved. Sufficient growing-range law and exact slice distinction are additions, with source fixed-size results and prior fixed-r,s Lean proof explicitly credited. No near-complete regime beyond exact s=1; no growing h in the missed-list comparison; no claim of optimal rates or moment regime for s≥2. Candidate pending independent audits.
