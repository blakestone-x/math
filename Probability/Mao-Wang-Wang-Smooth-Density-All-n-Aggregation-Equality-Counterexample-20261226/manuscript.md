# Smoothness alone never ensures eventual equality of homogeneous aggregation sets and their convex-order bounds

Independent internal mathematical audits passed, December 26, 2026. Prior exact result identified: independent reconstruction, no external peer review.

## Source and exact conclusion
Tiantian Mao, Bin Wang and Ruodu Wang, *Sums of standard uniform random variables*, Journal of Applied Probability (2019), arXiv:1811.11981v2, https://arxiv.org/pdf/1811.11981, printed p.3 end of §1, conjecture eventual equality of the full set of sum distributions D_n(F_1,...,F_n) with the convex-order lower set C_n of the comonotonic sum when margins on bounded intervals have sufficient smoothness. Their theorem for standard uniform n≥3 is a prior result. This is closely connected to Ruodu Wang's *Current open questions in complete mixability*, Probability Surveys (2015), arXiv:1411.6190, §2.10 Open Problem 12 (characterization of aggregation sets), not a full answer to that much broader question. Author's current working-paper list https://www.math.uwaterloo.ca/~wang/pages/WPS3.html WP13 identifies the uniform theorem as partial progress on OP12, not the general assertion.

The phrase sufficient smoothness is not formally defined in the source. We show that even C-infinity on the entire real line, positive throughout the interior of the compact support and strictly log-concave there, is not enough. This rigorously excludes smoothness alone and includes considerably more regularity than an arbitrary smooth density. We do not purport to refute an unstated additional assumption such as density bounded uniformly away from zero up to the support endpoints.

For clarity use the average rather than sum normalization. Let
  D_n^*(F) = {law((X_1+...+X_n)/n): all X_i~F},
  C(F) = {law(Y): Y <=_cx X, X~F}.
Then D_n^*(F)⊂C(F) by Jensen, and equality is exactly the source's D_n(F,...,F)=C_n after deterministic multiplication by n.

**Theorem.** There exists one fixed compactly supported probability law F, with globally C-infinity density, strictly positive and strictly log-concave on (0,1), support [0,1], such that D_n^*(F) is a proper subset of C(F) for **every** finite positive integer n. In fact F given by the normalized bump density
  f(x)=c exp(−1/x−1/(1−x)) for 0<x<1, and f=0 otherwise
has this property. Every finite n admits a specific two-point mean-preserving contraction of F that cannot be the average of n random variables with marginal F, no matter their dependence.

## 1. A general necessary tail-conditional-mean inequality

Let any atomless F have essential support [a,b], not necessarily positive density throughout. Fix t∈(a,b) with positive masses on each side. Let X~F and define m_−=E[X|X≤t], m_+=E[X|X>t], with m_−<t<m_+ for atomless F. The random variable Y=m_− on X≤t and m_+ on X>t is the conditional expectation of X on sigma({X≤t}), hence lies below X in convex order.

Suppose this law were realized by S=(X_1+...+X_n)/n, each X_i~F. For the convex nonnegative hinge φ_t(z)=(z−t)_+, pointwise Jensen gives
  φ_t(S)≤(1/n)Σ_i φ_t(X_i).
But Eφ_t(Y)=Eφ_t(X), exactly, because φ_t is affine separately on each side of t and Y is the conditional mean there. Thus expected inequality is equality and therefore pointwise equality almost surely.

More explicitly, set U=Σ_i(X_i−t)_+, V=Σ_i(t−X_i)_+. The difference of the two sides is [U−(U−V)_+]/n=min(U,V)/n. Equality means no sample vector has a strictly positive and a strictly negative deviation among coordinates. Since marginal F is atomless, any X_i=t has probability zero. Hence S>t iff all X_i>t, and S<t iff all X_i<t. In particular event A={S>t} equals {X_i>t} almost surely for every i, with positive probability. Conditionally on A, each X_i has law F restricted to (t,b] and renormalized, and Σ_i X_i=n m_+ is constant. This requires
  n(m_+−t)≥b−t,
because on A all X_i≥t and this equality of sum implies X_1≤t+n(m_+−t) almost surely, whereas its conditional essential supremum is b. The analogous lower-tail condition is n(t−m_−)≥t−a.

Therefore equality D_n^*(F)=C(F) for a finite n forces both tail inequalities for **every** t with interior masses. Equivalently inf_t (E[X−t|X>t]/(b−t)) and inf_t(E[t−X|X<t]/(t−a)) must both be at least 1/n. This is the key obstruction: global n-complete mixability (a single constant-mean contraction) does not imply ability to realize every convex-order contraction; the latter requires synchronized conditional mixes for arbitrarily small tail windows. The support/mean inequality is classical complete mixability necessity (e.g., Wang 2015 equation (15)); the conditional-tail obstruction is already present in Wang–Peng–Yang (2013), Theorem 2.6 and Corollary 2.8, with independent prior credited to Puccetti–Rüschendorf. The explicit fixed smooth compact-support counterexample for every n is also prior in He (10 December 2026): this is an independent reconstruction.

## 2. Explicit smooth density and vanishing tail mean ratio

Define h(x)=exp(−1/x) for x>0 and 0 for x≤0. The usual derivatives on x>0 are exp(−1/x) times polynomials in 1/x, each tending to zero as x↓0, hence h is C-infinity on R with all derivatives zero at 0. Thus f(x)=c h(x)h(1−x) is globally C-infinity and compactly supported, normalized by the positive finite integral. On (0,1),
  (log f)'(x)=1/x²−1/(1−x)²,
  (log f)''(x)=−2/x³−2/(1−x)³<0.
This verifies strict log-concavity, interior positivity, atomlessness and essential endpoints.

Let δ∈(0,1/3], t=1−δ. For t≤x<1, x≥2/3 gives 1/x²≤9/4 and 1/(1−x)²≥δ^−2≥9. Consequently
  (log f)'(x)≤9/4−δ^−2≤−1/(2δ²).
For any y∈[0,δ], integrating the derivative gives
  f(x+y)≤exp(−y/(2δ²)) f(x)   (t≤x<1−y).
Consequently the conditional residual tail obeys
  Pr(X−t>y | X>t)
  = [∫_(t+y)^1 f(z) dz]/[∫_t^1 f(z)dz]
  = [∫_t^(1−y) f(x+y) dx]/[∫_t^1 f(x)dx]
  ≤ exp(−y/(2δ²)).
For y≥δ the tail is zero. Integrating y≥0 yields
  E[X−t | X>t]≤2δ².
Thus the ratio to b−t=δ tends to zero as δ↓0. For every n≥1 take δ=1/(4n+4), which is ≤1/8 and satisfies 2nδ<1. Then n(m_+−t)≤2nδ²<δ=1−t, violating the necessary inequality. The explicit conditional two-point law Y lies in C(F) but not D_n^*(F). This proves the theorem simultaneously for all finite n, with one fixed F.

No asymptotic approximation is involved, no numerical checks required. This result is compatible with the known weak approximation of C(F) by D_n^*(F) as n→∞ because the missing witness may depend on n, and compatible with eventual complete mixability of F itself. We do not claim a particular smooth, positive-at-endpoint class fails.

## 3. Prior status
Direct source arXiv1811.11981v2, p.3 checked; exact source ID returned zero in current math repo code search before development. Direct author homepage WP13 and Wang 2015 OP12 checked. Conventional indexed web and aiXiv-domain searches for exact source and smooth-margin equality/aggregation-set conjecture returned original and distinct uniform two-variable questions, not this fixed smooth-density negative result. Relevant prior: Wang–Peng–Yang (2013), Bounds for the Sum of Dependent Risks and Worst Value-at-Risk with Monotone Marginal Densities, Theorem 2.6 and Corollary 2.8 (https://sas.uwaterloo.ca/~wang/papers/2013Wang-Peng-Yang-FS.pdf), gives the conditional-tail mixability criterion; Johnston arXiv:2502.10382 Theorem 4.2 is an adjacent Gaussian obstruction. Mao–Wang (2015) asymptotic normalized aggregation sets; Wang (2015) Eq(15) classical support/mean necessary condition; Puccetti–Wang–Wang (2013) sufficient complete mixability under density bounded away from zero; Shmalo 2026 complete mixability of all absolutely continuous bounded laws for large n (formalized in MathFin) is a different single constant-law question and does not establish uniform truncated mixability for all intervals at the same n. Specialist archive gate has not cleared, no claims of first discovery, external review or resolution of all of OP12. No blocked searches bypassed.



**Priority correction (28 December 2026):** Zixuan He, [WRS-P005119-v1](https://worldresearchstate.com/research/papers/WRS-P005119/v/1/), 10 December 2026, previously established the same fixed bump density counterexample for every finite n by synchronized tail conditioning. The negative proof here is an independent reconstruction, not a first or distinct solution. The positive local criterion and homogeneous density theorem are separate results; their priority remains provisional. No mathematical change.
