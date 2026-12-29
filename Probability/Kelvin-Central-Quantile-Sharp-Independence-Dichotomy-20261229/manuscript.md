---
title: "A sharp independence threshold for central order-statistic bias"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For any fixed central quantile and bounded order-rank offset, the maximal signed bias in k-wise independent uniform samples is of exact order n^(-3/4) log n for k=2,3, and n^(-3/4) for every fixed k≥4. Exact moment-matching constructions show that a logarithmic loss remains at three-wise independence but disappears at four. A bounded-density tilt proves the lower bound for every fixed higher order. Rates transfer under smooth inverse quantile transformations; bounded density alone is insufficient."
---

# Main theorem and significance

Fix p∈(0,1), an integer k≥2 independent of n, and order rank j_n=np+O(1). Let B_{n,k,p} be the supremum of |E U_(j_n)−p| over all k-wise independent uniformly distributed observations U₁,...,Uₙ. Then, as n tends to infinity,

$$
B_{n,k,p}=\Theta_{p,k}(n^{-3/4}\log n)\quad(k=2,3).
$$

$$
B_{n,k,p}=\Theta_{p,k}(n^{-3/4})\quad(k\ge4).
$$

In particular the logarithmic loss persists through three-wise independence and is removed by four-wise independence. The lower bounds realize either sign, with exact finite-sample independence, not asymptotic moment approximations. The three-wise law constructed here has negative leading bias

$$
-\frac{\sqrt{c_p}}{128\sqrt{10}\log4}\,n^{-3/4}\log n,\quad c_p=\sqrt{12p(1-p)}.
$$

No optimal leading constant or growing-k assertion is claimed.

The original problem of Philip Weiss [1] asks about the pairwise independent uniform median and whether fixed higher-order independence improves the estimate. Our earlier manuscript determined the sharp pairwise odd-median rate; the theorem here addresses all fixed independence orders ≥2 and all fixed central quantiles. There is extensive earlier work by Kemperman [2] and Papadatos [3] on moment and distribution bounds for limited-independent order statistics, Okolewski's 2018 occupancy generalization [4], and joint CDF/finite-valued expectation bounds [5]. We explicitly credit the multinomial factorial-moment characterization, dyadic chaining, and standard CLT machinery. The distinction here is the exact asymptotic signed expectation under a single joint law; pointwise CDF sharpness need not be simultaneous. Related Bahadur–Kiefer iid and dependent-process quantile expansions do not directly supply an extremal finite-independence bias law. No exact matching theorem was found in the inspected sources, while full access to some older chapters was unavailable. We make no definitive priority assertion.

# 1. Uniform upper via fourth moment and local chaining

For observations U_i, define S(I)=Σ(1_{U_i∈I}−|I|). Pairwise independence gives E S²≤n|I|. Four-wise yields by direct expansion
 E S(I)^4 ≤ n|I|+3n²|I|².
Indeed terms with any singleton centered factor vanish; only fourth powers of individual centered indicators (≤|I|) and pairs of squares (≤|I|²) remain. Let J interval length r≤1 with a fixed start endpoint. For nr≥1, local centered partial counts X(t)=S([start,t]) (endpoint conventions half-open, no effect a.s.) satisfy
 ||sup_{t∈J}|X(t)||_4 ≤ C sqrt(nr).
Proof: recursively bisect J, use level ell cells length r/2^ell. L4 norm of largest cell increment ≤(Σ E|S(cell)|⁴)^(1/4)≤C[(nr)^1/2 2^{−ell/4}+(nr)^1/4]. At resolution K=ceil(log2(nr)), any prefix ending at gridpoint decomposes into at most one cell per level 0..K. Arbitrary prefix differs by partial cell; by count monotonicity absolute difference bounded by total count in its cell plus n cell length, hence ≤max_cell |S(cell)|+2 nr/2^K≤max+2. Minkowski, geometric sum and (nr)^1/4(1+log(nr))≤C sqrt(nr) for nr≥1. This proves bound, also reflected interval ending at fixed endpoint, and clipped to [0,1] (if actual clipped length<1/n, use whole count L4 O(1), still ≤C sqrt(nr) for target r≥1/n). Identical argument with pairwise L2 cell bounds ≤sqrt(nr) each level gives ||sup||_2≤C sqrt(nr)(1+log(nr)).

Put Q=U_(j), empirical G_n(t)=n^{-1}Σ1_{U_i≤t}−t. Pairwise continuous marginals ensure almost surely no ties (finite union over pairs); G_n(Q)=j/n−Q exactly, and E G_n(p)=0. Thus E Q−p=j/n−p−E[G_n(Q)−G_n(p)]. For r≥C/n where |j−np|≤constant, event Q>p+r or Q<p−r forces deterministic count at p±r to deviate from mean by ≥nr/2 (absent cases if threshold outside [0,1]). Markov and four-wise moments give P(|Q−p|>r)≤C/(n²r⁴) for r≥n^{-1/2}, pairwise gives C/(nr²). Let r_l=2^l n^{-1/2}, cap at1. On |Q−p|≤r0, centered increment magnitude bounded by local sup over both sides, expectation ≤C sqrt(nr0)/n=C n^-3/4. On annuli r_{l−1}<|Q−p|≤r_l, Hölder L4 and tail probability exponent3/4 give contribution ≤ C n^-3/4 2^{l/2}2^{-3(l−1)}, summable. Pairwise L2 gives ≤C n^-3/4(1+log n)2^{l/2}2^{−(l−1)}, summable. Thus stated universal upper. No independence of increments required.

# 2. General p lower construction preserving all first k factorial moments

Fix p, c>0, μ=c sqrt n, q=μ/n, split [0,1] at a=p−q/2, b=p+q/2 (for large n both interior). Base law P counts (L,M,R) multinomial(n;a,q,1−b). Then M~Bin(n,q), conditional L~Bin(n−m,θ), θ=a/(1−q), independent of within-bin locations. Define X=L−(n−M)θ and δ=M−μ. E[X|M]=0, Var(X|M)=(n−m)θ(1−θ), θ→p. Let T={μ/2≤M≤2μ}; complement has exponentially small probability by binomial Chernoff. Let h(z)=clip(z/c,−1/2,1/2); choose fixed R0>c/2 so h nonpolynomial on [−R0,R0].
For m typical, standardized X/sqrt n = Z_n,m. In finite-dimensional polynomial space degree≤k, let P_n,m(z) be L² projection of h(z) w.r.t. conditional restricted measure 1_{|Z|≤R0} dP(Z|M=m). Define
 g_m(X)=K^{-1} 1_{|X|≤R0 sqrt n}[h(X/sqrt n)−P_n,m(X/sqrt n)].
Here K finite common constant chosen large enough so |g|≤1 for all sufficiently large n and typical m (justification below). For m atypical set g_m=0. Orthogonality gives E[X^l g_m(X)|M=m]=0 exactly for l=0,...,k. Tilt count law by density D=1+sign(δ)g_M(X) (or 1−... for negative bias). D in [0,2], E[D|M]=1. Every polynomial in (M,X) total degree≤k retains original expectation, hence every polynomial in (L,M,R) total degree≤k, because L=(n−M)θ+X, R=n−M−L are affine. Assign categories to all labels uniformly with these tilted counts, then independent uniform values within each bin. For s≤k distinct labels and requested bin categories with multiplicities r_i summing s, category joint probability is E[∏(C_i)_{r_i}]/(n)_s=∏ p_i^{r_i} by exact factorial moment identity of original multinomial. Conditional locations independent uniform in each assigned bin, giving exact k-wise independent uniforms. Exchangeable, joint density D (depends only counts) bounded by2.

Conditional CLT: for any sequence typical m=m(n), (n−m)/n→1 and θ→p, standardized centered binomial Z_n,m⇒ Z~N(0,p(1−p)). On compact [−R0,R0] all polynomial moments and h-weighted moments converge (bounded with discontinuities only at endpoints, atomless Gaussian). Gram matrix of powers degree0..k tends positive-definite Gaussian restricted Gram (nonzero polynomial square integrates positively). Hence for all sufficiently large n projections exist and coefficients converge to limiting projection polynomial P_star; uniform over typical m by sequence contradiction. This yields common K bound on compact (choose >sup residual for all sufficiently large n). Also
 b_n,m=E[g_m(X)h(X/sqrt n)|M=m]
 =K^{-1} E[1_{|Z_n,m|≤R0}(h(Z_n,m)−P_n,m(Z_n,m))²|m]→b_star>0
uniformly typical. Strictness: h has slope break within [−R0,R0], cannot agree a.e. with any polynomial under positive normal density. This is explicit positive constant depending p,c,k,R0,K. No approximation in finite-n orthogonality; limiting normal only determines asymptotic magnitude.

# 3. Conditional order-statistic expansion

Let j=np+e with |e| bounded, and f_n(m,x)=conditional mean Q−p for base (same within-bin distribution under tilt). We claim
 f_n(M,X)=−X/n+(δ/n)[θ−1/2+h(X/sqrt n)]+R_n,
 E_P|R_n|=O_{p,c}(1/n).
Derive using exact order statistic expectations. Write L=n a−θδ+X, R=n(1−b)−(1−θ)δ−X and inside rank z=j−L=μ/2+θδ−X+e.
- If 1≤z≤m, f=q(z/(m+1)−1/2)=μ/n[(θ−1/2)δ−X+e−1/2]/(m+1). On T, |X|≤μ/2+|δ|+|e|, and difference from −X/n+δ/n[θ−1/2+clip(X/μ,−1/2,1/2)] is bounded by C/n[1+(|δ|+1)^2/μ]. Indeed μ/(m+1)−1=O((|δ|+1)/μ); |X/(m+1)−clip(X/μ)|≤C(|δ|+1)/μ using inside-rank inequalities. Expected bound O(1/n) since Eδ²≤μ.

- If z≤0 (left), exact f=a j/(L+1)−p=[pθδ−pX+ae−p]/(L+1). Here L≥j so denominator ≥np−C.  Replacing by np incurs remainder O((|X|+|δ|+1)(μ+|X|+|δ|+1)/n²)+O(1/n), L1 O(1/n) by E X²=O(n), Eδ²≤μ. Thus f=−X/n+θδ/n+remainder. For this branch X≥μ/2+θδ+e, so if clamp not upper saturated, its distance from 1/2 ≤(|δ|+|e|)/μ, extra E error O(1/n).
- If z>m (right), f=1−(1−b)(n+1−j)/(R+1)−p. Numerator over R+1 is −(1−p)[(1−θ)δ+X]+(1−p)−(1−b)(1−e). Here R≥n+1−j, denominator ≥n(1−p)−C; analogous bound gives −X/n+(θ−1)δ/n+O_L1(1/n), and X<−μ/2−(1−θ)δ+e implies lower clamp error O((|δ|+1)/μ). 
On T^c all displayed terms bounded O(1), Chernoff negligible. All constants may depend fixed p,c and rank offset bound but not n. This proves expansion.

# 4. Positive asymptotic lower and sharp rate for k≥4

Base iid E Q=j/(n+1)=p+O(1/n). Tilt bias change is E_P[signδ g_M(X) f_n(M,X)]. Conditional orthogonality to 1,X makes linear term and constant slope term vanish; remainder O(1/n) since |g|≤1. Therefore bias under positive tilt
 E_D Q−p=(1/n) E_P[|M−μ| b_n,M]+O(1/n).
Binomial CLT (M−μ)/sqrt μ⇒standard normal, bounded second moments give E|M−μ|/sqrt μ→sqrt(2/pi). Typical complement tail negligible by Cauchy-Schwarz+Chernoff, b_n,m bounded uniformly, typical b→b_star>0. Hence
 lim n^{3/4}(E_D Q−p)=sqrt(2c/pi) b_star>0,
negative tilt gives opposite limit. This holds for every fixed integer k≥1 because the projection includes degree one; for the theorem we use k≥4. Combined with four-wise upper yields Θ(n^-3/4) all fixed k≥4.

# 5. Smooth quantile transforms and density-jump obstruction

Let marginal distribution have bounded support, continuous strictly increasing CDF around its p-quantile ξ=H(p) with inverse quantile map H. Suppose H differentiable near p with H'(p)>0 and derivative locally Lipschitz (e.g. density positive and Lipschitz near ξ). The usual inverse transform H(U_i) preserves k-wise independence, and for any k-wise sample from continuous CDF use probability integral transform (or randomized transform if atoms; here assume continuous globally) to reduce to ordered U. For u near p, H(u)=H(p)+H'(p)(u−p)+O((u−p)^2). Quantile tails above imply E|Q−p|²=O(1/n) for four-wise and O(log n/n) for pairwise (integrate r*tail from n^-1/2 to1); fixed exterior neighborhood tail O(n^-2) or O(n^-1) respectively. Bounded support controls exterior Taylor remainder. Hence transformed bias equals H'(p) times uniform bias plus O(log n/n)=o(n^-3/4) in pairwise, O(1/n) four-wise. Sharp rate transfers: Θ(n^-3/4) fixed k≥4, the logarithmic rate for pairwise and three-wise independence established below transfers as well. 
Merely bounded density above/below does NOT suffice for same bias order: H(u)=u+a|u−p| for 0<a<1 is strictly increasing Lipschitz with slopes 1±a, bounded support, resulting density bounded above/below on support but jumps at H(p). Even iid U order statistic has E(H(Q)−H(p))=E(Q−p)+a E|Q−p|~a sqrt(2p(1−p)/pi) n^-1/2 by standard central order-stat CLT and bounded second moments. Thus smooth inverse at target is essential for rate claimed. No arbitrary bounded-density assertion.

# Three-wise logarithmic lower construction for all central p

# Three-wise lower: 1. Counts and exact conditional moment criterion

Set μ=c_p sqrt n, B=4^floor(log_4(n)/16), ell=log_4 B, a=p−μ/(2n), b=p+μ/(2n), q=μ/n, θ=a/(1−q). Split left [0,a], right [b,1], middle [a,b] into B equal bins. Draw M~Bin(n,q); conditional on m, N=n−m. Typical |m−μ|≤n^{5/16}; Chernoff P(atypical)≤2 exp(−c_p' n^{1/8}) for large n (variance O(sqrt n), deviation smaller than mean). Atypical conditional use ordinary multinomial (left count Bin(N,θ), middle multinomial(m;1/B), independent). Typical conditional construct integer nonnegative L,R=N−L,C_i with sum C=m, matching conditional first/second/third moments of independent outer binomial L and middle multinomial C. Equivalently for centered X=L−Nθ and δ_i=C_i−m/B: means zero, Cov X,C=0, Var X=Nθ(1−θ), E X³=Nθ(1−θ)(1−2θ), Cov C=(m/B)(I−11^T/B), third local tensor m times one centered uniform-category indicator tensor, all mixed third zero. These match all joint moments degree≤3 of (L,R,C_i). Unconditional moment matching follows by law of M. Uniform random assignment of n labels and independent uniform within assigned bins then gives exact 3-wise independence by multinomial factorial moment identity E∏(C_i)_r_i/(n)_r=∏p_i^{r_i} for r≤3. All probabilities real exact, counts integer.

# Three-wise lower: 2. 4-adic orthogonal matrix

Define the following skew wavelet matrix Q. On each 4-adic interval of size h=4^d, supported quarter-constant vectors u=(1,−1,−1,1), v=(1,−3,3,−1), w=(3,1,−1,−3). Norms² h,5h,5h, all mutually orthogonal across intervals/scales, complete zero-sum orthogonal basis. u,v have zero first moment as well. Normalize to e_I,f_I,g_I. Q=Σ(e_I f_I^T−f_I e_I^T); Q^TQ=P_sel projection onto e,f, Q·1=Q·index=0, Q skew, diag zero, sqrt5 B Q integer. Lower-triangle sum Σ_{j>i}Q_ji=Bell/(4sqrt5): for each 4-adic support of size h, same-quarter pairs contribute zero and the raw lower-triangle sum of u_a v_b−v_a u_b over quarter pairs is 4. Each pair occurs (h/4)^2 times and normalization divides by sqrt5 h, giving h/(4sqrt5); summing each of ell scales yields Bell/(4sqrt5). Anti-triangle sum Σ_{j+i<B−1}Q_ji=0 because region symmetric under transpose and Q skew.

# Three-wise lower: 3. Local middle counts: exact third moment while reserving variance

Write m=8r+r_rem with r=B floor(m/(8B)) multiple of B, 0≤r_rem<8B. Set Kmain=4r/B and amplitude A=sqrt5 B floor(sqrt(B Kmain/5)/B), η=A²/B≤Kmain. Thus A/sqrt(m/2)→1 uniformly typical. Choose independent J uniform 0,...,B−1 and sign S uniform ±1. Let Y_i=A Q_{J,i} (integer) and use S Y_i in counts. It has mean zero, covariance η P_sel, all third moments zero by sign. Independently form H as sum of raw wavelets with independent symmetric centered integer coefficients, variance (Kmain−η)/raw norm² for selected e,f and Kmain/raw norm² for w. Realize exact variance v by support 0,±ceil√v (probabilities v/[2(ceil(sqrt(v)))²]), (zero v deterministic). H mean0 and covariance Kmain(I−11^T/B)−ηP_sel; symmetric hence third all0. 
Independently Z~Mult(r;1/B,...), T~Mult(r_rem;1/B,...). Set
 C_i=8r/B+S Y_i+H_i+2(Z_i−r/B)+T_i.
These are integer sum m, conditional mean m/B. Cov: SY+H Kmain P, scaled Z contributes 4r/B P, T contributes r_rem/B P, total (8r+r_rem)/B P=m/B P. Third central tensor: 2×centered multinomial Z contributes 2³r times single-draw centered tensor, T contributes r_rem times, total m. Independent centered components have third moment tensor additive (mixed terms with singleton independent centered vanish). SY+H symmetric, hence zero third as required. This variance reservation is exactly Kmain=4r/B. 
Deterministic nonnegativity: baseline 8r/B, scaled Z deviation≥−2r/B, Y_i=O(A)=O(sqrt m), H_i=O(sqrt(Kmain)+ell) by geometric wavelet bounds: at each scale a single support contributes, the Q entries there have magnitude O(1/h), and H integer coefficients have size O(sqrt(Kmain/h)+1); geometric sums give the stated estimates. As m/B grows faster than sqrt m, all C_i>0 uniformly for large n, regardless Z spikes. Counts sum exactly m. The geometric wavelet bounds are: prefix |Σ_{i<h}Y_i|≤C sqrt m ell (each scale contributes O(A)), H prefix≤C(sqrt m+B) because only one support interval per scale is cut by the prefix and all full supports have zero sum. This contribution is O(sqrt(Kmain h)+h) summed over scales; remainder T prefix centered≤8B. Z prefix is Bin(r,h/B), so by Hoeffding+union over h=0,...,B, conditional probability that max_h |Σ_{i<h}(Z_i−r/B)| >n^{5/16} bounded ≤2(B+1) exp(−c n^{1/8}). On complementary event, for δ_i and P_j=Σ_{i<j}δ_i,
 max_i |δ_i| + max_j |P_j|=O(n^{5/16})
uniformly typical m (individual Z deviations are differences of two prefixes). This is o(m/B) since m/B≥c n^{7/16}. Even on rare event all counts and deviations bounded by O(n), allowing exponentially small integrated errors.

# Three-wise lower: 4. Outer count exact mean, variance, and cubic moment for arbitrary θ

Let s=floor(n^{1/4})≥2, N=s³u+v with u=floor(N/s³), 0≤v<s³. Draw independent L_aux=s Bin(u,θ)+Bin(v,θ). Its mean (s u+v)θ, variance V_aux=(s²u+v)θ(1−θ)=O(n^{3/4}), third central moment (s³u+v)θ(1−θ)(1−2θ)=Nθ(1−θ)(1−2θ), exactly target. Leave main mean M0=(s³−s)u θ and main variance V0=(s³−s²)u θ(1−θ). These sum with aux mean/variance to target. V0=n p(1−p)+O_p(n^{3/4}), so V0>0 large uniformly typical m.
Construct integer W0 with mean M0 and zero third central moment, variance v0≤4 and |W0−M0|≤2. Write μ0=floor M0, f=M0−μ0. If f=0 deterministic; if f=1/2 symmetric nearest two integers. If 0<f<1/2, take mixture of two mean-f 2-point distributions on {0,1} and {−1,1}: first central third f(1−f)(1−2f)>0, second (1+f)(1−f)(−2f)<0. Mixture weight chosen to cancel exactly (same mean). If 1/2<f<1, nearest {0,1} gives negative, {0,2} positive third f(2−f)(2−2f)>0; mix similarly. Shift by μ0. All support distance≤2, variance≤4. Independent of everything.
Choose t=2 floor( sqrt(12(V0−v0−1)/(B²−1))/2 ), largest even below root, valid positive for large n. Let W1 independent symmetric centered integer with variance V1=V0−v0−t²(B²−1)/12≥1, support 0,±ceil√V1. By rounding bound V1=O(B sqrt n+B²+1). Set
 L=L_aux+W0+W1+S t((B−1)/2−J), R=N−L.
Integer since t even. Mean exactly Nθ and variance exactly V_aux+v0+V1+t²(B²−1)/12=Nθ(1−θ), since J var (B²−1)/12. Third centered tensor pure L: symmetric signed J term zero, W0 zero skew, W1 symmetric, aux supplies exact target, all independent. L,R nonnegative for every outcome large n: L_aux∈[0,su+v]=O(n^3/4), W0=M0+O(1)=pn+O(n^3/4), W1 small, signed J term O(sqrt n), hence L=pn+O(n^3/4) uniformly and N=n−O(sqrt n). 
Mixed outer/local: centered joint vector (X,δ) decomposes into independent centered components: (S t((B−1)/2−J), S Y_J) jointly centrally symmetric, then pure outer L_aux−mean,W0−M0,W1, pure middle H,2(Z−r/B),T−r_rem/B. The joint signed component has zero all cubic tensor by global sign; mixed covariance zero since Q kills constant and index. All independent centered components yield zero mixed third tensor (cross terms containing independent singleton vanish). Exact conditional first, second, third moments match as required. In particular this argument handles θ unequal to 1/2, no assumed outer symmetry.

# Three-wise lower: 5. Intended bin localization and integrated remainder

Write X=L−Nθ. Define J_star=J for S=+1, B−1−J for S=−1. Then X=t((B−1)/2−J_star) + noise, where noise=(L_aux−mean)+(W0−M0)+W1. Aux deviation |L_aux−mean|≤C n^{13/32} except probability ≤C exp(−c n^{1/16}) conditional typical m: Hoeffding on Bin(u,θ) with threshold n^{13/32}/s and on Bin(v,θ) threshold n^{13/32}, with u=O(n^{1/4}),v=O(n^{3/4}); exponent in each at least constant n^{1/16}. W0 bounded2, W1=O(sqrt(B sqrt n)+B+1)=o(n^13/32). Moreover
 |t B−μ|=O(B+μ/B²+n^{1/4}+1),
 because V0=n p(1−p)+O(n^{3/4}); square root changes by O(n^{1/4}), factor B/sqrt(B²−1)=1+O(B^-2), rounding t by<2. This is o(m/B) (B→∞). Also |m−μ|≤n^5/16=o(m/B). Thus
 X=(m/B)((B−1)/2−J_star)+o(m/B)
uniformly on good aux event. Middle rank z=j−L=μ/2+θ(M−μ)−X+e (j=np+e). Therefore z−J_starm/B=m/(2B)+o(m/B) uniformly. Combine local good event §3; P_J_star,δ_J_star=o(m/B), so true rank lies strictly in intended middle bin J_star for every good outcome, including first/last bin. Failure probability exponentially small uniform typical m. 
Set K=m/B and v_rank=(z−J_starK)/K; on good event v_rank=1/2+o(1). Conditional mean order stat at all counts (given good) is
 F=a+ (μ/(nB))[J_star+(z−J_starK−P_J_star)/(K+δ_J_star+1)].
Compare affine baseline
 F0=a+ (μ/(nB))(J_star+v_rank)=p+ μ/(nm)[(θ−1/2)(m−μ)−X+e].
Exact F−F0=−(μ/(nB))(P_J_star+v_rank(δ_J_star+1))/(K+δ_J_star+1).
Replace denominator by K; on good event incurred error bounded
 C μ/(nB) (|P|+|δ|+1)(|δ|+1)/K²
 ≤ C B n^{5/8}/(n μ)=O(n^{-13/16})=o(n^-3/4).
Here μ≈sqrt n, B≤n^1/16. On bad event F remains in [0,1], F0 and first-order correction at worst polynomially bounded in n: all counts ≤n, |X|≤n, |z|≤2n, K≥1, so every expression magnitude ≤poly(n). Thus expectation error from rare event exp(−c n^1/16) is negligible, not merely high-probability claim. We may compute expectation of first-order approximation over ALL outcomes conditional typical m.
E[v_rank δ_J_star|m]=O(sqrt m), because v_rank determined by J,S and outer auxiliary/W, independent of middle H,Z,T residuals with conditional mean zero for selected J_star. Its only conditional mean term S Y_{J,J_star} bounded C sqrt m, and E|v_rank|=O(1) by good bound and exponential bad tail. E v_rank=O(1). Main prefix:
 E[P_J_star|m]= A/(2B)[Σ_{j>i}Q_ji−Σ_{j+i<B−1}Q_ji]
 =Aell/(8sqrt5), using symmetric anti-triangle cancellation. Residual prefix mean zero conditional J_star. Therefore
 E[F|m]=p+ μ/(nm)[(θ−1/2)(m−μ)+e]− μ Aell/(8sqrt5 n m)+O(n^-3/4+n^-13/16),
uniformly m typical. (The diagonal term after multiplication μ/(nm)=O(1/n) gives O(sqrt m/n)=O(n^-3/4), smaller than log.)
Atypical m has exponentially small probability and F bounded. Averaging baseline term: E[(M−μ)/M 1_typ]=O(1/μ), since Eδ=0 and δ(1/m−1/μ)=−δ²/(m μ) on typical, Eδ²≤μ, omitted δ tail exponentially tiny by bounded n. Thus baseline drift O(1/n), likewise e term. A/sqrt(m/2)→1 uniformly, μ/m→1, ell~log n/(16 log4), typical probability→1. Leading asymptotic −sqrt(c_p)/(128sqrt10 log4) n^-3/4 log n as stated.

For p=1/2 this construction remains valid, including even/odd n order rank. Outer aux need not be omitted; exact skew target zero since θ=1/2. The simpler symmetric odd-median construction uses an imbalance with parity control; this proof avoids a special parity constraint by using integer L and mean-corrected W0. Atypical reflection exactly centered for odd median optional; general p uses explicit exponential concentration and bounded conditional mean. 

# Verification and scope

Two independent internal cold referees reconstructed the complete all-p three-wise exact count law including its fractional mean/zero-skew auxiliary, third mixed moments, anti-triangular cancellation, deterministic bin validity on the high-probability event and integrated exponential remainder. Both also independently checked the higher-independence lower and upper bounds; a third referee independently reconstructed the polynomial projection tilt and smooth inverse transform. The independent checks included 5,440 covariance entries, 83,200 cubic tensor entries, 400 cross moments, 800 rank-localization bounds, and 5,050 fractional mean mixtures over distinct parameters. The included standard-library exact Python code verifies 2,720 local covariance entries, 41,600 local cubic entries, 400 worst-case bin inequalities, and the conditional outer mean/variance/skew for nonsymmetric p; another code file checks 40 exact projection systems and 250 zero-moment equalities. These certificates supplement the analytic proof. No simulation, growing-k rate, optimal leading constant, or external peer review is claimed.

# References

[1] Philip Weiss, How biased can the median of pairwise independent uniform variables be?, MathOverflow 519948 (December 2026). https://mathoverflow.net/questions/519948/how-biased-can-the-median-of-pairwise-independent-uniform-variables-be.

[2] J. H. B. Kemperman, Bounding Moments of an Order Statistic When Each k-Tuple is Independent, in Distributions with Given Marginals and Moment Problems (1997), 291–304. DOI 10.1007/978-94-011-5532-8_34.

[3] N. Papadatos, Distribution and expectation bounds on order statistics from possibly dependent variates, Statistics & Probability Letters 54 (2001), 21–31. DOI 10.1016/S0167-7152(01)00014-1.

[4] A. Okolewski, An extension of Kemperman's characterization on k-independence and its application, Journal of Mathematical Analysis and Applications 466 (2018), 880–895. DOI 10.1016/j.jmaa.2018.06.026.

[5] A. Okolewski and B. Blazejczyk-Okolewska, Tight Bounds for Joint Distribution Functions of Order Statistics Under k-Independence, Entropy 27 (2025), 1250. DOI 10.3390/e27121250.

