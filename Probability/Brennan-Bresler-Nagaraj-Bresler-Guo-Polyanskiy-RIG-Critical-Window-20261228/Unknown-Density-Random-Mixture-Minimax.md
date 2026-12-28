# Unknown density destroys the edge-variance component of the dense mixed subgraph-generation experiment

December 28, 2026. Two independent internal mathematical/source audits and director reconstruction passed. External review and novelty provisional. Depends on the separately audited [mixed-scale theorem](Matching-Batches-Mixed-Critical-Scales.md) and its motif mixture parent. This note makes no additional named conjecture or first statistical invariance claim. It establishes an exact graph-total-variation equivalence, sharp local and global composite risks, and a stronger directional pointwise ROC result.

## 1. Model and result

Use the fixed finite families of matching batches and ordinary forced finite motifs in the mixed-scale parent, independent layers, matching count intensities of order M=binom(n,2), motif injection intensities of order n^(3/2-k). Fix two sets of such intensities, indexed j=0,1, with the parent's convergence assumptions. Let beta_j>=0 be their limiting extra edge variance parameter, and eta_j in R² their limiting two effective motif coefficients (including elapsed forcing times). Vary only the independent ER base edge probability to attain a prescribed common marginal edge probability q, and write G_j,n(q) for the resulting distribution.

A feasible open density interval I is one on which both limiting base probabilities remain in (0,1). Explicitly if A_j,n is the sum of exact cumulative Poisson incidence rates of all layers at one edge, the base is 1-(1-q) exp(A_j,n). Here A_j,n is bounded, converges, and the ordinary motif contribution is O(n^-1/2). We use compact intervals in I. This qualification is necessary; a large matching forcing rate cannot attain arbitrarily low density.

For p in I put r=(1-p)/p, C=diag(r²/2,r³/6), R_j=r+beta_j r², m_j=C eta_j, and D(p)=sqrt((eta_1-eta_0)^T C (eta_1-eta_0)). Let U_p=(K-Mp)/(p sqrt M), where K is the number of edges. S_p=(W_p,T_p) denotes the two centered signed motif sums normalized by n^-3/2, each edge factor y_e=(A_e-p)/p. The parent states that relative to ER_p, the fixed-density graph likelihood has asymptotic Gaussian factorization with U_p~N(0,r), S_p~N(0,C) independent, and limiting likelihood

 g_j,0(U,S)=phi_Rj(U)/phi_r(U) exp(eta_j^T S - eta_j^T C eta_j/2),

where phi_v is the centered N(0,v) density. In particular all graph families below are at the parent asymptotic scales; no unknown graphon, sparse, or unbounded motif theorem is asserted.

The following are consequences.

(A) If R_1>=R_0 and eta_1=eta_0, then G_1,n(p) is o(1) in graph TV from the mixture of G_0,n(q_H) for H~N(0,R_1-R_0), q_H=p+pH/sqrt M. If q_H falls outside a fixed compact feasible neighborhood of p, replace it by p. This replacement has probability o(1). The result is exact asymptotic mixture equivalence of the full graph distributions, not merely weak edge-count convergence. In particular any pure matching forcing model is TV-close to a random-density ER mixture on the n^-1 scale, independently of the finite matching batch details beyond beta.

(B) With possibly different eta_j and R_1>=R_0, any tests of j=0 vs j=1 whose asymptotic size is at most alpha uniformly over q in any fixed feasible neighborhood of p satisfy

 limsup E_{G_1,n(p)} test <= Phi(Phi^-1(alpha)+D(p)), 0<alpha<1.

This bound is attained by a density-adaptive signed-motif linear test. Thus variance inflation yields no extra pointwise power once the null density is unrestricted locally. More generally if alpha=0 or 1, take the corresponding continuous endpoints. For R_1<R_0 this pointwise claim is not asserted: a test targeting one particular density can exploit a smaller edge variance. The minimax result (C) treats both directions.

(C) For any p in I and q_h=p+p h/sqrt M define

 R_n(H)=inf_tests [sup_{|h|<=H} E_{G_0,n(q_h)} test +sup_{|h|<=H} E_{G_1,n(q_h)} (1-test)].

Then lim_{H->infty} liminf_n R_n(H)=lim_{H->infty} limsup_n R_n(H)=2 Phi(-D(p)/2). In fact there are H_n->infty slowly, and the ordinary unbounded-local alternative minimax interpretation, with the same value; no claim that arbitrary H_n preserving only feasibility has this exact centered-at-p value. Variance parameters disappear regardless of order.

For every nondegenerate compact feasible interval J, there is a single empirical density-centered motif test with both error probabilities converging uniformly at q in J to Phi(-D(q)/2). The global minimax sum of worst-case type I and II errors, each supremum over J, equals in the limit 2 Phi(-min_{q in J} D(q)/2). With a uniform size constraint alpha its worst-case power is exactly Phi(Phi^-1(alpha)+min_J D(q)). This is at the usual asymptotic level (limsup size <=alpha). Since C(q) decreases entrywise as q increases, for fixed eta difference the least separation is at the largest feasible density in J. At a singleton interval, the density is known and these minimax statements need not hold.

If eta_0=eta_1 then D=0. The minimax sum of errors tends to 1, and uniform level-alpha power no better than alpha in worst-case, even if beta_0 and beta_1 differ. Randomized constant tests attain these bounds. None of this says that all individual fixed-density graph laws with different beta have zero TV; their known-density TV is positive by the parent.

## 2. Finite local likelihood experiment

Fix p and any bounded deterministic sequence h_n->h. Put q_n=p+p h_n/sqrt M. Under ER_p the exact binomial likelihood for ER_q satisfies

 log(d ER_q/d ER_p) = h U_p/r - h²/(2r)+o_P(1).

Indeed expand each Bernoulli log factor to second order; the linear term equals (q-p)(K-Mp)/(p(1-p)), and the deterministic second term is -M(q-p)²/[2p(1-p)]; fluctuations and cubic error are o_P(1), since M tends to infinity. The limiting lognormal likelihood integrates to one, hence the two product laws are mutually contiguous.

Next show S_q-S_p=o_P(1) under ER_p. Write y_e(q)=c y_e(p)+d, c=p/q=1+O(M^-1/2), d=(p-q)/q=O(M^-1/2). For W, expand the wedge products. The linear term is c d * 2(n-2) n^-3/2 sum_e y_e(p), and is O_P(n^-1/2) since sum y=O_P(n), d=O(n^-1). The constant term O(d² n^(3/2))=O(n^-1/2). The quadratic factor change is o_P(1) because W_p is tight. For T the quadratic correction equals c² d W_p, each triangle has three edge pairs and each unordered wedge belongs to a unique triple. The linear correction is c d² (n-2)n^-3/2 sum y, and constant O(d³ n^(3/2)); both o_P(1). The cubic factor change is again negligible. These are exact identities and bounds (the wedge sum counts all three centered wedges in each triple). Likewise U_q=(p/q)(U_p-h_n)=U_p-h+o_P(1).

Apply the parent likelihood theorem for the moving densities q_n; its assumptions continue to hold since all base probabilities converge to interior values. Transfer probability remainders from ER_q to ER_p by contiguity, then combine the displayed expansions. Relative to ER_p each resulting LR converges jointly with (U_p,S_p) to

 g_j,h(U,S) = phi_Rj(U-h)/phi_r(U) exp(eta_j^T S-eta_j^T C eta_j/2).

This is exactly the LR of N(h,R_j) tensor N(m_j,C) against N(0,r) tensor N(0,C). For any finite list j,h the joint convergence follows from the same pair of statistics and finite union of o_P(1) remainders. Every limiting LR has expectation one, as do the finite-LR variables. Nonnegative convergence in law with convergence of means entails uniform integrability, by truncation at continuity thresholds and convergence of truncated means. Thus absolute differences of finite linear combinations of these finite lists have convergent expectations: their absolute values are bounded by a fixed positive combination of uniformly integrable likelihoods.

Consequently for two arbitrary finite mixtures of these graph distributions the TV distance converges to TV between the corresponding Gaussian mixtures. Similarly, for every t>=0, E[(L_1-t L_0)_+] converges to the Gaussian positive-part contrast, including any fixed finite mixture on either side. This is sufficient for all testing lower bounds and ROC comparisons. It does not require an unproved total-variation CLT for lattice graph statistics or conditional Gaussianity at every edge count.

Continuous mixing distributions of h are allowed too. To see this, truncate an arbitrary fixed mixing law to [-B,B] at a cost at most its tail probability in graph TV. On that interval the graph law is uniformly TV Lipschitz in h: forcing kernels are independent of q and TV contractive, and the base Bernoulli probabilities differ by e^{A_j,n} p |h-h'|/sqrt M. Their product KL is at most C M times that squared difference because the base probability stays uniformly away from 0 and 1. Pinsker yields TV <= C |h-h'|. The Gaussian limit has the same Lipschitz property from normal densities. Discretize h into intervals of mesh delta and use finite-mixture convergence, then let delta->0 and B->infty. This also gives convergence of positive-part contrasts since they are Lipschitz in the two laws' TV for fixed t. Tail clipping outside feasible interval costs o(1). All constants are uniform on fixed compact feasible parameter sets and fixed bounded h. This proves the only mixture transfer used below.

## 3. Empirical density centering

Set qhat=K/M, with factors defined arbitrarily when qhat=0 or 1 (events of probability o(1) under all considered laws). Under G_j,n(q), the parent's likelihood theorem and first-moment convergence of LR imply contiguity to ER_q, and hence U_q tight. Under these laws S_q is tight as well and converges with U_q to the independent parent normals. Indeed for every bounded continuous function of the statistics, expectation under alternative equals its expectation against LR under null; joint weak convergence and UI of likelihoods yield the shift law.

Thus qhat-q=O_P(n^-1). The very same polynomial expansions in Section 2, now with random c,d and sum y=O_P(n), prove S_qhat-S_q=o_P(1) under G_j,n(q). No independence assumption regarding the density estimate is needed. Also C(qhat)->C(q), and one can extend the assigned definition of qhat to clip it into a slightly larger feasible interval if desired. Along any deterministic q_n->p in a compact feasible interval, these limits apply. By compactness and subsequence contradiction, all probability convergence and limiting error probabilities used below are uniform over that compact interval. The parent permits moving base parameters by assumption; we use only these convergent-subsequence limits.

For delta_eta=eta_1-eta_0 not zero, consider the score

 B_n = [delta_eta^T(S_qhat-C(qhat)eta_0)] / sqrt(delta_eta^T C(qhat) delta_eta).

Under j=0 it converges to N(0,1), under j=1 to N(D(q),1), uniformly as just explained; at moving densities limits follow by continuity. Test B_n>Phi^-1(1-alpha) for level alpha and test B_n>D(qhat)/2 for balanced errors. The distribution limits have no atoms, and the random estimated thresholds converge to their deterministic counterparts. When intensities or coefficients have n-dependent limits known a priori, replacing eta by their convergent finite coefficients instead gives the same statements. These thresholds do not use the actual unknown q. For delta_eta=0 use randomized constant test (the balanced-error sum equals one). This proves all upper or attainability directions.

## 4. Random-density mixture and directional optimality

If R1>=R0, a Gaussian mixture of N(h,R0) over h~N(0,R1-R0) equals N(0,R1), with the zero difference case interpreted as a point mass. Motif means remain m0 independent of this mixture. If eta0=eta1 the limiting two product Gaussian laws are exactly identical; Section 2 therefore proves (A) for graphs.

For distinct motifs compare G_1,n(p) against that same broadened mixture of G_0,n(q_h). A test of asymptotic size at most alpha uniformly on a neighborhood of p has mixture size limsup<=alpha, since the probability of leaving the neighborhood tends to zero. The limiting two product Gaussian laws now share identical first coordinate N(0,R1), and differ only in the second-coordinate Gaussian location. For rigorous power upper, for each t>=0 the inequality

 E_alt test <= t E_mix_null test + integral (d alt - t d mix_null)_+

and the contrast convergence in Section 2 give limsup power at most t alpha plus the corresponding Gaussian contrast. Minimizing t is the familiar Neyman-Pearson likelihood rule: the Gaussian log ratio is delta_eta^T(S-(m0+m1)/2), whose mean under null and alt is respectively -D²/2 and D²/2 and variance D². The resulting optimal power is Phi(Phi^-1(alpha)+D), with D=0 giving alpha trivially. Section 3 attains it uniformly. This proves (B), including pointwise pure variance inflation impossibility without an artificial requirement that the null and alternative densities differ in the original composite hypotheses.

## 5. General minimax elimination of edge variance

For H finite assign the same uniform prior h in [-H,H] to both hypotheses. The product Gaussian laws from Section 2 after mixing are P_j,H tensor N(m_j,C), where P_j,H=Unif[-H,H]*N(0,R_j). For any real x, TV of uniform [-H,H] and its translate by x is min(1,|x|/(2H)). Averaging over a normal perturbation gives TV(P_j,H,Unif[-H,H])<=E|N(0,R_j)|/(2H). Thus TV(P_0,H,P_1,H)->0. Tensoring a common probability factor preserves TV exactly, while changing one factor costs at most its TV; hence TV of the two mixed Gaussian experiments tends to TV(N(m0,C),N(m1,C)) as H->infty. This is 2Phi(D/2)-1, by the same log-ratio calculation.

Worst-case sum of two errors is at least their sum averaged over these two priors. The best averaged sum is 1-TV between those mixtures. First take n->infty by Section 2, then H->infty. The Section 3 test gives matching upper bound for each fixed H and even uniformly over compact feasible q sets. This proves (C). Slow divergent H_n can be selected by a standard diagonal argument; for the lower bound for any H_n->infty every fixed H eventually lies inside it, and the upper bound also holds whenever q_{h_n}->p uniformly, e.g. H_n=o(sqrt M). Therefore the stronger single-limit assertion holds for all H_n->infty with H_n=o(sqrt M), not requiring a specially chosen sequence. For arbitrary larger H_n the density need not approach p, so a different minimum-separation expression applies.

For the global interval J, choose interior p with D(p) arbitrarily close to min_J D; this is possible by continuity and nondegeneracy even if the minimizer is an endpoint. The fixed-H local prior fits within J for large n, giving lower bound 2Phi(-D(p)/2), then take p to the minimizing density. The uniform balanced test supplies upper bound. For the level-alpha minimax power, use the same mixed-prior argument and t contrast inequality. At each fixed H the mixture size is at most alpha asymptotically and the worst-case power is at most mixture power. As H grows the first-coordinate Gaussian distributions differ by o(1) TV, so for each fixed t the mixed contrasts converge to those of two Gaussian motif factors with common first coordinate; optimize t as above. Then choose interior p arbitrarily near minimizer. Section 3 attains the resulting power. This proves all global claims.

## 6. Scope, provenance, and priority

The underlying model follows Chandrasekhar and Jackson's subgraph-generated models, https://arxiv.org/abs/1611.07658, and special random graph detection questions of Bresler, Guo and Polyanskiy https://arxiv.org/abs/2305.09995 (actual random intersection vs triangle generation comparison). The mixed-scale parent gives the known-marginal exact likelihood and explicitly credits clustered occupancy of Ammann, classical occupancy LLT of Hwang–Janson, and edge-exchangeable models of Janson. The signed-motif empirical-centering polynomial technique is also prior: Soham Dan, [arXiv:2610.07503v1](https://arxiv.org/abs/2610.07503), Proposition 3(b) (two-sample SBM pooled signed-triangle expansion), and Remark 4 (ER edge count sufficiency). The present minimax step is elementary Gaussian location-invariance theory (not new as a general statistical principle); the additional graph-total-variation random-density representation and sharp full-model unknown-density inference are the model-specific consequences.

Direct current search 28 December 2026 for unknown edge density random intersection graph critical wedge likelihood, matching batches edge-exchangeable unknown density single-graph testing, and nuisance density signed triangles returned the classic Bubeck–Ding–Eldan–Racz dense random geometric graphs, Bangachev–Bresler 2024 L-infinity geometry, arXiv2610.15272 Gaussian critical geometry likelihood and unknown monotone kernel ranks, arXiv2610.12765 general kernel detection. None has the specified mixed Poisson-matching variance component or this random-density equivalence. Renewed independent direct WRS library (13,537 works) exact source IDs, unknown edge density, random density mixture and matching batches found no same-model result; Diderot (326) exact keywords zero apart from an unrelated edge-variance title. The older model-specific gates are recorded in the parent. Live blakestone-x/math main ad2539aac251d5b162ea86be2e045714840efda6 search unknown density matching batches returned no relevant prior; exact source IDs and model aliases previously screened. No absolute novelty guarantee.

One snapshot per graph law is assumed. With replicated independent graphs at a common unknown p, relative edge-count fluctuations permit variance inference; this theorem does not assert otherwise. No pointwise impossibility for reverse variance ordering. No exact equality of finite-n graph distributions or claim of conditional graph law given K at every central lattice point. No general nonparametric vertex effects, no hardware, no additional named solve.

Parent and this claim received independent internal mathematical/source audits; no external submission or peer review.
