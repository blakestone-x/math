# Exact collective-coordinate Langevin importance optimization: conditional mixed-norm flux and arbitrary hidden-coordinate penalty

Two independent internal mathematical/source audits passed (one complementary audit from the author of the parent). Same source program; no external validation, software or experimental claim.

## 1 Source and result

Chak, Lelièvre, Stoltz, Vaes, *Optimal importance sampling for overdamped Langevin dynamics*, Bernoulli32(3) (2026)1827–1852 DOI10.3150/25-BEJ1934, arXiv2307.11744v1 https://arxiv.org/html/2307.11744v1 §6 lines904–912 explicitly proposes restricting the bias to a few collective variables and investigating the variance as a functional of free energy, particularly when observable depends only on those variables. Here solve the exact variational optimization for coordinate projection on arbitrary compact product flat torus, permitting arbitrary smooth positive correlated target and finitely many observables, and prove the free-energy marginal approximation alone can underestimate the best possible restricted variance by arbitrarily large factor even for a single observable depending only on the selected coordinate.

Parent all-density theorem [parent all-density theorem](../Proof.md) exact19223B SHA299ffff251670c14dc8f6a0e2be9078a24b77d59648866d0c6ebef0198c034fc gives source weighted Thomson formula from Lemma11 Eq20–21. Older essential mechanism Bouchitté–Buttazzo JEMS3(2001)139–168 Thm2.3/§4 DOI10.1007/s100970000027 (https://ems.press/content/serial-article-files/31487?nt=1) mass-constrained compliance via flux norm, prior explicitly credited. We use convex perspective and standard Hilbert-valued Riesz representation/Radon–Nikodym, not claim new general functional analysis. Direct conventional searches for CLSSV optimal collective coordinate variational flux and Langevin collective Beckmann search no matching transfer; adjacent Rotskoff–Mitchell–Vanden-Eijnden *Active Importance Sampling* 2022 §4.3 https://proceedings.mlr.press/v145/rotskoff22a/rotskoff22a.pdf concerns PDE committor learning and collective features, not current asymptotic variance. Prior source and live repository gates as parent; provisional. No final journal complete text accessed, numbering arXiv v1.

## 2 Coordinate restriction and mixed norm

Write D=X×Y, X=T^r, Y=T^(d−r) (1≤r<d), all 2π-periodic with ordinary Lebesgue volumes. Smooth strictly positive target probability density m(x,y). Define its marginal ρ(x)=∫_Y m(x,y)dy and conditional density a(x,y)=m/ρ, so ∫_Y a=1. For real smooth f_j, I_j=∫f_j m, positive λ_j, let G_j=√λ_j(f_j−I_j)m. Assume not all f_j constant. A smooth allowed source bias U=u(x) corresponds exactly to sampling density p(x,y)=q(x)a(x,y) with smooth strictly positive probability density q on X (choose e^(−u)=q/ρ). Every such bias admissible by compact source Remark10.

Use H=L²(Y;R^(d×k)) with Frobenius matrix norm. An admissible mixed flux is a finite H-valued Radon measure M on base X, interpreted as full vector flux J through pairing
 <J,A>=∫_X <dM(x), sqrt(a(x,·)) A(x,·)>_H
for smooth matrix test A on D. Equivalently J=sqrt(a) M relative to fiber Lebesgue; if M has density M(x,·) in base x this is usual field J(x,y). As a distribution impose −div J_j=G_j for each j, i.e.
 ∫_X <dM, sqrt(a) Du>_H=∫_D G·u
for every smooth vector u:D→R^k.
Define L(M)=|M|(X) its H-norm total variation, and B_X=min L(M) over this affine constraint. Then the exact infimum of source weighted CLT variance over smooth x-only biases is
 inf_u S(u)=2 B_X²,                                   (1)
and the set of all possible weak limits of minimizing q dx is precisely
 { |M_*|/B_X : M_* optimal in the mixed problem }.     (2)
Consequently all limiting full sampling measures are these base laws disintegrated with the unchanged conditional kernel a(x,y)dy. Exact dual:
 B_X=sup {∫_D G·u : u smooth periodic, sup_x (∫_Y a(x,y)|Du(x,y)|_F²dy)^(1/2)≤1}.   (3)

For smooth field J the mixed norm is exactly
 ∫_X (∫_Y |J(x,y)|_F²/a(x,y)dy)^(1/2)dx
 =∫_X ρ(x)[E_m(|J/m|_F² | x)]^(1/2)dx.
Thus this is L¹ over coarse coordinates, L² over hidden fibers, not merely a Wasserstein cost of marginal source. In particular conditional averaging does not generally commute with optimizing actual full variance.

## 3 Proof exact infimum, dual and every limit

The source weighted Thomson formula from parent, valid each smooth q, says S(q)/2=min_{−div J=G} ∫_D |J|²/(q a), with actual flux J_q smooth and divergence constraint. For ordinary fields M=J/sqrt(a), energy equals ∫_X ||M(x)||_H²/q(x)dx≥(∫||M||)^2≥B_X² by Cauchy–Schwarz. A smooth feasible reference J0 is obtained from source at U=0, smooth by elliptic regularity, so B_X finite and positive (nonzero G). 

For existence/dual consider the gradient subspace of C(X;H) formed by x↦sqrt(a(x,·))Du(x,·). The functional sending this to ∫G·u well defined because equal gradients imply constant vector difference and all G have zero mean. It is bounded by M0. Hahn–Banach extends with same norm, and standard vector Riesz theorem represents C(X;H)^* as H-valued regular measures of bounded variation because H is a real separable Hilbert space (reflexive and Radon–Nikodym property). Norm is total variation. This produces minimum B_X and dual (3), or alternatively weak-* compactness and norm lower semicontinuity prove existence. No pointwise differentiability assumptions on minimizing measures.

### Smooth recovery while preserving source constraint

Let M_* optimal, J_*=sqrt(a) M_* distributional flux. It is also finite ordinary Radon vector measure on D since H-valued measure has polar h(x,·) with H norm1 |M_*|-a.e., and
 ∫_Y |sqrt(a) h| dy≤(∫_Y a)^(1/2) ||h||=1.
Thus we may convolve J_* periodically in both variables. Use positive smooth product approximate identity ζ_ε(x)η_ε(y), each probability and supported within ε in torus distance. Let J_ε=J0+(J_*−J0)*ζ_εη_ε, which is smooth and exactly −div J_ε=G, by divergence-free difference, componentwise convolution. Define M_ε=J_ε/sqrt(a).

We verify mixed norm upper under convolution even when base marginal singular. Let b=sqrt(a), smooth and uniformly positive on compact D. Translate full flux J by small (s,t), i.e. x and y translation, and divide by b at destination. On base x this shifts H-valued measure of original M from x−s, and on fiber y applies isometric L² translation by t followed by multiplication by b(x−s,y−t)/b(x,y). Uniform operator norm ≤1+ω(ε), ω→0 by smooth positive b. Hence the translated weighted measure has total variation ≤(1+ω) L(M). Integrating translations against product mollifier gives the same upper bound by triangle inequality (can equivalently test against C(X;H) bounded norm1; avoids Bochner measurability subtleties of translations of singular measures). Smooth ordinary J0 satisfies weighted mixed norm convergence J0*ζ_εη_ε→J0 uniformly. Thus
 L(M_ε)≤(1+ω(ε)) B_X+o(1).
Weak-* convergence of M_ε to M_* in dual C(X;H) also holds: the adjoint translation acts strongly continuously on C(X;H), uniformly in x by compact range of test map, isometry of fiber translation and continuity of multiplier. Averaging the translated test shows convergence; J0 difference negligible. As each M_ε feasible, norm≥B_X, so strict convergence (weak-* and masses).

For smooth M_ε, define A_ε(x)=||M_ε(x)||_H, and smooth raw density q̃_ε,δ(x)=sqrt(A_ε²+δ²) for δ>0. Its square under root smooth by integrating smooth field square over compact fiber. q=q̃/∫q̃ positive smooth, hence actual source admissible. Energy of trial flux M_ε at q ≤(L(M_ε)+δ vol X) L(M_ε) since q̃≥A_ε and q̃≤A_ε+δ. Taking ε,δ→0 gives (1). Strict convergence of M_ε implies |M_ε|→|M_*| narrowly by weighted norm lower semicontinuity on nonnegative continuous test weights (apply test-weighted measures, norm lsc) and equality of total masses. Since q̃_ε,δ−A_ε L¹ norm≤δ vol X and masses tend B_X, the recovered qdx converges to |M_*|/B_X. This proves each optimal flux yields a true minimizing sequence.

Conversely, for minimizing smooth q_n choose actual source flux and M_n=J_qn/sqrt(a). Its mass L_n trapped B_X≤L_n≤sqrt(S(q_n)/2), so →B_X. Extract weak-* measure subsequence (C(X;H) separable and norm bounded), limit feasible, norm≤B_X hence optimal. Strict norm convergence again gives |M_n|→|M_*|. The quantitative equality deficit
 ∫_X (A_n/sqrt(q_n)−L_n sqrt(q_n))²dx=S(q_n)/2−L_n²→0
implies ∫|A_n−L_n q_n|→0. Thus q_n dx→|M_*|/B_X along subsequence, proving all weak limits (2). Full law convergence follows by integration against continuous test and conditional a smooth: x↦∫a(x,y)test(x,y)dy continuous. No claim for arbitrary nonsmooth collective maps or noncompact fibers.

## 4 Product and marginal lower bound

Suppose f_j=f_j(x) selected-coordinate observables. Marginal source G^X_j=√λ_j(f_j−I_j)ρ. For any mixed flux M, push horizontal J rows to X by integrating over Y, giving horizontal marginal vector Radon flux j satisfying −div_X j_j=G^X_j (use test independent y). Norm |j|(X)≤L(M) by Cauchy–Schwarz on each conditional probability fiber. Therefore B_X≥ordinary vector Beckmann B(G^X) on base. If target is product m=ρ(x)a(y), exact equality holds: take optimal base flux j (finite Radon measure) and lift J=(a(y) j(dx)dy,0). Distributional divergence horizontal equals a(y) G^X exactly; corresponding mixed measure M=(sqrt(a(y)) j(dx),0) has H norm per base polar =|j|, since ∫a=1. Hence the actual restricted optimum coincides with marginal computation in this product case. This is true equality of optimization values and recovery, not a Markov assumption on a projected trajectory.

## 5 Correlated target: unbounded penalty of hidden coordinate

The possibility of replacing the full problem by the marginal one when f=f(x), even with universal approximation factor, is false.

Construct on T^2 with x selected, y hidden. Choose smooth nonnegative probability densities b_+(y),b_−(y) supported in disjoint compact small arcs. Choose smooth periodic u(y) taking +1 on a neighborhood of supp b_+, −1 on neighborhood of supp b_−, with K=(1/(2π))∫|u'|²dy>0. Fix η∈(0,1); for ε∈(0,1) let conditional density
 a_ε(x,y)= (1−ε)[(1+η sin x)b_+(y)+(1−η sin x)b_−(y)]/2 + ε/(2π).
This is everywhere smooth strictly positive and integrates to1 in y. Target m_ε=(1/(2π))a_ε, uniform x marginal, f(x)=sin x, I=0. Associated source potential V=−log m_ε (normalization Z=1) smooth on compact torus. For each ε any smooth x-only source bias admissible. Since u' vanishes on both bump supports,
 ∫_Y a_ε |u'|²dy=ε K
uniformly x. Also expectation ∫_Y a_ε u = (1−ε)η sin x + ε mean_uniform u, and
 ∫_D G u=E_m[f(x)u(y)] = η(1−ε)/2.
Testing (3) with u/√(ε K) gives
 inf_{x-only bias} S ≥ η²(1−ε)²/(2 ε K).                        (4)
This lower bound also follows directly for each q from Poisson weak equation Cauchy–Schwarz, because ∫q(x) a_ε(x,y)|u'(y)|² dxdy=εK for all normalized q. Thus no hidden assumption about mixed-measure existence is needed for counterexample.

The marginal free-energy density is uniform x independently of ε. Scalar marginal optimum for f=sin is exactly 8/π² (source 1D formula, or dual horizontal gradient sgn cos x and flux cos x/(2π), as in other companion). The unrestricted full all-coordinate bias optimum is 2 W1((f−I)_+m,(I−f)_+m)^2 by parent and prior mass-optimization transfer. It is uniformly bounded above since point-to-point geodesic distance on compact torus ≤π√2 and total positive source mass=1/π (uniform marginal). In fact ≤4. Therefore both the marginal prediction and unrestricted full bias optimum stay bounded, while the best actual x-only bias variance diverges at least c/ε. Ratios to either bounded optimum become unbounded; both are positive (nonconstant f). This exhibits an intrinsic hidden-coordinate bottleneck rather than mere suboptimal optimization procedure, even though the observable uses only the selected coordinate. Extra unused uniform coordinates extend to any d≥2 with a hidden coordinate, no change to the same lower test.

These statements concern the exact continuous-time self-normalized estimator in the source, not independent draws or discrete time, and no numerical/speed claim. A separate smooth compact submersion companion extends beyond product; singular arbitrary collective maps and noncompact models remain outside scope.