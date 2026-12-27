# Spherical Fréchet means with invisible normal score: exact fourth-root boundary law, atom one half and all-moment modulation

Mathematical candidate, no external endorsement. Companion to the already independently audited arbitrary-law spherical Hessian theorem. Source Eltzner–Hundrieser–Huckemann, Finite Sample Smeariness on Spheres, arXiv:2103.00512 physical p8 Conjecture7; their printed all-law Type I claim already contradicted by Eltzner–Huckemann 2019 two-smeariness prior arXiv:1801.06581 Lemma17, Theorem19. The present companion addresses the distinct degenerate-score case excluded from our full-span theorem, not a second first refutation of Conj7. Pal arXiv:2603.20974 current v3 §§5 Lemma5.3, Theorem5.4 positive-Hessian non-smeary CLT and moment-assumption setting, and earlier directional smeariness with nonzero score, are credited. The generic limiting projection onto a tangent cone is classical constrained M-estimation: C. Geyer, On the Asymptotics of Constrained M-Estimation, Ann. Statist.22 (1994)1993–2010, DOI10.1214/aos/1176325768; the construction below is a self-contained spherical specialization with exact fourth-root norm distribution, probability of leaving supporting subsphere, moments and modulation. It is not a new generic constrained M-estimator CLT. Current live exact source ID 2103.00512 returns no repository hits; related direct searches for spherical zero-score/null-Hessian orthogonal subspace and n^-1/4 did not find this exact formula. Priority provisional.

## 1. Setting and theorem

Fix m≥2, arbitrary Borel law P on S^m with a unique intrinsic Fréchet mean μ and not a point mass. Suppose the support has positive angular separation from the antipode −μ, i.e. d(μ,X)≤π−δ a.s. for some δ>0. All finite-support laws with local mean μ satisfy this condition, since no antipodal atom can occur. Let θ=d(μ,X), L=log_μ X, and S=span of the essential range of L in μ⊥. Put k=dim S and W=R μ⊕S, so X∈W a.s. Assume k<m (proper great subspace). Nonpoint and antipode absence give k≥1. Define a=E[θ cotθ], value1 at θ=0.

Then a≥0. If a>0 the full Riemannian Hessian is positive definite, so the audited parent theorem gives a root-n Gaussian limit and all-moment convergence. If additionally k=1, the limiting variance modulation equals 1 (no assertion that every finite-n modulation equals1). If k≥2, the limiting modulation is strictly greater than1.

The new critical case is a=0. Write g(s)=arccos(s)^2, s∈[−1,1], and use Euclidean coordinates in W, with μ a unit vector. Define
    A=E[g''(μ·X)XX^T] on W,
    B=E[(g'(μ·X))² XX^T] on W,
    Z∼N(0,A^{-1} B A^{-1}),
    Z_rad=μ·Z,  σ²=μ^T A^{-1} B A^{-1} μ.
Both A and B are positive definite on W; in particular σ>0, with no additional nondegeneracy assumption. Put Q=Z−(Z_rad)_+ A^{-1}μ/(μ^T A^{-1}μ), the A-metric projection onto {h: μ·h≤0}.

For every measurable global empirical intrinsic mean μhat_n, write z_n=projection of μhat_n onto W (ordinary Euclidean orthogonal projection). Then
    sqrt(n)(z_n−μ) ⇒ Q
with all absolute moments convergence; in fact P(sqrt(n)||z_n−μ||>t)≤C exp(−c t²) for all n,t≥0. All limits below independent of choice among global empirical means:
    n^(1/4) d(μhat_n,μ) ⇒ R=[2(−Z_rad)_+]^(1/2),
    n^(1/4) ||projection_{W⊥} μhat_n|| ⇒ R,
jointly with sqrt(n) projection_S log_μ μhat_n ⇒ projection_S Q.
Choose an arbitrary norm-π tangent log at the empirical antipode if needed; asymptotic statements unaffected. The nonnegative norm R has atom exactly1/2 at zero and a continuous strictly positive component on (0,∞). In fact the actual probability of lying outside the supporting great sphere S^m∩W tends to1/2, not just the atom in the scaled limiting law. All positive moments of each displayed norm converge, in particular with V=Eθ²>0 and modulation m_n=n E d²/V,
    m_n / sqrt(n) → 2σ/(sqrt(2π) V).
Thus m_n→∞, but sqrt(n)d need not tend to infinity in probability: on the boundary branch probability approaching1/2 it has tight fluctuations. No universal normal direction limit claimed, since the selection of a normal direction may be arbitrary among minimizers. This critical case is genuinely different from the nonzero-score null-Hessian law in the parent theorem, which gives root-n escape in probability.

## 2. Reduction to a convex Euclidean ball and exact geometry

Write X=cosθ μ+sinθ w, where w=L/θ when θ>0. The Hessian formula of the parent theorem is
    H=2a I +2 E[(1−θcotθ) ww^T].
The second term has range S and is positive definite restricted to S, because for every nonzero e∈S, P(e·L≠0)>0 and 1−θcotθ>0 at every θ>0. Normal directions in W⊥ have Hessian 2a I and hence local minimality forces a≥0. If a>0, H positive definite. If k=1, the sole S eigenvalue is 2, and score covariance supported in S, so trace modulation tends to1 by parent theorem. For k≥2, deficiency 2I−H is strictly positive on all tangent directions (support not one line), parent result gives >1.

Now assume a=0. The orthogonal projection of S^m onto W is exactly its closed unit ball D={z∈W: ||z||≤1}, because dim W⊥≥1. Every z∈D has preimage z+sqrt(1−||z||²) e with e any unit normal (unique p=z if boundary). For X∈W, squared geodesic distance from p is g(z·X). Therefore empirical and population spherical minimization are exactly minimization of F_n(z)=n^-1 sum g(z·X_i), F(z)=E g(z·X), over D, followed by an arbitrary preimage. In particular no chosen normal direction affects norm or tangential coordinate limits.

The loss g is strictly convex on [−1,1]. Indeed for s=cosθ, 0<θ<π,
    g'(s)=−2θ/sinθ,
    g''(s)=2(sinθ−θ cosθ)/sin³θ
           =2(1−θcotθ)/(1−s²).
At s=1 extensions g′(1)=−2 and g″(1)=2/3. Moreover g″≥2/3 globally in the interior: 3(sinθ−θcosθ)−sin³θ has derivative 3 sinθ(θ−sinθ cosθ)≥0 and vanishes at zero. Integrating yields the exact strong-convexity lower
    g(v) ≥ g(u)+g′(u)(v−u)+(v−u)²/3
for u∈(−1,1] and v∈[−1,1], with endpoint limits by continuity.

The original first-order condition E L=0 and a=0 imply ∇F(μ)=E g′(μ·X)X=−2E[(θcotθ)μ+L]=0, with values at θ=0 by continuity. The support angular separation ensures these derivatives are bounded. Also X spans W in the usual essential-linear-span sense: if v∈W nonzero with v·X=0 a.s., then v cannot be orthogonal to μ (otherwise v∈S and v·L=0 a.s. gives v=0). Choose a sufficiently short displacement tv with sign opposite μ·v; then z=μ+tv∈D and z≠μ, F(z)=F(μ). It has a spherical preimage distinct from μ, contradicting unique mean. Thus C_0=E XX^T positive definite on W. Since g″≥2/3, A≥(2/3) C_0>0; and |g′|≥2 so B≥4C_0>0. B is covariance of the zero-mean ambient score. This is why efficient radial fluctuation is nondegenerate despite zero intrinsic normal score. Conversely if X spans W and the identified gradient at μ vanishes, strong convexity makes μ the unique ball minimizer and hence unique spherical mean.

## 3. Global quantitative concentration and local analysis

Let C_n=n^-1 sum X_i X_i^T, and H_n=∇F_n(μ)=n^-1 sum g′(μ·X_i) X_i. Because X bounded and score bounded by δ, fixed-dimensional entrywise Hoeffding plus union bound yields
    P(λ_min(C_n)< λ_min(C_0)/2) ≤ C exp(−cn),
    P(sqrt(n)||H_n||>t) ≤ C exp(−c t²).
The first uses ||matrix||op≤dim W times largest entry difference; second finite coordinates and E score zero. For every empirical ball minimizer z_n,
    0≥F_n(z_n)−F_n(μ)
      ≥ H_n·(z_n−μ)+(z_n−μ)^T C_n(z_n−μ)/3.
On the good Gram event this forces ||z_n−μ||≤6||H_n||/λ_min(C_0). On its complement ||z_n−μ||≤2 always; for 0≤t≤2sqrt(n), exp(−cn)≤exp(−c t²/4), while larger t is impossible. This proves all-n subGaussian scaled projection tail and thus all moments UI and consistency. Good event also gives strict convexity on D, hence projected minimizer unique there even if normal direction not.

For any fixed small neighborhood of μ in W, g(z·X) extends smoothly past inner product1 (the squared arccos has a real-analytic extension, −arccosh(s)^2 for s>1 near1). Since μ·X≥−cosδ>−1, shrink neighborhood so z·X stays uniformly above −1 and derivatives through third order bounded. Hence empirical Taylor expansion uniformly on each h-ball of fixed radius R gives
    n[F_n(μ+h/sqrt(n))−F_n(μ)]
       = W_n·h + (1/2) h^T A h + o_P(1),
    W_n=sqrt(n)H_n ⇒ N(0,B),
using entrywise LLN for empirical Hessian and bounded third remainder. This expression evaluated through the smooth extension where needed, coinciding exactly with original D loss when feasible.

The feasible local sets D_n={h: μ+h/sqrt(n)∈D} are contained in halfspace H={h:μ·h≤0} since 2sqrt(n)μ·h+||h||²≤0. Every bounded h∈H has a feasible approximation
    h_n'=sqrt(n)[(μ+h/sqrt(n))/max(1,||μ+h/sqrt(n)||)−μ]
with ||h_n'−h||=O(R²/sqrt(n)) uniformly on ||h||≤R; because ||μ+h/sqrt(n)||²≤1+R²/n. Put U_n=−A^-1 W_n and Q_n=U_n−(μ·U_n)_+ A^-1 μ/(μ^T A^-1 μ). Q_n is the unique minimizer of the local quadratic on H by completing square and one linear constraint; tight by CLT, and root-n empirical projection tight by proved concentration. For large fixed R compare empirical minimizer with feasible approximation to Q_n, both in fixed R+1 ball with high probability. Uniform expansion and Lipschitzness of the quadratic there (W_n tight) give quadratic objective gap o_P(1). Its strong convexity and first-order constraint inequality at Q_n give gap≥λ_min(A)||sqrt(n)(z_n−μ)−Q_n||²/2. Hence difference→0 in probability and projection CLT, with moments UI already established. This is the elementary special case of Geyer’s classical tangent-cone projection theorem.

## 4. Actual interior versus boundary, and push-forward

The smooth extension of F_n near μ has Hessian uniformly positive definite on a fixed small ball with probability tending1: at μ empirical Hessian→A>0, bounded third derivative makes uniform variation small. H_n→0, so the extension minimizer over that small ball lies in its interior (quadratic growth relative μ beats linear term on boundary), is its unique critical point z_n^unc, and ||z_n^unc−μ||=O_P(n^-1/2) by strong convexity and gradient bound. Taylor stationarity yields sqrt(n)(z_n^unc−μ)=U_n+o_P(1). Hence
    sqrt(n)(||z_n^unc||−1) = μ·U_n+o_P(1) ⇒ Z_rad,
nondegenerate centered normal. On the high-prob events of local consistency/strict convexity, if z_n^unc lies strictly in D then it is also the unique global constrained minimizer by convexity (zero gradient); if outside D, every constrained minimizer must lie on its boundary because any interior minimizer in the local ball would be a critical point of extension and equal z_n^unc. The equality case has probability→0 from continuous Gaussian limit. Therefore the interior indicator converges jointly to 1_{Z_rad<0} (asymptotically sign-based on μ·U_n), giving limit1/2 for actual departure from supporting sphere; boundary branch retains root-n-scale geometry.

Exactly p=μhat_n has μ·p=μ·z_n, and
    1−μ·z_n = −μ·sqrt(n)(z_n−μ)/sqrt(n),
    ||p_{W⊥}||² =1−||z_n||²
      =−2 μ·sqrt(n)(z_n−μ)/sqrt(n)−||sqrt(n)(z_n−μ)||²/n.
Since d(μ,p)=arccos(μ·z_n), the limit n^(1/4)d=√(2(-μ·Q))=√(2(−Z_rad)_+) follows by arccos(1−x)~√(2x). Same limit for normal norm by exact formula. For tangential S log, near μ, log_μ p=(d/sin d)(p−(p·μ)μ), ratio→1; projection_S p=projection_S z_n, proving joint limit. On boundary branch ||p−μ||=||z_n−μ||, and d≤(π/2)||p−μ||, so sqrt(n)d is tight there, with probability approaching1/2.

All moment claims: d²≤(π²/2)(1−cos d)≤(π²/2)||z_n−μ|| globally for all p, and ||p_{W⊥}||≤d. Thus n^(1/4)d tails ≤C exp(−c t⁴), uniform n,t. Tangential log factor d/sin d bounded near μ, outside fixed neighborhood exponentially small by concentration of z_n and d² bound, while ||log||≤π everywhere. Hence sqrt(n)||projection_S log|| has all moments uniformly integrable by same subGaussian projection tail locally and exponentially small outside event (n^{r/2} exp(−cn)). E R²=2 E(−Z_rad)_+=2σ/√(2π), yielding exact modulation. The normal direction itself need not converge under arbitrary selection even though its norm law does.

## 5. Explicit finite-support examples in every codimension

Let 1≤k<m, μ unit and e_1,…,e_k orthonormal tangent directions. Choose any θ0∈(π/2,π), b=θ0 cotθ0<0, p=−b/(1−b)∈(0,1). Give μ mass p and each of the 2k points cosθ0 μ ± sinθ0 e_j mass (1−p)/(2k). Then E L=0 by signs, a=p+(1−p)b=0, support angular separation π−θ0 and span W exact. By convex ball reduction, gradient zero and strict convexity prove μ unique global intrinsic mean. Hessian positive on S, zero on normal directions, score covariance vanishes normally. All conclusions apply.

For this family radial/tangential matrix blocks separate by sign symmetry, so
    A_rad = (2/3)p + (1−p)g″(cosθ0) cos²θ0 >0,
    B_rad =4[p+(1−p)b²]=−4b,
    σ=2√(−b)/A_rad,
    V=(1−p)θ0².
Thus exact fourth-root scale and modulation constant explicitly computable for every θ0, k and m. These examples are not the earlier n^-1/6 spherical examples (those have nondegenerate intrinsic score in singular Hessian directions). Population fourth-order normal growth arises here because original sphere folds the Euclidean ball radial slack quadratically in the normal coordinate.

No claim without antipodal separation in the invisible-normal singular case: near-antipodal heavy tails may alter the unconstrained ambient Hessian and radial score behavior. Parent arbitrary-law Peano theorem remains valid there. This companion solves the entire separated-antipode proper-great-subspace class, including all finite supports, without hidden assumptions on efficient score.
