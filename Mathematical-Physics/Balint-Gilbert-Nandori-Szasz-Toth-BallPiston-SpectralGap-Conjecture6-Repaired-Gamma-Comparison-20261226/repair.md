# A direct arbitrary-Gamma-shape repair of the sublinear-rate spectral-gap argument

**Priority correction, December 26, 2026:** Yuan Gao, *Diffusive spectral gap for the ball–piston energy-exchange process*, aiXiv:2610.01293v2 ([primary PDF](https://aixiv.online/pdf/2610.01293v2)), Theorem 2.1, already establishes the same uniform physical BGNST gap, with the mixed Dirichlet shell, identical collision kernel, open/periodic boundary conditions and rate factors. This manuscript is an independent later proof, not the first resolution. Gao's Corollary 5.3 also proves the homogeneous shape-1/2 sublinear-rate family. Our arbitrary-fixed-positive-Gamma-shape unconditional mean-field gap and its direct correlation/freezing argument extend beyond that shape-specific theorem; priority for that broader statement remains provisional. [Detailed primary-source comparison](gao-prior-review.md).

**Post-audit status (December 26, 2026):** This replacement proof passed two independent cold mathematical and source audits: [repair-independent-audit.md](repair-independent-audit.md) and [repair-energy-audit.md](repair-energy-audit.md). Frozen pre-status source SHA-256 0366e1f138d3d5115eab4e27d67156ceeede1dfbeada3612b74c186613cd1a56. Earlier candidate wording refers to the pre-audit state. The source sublinear proof gap and CPT prior are explicitly acknowledged. No first-priority or external-review claim.

Candidate December 26 2026, prompted by independent source audit of the proposed BGNST spectral-gap manuscript (exact12782B SHA67eec5697ecdea6daf61e2f9a09b7c9953715cf2f0e86985dab9c0b09ee50923). Its new Gamma splitting/conditional variance argument is structurally correct, but it invoked Sasada Theorem1 at shape 1/2 and rate exponent 1/2 without checking the later explicitly identified gap in Sasada's proof. The result must remain held pending independent review of the following complete replacement. No claim of an accepted erratum.

Primary sources:
- Makiko Sasada, *Spectral gap for stochastic energy exchange model with nonuniformly positive rate function*, Ann. Probab.43 (2015) 1663–1711, DOI10.1214/14-AOP916, arXiv:1305.4066, https://arxiv.org/pdf/1305.4066. Eq(2.1) defines rate (x_i+x_j)^m and symmetric Beta(γ,γ) redraw, γ>0. Theorem2 nearest-to-long-range comparison requires only positive fixed-three-site path gap κ_m; Theorem3 m=0 mean-field rate and Theorem4 m≥1 valid comparison. Its later Proposition2.2 use of sharp Appendix bound 3κtilde_m>1 for 0<m<1 is the specific disputed step; no reliance on that bound or its appendix needed here.
- Eric Carlen, Gustavo Posta, Imre Péter Tóth, *Spectral Gap for the Stochastic Exchange Model*, arXiv:2504.13533v2, https://arxiv.org/html/2504.13533v2 §1.2 explicitly reports incorrect calculations in Sasada's proof of sublinear-rate mean-field gap. Their main Theorem1.3 gives full gap for the flat Dirichlet law (shape1) and rate exponents [0,1], all nonsymmetric test functions. Their §7 mentions method extension to general Gamma shapes, but does not state/prove general-shape uniform gap as a theorem. We explicitly credit their freezing induction, canonical trial-function decomposition, quadratic lower approximation and source philosophy, and provide a self-contained general-shape adaptation (including shorter direct conditional cross-term bounds). Their source (and earlier CCL arXiv1304.5124) already handles specified models; no claim new basic strategy. CCL 2014 one-dimensional hard sphere paper's main uniform theorem is for permutation-symmetric functions, not automatically the unrestricted scalar path lift here; do not use that citation to fill this dependency.
- Independent primary confirmation of known gap in original sublinear proof: https://www.renyi.hu/en/events/szeminarium/spectral-gaps-and-stochastic-exchange-models-mini-workshop. In source audit no exact general-shape repair paper found yet; no priority claim. Candidate is a complete new-to-this-manuscript proof, not asserting CPT had not envisaged it.
- Actual application original BGNST 2017 Eq30 source arXiv1510.06408v2 and named conjecture arXiv2009.06284 printed p36. Peng–Deng–Zou arXiv2612.23908v1 §3.2 fixed-length local gap and related prior local two-step mechanism credited by parent.

## 1. Statement and normalization

Fix any shape a>0, rate exponent p∈[0,1]. Let N≥2, x_i≥0, Σx_i=NE, with invariant law μ_N,E given by normalized Dirichlet(a,...,a). Equivalently iid Gamma(a,any common scale) conditioned on sum. Let E_{ij}f be conditional expectation given all x_l outside i,j, i.e. redraw using Beta(a,a) at their conserved sum. Define mean-field (CPT normalization)

 H_{p,N,E}(f)=[2/(N−1)] Σ_{i<j} E_μ[(x_i+x_j)^p (f−E_{ij}f)^2].
 Δ_{p,N,E}=inf_{Var>0} H/Var.

Theorem. For each a>0 and 0≤p≤1, there is c(a,p)>0 independent of N,E such that Δ_{p,N,E}≥c(a,p)E^p. The corresponding nearest-neighbor path Dirichlet form (without mean-field prefactor) has gap ≥c'(a,p) E^p/N². This completes the disputed homogeneous scalar input for *arbitrary fixed positive shape*, including a=p=1/2 for BGNST, without assuming the claimed original sublinear proof or permutation symmetry. All subsequent estimates for fixed a permit constants C(a,p) and sufficiently large N depending on a,p; no uniformity in a→0 claimed. For p≥1 Sasada's existing theorem already applies; the new proof only addresses [0,1].

Scaling reduces to E=1. Write μ=μ_N,1. For clarity, constants may change line to line, and all bounds below in sufficiently large N (say N≥4 and later increased depending on a). Finite small N handled explicitly in §7.

## 2. Exact freezing induction

For each coordinate k let P_k f=E[f|x_k], and set
 w_k=((N−x_k)/(N−1))^p.
Condition on x_k; the other N−1 have precisely μ_(N−1),(N−x_k)/(N−1), by Dirichlet aggregation. Scaling the gap gives their conditional form ≥Δ_(p,N−1,1) w_k Var(f|x_k). Average. Each unordered pair avoids N−2 of N frozen coordinates; prefactor in smaller form 2/(N−2), so
 H_{p,N,1}(f)≥[N/(N−1)] Δ_(p,N−1,1) G_N(f),
 G_N(f)=(1/N)Σ_k E[w_k (f−P_kf)^2].
Hence it is enough to show for centered f
 G_N(f)≥(1−1/N−C N^(−3/2))||f||².                            (1)
Together with fixed finite dimension positivity, multiplying factors N/(N−1)(1−1/N−C/N^(3/2)) gives positive product (summable loss).

We lower-bound each w_k by a quadratic. Set t_k=(1−x_k)/(N−1), in [−1,1/(N−1)], and
 b_k=1+p t_k−(1−p)t_k²=(1+t_k)(1−(1−p)t_k).
This is nonnegative. For u=1+t≥0, convexity of u↦u^(p−1) on positive reals gives u^(p−1)≥1+(p−1)(u−1); multiplying by u yields u^p≥b. At u=0 by limits for p>0, and at p=0 use w=1 by definition. Thus G_N≥Gtilde_N with w replaced by b. Since b_k depends only on x_k, its multiplication commutes with P_k.
 B=(1/N)Σ b_k=1−c_N Σ(x_i−1)^2, c_N=(1−p)/(N(N−1)^2),
 Gtilde_N(f)=E[B f²]−(1/N)Σ E[b_i (P_i f)^2].              (2)
Also 0≤b_i≤1+p/(N−1)≤1+2/N, by b_i≤1+p t_i and t_i≤1/(N−1).

## 3. Exact Dirichlet correlation spectrum and canonical additive decomposition

Let Kφ(x_i)=E[φ(x_j)|x_i] for i≠j on one-coordinate marginal Hilbert space. Exchangeability implies self-adjoint K. Conditionally x_j=(N−x_i)Z, Z~Beta(a,(N−2)a), independent of x_i. Therefore monomials of degree d map to polynomials of degree ≤d with leading coefficient
 κ_d=(-1)^d (a)_d/((N−1)a)_d,
 where (z)_d=z(z+1)...(z+d−1).
By self-adjointness and polynomial density on compact marginal support [0,N], the orthonormal polynomial of each degree d is a complete eigenbasis with eigenvalue κ_d. In particular κ_0=1, κ_1=−1/(N−1), and |κ_d|≤κ_2≤C_a/N² for d≥2 (ratio of consecutive magnitudes is (a+d)/((N−1)a+d)≤1). Let e1 be the normalized linear centered polynomial.

Let additive space A be sums g=Σφ_i(x_i) with each φ_i centered. Choose canonical gauge φ_i=a_i e1+ψ_i, with ψ_i orthogonal to constants and e1, Σa_i=0, subtracting a common multiple of e1 (sum of centered x_i is zero). This works because e1 normalized same for every coordinate. Write U=Σ||φ_i||². Exact norm calculation
 ||g||²=Σ_i||φ_i||²+Σ_{i≠j}⟨φ_i,Kφ_j⟩.
Linear contributions to cross sum =−κ1 Σa_i²≥0, since Σa_i=0. Higher components' absolute cross sum ≤(N−1)κ2 Σ||ψ_i||². Thus
 (1−C_a/N)U≤||g||²≤(1+C_a/N)U.                             (3)
For sufficiently large N this gives equivalent Hilbert norms on the closed canonical coefficient tuples, hence A is closed and canonical representation unique. Decompose any centered f=g+h, g∈A, h⊥A. Then P_i h=0 (all centered single-coordinate test functions lie in A, and h is centered). P_i g=φ_i+r_i, where
 r_i=K Σ_{j≠i}φ_j=−κ1 a_i e1+K Σ_{j≠i}ψ_j.
Orthogonal degrees, Σ_i||Σ_{j≠i}ψ_j||²≤(N−1)^2 Σ_j||ψ_j||² by Cauchy–Schwarz. Consequently
 R:=Σ_i||r_i||²≤κ1² Σ_i a_i²+κ2²(N−1)^2Σ_i||ψ_i||²
 ≤ C_a N^-2 ||g||².                                        (4)
No symmetry of f or φ_i assumed.

From (3),(4) and bounded b_i,
 Σ_i E[b_i (P_i g)^2]≤Σ_i E[b_i φ_i²]+(1+2/N)(2sqrt(U R)+R)
 ≤Σ_i E[b_i φ_i²]+C_a N^-1||g||².                           (5)

## 4. Direct conditional cross-term estimates

Put g_-i=g−φ_i(x_i). Given x_i, other coordinates have scaled exchangeable Dirichlet(a,...,a) in dimension N−1. Its correlation norm on centered one-coordinate functions is 1/(N−2), by same spectrum above (scaling does not matter). Therefore for any collection of N−1 conditionally centered functions, variance of sum ≤2 times sum of their conditional squared norms, using |Σ offdiag correlations|≤(N−2)/(N−2)Σ variances. In particular
 E[g_-i²|x_i]≤2Σ_{j≠i} E[φ_j(x_j)^2|x_i]+r_i(x_i)^2.        (6)
Conditional E[x_i²|x_j]≤C_a uniformly: from Beta second moment,
 E[x_i²|x_j]=(N−x_j)^2 a(a+1)/[((N−1)a)((N−1)a+1)] ≤ C_a.
Multiply (6) by x_i², integrate, sum i, and use x_i≤N and (4):
 Σ_i E[x_i² g_-i²]≤2 C_a (N−1)U+N²R≤C_a N ||g||².          (7)
Separate own-component cross term:
 Σ_i E[x_i² φ_i(x_i)g_-i]=Σ_i E[x_i² φ_i(x_i)r_i(x_i)].
Absolute value ≤sqrt(Σ_i E[x_i²φ_i²] Σ_i E[x_i²r_i²])
 ≤sqrt(N² U × N² R)≤C_a N||g||².                            (8)
Therefore
 E[(Σ_i x_i²) g²]
 =Σ_i E[x_i² φ_i²]+2Σ_i E[x_i² φ_i g_-i]+Σ_i E[x_i² g_-i²]
 ≤Σ_i E[x_i² φ_i²]+C_a N||g||².                             (9)
This avoids needing explicit multi-coordinate chaoticity estimates beyond the exact pair correlation and bounded conditional second moment.

## 5. Additive and orthogonal form bounds; cancellation

Using Σ(x_i−1)^2=Σx_i²−N and (9), ignore positive c_N N||g||² term to get
 E[B g²]≥||g||²−c_N Σ_i E[x_i² φ_i²]−C_a N^-2 ||g||².
Subtract (5)/N, yielding
 Gtilde_N(g)≥||g||²−(1/N)Σ_i E[(b_i+(1−p)x_i²/(N−1)^2)φ_i²]
             − C_a N^-2||g||².
Now exact quadratic cancellation:
 b_i+(1−p)x_i²/(N−1)^2
 =1+p/(N−1)−(1−p)/(N−1)^2
  +[2(1−p)/(N−1)−p]x_i/(N−1)
 ≤1+C/N.
Because x_i/(N−1)≤2 and positive part of square bracket ≤2/(N−1). Applying (3) once more,
 Gtilde_N(g)≥(1−1/N−C_a/N²)||g||².                           (10)

For h, P_i h=0. Since Σ x_i²≤N², B≥1−(1−p)/(N−1)≥1−1/N−C/N². Hence
 Gtilde_N(h)≥(1−1/N−C/N²)||h||².                             (11)

Only cross term E[Bgh] remains, since P_i h=0. E[gh]=0. Each x_i² φ_i(x_i) is a bounded-coordinate multiplier times a single-coordinate L² function, hence lies in single-coordinate L²; its centered component is in A so E[x_i² φ_i h]=0. This specific cancellation is important. Thus
 E[Bgh]=−c_N E[(Σ_i x_i² g_-i) h].
Pointwise Cauchy–Schwarz gives |Σ_i x_i² g_-i|²≤(Σ_i x_i²)(Σ_i x_i² g_-i²). By bound Σx_i²≤N² and (7), its L² norm ≤C_a N^(3/2)||g||. Consequently
 |E[Bgh]|≤C_a N^-3/2 ||g||||h||.                             (12)
Combine (10)–(12), use 2||g||||h||≤||f||² and orthogonal sum, proving (1) for all centered f in sufficiently large N, uniformly over all nonsymmetric test functions. This is the desired full mean-field inductive estimate.

## 6. Infinite product

From §2 and (1),
 Δ_(p,N,1)≥[1−C_a N^-3/2] Δ_(p,N−1,1)
 after enlarging C_a (N/(N−1)≤2). Choose N0 sufficiently large that all factors j>N0 positive. Infinite product ∏_(j>N0)(1−C_a j^-3/2)>0 by convergence of sum. Thus uniform gap follows from positivity at each fixed N≤N0. Supply that independently of the disputed sharp three-site Appendix calculation next.

## 7. Fixed three-site path gap, valid Sasada comparison, finite-dimensional base

We give an elementary fixed-three-site path minorization valid for all a>0, p≥0, total sum1, so no Appendix dependency. Generator has two heat-bath edges (1,2),(2,3), rates s^p≤1, uniformize at rate3: P=I+L/3 is reversible, with every edge draw having weight s^p/3. For p=0 define rate1 even at s=0 (zero-change there). Work on all states or stationary positive states. Each Beta(a,a) draw has positive probability of any compact fraction interval inside (0,1), and density bounded below on such intervals. Starting from arbitrary x sum1:
1. At least one coordinate≥1/3; choose incident edge containing middle coordinate2 (if middle is a maximum, choose edge1,2). Draw middle fraction in [1/2,3/4]; s≥1/3, thus x2≥1/6 with uniformly positive probability.
2. Use edge1,2: conserved sum≥1/6, choose fraction in [1/3,2/3], giving x1,x2≥1/18 with uniform positive probability.
3. Use edge2,3: sum≥1/18, same fraction range, giving x2,x3≥1/54, while x1≥1/18.
Thus after three steps all coordinates≥1/54, with positive probability uniformly initial (choice first edge may depend on state, acceptable lower bound on each P³ kernel).
4. Fix δ=1/216. Use edge1,2, set x1=u∈[δ,2δ]. Pair sum s≥2/54=1/27 and ≤1. Target fraction u/s∈[δ,1/4], compact inside (0,1); rate≥(1/27)^p/3 and density in u is Beta density divided by s≥ lower positive since s≤1. So one-step density ≥c du on target interval.
5. Use edge2,3, holding x1=u. Pair sum 1−u≥1−2δ, choose x3=v∈[δ,2δ]. Same compact fraction and positive density argument, uniform over u. Thus P^5(x,dy)≥ε ν(dy) for uniform (u,v) on target rectangle and y=(u,1−u−v,v), with fixed ε>0. ν has bounded density relative to Dirichlet(a,a,a) since rectangle compact interior.

By reversibility, ⟨f,(I−P^5)f⟩≥(ε/2)Var(f), using integration over ν and stationary measure. Spectral inequality 1−t^5≤5(1−t) for t∈[−1,1] yields −⟨f,Lf⟩=3⟨f,(I−P)f⟩≥3ε Var/10. Hence fixed three-site gap κ_p=λ^*_{p,3}(1/3)>0. This proof covers p=1 base as well, not any claimed sharp threshold >1/3 on complete-graph gap.

Sasada Theorem4 (direct printed p11) gives λ^*_{LR,1}(E,N)≥E κ_1/2 × λ^*_{LR,0}(E,N), and her Theorem3 cites exact unweighted λ^*_{LR,0}=(aN+1)/(N(2a+1))>0. These formulas are prior and their use needs only κ_1>0 now proved independently. Her mean-field normalization 1/N versus ours 2/(N−1) differs by factor 2N/(N−1), between 2 and4, so Δ_{1,N,1}>0 (indeed uniform). On unit mean energy shell, s=x_i+x_j≤N gives s^p≥N^(p−1)s for p∈[0,1]; at s=0 both sides valid as nonnegative. Consequently Δ_(p,N,1)≥N^(p−1) Δ_(1,N,1)>0 for every fixed N. This finishes §6 and supplies uniform mean-field gap.

Finally Sasada Theorem2 exactly λ^*_{p,N}(E)≥C(p,a) κ_p N^-2 λ^*_{LR,p,N}(E). Her proof in §3 (direct p20) is the moving-particle comparison, not disputed appendix. CPT §1.2 expressly credits successful nearest-to-mean-field reduction. κ_p independently positive above, and uniform mean-field proved §§2–6. Undo normalization (factor between2 and4) and use scaling to get λ^*_{p,N}(E)≥c'(p,a) E^p/N². No use of disputed Sasada Proposition2.2, sharp 3κtilde≥1, or Appendix. For p≥1 source valid theorem with fixed3 positivity already known; no new claim.

## 8. BGNST dependency closure and cold audit status

Apply a=p=1/2, scalar length 3N, mean scalar energy 2e/3. The parent BGNST manuscript's block lift comparison is valid: physical Dirichlet mixed law is exact Gamma aggregation, ball internal scalar bonds invisible, crossing scalar bonds contribute conditional weighted variance bounded by physical pair variance via total variance and scalar sub-pair sum≤physical sum. Parent's local two-step gap (normalized unit sum) and factor c0=1/(128π) check: two-step density lower dy/(8π²) on [1/4,1/2], minorization mass1/(32π²), form comparison I−P²≤2(I−P), stationary Beta(1/2,1), rate π. Parent's original actual source Eq30 and sharp upper via weighted Dirichlet covariance and cos test also mathematically pass; only source dependence on homogeneous gap was erroneous/unverified. Substitute nearest-path theorem here to remove that dependence. Full BGNST result must remain held until distinct auditors confirm this exact replacement; no self-certification.

This proof repairs precisely the sublinear homogeneous-Gamma input with a direct all-shape adaptation of CPT's method, which their §7 already suggested. It is broader than the ball–piston application but not a claim of first proof of an extensively studied theorem, or independent review yet. No experimental or deterministic billiards claims. No publication.
