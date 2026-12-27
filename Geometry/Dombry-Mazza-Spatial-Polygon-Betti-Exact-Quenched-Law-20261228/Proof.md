# Exact spatial polygon-space Betti distribution and correction of two published total-Betti asymptotics

Internally audited theorem. Direct primary sources, exact proof. 

## 1. Source, priority, and scope

Clément Dombry and Christian Mazza, Some remarks on Betti numbers of random polygon spaces, Random Structures & Algorithms 36 (2010), 67–84, DOI 10.1002/rsa.20291. Published journal PDF on first author's own website https://cdombry.perso.math.cnrs.fr/%5BD9%5D.pdf, §4.2 Proposition4.2(3) p78 explicitly claims mean total Betti number of random spatial polygon space asymptotic to n 2^(n−2); proof p79. Proposition4.4 p81 explicitly claims n^(-1) 2^(-n) total Betti converges weakly to 1/4 under the same iid length model. Both claims are false, already contradicted by their exact Eq7. The source assumptions include diffuse positive iid lengths with a finite exponential moment, covered by our weaker finite second moment. The latest arXiv https://arxiv.org/abs/0809.2082 and PDF https://arxiv.org/pdf/0809.2082 retain the claims. No accepted erratum asserted.

Important prior: the same paper's Proposition3.2(3), printed p75, arXiv PDF p9, ALREADY proves the annealed central unnormalized Betti profile for iid lengths, in the form C(α)=∫_(2|α|)^∞ φ(u) P(|Z|<u μ/σ) du, where μ is mean length and σ the length standard deviation. Our law below uses this same profile, extends it to deterministic triangular lengths (uniform over degree, hence quenched), normalizes it exactly with all moments and explicit independent convolution law, including the ρ=1 endpoint, and corrects contradictory total-Betti claims. The source's own Proposition3.2(3) plus suitable global tail bound already implies the corrected annealed order; no novelty claim for merely deriving this unnormalized profile.

Choi–Kiem, Asymptotic distribution of the Betti numbers of overline M_{0,n}, PNAS 123 (2026), DOI 10.1073/pnas.2601111123, direct arXiv https://arxiv.org/pdf/2601.08369 §5.3 pp13–14, considers odd-n equal-weight GIT quotient (P¹)^n//SL₂ with partial binomial coefficients and observes clear nonnormality. Precise full law follows in our equilateral endpoint. The separate question of where asymptotic normality appears in the sequence of blowups from this quotient to the moduli space is NOT answered. Polygon spaces are classically identified with symplectic/GIT quotients for admissible rational lengths; arbitrary real lengths here refer to actual spatial polygon spaces, not a claim of algebraic polarization at irrational weights. Direct primary Hausmann–Knutson, The cohomology ring of polygon spaces, Ann. Inst. Fourier 48 (1998), 281–321, Cor4.3, https://arxiv.org/pdf/dg-ga/9706003 p14 and https://www.numdam.org/article/AIF_1998__48_1_281_0.pdf, gives the exact even-cohomology Poincaré polynomial used below (also Dombry–Mazza Eqs5–7). These prior topology and chamber-count formulas are not new.

Fresh direct searches of exact 0809.2082, Dombry–Mazza exact correction, polygon Betti limit and WRS/Hexagon/AIProofWatch/certXiv returned original paper and mirrors, not a matching correction or deterministic theorem. Current live repository exact searches 0809.2082, Dombry Mazza polygon Betti and 2601.08369 returned no hits at time of query (latter Hilbert proof already known to our separate lane and not duplicated). Negative gates provisional.

## 2. Statements

Let n≥3, ℓ=(ℓ_1,...,ℓ_n)>0 be generic (no signed sum zero), satisfying strict polygon inequality max ℓ_i<sum of others. Denote spatial polygon space
 N_ℓ={ (v_i)∈(S²)^n : Σ ℓ_i v_i=0 }/SO(3).
It is smooth compact of real dimension 2(n−3). Write b_k=dim H^(2k)(N_ℓ;Q), k=0,...,n−3, and B=Σ b_k; odd cohomology vanishes. Define random half-degree K by P(K=k)=b_k/B.

For every n and every generic ℓ,
 B ≤ 2^(n−1)√(n−1)/2.                                  (1)
Indeed sharper coefficient-by-coefficient upper envelope
 b_k ≤ Σ_(j≤min(k,n−3−k)) binom(n−1,j)                  (2)
is attained simultaneously by equilateral odd n and a sufficiently small generic equilateral perturbation for even n. Thus (2) gives exact finite maximum in either parity, a direct consequence of prior count formulas.

Consider deterministic triangular length arrays, relabel longest ℓ_n=L, put N=n−1, s_n²=Σ_(i≤N) ℓ_i², and assume
 L/s_n→0,  ρ_n=Σ_(i≤N) ℓ_i/(√N s_n)→ρ∈(0,1].         (3)
Let x_{n,k}=2(k−(n−3)/2)/√N. Set φ,Φ standard normal density and distribution function. For 0<ρ<1 put a=ρ/√(1−ρ²), wρ(u)=2Φ(a u)−1 (u≥0); for ρ=1 let w1(u)=1 for u>0. Define
 Hρ(x)=∫_|x|^∞ φ(u) wρ(u) du,
 Jρ=∫_0^∞ u φ(u) wρ(u)du=ρ/√(2π).
Then
 sup_k |2^(-N)b_k−Hρ(x_{n,k})|→0,                      (4)
 B/(2^N√N)→Jρ,                                          (5)
 sup_k |(√N/2)P(K=k)−Hρ(x_{n,k})/(2Jρ)|→0.            (6)
The rescaled K converges in distribution and every absolute polynomial moment to the density hρ=Hρ/(2Jρ).
Equivalently, with independent G standard normal, U uniform on [−1,1], and R Rayleigh with density r e^(−r²/2), r>0,
 Xρ law = √(1−ρ²) G + ρ U R.                           (7)
In particular it is strictly non-Gaussian for each ρ>0, with Var Xρ=1−ρ²/3 and fourth cumulant 4ρ⁴/15. Thus Var K/n→(1−ρ²/3)/4. The exact equilateral GIT limit ρ=1 is uniform on a random Rayleigh interval, with density √(π/2)Φ(−|x|). The ρ→0 endpoint of this FAMILY of limits is Gaussian; (3) deliberately assumes positive limiting ρ and makes no arbitrary joint sequence assertion for ρ_n→0.

For iid positive diffuse lengths with finite nonzero second moment m2 and mean μ, (3) holds almost surely for the nested iid sample, with ρ=μ/√m2. Hence (4)–(7) hold almost surely conditional on lengths. Moreover every positive moment of B/(2^(n−1)√(n−1)) converges to the corresponding moment of Jρ. In particular
 E B ~ μ/√(2π m2) · 2^(n−1)√(n−1).                    (8)
This disproves Dombry–Mazza Prop4.2(3) and Prop4.4 t=1, and gives their corrected first/all moments and weak law. The normalized half-degree law under the averaged Betti coefficients has the same limit and all moments. No exponential moment needed.

## 3. Exact short-subset representation; universal contradiction

For a subset I⊂[N], call I short if I∪{n} has length sum less than its complement in [n], equivalently Σ_(i∈I)ℓ_i<(Σ_(i≤N)ℓ_i−L)/2. Let a_j count short subsets of size j, and set a_j=0 outside 0≤j≤N. Hausmann–Knutson Cor4.3 gives
 Σ_k b_k u^k = (Σ_j a_j u^j − Σ_j a_j u^(N−1−j))/(1−u).
Since L>0 no size N short subset, so no negative power. Consequently
 b_k=Σ_(j≤k) a_j−Σ_(j≥N−1−k) a_j,                     (9)
 B=Σ_j (N−1−2j)a_j.                                    (10)
The latter follows evaluating at u=1 by differentiation (also source Eq7).

Take independent Rademacher ε_i with subset I={i:ε_i=+1}; define
 T_N=N^(-1/2)Σ ε_i, V_N=s_n^(-1)Σ ℓ_i ε_i, δ_N=L/s_n.
Then |I|=(N+√N T_N)/2, and short event is exactly V_N<−δ_N. Therefore
 B=2^N E[(-1−√N T_N)1_{V_N<−δ_N}].
Since T_N symmetric variance1, for every event E,
 E[(-1−√N T_N)1_E]≤√N E[(-T_N)_+]≤√N/2.
This proves (1) and immediately contradicts asserted n2^(n−2) mean, and even forces n^(-1)2^(-n)B→0 uniformly deterministically. The source proof p79 drops the order-√n centered term by replacing K/n by its mean while retaining n-scale prefactor; exact Eq7 resolves issue without any probabilistic hypothesis.

For (2), (9) gives b_k≤Σ_(j≤k) binom(N,j); Poincaré duality b_k=b_(n−3−k) gives minimum index. For odd n=2r+1 equilateral, a_j=binom(N,j) exactly j≤r−1 and zero else, so for k≤floor((n−3)/2)=r−1 first sum complete, second empty. For even n=2r near equilateral, every size j+1≤r−1 is short and every size j+1≥r+1 long; j=r−1 may vary but for k≤floor((n−3)/2)=r−2 second sum starts N−1−k≥r, excluding any ambiguous value, first stops before it. Generic perturbations exist in every neighborhood by removal of finitely many hyperplanes and strict polygon inequality holds for n≥3. Thus coefficientwise equality proven (n=3,4 inclusive). This envelope is prior-derived and does not assert a first finite maximization result.

## 4. Deterministic CLT and exact uniform profile

Under (3), (T_N,V_N) has covariance [[1,ρ_n],[ρ_n,1]], and converges jointly to standard bivariate normals (T,V) with corr ρ, including degenerate ρ=1. For any fixed linear combination, each independent summand bounded by |c1|/√N+|c2|L/s_n→0, total variance converging, so bounded Lindeberg CLT applies, or convergence to0 in L² if limiting variance0. Both marginals of limit are continuous regardless of degeneracy.

By (9), after converting integer thresholds,
 2^(-N)b_k = P(T_N≤x_{n,k}−2/√N,V_N<−δ_N)
             −P(T_N≥−x_{n,k},V_N<−δ_N).               (11)
This equality includes possible zero-mass endpoints because first condition exact and second inclusive. If x_{n,k}→x, convergence of each probability follows from joint weak limit since event-boundaries each contained in union of fixed coordinate lines and both normal marginals continuous. It holds uniformly in x: the distribution functions x↦P(T_N≤x,V_N<−δ_N) are uniformly convergent to continuous F(x)=P(T≤x,V<0), by monotonicity and finite-grid approximation on compact interval and tight marginal tails; including strict vs nonstrict changes at most maximal lattice atom which tends zero (also from normal weak convergence). The threshold shift 2/√N negligible by uniform continuity. Thus uniform limit F(x)+F(−x)−1/2. For x≥0, conditioning on T=t and normal symmetry gives
 F(x)+F(−x)−1/2 = ∫_x^∞ φ(u)[P(V<0|T=−u)−P(V<0|T=u)]du
                =∫_x^∞ φ(u)wρ(u)du.
For ρ=1, V=T a.s. yields same with w1=1. Symmetry extends to all x. This proves (4).

For total B, use (10) and uniform integrability of T_N (variance1) with continuous boundary V=0:
 B/(2^N√N)→−E[T 1_{V<0}]=−ρ E[V 1_{V<0}]=ρ/√(2π).
Thus (5) and (6). Alternatively ∫ Hρ=2Jρ by Tonelli, ∫_0∞u φ(u)wρ(u)du=ρ/√(2π) via integration by parts with w'=2aφ(a u); endpoint direct. For moment convergence, (9) and duality imply for x_{n,k}≤0 that 2^(-N)b_k ≤ P(T_N≤x_{n,k}−2/√N)≤exp(−x_{n,k}²/2) by independent Rademacher Hoeffding (mgf cosh t≤exp(t²/2)). Reflect to positive x. The lattice grid spacing 2/√N and normalizing mass (5) therefore bound normalized polynomial tail sums by constants times Gaussian integrals uniformly beyond any R. Compact Riemann sums using (6) converge, hence all absolute polynomial moments. No unproven local limit assumption beyond elementary bivariate CLT.

## 5. Exact independent convolution representation

Let X1=U R as in (7). Its density for x≥0 is ∫_x∞ (1/(2r)) r exp(−r²/2)dr=√(π/2)Φ(−x), equal to H1/(2J1). By symmetry same for x<0. Its derivative away from0 equals −sign(x) φ(x)/(2J1). Write g_s Gaussian density variance s², and qρ(x)=ρ^(-1) h1(x/ρ). Then in distribution derivatives
 qρ'(x)=−sign(x) φ(x/ρ)/(2J1 ρ²).
For 0<ρ<1 set s=√(1−ρ²). Convolution derivative is well-defined in L¹ as qρ continuous, Lipschitz, integrable derivative. Represent joint normals V∼N(0,1), T=ρV+sG, G independent. Then
 (qρ*g_s)'(x)=−(2J1ρ)^(-1) ∫ sign(v) φ(v)g_s(x−ρv)dv
             =−(2Jρ)^(-1) φ(x) E[sign(V)|T=x]
             =−φ(x)(2Φ(a x)−1)/(2Jρ).
This equals derivative of hρ for every x (including x=0 by continuity). Both integrable probability densities vanish at infinity; derivative equality proves (7), endpoint trivial. Var R² expectation2, E R⁴=8 by exponential R²/2. Independent uniform U has E U²=1/3 and E U⁴=1/5. Thus Var X1=2/3, fourth cumulant=8/5−3(2/3)²=4/15. Add independent Gaussian and scale gives exact stated variance, cumulant and non-Gaussianity.

## 6. Iid lengths and source comparison

For iid diffuse positive lengths θ_i with E θ²=m2<∞, strong laws give Σ θ_i/n→μ>0 and Σ θ_i²/n→m2, and max_i θ_i²/n→0 a.s. (finite expectation implies Σ_n P(θ_n²>ε n)<∞ for every ε, then Borel–Cantelli and taking running maximum). Removing longest changes both sums negligibly in their normalized scales. Thus genericness a.s. for all n by finite signed-sum hyperplanes and independence/diffuseness; strict polygon inequality eventually a.s. from max/n→0 and positive mean. Empty early spaces can have B=0 and no K; no effect. Conditional deterministic theorem applies almost surely and global bound (1) gives bounded domination of EVERY positive total-Betti moment. For mean normalized degree law, coefficients E b_k/ E B; from (4) bounded by1, dominated convergence of supremum error gives annealed uniform local profile. For tails use deterministic b_k bound (2) with Rademacher Gaussian envelope, and (8) normalization. All moments converge. Same profile matches Dombry–Mazza Prop3.2(3) because a=μ/SD(length), x=2α in their centering. Their contribution explicitly credited. Corrected total law contradicts Prop4.2/4.4 independently even without CLT. No claim beyond finite second iid or positive-Lindeberg arrays, no full blowup transition, no higher-dimensional polygon-space analogue. Two independent internal mathematical and source audits passed.
