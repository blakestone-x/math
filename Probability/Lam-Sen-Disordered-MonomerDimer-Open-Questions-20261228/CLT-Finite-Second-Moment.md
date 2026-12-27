# Lam–Sen open questions 1 and 3: finite-second-moment free energy CLT and averaged dimer-count CLT without a volume-growth restriction

Candidate research theorem requiring independent mathematical and priority audits. The variance hypothesis for averaged dimer count is separately eliminated for all nondegenerate edge laws in a companion in preparation; this manuscript does not depend on that companion.

## 1. Exact source and statements

Wai-Kit Lam and Arnab Sen, *Central limit theorem in disordered Monomer-Dimer model*, Random Structures & Algorithms 66(1) (2025), e21256, DOI https://doi.org/10.1002/rsa.21256 . Actual final source https://onlinelibrary.wiley.com/doi/full/10.1002/rsa.21256 , §4 Open questions first and third bullet (first clause); latest arXiv2208.02151v3, https://arxiv.org/html/2208.02151v3 . Theorem1.1 proves free energy CLT with quantitative estimate for general bounded-degree graphs under fourth moments; Theorem1.3 reduces the moment condition to 2+ε under uniform subexponential growth. Section4 first bullet asks to remove both restrictions simultaneously. Theorem1.4 proves averaged dimer-count CLT with a volume-growth restriction and linear variance lower bound; Proposition1.5 gives that lower bound for Gaussian edge weights on all bounded-degree graphs; Corollary1.6 combines these in the subexponential-growth case. Section4 third bullet asks whether Corollary1.6 holds for graphs with exponential growth, and separately asks the non-Gaussian variance question. Direct live repository DOI/title/source searches returned no matching theorem before work. Conventional literature searches and source author's publications found the source and related zero-temperature/disordered matching results, not these two exact extensions. Priority not settled.

Let G_n be any sequence of finite simple graphs with n=|V(G_n)|→∞, maximum degree at most D and m=|E(G_n)|≥δ n for a fixed δ>0. Independent edge logweights w_e iid with a nondegenerate fixed law and vertex logweights ν_v iid with a fixed law, independent of each other. For each matching M of G, Gibbs weight exp[Σ_{e∈M}w_e+Σ_{v unmatched}ν_v]. Define F_G(h) as log partition function after adding the real activity shift h to every edge logweight. Write F_G=F_G(0), and A_G=F'_G(0)=Gibbs mean |M|, which is random through the disorder. All expectations/variance below refer to disorder unless explicitly labeled Gibbs. A_G is not a sampled matching cardinality.

Theorem A (full §4 first bullet). Under E|w|²+E|ν|²<∞, without any 2+ε or volume growth condition,
(F_G−E F_G)/√Var(F_G) ⇒ N(0,1).

Theorem B (full §4 third bullet first clause, conditional general variance formulation). Suppose Var(A_G)≥c0 m for some fixed c0>0 for the sequence. Under only finite second moments of both disorder laws,
(A_G−E A_G)/√Var(A_G) ⇒ N(0,1)
with no volume-growth restriction. For finite fourth moments there is a polynomial Kolmogorov bound O(n^(−γ)) for some γ>0 depending on D and the fixed disorder laws and c0,δ. In particular Gaussian edge weights meet the variance hypothesis by the exact prior Proposition1.5 even for exponential growth, with vertex law arbitrary for that lower bound; thus this proves full Corollary1.6 extension and strengthens it to finite second-moment vertex weights. We do not infer non-Gaussian variance from the Gaussian proposition; see separate companion for that issue.

The graphs need not be connected if the edge-density hypothesis holds. No statement about unbounded degree or zero temperature is made here.

## 2. Precise prior increment-locality input

For an index i∈I=V∪E, let G_[i,R] be the subgraph induced by vertices within graph distance R of i if i is a vertex, or within distance R of either endpoint if i is an edge. Restrict weights correspondingly. For independent disorder vector X and independent resample X', and S⊂I not containing i, use the source's hybrid X^S and increment Δ_i g^S=g(X^S)−g(X^(S∪{i})), with S=∅ denoted Δ_i g.

Lam–Sen Proposition2.1 and Lemma2.3 apply to independent, not necessarily identically distributed, real weights with a shared vanishing tail envelope φ: P(|X_i|≥t)≤φ(t). They give, uniformly in graph with maximum degree D and the central coordinate value t,
E sup_t |Q_i^G−Q_i^{G_[i,R]}|≤C e^(−cR),             (L)
where Q_i is Gibbs probability of e occupied if i=e or v unmatched if i=v, and i's weight is set to t; the expectation over all other weights is independent of that t. Direct text in §2, https://arxiv.org/html/2208.02151v3 , Lemma2.3 and its parent Proposition2.1. In particular shifting all edge weights by h∈[−h0,h0] and clipping weights at any M preserves a shared envelope by finite second moments (uniform tail P(|X_i+h|≥t)≤C t^(−2) for large t); constants c,C can be uniform in h,M. A later companion needs the same input for bounded deterministic assignments of some other coordinates and independent outside laws, which is included in this independent-envelope formulation. No independence of nearby *effective* gauged edge weights is assumed. The source proof uses original independent edge and vertex marks.

Since ∂_{w_e}F=Q_e and ∂_{ν_x}F=Q_x on the real axis, the source Eq3.2–3.5 argument gives for any moment exponent r≥1 with the requisite finite r-th coordinate moments
||Δ_i F_G(h)^S−Δ_i F_{G_[i,R]}(h)^S||_r ≤ C_r ||X_i−X_i'||_r e^(−cR/r),
||Δ_i F_G(h)^S||_r, ||Δ_i F_{G_[i,R]}(h)^S||_r ≤ ||X_i−X_i'||_r.       (2.1)
Here constants can be uniform for real |h|≤h0, and when clipping original weights. Indeed integrate the Q_i difference in central coordinate from X_i' to X_i, use sup_t of the absolute difference, independent of that pair, and raise to r using the difference bounded by 1. This is the source argument for r=4, extended to r=2 without requiring a fourth moment. Both hybrid inputs and local restrictions retain the same independence of other weights. These inequalities are exact finite graph estimates, not a hypothesis of weak dependence on a limiting infinite graph.

Source Lemma3.2 also gives the linear lower bound Var(F_G)≥c m under just finite second moments and nondegenerate edge weights (constant depends on D, second moment bound and E|w−w'|>0), and elementary Efron–Stein gives upper O(n). We use its exact prior lower bound and Theorem1.1, not a new proof of that bound.

## 3. Complex fugacity and uniform disorder-gradient bounds for dimer mean

This gives the new localization mechanism for derivatives of A without summing correlations over a growing graph.

Gauge away monomer weights by factoring exp(Σ ν_v) out of the partition function. Put a_e=exp(w_e−ν_u−ν_v)>0 for e=uv and z=e^h. Let Z_H(z)=Σ_{M matching of H} z^|M|∏_{e∈M}a_e for any induced subgraph H, with the inherited effective edge weights. For each v∈H define R_v(H,z)=Z_{H−v}(z)/Z_H(z). The elementary decomposition according to whether v is unmatched gives the exact recursion
R_v(H,z)=1/[1+Σ_{u neighbor v in H} z a_vu R_u(H−v,z)].     (3.1)
It also proves recursively that every Z_H(z) is nonzero when Re z>0 and gives the following uniform sector control. For arg z=θ∈[0,π/2), assume by induction all smaller-graph R_u have arg in [−θ,0] and modulus ≤1. Each z a_vu R_u then lies in the closed sector [0,θ]. That sector is convex, so the denominator of (3.1) lies in it and has real part at least 1. Hence R_v satisfies the claimed bounds. Base case empty-neighbor R=1, and complex conjugation gives the analogous opposite sector for negative θ. This is a direct zero-free argument for the needed half-plane; no quoted matching-poly root theorem required.

The complex monomer occupancy Q_v(h) is R_v(G,z). For e=uv the complex edge occupancy
Q_e(h)=z a_e Z_{G−u−v}(z)/Z_G(z)
      =z a_e R_v(G−u,z) R_u(G,z).
The numerator term z a_e R_v(G−u,z) is one term of the denominator in (3.1) for R_u. All terms lie in the same sector and the denominator real part is at least the real part of that term, so |Q_e(h)|≤sec(|θ|). Thus for |Im h|≤θ0<π/2,
|Q_v(h)|≤1, |Q_e(h)|≤sec θ0,
uniformly in graph size, degree and ALL real weights, regardless of how large they are. These are the derivatives of the analytic log partition function with respect to the original real logweights: ∂_{ν_v} log total Z=probability v unmatched, including the gauged global prefactor; ∂_{w_e}=edge occupancy. On the simply connected strip |Im h|<π/2 a holomorphic log exists, chosen real on real h; for our derivative argument one may just use the holomorphic Q_i, avoiding any branch ambiguity.

Cauchy's estimate on a fixed-radius disk around any real h yields universal bounds on the first and second h derivatives of every Q_i. In particular choose a fixed 0<h0<1, then for all real |h|≤h0,
|∂_h Q_i(h)|+|∂_h² Q_i(h)|≤C
uniformly over all weights and finite graphs. Since A=∂_hF(0), it follows that |∂_{X_i} A|≤C for all real weight values. The ordinary mean-value theorem also gives, for real 0<s≤h0,
|∂_h Q_i(0)−[Q_i(s)−Q_i(0)]/s|≤C s.               (3.2)
Integrate (3.2) between a central resample pair to obtain
|Δ_i A_G^S−[Δ_iF_G(s)^S−Δ_iF_G(0)^S]/s|≤C s |X_i−X_i'|.
The same identity holds for its local graph, with the same universal constant. Combine this with (2.1) at s and at 0, giving
||Δ_i A_G^S−Δ_i A_{G_[i,R]}^S||_r
≤ C ||X_i−X_i'||_r [s+s^(−1)e^(−cR/r)].
Choose s=h0 e^(−cR/(2r)), obtaining
||Δ_i A_G^S−Δ_i A_{G_[i,R]}^S||_r≤C_r ||X_i−X_i'||_r e^(−c'R),
||Δ_i A_G^S||_r,||Δ_i A_{G_[i,R]}^S||_r≤C||X_i−X_i'||_r.      (3.3)
The second bound uses uniform |∂_{X_i} A|≤C. This proof controls the discrete resampling increment of A directly by differentiating a one-point occupancy in the *common* activity variable, not by summing pair correlations over all vertices, which is where the source incurred its volume-growth restriction. The same argument conditional on deterministic bounded assignments to any other weights in the local ball gives an expected absolute increment-locality bound with factor C|x_i−x_i'|e^-c'R for fixed resample pair, since (L) holds for independent variables with common tail envelope including deterministic bounded assignments.

## 4. Fourth-moment Gaussian limit for A with arbitrary bounded-degree growth

Use Chatterjee's resampling normal approximation, exactly as stated in Lam–Sen arXiv v3 Theorem3.1. For g=A, σ²=Var(g), suppose c(i,j) bounds the covariance of Δ_i g Δ_i g^S and Δ_j g Δ_j g^T uniformly over S not containing i and T not containing j. Then the Kolmogorov distance is at most
√2 σ^(−1)(Σ_{i,j}c(i,j))^(1/4)
+σ^(−3/2)(Σ_i E|Δ_i g|³)^(1/2).                    (4.1)
See Chatterjee, *A new method of normal approximation*, Ann. Probab.36 (2008),1584–1610 and the cited survey for the exact corollary.

Take r=4 in (3.3). Let local increment counterparts be L_i^S=Δ_i A_[i,R]^S. Their products L_i L_i^S and L_j L_j^T are independent when the two local coordinate sets are disjoint, because both copies X,X' are independent across indices even for arbitrary hybrid subsets. For all indices the L4 norms of Δ_i A^S and L_i^S uniformly bounded under fourth moments. Difference of a product from its local counterpart has L2 norm ≤C e^(−c'R) by writing the product difference as two terms and using Hölder L4 and (3.3). Covariance difference is bounded by the L2 norm of each error times uniform L2 bounds of the products, by Cauchy–Schwarz for centered factors. Consequently distant pairs have covariance bounded in absolute value by C e^(−c'R) while all pairs by C.

The number of pairs with intersecting radius-R local sets is ≤C n B^(C'R) for some B=max(2,D) and numerical/source-irrelevant constants C,C', because each ball has at most exponential size under bounded degree, including edge indices whose count is at most D times vertex count. Thus
Σ_{i,j}c(i,j) ≤ C[n B^(C'R)+n² e^(−c'R)],
Σ_i E|Δ_i A|³≤C n,
since |I|≤(1+D/2)n. With σ²≥c0 m≥c0δ n, (4.1) gives distance ≤C[n^(−1/4) B^(C'R/4)+e^(−c'R/4)+n^(−1/4)].
Choose integer R=floor(κ log n) for a sufficiently small fixed κ>0 with κ C' log B<1. Both the first and second terms then decay as positive powers of n; this proves the polynomial-rate claim with γ>0. There is no need for the error exponent c' to exceed log D, and no sum of C e^−c distance over all vertices is attempted. This solves the growth obstacle in the exact source first clause of question3.

## 5. Local-increment L2 truncation: both F and A under only second moments

We use the same bounded-gradient and local resampling structure for g=F or g=A. Clip each original independent logweight X_i to X_i^M=max(−M,min(M,X_i)), with clipping of X'_i as well for all resamples. Let g^M denote the same full graph functional using the clipped weights, considered a measurable function of the original X. Throughout, the graph index sequence obeys the fixed D,δ conditions.

For either g, inequalities (2.1) or (3.3) at r=2 give uniformly in M, graph and coordinate
||Δ_i g−Δ_i g_[i,R]||_2 +||Δ_i g^M−Δ_i g_[i,R]^M||_2 ≤C e^(−cR),
because raw coordinate second moments are fixed finite, and clipping does not increase them. For g=F, ∂_{X_i}F is a Gibbs probability in [0,1]; for g=A we have uniform complex-analytic gradient bound. In either case for a fixed finite local graph and two real weight configurations,
|g_[i,R](x)−g_[i,R](y)|≤ C Σ_{j in local set}|x_j−y_j|
by coordinatewise integration. The local set has size ≤M_R depending only on D,R. Consequently for fixed R,
sup_{G,i}||Δ_i g_[i,R]−Δ_i g_[i,R]^M||_2≤
2 C M_R max{||w−clip_M(w)||_2,||ν−clip_M(ν)||_2}→0
as M→∞. This bound also holds for resampled initial or clipped vectors because their coordinates each have the appropriate marginal pair law. Combining with uniform locality gives
lim_{M→∞} sup_{G,i} ||Δ_i(g−g^M)||_2=0             (5.1)
by choosing R large first to make the localization error small and then M large to approximate that fixed local ball. More formally, the limsup in M is bounded by C e^-cR for every R. No comparison of full functions by their uncentered total weight truncation error is made; such a bound would be of order n and lose the result.

Apply Efron–Stein to g−g^M on the original independent disorder vector. Since |I|≤C_D n, (5.1) implies
lim_{M→∞} sup_G n^(−1) Var(g−g^M)=0.                (5.2)
This is the uniform centered L2 approximation needed at the fluctuation scale.

For g=F, source Lemma3.2 lower bound σ_G²≥c m and source Theorem1.1 fixed-fourth-moment CLT applicable to g^M for each sufficiently large fixed M (clipped edge law nondegenerate) give Theorem A. For g=A with σ_G²≥c0 m, our fourth-moment result applies to g^M as soon as its variance is linear. That follows from (5.2) and
|√Var(g^M)−√Var(g)|≤√Var(g−g^M)
by the L2 triangle inequality for centered random variables. Choose M sufficiently large fixed so uniform Var(g^M)≥(c0δ/4)n. For A clipped edges need not be Gaussian; the fourth-moment proof in §4 assumed only this linear variance lower bound, so clipping does not invalidate the result.

For clarity the CLT transfer is identical for both: set Z_G=(g−Eg)/σ_G, Z_G^M=(g^M−Eg^M)/σ_G^M. Then
||Z_G−Z_G^M||_2≤2√Var(g−g^M)/σ_G,
using standard deviation comparison above. This tends to zero uniformly over n as M→∞ by (5.2) and assumed linear σ_G lower bound. For fixed such M, n→∞ gives Z_G^M⇒N(0,1). Bounded Lipschitz tests and the uniform L2 comparison, followed by M→∞, give Z_G⇒N(0,1). This explicitly addresses triangular graph sequences; no convergence of the unnormalized variances is assumed. The lower variance of original F is supplied by the prior, and the lower variance of A by the assumption or by source Proposition1.5 for Gaussian edges.

## 6. Scope and mechanism

The key new operation is to differentiate real-activity single-site localization via a bounded complex fugacity disk, rather than summing two-point correlations whose count grows exponentially. Bounded analytic disorder gradients also make local-ball truncation at second moments possible by Efron–Stein. The two proof components use source Lam–Sen real occupancy decay, the Chatterjee criterion and variance results exactly as credited. No claim of a novel monomer-dimer zero-free theory: the elementary recursion proves precisely the sector bounds needed here. These results answer source §4 questions 1 and 3 first clause under the actual source degree and edge-density assumptions; the second clause's nonGaussian variance lower is separate. Zero-temperature, pure dimer and unbounded-degree random graph problems are not solved by this manuscript.