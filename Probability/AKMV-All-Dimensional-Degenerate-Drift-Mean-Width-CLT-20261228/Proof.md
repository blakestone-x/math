# Degenerate drift: all-dimensional mean-width Gaussian fluctuations under finite second moments, and exact logarithmic variance under finite third moments

Independently internally audited proof, 28 December 2026. This is a higher-dimensional extension, **not** a first planar solve. Exact live repository internal prior Blake Stone Dec23 `Probability/AKMV-Remark1-4-Finite-Variance-Joint-Envelope-CLT-1015/paper.tex`, directly read on 27 Dec, already proves the entire planar joint upper/lower envelope CLT under finite second moments, including truncated variance centering, stationary two-sign Brownian covariance, finite-third actual logarithmic variance and Royen positivity. https://github.com/blakestone-x/math/tree/main/Probability/AKMV-Remark1-4-Finite-Variance-Joint-Envelope-CLT-1015. Its time truncation, logarithmic windows, blocking and positivity proof are PRIOR and directly generalized here; no duplicate first solution to AKMV Remark1.4. Public repo live exact-ID search 1909.12322 also gave planar heavy-tail variance and stable-envelope candidates; no matching all-dimensional V1 CLT in broad degenerate-drift/mean-width/log-CLT queries. The new substantive result is extension to every fixed dimension and any transverse covariance, with exact trace truncated-variance center despite nonuniform projection laws. Orthogonal angular integration requires a uniform scalar-centering argument given below. This also proves the all-dimensional finite-third actual variance asymptotic. No separate named open-problem count for prior planar result.

Primary probability sources: Akopyan–Vysotsky 2021 https://www.numdam.org/item/10.5802/ahl.100.pdf p1165 notes missing whole-planar-perimeter CLT in degenerate drift. Alsmeyer–Kabluchko–Marynych–Vysotsky (AKMV), arXiv:1909.12322 https://arxiv.org/pdf/1909.12322 Remark1.4 p3 asks joint upper/lower chain laws, Thm1.1 gives marginal finite-second CLT with truncated variance center, Thm1.5 gives marginal variance (9) under absolute third moment, Cor1.6 entire perimeter O(log n). §2.1 (11),(12) exact cycle representation with Gaussian smoothing extends arbitrary iid real increments; §2.2 Eq15 Feller count coupling. These and Dec23 planar resolution are fully credited. Cygan–Sandrić–Šebek arXiv:2202.12579 Prop4.4 p26 prior higher-d variance upper bound and associated source discussion. Vysotsky–Zaporozhets arXiv1506.07827 Cor3 exact first-intrinsic-volume mean formula after routine smoothing prior. Royen arXiv1408.1028 Gaussian correlation inequality, Donsker and elementary maximal inequalities are prior. Direct conventional/AI registry queries before this work show existing planar source and prior, not identical all-d mean-width CLT; novelty provisional, no external acceptance.

## 1. Model and theorem

Let d≥2 fixed, e unit, X_i=e+Y_i iid in R^d, where Y_i∈F=e⊥ almost surely, EY_i=0, E||Y_i||²<∞. Define covariance Q on F (possibly singular), S_k=k e+Σ_{i≤k}Y_i, K_n=conv{S_0,…,S_n}. V1 is first intrinsic volume, segment length, half planar perimeter. Let 
  Q_j=Cov(Y_1 1_{||Y_1||≤√j}),   C_n=(1/2)Σ_{j=1}^n tr(Q_j)/j.
Write W(t) Brownian motion in F with covariance tQ, and ν normalized sphere measure in F (two signs when d=2). For s∈R, a=e^{-s}, define
  H_s=(d−1) ∫_{S(F)} a sup_{t≥0} (−θ·W(t)−a t) dν(θ).
This is a stationary scalar process by Brownian scaling, with EH_s=(tr Q)/2, and set
  V(Q)=∫_R Cov(H_0,H_s)ds.
Integral absolutely convergent, 0<V(Q)<∞ if Q≠0, V(0)=0. Then
  (V1(K_n)−n−C_n)/√log n ⇒ N(0,V(Q)).                (1)
No hidden logarithmic moment assumption for exact center. If E||Y||² log_+||Y||<∞, then C_n=(tr Q/2)log n+O(1), giving usual logarithmic center. If E||Y||³<∞, then in addition
  Var V1(K_n)/log n → V(Q),                           (2)
i.e. exact positive finite logarithmic variance if Q≠0, and zero when Q=0 (deterministic segment). The theorem does not assert true variance convergence under finite second moment alone. Indeed the separate heavy-tail whole-hull variance result shows variance can grow far faster than log n for 2<α<3 even though this weak CLT holds. No higher-dimensional joint claims for unrelated intrinsic volumes.

For mean c e, c>0, divide all coordinates by c then multiply back. Center becomes nc+(1/(2c))Σ tr Cov(Y_1 1_{||Y_1||≤c√j})/j; the Gaussian variance coefficient is V(Q)/c² because H_s for covariance bQ has the law, jointly in s, of b times the process for Q (substitute t=b u in W_{bQ}(t)=_law b W_Q(t/b)). These factors match planar prior. The d=2 theorem is an immediate specialization of Dec23 prior and not newly claimed.

## 2. Angular support reduction and two independent end blocks

Put T_k=Σ_{i≤k}Y_i. For a>0, θ∈S(F), denote
 M_{n,L}^{θ}(a)=max_{0≤k≤n}(−θ·T_k−a k),
 M_{n,R}^{θ}(a)=max_{0≤k≤n}(−θ·(T_n−T_{n−k})−a k).
Define M^θ(a) for an infinite end walk analogously. Exact support integral
 V1(K)=κ_{d−1}^{−1}∫_{S^{d−1}} h_K(u)dσ(u)
equals integral of directional ranges over positive-longitudinal hemisphere, pairing u and −u. Parameterize u=(a e+θ)/√(1+a²), a≥0. Surface element is (1+a²)^{-d/2} da dσ_F(θ), where σ_F total mass (d−1)κ_{d−1}. The directional range is
 [a n+θ·T_n+M_{n,L}^{θ}(a)+M_{n,R}^{θ}(a)]/√(1+a²).
The θ-linear end term averages to zero; ∫_0∞ a(1+a²)^{-(d+1)/2} da=1/(d−1). Thus exactly
 V1(K_n)−n=(d−1) ∫θ ∫_0∞ w_d(a) (M_{n,L}^{θ}(a)+M_{n,R}^{θ}(a)) da dν,
 w_d(a)=(1+a²)^{-(d+1)/2}.                             (3)
For projected planar hull in e,θ, perimeter P_{n,θ} satisfies
 P_{n,θ}−2n=∫_0∞ w_2(a) [M_{n,L}^{θ}+M_{n,L}^{−θ}+M_{n,R}^{θ}+M_{n,R}^{−θ}] da.    (4)
Both formulas include degenerate segment projections.

For centered scalar increments with variance≤E||Y||², negative drift a, infinite maximum mean ≤(E||Y||²+a²)/(2a). Proof: Lindley W_{k+1}=(W_k+ξ_{k+1})^+, ξ=−θY−a; W_k has in law reversed iid maximum up to k, hence increasing mean; squared drift ≤−2a EW_k+Eξ², sum from W_0=0 and nonnegative terminal gives bound. Alternative finite horizon E M_{n,*}≤C√n by Doob. All bounds uniform θ.

For a_n=log n/√n, T_n^*=−log a_n=(log n)/2−loglog n, small slope integral (0,a_n) expectation O(1+loglog n) by splitting at n^-1/2 and min(C√n,C/a) on (0,1]. Slopes >1 have bounded expectation by monotonicity in a, mean at1, integrable weight. Replacing w_d by1 on [a_n,1] costs expectation O(1) by |1−w_d|≤C_d a² and C/a. Angular average and each projection separately have these error bounds uniform in θ, hence errors o_P(√log n).

Concatenate first floor(n/2) vectors of one independent infinite iid sequence with reverse of first ceil(n/2) from another. This is length-n walk exactly in distribution. For either orientation, probability that a time k≥floor(n/2) satisfies ||T_k||>a_n k is O((n a_n²)^−1)=O((log n)^−2), by dyadic blocks, vector Doob L² up to 2^{l+1}floor(n/2) and union bound. Apply both to actual finite walk and both infinite end copies. Outside this event every direction and every a≥a_n has its maxima in the respective end block, equal to infinite-copy maxima, because later candidates ≤0 and time0 supplies0. No independence between opposite signs on same endpoint is asserted. Thus (3) equals, up to o_P(√log n), the sum of two independent end integrals ∫_0^{T_n^*} H_s^{walk} ds, where H_s^{walk}=(d−1) angular average of a M^θ(a), a=e^{-s}. Similar formulas for each projected perimeter using the two signs, jointly in endpoints; only error **marginal** uniformity in θ is needed in centering later.

## 3. Vector extension of Dec23 log-window CLT

Directly adapt the Dec23 prior finite-second method, not a new strong approximation claim. For each infinite end define time-truncated independent vectors
  Z_i=Y_i 1_{||Y_i||≤√i}, A_k=Σ_{i≤k}Z_i.
Since Σ_i P(||Y_i||>√i)≤E||Y||², Borel–Cantelli implies D=Σ_i ||Y_i−Z_i||<∞ a.s.; sup_k||T_k−A_k||≤D. Replacing all endpoint maxima in retained integral has error at most D ∫_{a_n}^1 da≤D (times dimension/sign constants), negligible in probability. No integrability of D presumed.
For s≥0 put r=e^{2s},
  K_s(θ)=sup_{k≥0}(−θ·A_k/√r−k/r), 
  F_s=(d−1)∫θ K_s(θ)dν.
Define window K_{s,L}(θ) for L≥1, l=floor(r e^{-L}), b=ceil(r e^L), by max of0 and terms from k=l,…,b with A_k replaced by A_k−A_l. Let F_{s,L} its angular average. It depends only on increments l+1,…,b.

Here are explicit uniform vector estimates needed for extension. Since E Y_i=0, ||E Z_i||≤E||Y||²/√i, hence ||E A_k||≤C√k. Centered coordinates of Z_i for i≤N bounded by 2√N, each variance bounded, independent across i. Apply scalar maximal Bernstein to each coordinate, then union bound; for vector centered sums W_k=A_k−EA_k,
 P(max_{k≤N}||W_k||>x) ≤ C_d exp(−c_d x²/(N C+√N x)).
This follows standard exponential martingale Bernstein and holds uniform in deterministic N. Consequently early k≤B r for fixed large B have normalized sup norm bounded in every absolute moment, uniformly r≥1. For late dyadic k∈[rv,2rv], v≥B, choose B large so ||EA_k||/√r≤k/(2r). Then
 P(max_{rv≤k≤2rv}(||A_k||/√r−k/r)>h)
 ≤ C exp(−c(√v+h/√v)), h≥0,
by Bernstein at horizon ceil(2rv) since min((h+v)²/v,(h+v)/√v)≥c'(√v+h/√v). Integrate h^(p−1) and sum dyadic v: sup_s E sup_θ K_s(θ)^p finite for all p≥1; late positive maximum for k≥r e^L has L² norm≤C exp(−c e^{L/2}) with polynomial factors absorbed. Early k≤l, Doob L² on centered vector and mean bound give E max||A_k||²≤C l, normalized square≤C e^-L. Removing early and late candidates and base-shifting at l then yields
 sup_s || sup_θ |K_s(θ)−K_{s,L}(θ)| ||_2 ≤ C e^{-L/2}.        (5)
Window third moments uniformly bounded. These vector bounds imply every claim uniformly for angular averages and for any fixed direction's two signs, as used later. Distinct log times separated >L+1 have disjoint integer increment intervals, since e^{2t−L}> e^{2s+L+2}. Collections of such separated windows likewise independent.

For each fixed lag h, Donsker of vector iid walk on time scale e^{2s} plus finite modification gives same continuous Brownian W under rescaling. Fixed compact-horizon supremum is Lipschitz in uniform path norm simultaneously in θ, and angular average continuous. The omitted late terms go to zero in L² uniformly by the above estimate (also Brownian by standard drift). Thus (F_s,F_{s+h})⇒(H_0,H_h); joint higher moments bounded so covariance convergence. Likewise for any fixed set of directions. For t−s>4 choose L=(t−s)/2. Window independence and (5) plus Cauchy–Schwarz give
 |Cov(F_s,F_t)| ≤ C e^{-c|t−s|}.
Same bound uniform in θ for projected single or two-sign processes. Hence V(Q)=∫ Cov(H_0,H_h)dh absolutely finite. As prior, Cesàro averaging for each lag and dominated convergence yield for I_T=∫_0^T(F_s−EF_s)ds:
 Var(I_T)/T→V(Q).                                     (6)

For full CLT, choose long blocks of length T^{1/5} separated by gaps 2L_T+3 with L_T=4log T, remainder included in gaps. Total gap length o(T); its centered-integral variance≤C·gap length via exponential covariance. Replace long-block integrands by F_{s,L_T} centered: total L² error ≤2CT e^{-L_T/2}=o(√T). Block integrals now independent from disjoint raw vector increments; their third absolute moments ≤C b_T³ by Minkowski. Sum of third moments/T^{3/2}≤C b_T²/√T→0. Their total variance/T→V(Q) by (6) and error estimate. Lyapunov CLT for positive variance (otherwise Chebyshev) gives
 I_T/√T ⇒ N(0,V(Q)).
No appeal to stationarity of original modified walk. This proof mirrors and directly credits Dec23 prior planar §§3–4; the new angular vector bounds and exact center below are necessary to transfer to higher dimensions.

Positive V(Q): H_s is a nonnegative convex even functional of W's path because angle measure symmetric, supremum of affine terms convex, and θ→−θ. For finite grids including time0, the joint sublevel sets for H_s,H_t are symmetric convex in the finite centered Gaussian vector of path values; Royen GCI yields positive association of their sublevel indicators. Increase grid sets to dense times on expanding compact intervals; Brownian continuity gives monotone suprema, angular integral monotone, and closed sublevel events decrease to full events. Covariance nonnegative by joint tail integration and finite second moments. For s near0 the drift a bounded away from zero and W(t)/t→0 a.s. uniformly in θ, so all maximizing times stay in a common random compact set. Then H_s→H_0 a.s.; uniform higher moments and stationarity give L² continuity. H_0 is nonconstant if Q≠0: lower bound by angular average of (−θ·W(1)−1)^+, growing unboundedly with ||W(1)|| on any fixed direction-independent positive spherical cap, while finite a.s. Therefore Cov(H_0,H_s)>0 for s near0, nonnegative elsewhere and integrable, proving V(Q)>0. Brownian supremum with negative drift has mean θ^TQθ/(2a) (exponential tail, degenerate direction0), hence EH_s=trQ/2 by angular average. No independence of angular directions assumed.

## 4. Exact finite-second centering: uniform projected cycle tightness

For a fixed θ let
 c_n(θ)=(1/2)Σ_{j≤n} θ^T Q_j θ/j,
 c_n^{scalar}(θ)=(1/2)Σ_{j≤n} Var(θ·Y 1_{|θ·Y|≤√j})/j.
By AKMV Thm1.1 the individual scalar chain lengths centered by c_n^{scalar}(θ) have Gaussian limits at √log n, and Dec23 internal theorem gives joint and whole-perimeter limit (including zero variance when θ·Y=0). We need **uniform** control to integrate across θ, which does not automatically follow from pointwise convergence.

First |c_n^{scalar}(θ)−c_n(θ)| bounded uniformly θ,n. For raw second moment terms put x=|θY|≤R=||Y||. Their sum difference is at most
 E[x² Σ_{j: x²≤j<R²}1/j] ≤ C E R²:
 use sum bound 1+log(max(1,R²)/max(1,x²)) and x² log(R²/x²)≤C R² for 0<x≤R, with x=0 trivial. For mean-square correction, centered Y gives both omitted mean norms bounded E[R;R>√j]; squared ≤E R² ·P(R>√j) by Cauchy–Schwarz. Sum over j including /j finite by E R²<∞. Thus scalar and vector truncated centers differ only O(1).

Claim that for actual projected lower or upper chain length ℓ_{n,θ}, the normalized variables
   (ℓ_{n,θ}−n−c_n(θ))/√log n
are tight uniformly across θ,n≥3. Proof using AKMV prior cycle marginals and Feller Poisson coupling, applied with artificial VECTOR independent block marks. We do not claim they give joint projected-chain laws. For each cycle size j attach independent vector block sums of j original iid vectors to every cycle mark, with marks independent of cycle counts. The scalar chain exact law for each θ uses g(j,θ·blocksum), g(j,x)=√(j²+x²)−j. Feller prior couples counts N_{n,j} to independent P_j~Poisson(1/j), E|N_{n,j}−P_j|≤2/(n+1), so replacing counts costs expected absolute error ≤Σ_j [2/(n+1)] E g(j,θ·T_j) ≤C uniformly θ by g≤x²/(2j) and centered sums. The use of independent vector block marks is legitimate for each marginal and may couple these artificial marginals jointly for convenience; not the actual simultaneous projection joint law.

Modify each original vector in each Poisson size-j block by truncating at norm√j, using the same original vector. Expected number of Poisson blocks containing at least one discarded vector, over all j≥1 and all P_j blocks, ≤Σ_j (1/j)·jP(||Y||>√j)<∞. Therefore only finitely many altered blocks a.s., with finite random total maximum error in g uniformly across θ (Lipschitz in x). This artificial coupling is infinite in j and bounds error O_P(1) uniformly n,θ. Let
 V_j^c = sum of j independent centered truncated-at-√j vectors,
 m_j=E[Y 1_{||Y||≤√j}].
The truncated noncentered vector block sum is V_j^c+j m_j. Centered fourth moment E||V_j^c||⁴≤Cj² because individual fourth moment≤Cj E||Y||² and individual variance bounded; use coordinate fourth moment expansion and norm equivalence. Also ||m_j||≤E[R;R>√j], so
 Σ_j j^-1/2 ||m_j||<∞,
 Σ_j ||m_j||²<∞,
by exchanging sum with expectation for the first (∑_{j<R²} j^-1/2≤C R), and Cauchy–Schwarz plus summable P(R>√j) for the second. In particular E||V_j^c+j m_j||⁴≤C(j²+j⁴||m_j||⁴). For all x,
 0≤ x²/(2j)−g(j,x)≤x⁴/(8j³)
by scalar Taylor bound. With Poisson mean 1/j, the sum of expected errors over j is ≤CΣ(j^-2+||m_j||⁴)<∞, uniformly θ. Replacing the quadratic mark (θ·(V_j^c+j m_j))²/(2j) by centered quadratic (θ·V_j^c)²/(2j) costs expected total ≤CΣ(j^-1/2||m_j||+||m_j||²)<∞, since each block E||V_j^c||≤C√j and P_j mean1/j. Thus the projected chain is approximated in distribution by independent compound-Poisson sum of centered-vector quadratic marks, with error uniformly tight. Its exact mean is Σ (1/j) E[(θ·V_j^c)²/(2j)]=c_n(θ), and its variance≤CΣ_{j≤n}1/j≤C log n because quadratic marks' second moments bounded uniformly by E||V_j^c||⁴/j²≤C. Chebyshev proves uniform marginal tightness claimed. Upper chain same by sign. Hence actual projected perimeter centered by 2c_n(θ) and scaled √log n uniformly tight, even though its additive angular coupling is not the artificial one.

Now denote by b_n(θ) the deterministic centering for the two modified end integrals approximating projected perimeter P_{n,θ}−2n:
  b_n(θ)=2∫_0^{T_n^*} E[K_s(θ)+K_s(−θ)]ds.
By vector time-truncation with uniform estimates, covariance bound implies the original projected perimeter centered by b_n(θ), normalized √log n, uniformly tight (errors in §2 and finite modification uniform in probability; modified integrated variance uniform). Since the same random variable is tight at both deterministically differing centers, their normalized difference is uniformly bounded: choose K with each tail probability outside [−K,K] <1/3 uniformly, then the two intervals must intersect. For each fixed θ, Dec23 prior scalar joint envelope theorem centered by 2c_n^{scalar}(θ) and §3 vector log-window CLT for the corresponding two-sign functional centered by b_n(θ) both give centered Gaussian limits. As c_n^{scalar}−c_n=O(1), normalized deterministic center difference must tend0: along any convergent subsequence of these bounded shifts, a translation of a centered normal is centered only for shift 0. Even if variance0, same assertion for point mass. Thus
 (b_n(θ)−2c_n(θ))/√log n →0 pointwise θ,
 and uniformly bounded, so dominated convergence through angular average holds.

For V1 actual end sum in §2 with vector F_s, centering is exactly 2∫_0^{T_n^*} EF_s ds=(d−1)/2∫θ b_n(θ)dν, by angular reflection. Replacing it by (d−1)∫ c_n(θ)dν costs o(√log n), and the latter equals C_n=(1/2)Σ tr Q_j/j. Since T_n^*/log n→1/2, two independent end Gaussian limits each variance V(Q)/2 produce total V(Q). This proves (1) with exact finite-second center.

If E R² log_+R<∞, then Σ_j (tr Q−tr Q_j)/j<∞: raw second moment difference summed by tail integration, Σ_{j<R²}1/j≤C(1+log_+R), and mean-square correction summable as above. Hence C_n=(trQ/2)log n+O(1). If Q=0 walk deterministic X=e, all formulas trivial.

## 5. Finite-third actual variance transfer

Assume E R³<∞. For each θ projected chain finite-third prior AKMV Thm1.5 variance/(log n)→3σ_θ⁴/4 and marginal normal limit with same variance (Thm1.1); centering by true expectation differs from truncated center by O(1) (Thm1.5 (6), finite third implies log moment). Thus normalized squared centered chain variables uniformly integrable by weak convergence and second-moment convergence. Sum of two such centered projections squared UI (finite sum inequality). In particular projected perimeter centered square UI pointwise θ, even without asserting independence of its chains.

Uniform variance bound over θ: prior cycle factorial moments give Cov(N_{n,j},N_{n,k})≤0 for j≠k and Var block-count ≤1/j. Compound mark argument yields Var ℓ_{n,θ}≤Σ_{j≤n} E g(j,θ·T_j)²/j. To bound each mark's second moment uniformly, separate Y_i at norm j, center the two pieces separately. Centered small sum U has E||U||⁴≤C[j E(R⁴;R≤j)+j²]≤C j² by E R³<∞. Centered large sum V has E||V||²≤Cj E(R²;R>j)≤C E R³. Since g(j,.) Lipschitz1 and g(j,θU)≤||U||²/(2j), and original sum=U+V, E g²≤C. Thus Var ℓ≤C log(n+1), same upper, hence uniform Var P_{n,θ}≤C log(n+1).

Let L_n(θ)=(P_{n,θ}−E P_{n,θ})/√log n for n≥3. Pointwise square UI and uniform E L_n(θ)²≤C imply
 sup_n E|∫ L_n(θ)dν−∫ L_n(θ)1_{|L_n(θ)|≤K}dν|²
 ≤∫ sup_n E[L_n(θ)²; |L_n(θ)|>K]dν→0
by Jensen and dominated convergence with sup over countable n. Truncated integral bounded by K, so square of angular mean UI by uniform L² approximation. No joint projection independence assumed.

It remains to compare (3) to angular average of (4) in L², not just probability. For real scalar ξ=−θY−a, Lindley cubic drift inequality
  (w+ξ)_+³−w³ ≤3w²ξ+3wξ²+|ξ|³
holds for w≥0 and all ξ (if w+ξ<0 use RHS after adding w³ ≥0). Starting W0=0, sum expectations and use monotonic moment increase in distribution (reversed random-walk maximum) together with EW_k≤Eξ²/(2a). Nonnegative terminal moment then gives
   E M^θ(a)² ≤ (Eξ²)²/(2a²)+E|ξ|³/(3a).             (7)
For rigor divide summed drift by horizon and take limit of Cesàro means of nondecreasing E W_k²; first-moment bound uniform. Finite-horizon moments finite by finite third. Uniform θ, its square root is ≤C/a for a≤1, ≤C a for a≥1. By (3),(4) the difference
   (V1(K_n)−n)−(d−1)/2 ∫θ(P_{n,θ}−2n)dν
is precisely same angular sum of end maxima integrated against (d−1)(w_d−w_2). Since |w_d−w_2|≤C_d a² near0 and ≤C_d a^-3 for a≥1 (d≥2), Minkowski and (7) bound its L² norm by a finite constant uniformly n. Centering this difference costs at most twice norm. Thus centered V1/√log differs from centered angular perimeter mean by o_L²(1); its squares UI as well.

Finally E V1(K_n)=Σ_{k≤n}E||k e+T_k||/k by prior Vysotsky–Zaporozhets Cor3 with smoothing (or projected support formula). Since Y transverse, write √(k²+||T_k||²)−k=g(k,||T_k||). For finite third moment, Taylor remainder |g−x²/(2k)|≤C|x|³/k² (combine quadratic bound for x≥k and fourth-order bound for x≤k). Rosenthal E||T_k||³≤C k^{3/2}; hence summing remainder/k finite. Thus E V1=n+(trQ/2)log n+O(1), and C_n same logarithmic center. The centered V1 weak Gaussian in (1), plus established square UI, gives variance/log→V(Q). This supplies all-d finite-third variance as actual moment convergence, and no false inference from (1) under heavy tails alone.

Two independent cold mathematical/source audits passed; see Audit-A.md and Audit-B.md. Planar finite-second result already public Dec23; higher-dimensional extension only. No arbitrary covariance outside deterministic longitudinal drift, no multivariate higher intrinsic-volume fluctuation claim.