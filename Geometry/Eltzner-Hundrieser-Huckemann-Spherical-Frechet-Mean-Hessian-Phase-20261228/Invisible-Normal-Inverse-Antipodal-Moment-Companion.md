# Fourth-root spherical Fréchet limit at invisible normal score with merely integrable antipodal Hessian

Mathematical candidate, same Eltzner–Hundrieser–Huckemann source programme. Complements exact 14099-byte separation theorem, not another named conjecture count. Source arXiv:2103.00512 current p8 Conjecture7; literal refutation is already prior Eltzner–Huckemann arXiv:1801.06581 Lemma17,Theorem19, and generic constrained M-estimation projection is classical C. Geyer, Ann.Statist.22 (1994)1993–2010 DOI10.1214/aos/1176325768. Pal arXiv:2603.20974v3 Theorem5.4 and Assumption5.2 concern positive Hessian and assumed CLT/UI for absolutely continuous law, not this lower-dimensional critical case. Hotz–Le–Wood PTRF189 (2024)1219–1246 require regular density near cut locus. The prior separation companion proves fourth-root mixture for support bounded away from antipode. Here we allow arbitrary accumulating singular atoms or densities near antipode, requiring only the natural finite ambient-Hessian moment E r^-3<∞. The proof uses feasible-ball geometry to avoid any required r^-4 moment for the actual interior/boundary probability. No claim of the same limit for infinite ambient-Hessian laws. Targeted direct prior search found no exact lower-dimensional fourth-root formula, priority provisional.

## 1. Theorem and scope

Let P be a nonpoint Borel law on S^m,m≥2 with unique intrinsic Fréchet mean μ. Put θ=d(μ,X), r=π−θ; no antipodal atom and E L=0 for L=log_μ X by the parent theorem (elementary directional cusp argument). Let S=span of essential range of L, with 1≤dim S<m, W=Rμ⊕S, and a=E θcotθ (value1 at θ=0). For a local mean a≥0 by the normal Hessian formula. The critical invisible-normal case is a=0; assume
                         E r^(-q)<∞ for some q≥3.
No uniform support separation. Define g(s)=arccos(s)^2, A=E[g″(μ·X)XX^T], B=E[g′(μ·X)^2 XX^T], both on W. They are finite positive definite by arguments below. Let Z∼N(0,A^-1 B A^-1), Z_rad=μ·Z and σ²=Var Z_rad>0. Put Q=Z−(Z_rad)_+ A^-1μ/(μ^T A^-1μ).

For every measurable global empirical spherical Fréchet mean p_n, write z_n=P_W p_n. Then jointly
    sqrt(n)(z_n−μ) ⇒ Q,
    n^(1/4) d(p_n,μ) ⇒ R = sqrt(2(−Z_rad)_+),
    n^(1/4) ||P_{W⊥}p_n|| ⇒ R,
    sqrt(n) P_S log_μ p_n ⇒ P_S Q,
    1_{p_n∉W} ⇒ 1_{Z_rad<0}.
Log at empirical antipode can be any tangent vector of normπ. Convergence includes all absolute norm moments of the root-n projection and S-log through order q inclusive, and of both fourth-root norms through order 2q inclusive. The atom at zero is exactly 1/2 and actual probability of leaving the supporting sphere also tends to 1/2. In particular, with V=Eθ² and m_n=n E d²/V,
                           m_n/sqrt(n) → 2σ/(sqrt(2π) V).
If all antipodal inverse-distance moments are finite, then all positive moments in these statements converge; unlike separated support we do not assert subGaussian tails in general.

The finite ambient-Hessian assumption E r^-3<∞ is natural and exact for finiteness of A: trace of XX^T equals1 and g″(cosθ)~2π/r³ as r↓0. This is a sufficiency theorem at precisely that moment threshold, not a necessity assertion for the fourth-root limit in all irregular laws.

## 2. Geometry, strong convexity and centered scores

The reduction is identical to separation theorem but does not use bounded score. Since dim W<m+1, projecting S^m onto W gives the whole unit ball D, and loss for p∈S^m depends only on z=P_W p through g(z·X). Therefore every empirical spherical minimizer projects to a global minimizer of F_n(z)=n^-1 Σ_i g(z·X_i) on D. Any ball minimizer lifts to a spherical minimizer. At θ=0, g′(1)=−2,g″(1)=2/3; on 0<θ<π
    g′(cosθ)=−2θ/sinθ,
    g″(cosθ)=2(sinθ−θcosθ)/sin³θ.
The inequality g″≥2/3 follows because 3(sinθ−θcosθ)−sin³θ is nonnegative: derivative 3 sinθ(θ−sinθ cosθ)≥0 and value0. Consequently for u∈(−1,1],v∈[−1,1],
    g(v)≥g(u)+g′(u)(v−u)+(v−u)²/3.
Derivatives also obey |g′(cosθ)|≤C/r, g″(s)≤C (1+s)^(-3/2) uniformly -1<s≤1, by the displayed formulas and smooth extension at1. Loss g is globally Hölder1/2 on [-1,1], as |g′(s)|≤C(1+s)^(-1/2), integrable to a square-root modulus.

Since X=cosθ μ+sinθ w, first score expectation exists by E r^-q and equals E[g′(μ·X)X]=−2(aμ+E L)=0. The random vector score ξ=g′(μ·X)X has q-th absolute moment finite. X spans W: if v∈W is nonzero with v·X=0 a.s., then μ·v cannot vanish (since v∈S would be orthogonal to log span). For a short displacement with t sign opposite μ·v, z=μ+tv lies in ball and has identical loss everywhere, so a spherical preimage distinct from μ contradicts unique mean. Thus C0=E XX^T>0 on W; A≥(2/3)C0>0, B≥4C0>0. B is true centered covariance. In particular no additional efficient-score nondegeneracy condition.

## 3. Root-n projection tightness and inclusive moment UI

Let C_n=n^-1 Σ XX^T, W_n=n^-1/2 Σ ξ_i. Finite-dimensional entry Hoeffding gives P(λ_min C_n<λ_min C0/2)≤C exp(−cn). Strong convexity loss applied at μ yields, for every minimizer z_n,
    0≥F_n(z_n)−F_n(μ)
      ≥ n^-1/2 W_n·(z_n−μ)+(z_n−μ)^T C_n(z_n−μ)/3.
On good Gram event, T_n=sqrt(n)||z_n−μ||≤6||W_n||/λ_min C0; on bad event T_n≤2sqrt(n). Hence tightness by ordinary multivariate CLT W_n⇒N(0,B), and T_n^q is uniformly integrable, not merely bounded q-th moments. To see inclusive endpoint UI explicitly, truncate ξ at a fixed M, center the truncated vector and its complementary residual. For iid centered residual ζ^M, coordinatewise Rosenthal with exponent q≥3 gives
    sup_n E||n^-1/2 Σ ζ_i^M||^q
      ≤ C_q [(E||ζ^M||²)^(q/2)+E||ζ^M||^q] →0
as M→∞ by integrability. The normalized bounded centered truncated sums have uniformly bounded moments of every fixed order (Hoeffding), in particular their q-th powers uniformly integrable. Approximation uniformly in L^q by these sequences implies UI of ||W_n||^q: use Minkowski on any small-probability event and first set residual Lq small then truncated contribution small. The bad Gram bound contributes at most C n^(q/2) exp(−cn) to E T_n^q, which tends0; finite initial n harmless. Thus UI at q inclusive and all lower powers.

## 4. Uniform feasible Taylor expansion without kernel regularity assumptions

Key geometric improvement: for z∈D and ||z−μ||≤b sufficiently small, ||z||≥1−b≥1/2 and v=z/||z|| satisfies d(v,μ)≤C b (normalized difference ≤2b, angular difference bounded by C Euclidean distance). If r=d(−X,μ)>C1 b for sufficiently large fixed C1, then d(−X,v)≥r−Cb≥r/2. Therefore
    1+z·X = (1−||z||)+||z||(1+v·X)
            ≥ const r²,
using 1−cos u≥2u²/π² for u∈[0,π]. Every point on segment from μ to z lies in D and same b-ball. On that whole segment the ambient Hessian of individual loss g(z·X) has norm≤C/r³. Taylor integration and subtraction of quadratic term at μ bound the absolute second-order remainder by C b²/r³ when r>C1 b.

If instead r≤C1 b, use the global Hölder modulus of g and bound |g′(μ·X)|≤C/r, g″(μ·X)≤C/r³. The absolute residual after subtracting linear and quadratic is at most
    C [sqrt(b)+b/r+b²/r³] ≤ C′ b²/r³
for 0<b≤1 and r≤C1 b: indeed b/r ≤C1² b²/r³ if r²≤C1² b²≤C1² b, and sqrt(b)≤C1³ b²/r³ since right side≥const /b≥const sqrt(b). Thus the same majorant holds ALL feasible z near μ. For each fixed X with r>0, ordinary ambient loss smooth near μ (at inner product1 by its analytic extension), so the supremum of the residual divided by b² over feasible b-ball tends0 as b↓0. Dominated convergence by C/r³ gives its expectation→0.

Fix R>0 and local feasible D_n={h:μ+h/sqrt(n)∈D}. With b=R/sqrt(n), the preceding sup residual bound and expectation convergence imply
    E sup_{h∈D_n,||h||≤R} |n P_n residual(μ+h/sqrt(n),X)| ≤ R² o(1),
by triangle, identical sample laws and nonnegative supremum; thus empirical residual uniformly o_P(1). Law of large numbers for finite expected A gives uniform feasible quadratic expansion
    n(F_n(μ+h/sqrt(n))−F_n(μ)) = W_n·h + h^T A h/2 + o_P(1)
on every such compact, without any unrestricted extension of the whole random objective. All suprema measurable by continuity on compact feasible balls (including g endpoints), using countable dense sets for each deterministic n. No moment higher than r^-3 is needed here.

As in separation theorem, D_n⊂H={μ·h≤0}. Every bounded h∈H has feasible approximation
    h'_n=sqrt(n)[(μ+h/sqrt(n))/max(1,||μ+h/sqrt(n)||)−μ],
distance O(R²/sqrt(n)) uniformly for ||h||≤R. Set U_n=−A^-1 W_n, Q_n=U_n−(μ·U_n)_+ A^-1μ/(μ^T A^-1μ), the half-space quadratic minimizer. By CLT Q_n tight, and empirical h_n=sqrt(n)(z_n−μ) tight by previous section. Comparing empirical value at h_n to feasible approximation of Q_n on high-prob fixed compact gives quadratic gap o_P(1). Strong convexity on H lower-bounds this gap by λ_min A ||h_n−Q_n||²/2. Thus h_n−Q_n→0 in probability, and projection convergence as stated.

## 5. Actual boundary indicator: no fourth inverse-distance moment needed

An interior stationary condition can be recovered uniformly on bounded feasible h despite near-antipodal samples. Since E r^-2<∞, the tail satisfies t^-2 P(r≤t)→0 as t↓0, by dominated convergence of r^-2 1_{r≤t}. For b=R/sqrt(n), union bound yields
    P(min_i r_i ≤ C1 b) ≤ n P(r≤ C1 R/sqrt(n)) →0.
On the complementary event the preceding geometry guarantees every sample loss on the entire feasible b-ball is differentiable with finite Hessian, bounded in norm by C/r_i³. Define for a generic X
    D_b(X)=1_{r>C1 b} sup_{z∈D,||z−μ||≤b} ||g″(z·X)XX^T−g″(μ·X)XX^T|| .
The supremum finite by geometry and extension at1, dominated by C/r³ and tends0 pointwise as b→0. Hence E D_b→0. Markov gives P_n D_b=o_P(1); on the good minimum-r event this is the full sample Hessian difference bound. Together with LLN at μ, mean value integration along any feasible segment gives
    sqrt(n) ∇F_n(μ+h/sqrt(n)) = W_n+A h+o_P(1)
uniformly bounded feasible h. At boundary where inner product1, derivative means the continuous smooth individual extension, but only interior minimizer stationarity is used. This shows why the cruder bound based on linear inner-product displacement (which would suggest E r^-4) is unnecessary: inward movement in the ball cannot worsen antipodal approach except through the O(b) angular change.

Write V_n=μ·U_n⇒Z_rad (continuous and nondegenerate). For any ε>0, if V_n<−ε and ||h_n−Q_n|| small then μ·h_n<−ε/2; since ||h_n|| tight, ||z_n||²=1+2 μ·h_n/sqrt(n)+||h_n||²/n<1 with probability tending1 on this event. On V_n>ε, an interior minimizer would have ∇F_n(z_n)=0 and hence A(h_n−U_n)=o_P(1) by the uniform gradient estimate and tightness. But A(Q_n−U_n)=−V_n μ/(μ^T A^-1μ) has norm bounded below by a positive ε-dependent constant and h_n−Q_n=o_P(1). Therefore P(interior,V_n>ε)→0. Let ε↓0 to obtain 1_{||z_n||<1}−1_{V_n<0}→0 in probability. Exactly ||z_n||<1 iff p_n∉W. This proves actual indicator limit jointly with projected CLT, not merely an atom inferred from limiting radial slack. No need to define ambient objective beyond ball uniformly.

## 6. Push-forward and moments

The exact identities are μ·p_n=μ·z_n, d=arccos(μ·z_n), and ||P_{W⊥}p_n||²=1−||z_n||². From z_n=μ+h_n/sqrt(n), asymptotic arccos expansion gives both fourth-root limits sqrt(−2μ·Q)=sqrt(2(−Z_rad)_+). Tangential log component scaled root-n equals (d/sin d)P_S h_n near μ, ratio tending1, hence joint limit. All norms moment UI from prior projection UI: d²≤(π²/2)(1−cos d)≤C||z_n−μ|| globally and ||P_{W⊥}p_n||≤d. Thus n^(1/4)d to power 2q bounded by C T_n^q. For S-log component, on d≤π/2 ratio d/sin d≤π/2 so root-n norm≤C T_n. On d>π/2, ||z_n−μ||≥1 from μ·z_n<0, while ||log||≤π including empirical antipode; again scaled norm≤π T_n. Therefore UI through q or 2q inclusive. E R²=2σ/√(2π), exact modulation. On boundary branch p_n=z_n and d≤(π/2)||z_n−μ||, so root-n scaled distance tight on branch whose probability tends1/2. All statements independent of arbitrary normal direction selection; no directional law where symmetry leaves direction unidentified.

Nonempty scope beyond separated support: fix θ_j↑π with masses p_j>0 decaying sufficiently fast to have Σ p_j (π−θ_j)^(-q)<∞, e.g. θ_j=π−2^-j, j≥2 and normalized weights proportional 2^{-(q+1)j}. At each θ_j place uniform mass on ± e_l tangent axes, 1≤l≤k. Their average b=Σ weights θ_j cotθ_j is negative finite. Mix these rings with north atom mass −b/(1−b). First score conditions a=0, E L=0 exact, X spans W; convex ball strong convexity and zero gradient prove unique μ. The support accumulates at −μ but no mass there, meeting this theorem and not the earlier separation theorem. If instead choose weights decaying 2^-j log powers etc., ambient Hessian may diverge; no fourth-root claim for such laws. No public edits; independent audits requested.
