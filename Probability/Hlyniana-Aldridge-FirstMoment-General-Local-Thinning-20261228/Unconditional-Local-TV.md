# Unconditional local total-variation law for arbitrary local thinning under only first moments

Two independent internal mathematical audits passed. External review and priority remain provisional. Dependency exact18487B [General-Local-Rules.md](General-Local-Rules.md) (two cold audits passed) and separate exact9649B a.s. conditional weak companion. The new conclusion is **unconditional TV of the actual output on each compact observation window to the deterministic moving Poisson law**, which is distinct from and stronger in metric than weak conditional convergence; no conditional TV claimed.

## Source and prior boundaries

Kateryna Hlyniana arXiv:2609.25733v1, https://arxiv.org/html/2609.25733v1 §2 and Theorem1 lines78–80 (Statistics & Probability Letters235 (2026) 110740 DOI10.1016/j.spl.2026.110740) proves weak convergence of rare neighbor-count thinned iid superposition under local bounded second factorial density and continuous positive first density. Specifically suggests more general measure formulation lines38–39. Matthew Aldridge arXiv2502.14839v1 Theorem3, https://arxiv.org/html/2502.14839v1 (SPL232 2026 110653), independent thinning first-moment weak law, and classical Grigelionis/Kallenberg/Brown/Serfozo sparse point process and thinning theory explicitly prior. Constant-rule local TV is a direct classical Bernoulli/Poisson rare-superposition estimate and not new.

Dominic Schuhmacher, *Distance estimates for dependent thinnings of point processes with densities*, EJP14 (2009) 1080–1116, arXiv:math/0701728, direct https://arxiv.org/pdf/math/0701728 pp1–2: exact TV estimates for dependent thinning **with density relative to a Poisson point process**, earlier 2005 work in Wasserstein d2 for spatial contractions; cites Kallenberg–Brown general weak Cox law. This is mandatory prior for dependent thinning TV approximation; no first dependent thinning TV claim. Our theorem does not require any Poisson-process density of component laws, second moments, bounded individual counts, AC μ, or regular local function. Hlyniana's separate *Neighbour-count dependent thinning of Poisson processes: correlation structure and Poisson approximation*, arXiv2511.10083, https://arxiv.org/abs/2511.10083, SPA2026 vol202, provides exact contact/pair correlations plus bounded-window TV, Laplace and Stein approximation for homogeneous Poisson input. That special input and technique are prior; no first Poisson-input TV. Schuhmacher2005 dependent superposition and Chen–Xia arXiv0901.2445 dependent superposition Palm distance estimates adjacent, not a claim of first general TV. Conventional exact source and alternate-keyword searches found these established precedents, no matching arbitrary local iid component theorem under only first moments. Live specialty earlier parent direct gate no relevant Hlyniana result; this distinct stronger mode requires its own audit and qualified priority, not separate named source solve.

## Theorem

All hypotheses of exact18487B parent: proper separable metric E, iid simple locally finite point processes X_i of diffuse locally finite intensity μ, S_n=sum of first n copies. Radii r_n→0 and μ-a.e. sup_n n μ(B(x,2r_n))<∞. Given S_n, each point x independently retained with probability a_n(x,(S_n−δ_x)|_{B(x,r_n)})/n where deterministic jointly measurable a_n has uniform bound 0≤a_n≤A. Define α_n(x)=E a_n(x,Π_{n,x}) for Π_{n,x}=PPP(nμ|B(x,r_n)), and μ̃_n=α_n μ.

For EVERY fixed relatively compact Borel window K (in particular compact K), write Y_n^K for actual output restricted to K. Then

d_TV(Law(Y_n^K), PPP(μ̃_n|K)) → 0.                 (1)

Here TV is supremum over all measurable events in finite configurations, not just vague-continuous events. No convergence of μ̃_n is required. If ∫_K |α_n−α|dμ→0, including μ-a.e. convergence by domination, then d_TV(Law(Y_n^K),PPP(αμ|K))→0. The full Euclidean tangent-rule conclusion of parent with λ locally integrable and any bounded jointly measurable geometric rule (fixed a after rescaling) has this local TV convergence to the explicit tangent-rule intensity. Same for metric count rule with local mass convergence. No whole unbounded-space TV assertion (even independent elementary models can fail that), no quenched TV, no conclusion if only vague convergence of μ̃_n to a fixed target and oscillatory densities. Output PPP conditional given S_n may be mutually singular at nonempty configurations; (1) is unconditional.

## 1. Localization, collision within a selected component, definitions

Use parent good set G=K∩{x:sup_n nμ(B(x,2r_n))≤M}, M integer. μ(K\G)→0, and μ(G∩B(z,r_n))≤M/n for arbitrary z whenever nonempty by choosing x∈G within r and using B(x,2r). Take enclosing compact K' (closed 1-neighborhood of closure K), ignore finite n with r>1/2. Coupling restriction to G discards output in K\G with probability ≤E Y_n(K\G)≤A μ(K\G), and corresponding PPP coupling cost ≤A μ(K\G). Thus prove (1) for each fixed G, then send M→∞. No regularity of G required. All subsequent notation on G; use I_n=∫_G α_n dμ≤A μ(K).

First at most one output point per component with probability→1. Let N=X_1(K) integrable. Conditional independent retention and probability ≤A/n give

P(component i contributes ≥2 in G | all copies) ≤ min(A N_i/n, A² N_i²/(2n²)),

using respectively first moment union bound and pair union bound. Thus sum over n components ≤ E[min(A N, A²N²/(2n))]→0 by dominated convergence, no second moment. Output from distinct selected components can be finitely identified almost surely because parent diffuse μ proof excludes coincidences across copies.

For a finite simple configuration η on G, and integer k≥1 use the ordered Janossy integration functional

J_{η,k}(f)=1_{η(G)=k} Σ_{(x_1,...,x_k)∈η^k_distinct} f(x_1,...,x_k)

for any measurable |f|≤1 on G^k. For k=0 use 1_{η(G)=0} times f (constant). For PPP of finite diffuse ν, its expectation is e^{-ν(G)} ∫ f dν^{⊗k}; follows Poisson count and iid positions and cancellation of k!. This includes intensity zero. We show

sup_{|f|≤1} |E J_{Y_n|G,k}(f)− e^{-I_n}∫_{G^k} f(x)∏_{i=1}^k α_n(x_i)dμ^{⊗k}(x)|→0       (2)

for every fixed k, including moving deterministic µ̃_n. For k=0 this is parent conditional PGFL at u=1_G in L¹. No factorial moment assumption on input or output is made, since Janossy only counts output on the event of total k, where bounded by k!.

## 2. Integrated k-center microscopic TV

We use exact parent §2 estimates for input one copy, with N_x=X(B(x,r_n)), e_n(x)=E[N_x1_{N_x≥2}]:

n∫_G e_n(x)dμ(x)→0;
n∫_{G²} P(N_x≥1,N_y≥1)dμ(x)dμ(y)→0.

They hold with only first moment, and all G-centered masses ≤M/n. For k fixed, outside near-pair set H_n={some i≠j:d(x_i,x_j)≤2r_n}, all k balls disjoint. Diffuse μ and dominated convergence on G^k give µ^{⊗k}(H_n)→0 (k=1 none). On separated tuple, for union B=∪ B(x_i,r_n) mean count m≤kM/n. Its multiple-hit excess is bounded by

E[(Σ_i N_i)1_{Σ_iN_i≥2}] ≤ C_k[Σ_i e_n(x_i)+Σ_{i<j}P(N_i≥1,N_j≥1)].

Indeed if at least one N_i≥2, sum of all ≥2 counts plus ≤k singleton contributions is at most (1+k/2) times sum of ≥2 counts; otherwise every N_i is 0/1, and for q≥2 total q≤2 binom(q,2). Integrating over G^k yields n times this error→0 by parent bounds, multiplying by finite µ(G)^(k−1) or ^(k−2) respectively (if µ(G)=0 trivial). The rare-superposition TV lemma of parent compares n−k other copies restricted to union to PPP((n−k)µ|B), error ≤C(n−k)(e+m²); missing k μ intensity adds ≤k²M/n. Total integrated error→0. Restricting Poisson to the disjoint balls gives independent Π_{n,x_i} exactly. On near-pair set use TV bound1, integrated mass→0. This proves integrated k-center environment approximation, **uniform over every bounded measurable test of all k configurations and selected locations**, even n-dependent. This can be interpreted under explicit measurable dominating errors, no measurability issue of sup. k fixed, n≥k.

## 3. Janossy with distinct selected components and moving void factor

Define b_n(x,S)=a_n(x,(S−δ_x)|_{B(x,r_n)}), p_n=b_n/n. Let full conditional no-output factor on G be Q_n(S_n)=∏_{x∈S_n∩G}(1−p_n(x,S_n)). Parent exact18487B gives E|Q_n(S_n)−e^{-I_n}|→0 using u=1_G. This is the decisive deterministic void replacement; we do not assume it remains independent of inserted selected points.

Conditional on S_n, exact probability a particular k-tuple of distinct centers are precisely all retained points in G is product of their p_n values times the remaining no-retention product. Sum over ordered tuples, and restrict to tuples drawn from pairwise distinct components. The removed tuples contribute to E J at most k! P(some component contributes ≥2), by Janossy count k!, hence vanish by §1. Conditional independence given S_n permits exact formula for this distinct-component term.

By iid exchangeability the sum over ordered distinct component indices equals (n)_k times expectation of the representative components 1,...,k, with assigned tuple positions x_i∈X_i∩G, also for nonsymmetric f. Let N_i=X_i(K') and truncate only selected contributions using indicators N_i≤L, L fixed integer. Difference in expectation bounded by

((n)_k/n^k) A^k k E[N 1_{N>L}] (E N)^{k−1}

where now N=X(K') integrable. Indeed no-retention product≤1, |f|≤1, each a≤A, and sum over tuples ≤∏ N_i, independent selected copies; union over k bad events. Uniform in n, goes to zero as L→∞. All environment copies, including chosen and large, remain in original probabilities at this point. Let μ_L(dx)=E[ X(dx)1_{X(K')≤L}] restricted to G, ≤μ|G and converges in total mass difference to µ|G. 

On the selected tuple, remaining no-retention product equals Q_n(S_n)/∏_{i=1}^k(1−p_n(x_i,S_n)); for n>2A, denominator positive. Its difference from Q_n is bounded by kA/n: alternatively Q_n=Q_remaining ∏selected(1−p), Q_remaining≤1, so difference≤Σselected p. Thus replace with Q_n at cost bounded by (n)_k/n^k A^k L^k kA/n. Now replace Q_n with e^{-I_n}, cost bounded by (n)_k/n^k A^k L^k E|Q_n−e^{-I_n}|→0. These estimates do NOT require independence of selected centers and global Q_n, even after weighting by arbitrary f; bounded selected counts ensure absolute error controlled by parent's unconditional L¹. Both uniform f.

Remaining truncated expression is

((n)_k/n^k)e^{-I_n} E[1_{all N_i≤L} Σ_{x_i∈X_i∩G} f(x_1,...,x_k) ∏_{i=1}^k b_n(x_i,S_n)].

Condition on all k selected configurations (full copies, or restriction to K' suffices); they are independent of other n−k copies. Removing every selected copy from each b_n's local environment (after excluding own center) changes nothing for all sufficiently large n, for each fixed realization of these k selected configs: finitely many selected centers in compact K', simple and mutually disjoint, positive distance of each from all other points in the selected configuration union near K', and r_n→0. Rule depends only on this finite local point configuration, so exact equality whenever selected-neighbor contributions absent, no continuity needed. Failure event for any selected center tends to zero a.s., truncated product counts ≤L^k and values ≤A^k, so dominated convergence shows error o(1), uniformly |f|≤1. This comparison is after having removed the global void factor, so it cannot alter unselected no-retention probabilities.

Now evaluate product of remaining b_n against independent Π_{n,x_i} using integrated k-center TV of §2. Conditional selected centers x_i drawn with their respective truncated measures, the expectation of their product evaluation sum integrates against µ_L^{⊗k} by independence, which is dominated by µ^{⊗k}. Since f is bounded and product functions ≤A^k, total error o(1) uniformly over f. Poisson environments independent => product expected a_n equals ∏α_n(x_i). Thus approximant for fixed L is

((n)_k/n^k)e^{-I_n} ∫ f(x)∏α_n(x_i) dµ_L^{⊗k}(x).

The factor (n)_k/n^k→1 and integrals uniformly bounded. Product-measure replacement by µ|G costs ≤A^k k E[N1_{N>L}](E N)^{k−1}, by telescoping domination and mass difference. Send fixed L→∞ after n limit. Combining estimates proves (2), uniform all measurable f, without using uniform integrability of raw factorial counts from a single component.

## 4. Assembling probability TV

For any measurable function F on finite configurations on G, |F|≤1, on exactly k points write f(x_1,...,x_k)=F(Σδ_{x_i}) (symmetric measurable). Then for simple finite η,

E[F(η)1_{η(G)=k}]=(1/k!) E J_{η,k}(f).

For k=0 this uses the obvious convention. Consequently (2) makes each fixed count-level difference uniformly small. Both actual output and PPP have expected count ≤A µ(G); for every integer R, probability >R ≤A µ(G)/(R+1) for either. Sum finite k≤R bounds and both tails, uniform over F, then send R→∞. This gives TV convergence for restricted output on G to Ψ_n=PPP(α_n µ|G). Localization §1 restores K. If ∫_K |α_n−α|→0, couple PPP by common intensity min and extras to get TV to fixed Ψ. This completes (1).

## 5. Review boundaries

Distinct local unconditional TV with only local first moment, not conditional TV, not merely TV of latent environments. The key is selected-component collision elimination and Janossy rather than factorial moments, because factorial moments of input/output may be infinite. Selected-count truncation controls dependence of global void product and arbitrary measurable tuple tests. This extends parent moving deterministic surrogate law to stronger mode on each fixed bounded window; no claim of uniform convergence over arbitrary windows or simultaneously arbitrary µ_n without L¹ target intensity convergence. General dependent thinning TV and Poisson-input count approximation prior explicitly credited. No public edit.


[Audit 1](Audit-Unconditional-TV-Energy.md) · [Audit 2](Audit-Unconditional-TV-Probability.md).