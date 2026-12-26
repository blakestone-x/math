# Polynomial-factor sharp degree and expansion scale below and at the half-density transition

26 December 2026 UTC. Supporting strengthening of frozen minimum-degree source SHA fb394451b0e5865e06b28058b5d41be822ba83f5a4bb296cd3a37ea8a20c5b06 and frozen expansion source SHA 8a9db4d6567689a788f93ebfcf9db697cbebf6993c323d58c7dc927157f08cb1; see direct pure-path addendum SHA ac429ef2e14beb2ef119120e8d5aa0a3ffe5729ef3a911821dcf807cb2de94ba. Exact identities and proof mechanisms there are unchanged; only quantitative distance choice and average-degree summation sharpened. This is a stronger quantitative scope, not a separate independent discovery count. Independent mathematical audits passed on the 6,175-byte frozen original (SHA 682dbc3ed5597c2e807b01f7d3d185629abeee21aa232f581c94776fb2d87a89); see polynomial-factor-formal-audit.md and expansion-prior-audit.md. Publication priority remains provisional; fixed p<1/2 explicitly credited as a prior corollary.

## Statement

In either regime p_n→1/2 or fixed p_n=p∈(0,1/2), choose η>0 with p_n∈[η,1−η] eventually. There is C=C(η) independent of n, such that with probability tending one, on X_n=0 (no fully retained closed radius-one ball),
  n^(log_2 log n−C) ≤ h(G_n) ≤ δ(G_n) ≤ average_degree(G_n) ≤ n^(log_2 log n+C).
For fixed p<1/2 the event X_n=0 holds w.h.p., so the displayed holds w.h.p. unconditionally. For p_n→1/2 it holds in the simultaneous high-probability implication sense; whenever P(X_n=0) bounded below it holds conditionally w.h.p. The full-star branch remains h(G_n)∼δ(G_n)=n. Thus in no-full-star constant-density regime expansion and minimum/average degree are within polynomial factors in cube dimension, a refinement of exact leading log law. Does not assert average/current degree within polynomial of minimum in full-star branch (in fact average can be superpolynomial), nor max degree or mixing bound. Does not cover p_n→0.

## 1. Improved lower distance choice

Fix a sufficiently large finite integer C_0=C_0(η), to be chosen. Let D0=floor(log_2 log n), r=D0−C_0 for the exposed-edge degree construction, and d the largest odd integer ≤D0−C_0 for the pure-path expansion construction. Both tend to infinity, O(log log n), with r,d=log_2 log n−O(C_0+1). Put B=−log η>0. Since p_n,1−p_n∈[η,1−η], for all large n
  q=p_n(1−p_n)^(2^d−2) ≥ η·exp(−B 2^d) ≥ η n^(−B2^−C_0),
and similarly p_n(1−p_n)^(2^r−r−2)≥η n^(−B2^−C_0).
Choose C_0 such that B2^−C_0<1/200, and then for sufficiently large n absorb prefactor η into n^−1/200, obtaining both lower bounds ≥n^−a with a=1/100. Any fixed c^d or c^r is n^−o(1). Also, for any fixed κ>0 and k=r or d,
  binom(κ n,k) ≥ ((κ n−k+1)/k)^k ≥ n^(log_2 log n−C_0−3)
for all sufficiently large n, with integer floors as needed; since k(log k+|logκ|)=o(log n), the k!/constant factors cost n^o(1) and flooring/oddness lose at most two. Constants C_0 can grow with η, but not with n.

For minimum degree, retain the same simultaneous good-direction event in companion §2; for fixed p<1/2 the good constant c may depend on p, which affects only n^o(1) factors (eventual n threshold may depend on p). The conditional target count Y of companion §3 now has mean μ≥binom(c n,r)n^−a≥n^(log_2 log n−O(C_0)) uniformly. Its squared-bounded-difference sum ratio unchanged, giving μ²/D_influence≥n^(2−2a−o(1)), since L≥cn, r=O(log log n). Thus failure exp(−n^(2−2a−o(1))) remains far below 2^−n; union over all cube centers valid. Every sampled non-full-star vertex has degree ≥μ/2≥n^(log_2 log n−O_η(1)) w.h.p.

For expansion, pure path count source Guo–Tomon Lemma3.3 directly applies: q≥n^−a≥n^−.1, (α/8)^d=n^−o(1)≥n^−.1. Alternatively in direct pure-path addendum μ²/Δ²≥n^(2−14a−o(1))≫n, still gives uniform union over N² pairs. Let D=binom(n,d), L=c^d q^7 D², b=L/D. Now b/D≥n^(−7a−o(1)); exclusion of at most 3d²D/n candidate supports and constant K remains o(b), so all sequential shift choices and flow estimates in expansion manuscript are unchanged. Congestion bound
  C_flow ≤ O(N/b + 3^(6d) c^(−3d)q^−21 nN/D) ≤ N n^(1+21a+o(1))/D.
Thus A=(η/8)N/C_flow≥n^(log_2 log n−O_η(1)). All bounded local multiplicity, edge-length and good-pair events still valid for this smaller d. Use every-cut interpolation h≥A(δ−K)/(A+δ). On X_n=0, δ and A both have claimed lower bound, δ≫K, so h≥min(A,δ)/4≥n^(log_2 log n−O_η(1)). On X_n>0 δ=n and A≫n still shows h/n→1.

## 2. Improved average-degree upper bound

Retain companion geometric antipodal obstruction:
  P(edge at distance s) ≤ p_n²(1−p_n²)^(2^(s−1)−1) ≤ C_1 exp(−b_1 2^s)
with C_1 finite and b_1>0 depending only on η (e.g. b_1=η²/2, C_1=e). Thus E|E|≤C_1 N/2 Σ_(s=1)^n binom(n,s)exp(−b_1 2^s).
Using D0=floor(log_2 log n), write s=D0+t with t integer possibly negative; 2^D0≥(log n)/2. Then
  binom(n,s)exp(−b_1 2^s) ≤ exp(s log n−b_1 2^s)
                            ≤ exp([D0+t−(b_1/2)2^t] log n).
The function t−(b_1/2)2^t on real t has finite supremum M_(b_1), because it tends to −∞ as t→±∞ (may also maximize by differentiation). Hence every term ≤n^(D0+M_(b_1)); summing at most n terms gives E|E|≤C_1 N n^(D0+M_(b_1)+1)/2. Markov with factor n and |V|≥ηN/2 w.h.p. yield
  average degree=2|E|/|V| ≤ const_η n^(D0+M_(b_1)+2) ≤ n^(log_2 log n+O_η(1)).
This uses no unproved concentration of graph degrees and holds in both star branches. Combined with lower h and h≤δ≤average completes statement.

Prior scope: Christoph–Diskin–Lichev–Sudakov arXiv:2604.20589 §9 explicitly asks about minimum/average degree within polynomial factors, particularly fast-decaying p regimes; this settles that quantitative relation in no-full-star constant-density and critical-density branches, not their rapidly vanishing regime. Guo–Tomon Theorem 3.9(b) directly yields the same fixed p<1/2 polynomial-factor lower bound, choosing odd d=log₂log n−O_p(1); their antipodal estimate yields the upper by the elementary optimization here. Thus the fixed-density result is a prior corollary. Their result does not settle the near-half critical Poisson law. The upper antipodal-pair idea, pure-path construction and all-pairs flow are credited. Do not conflate polynomial average/minimum ratio with maximum degree bound or automatically polynomial conductance; those were not proved here.

## Audited attribution

For fixed p∈(0,1/2), the sharp superpolynomial scale n^{log₂log n+O_p(1)} follows from Guo–Tomon Theorem 3.9(b) upon choosing suitably odd d=log₂log n−O_p(1), their antipodal upper obstruction, and elementary summation; this is a direct prior corollary, not a new discovery. The distinct contributions are the extension of all-cut expansion to densities at and approaching one-half, including the exact Poisson full-neighborhood dichotomy and polynomial-factor large-expansion branch conditional on no full neighborhood, and h(G)/n→1 for every fixed p>1/2, answering the explicit constant gap in Christoph et al. §9. No rapidly vanishing p or unrestricted Mihail–Vazirani claim.
