# Complete componentwise ergodicity of the affine invariant ensemble Langevin diffusion: all initial ranks and ensemble sizes

Internally audited theorem, 28 December 2026. Two independent cold mathematical reviews and director reconstruction passed; priority remains provisional. No empirical or computational-performance claim.

## Source and precise novelty
Hong Ye Tan and Yifan Chen, Geometric Ergodicity of Affine Invariant Ensemble Langevin and its Discrete Time Variants, arXiv:2609.03326v2 (Oct3 2026), direct https://arxiv.org/html/2609.03326v2. Their Eq3 is the exact SDE below with ambient dimension d; Assumption1 is C² potential with globally bounded Hessian and uniform positive Hessian outside a compact set. Theorem 1 gives geometric ergodicity for N≥d+3; Appendix D extends to N=d+2, and Appendix E Proposition 6 gives a positive spectral gap for N≥d+2. Intro line121 and Discussion line1117 exclude N=d+1 for global convergence because the nondegenerate state space has two components. We agree with that exclusion. The new result is geometric ergodicity **within each actual invariant full-affine-rank component**, including N=d+1 and arbitrary rank-deficient initial ensembles, with exact rank-deficient invariant law and bias. It uses a spectral negative-power trace Lyapunov, distinct from source's power of the inverse trace.

Mandatory prior: Garbuno-Inigo–Nüsken–Reich, Affine invariant interacting Langevin dynamics for Bayesian inference, SIAM J Appl Dyn Syst19 (2020), DOI10.1137/19M1304891, arXiv1912.02859 direct https://arxiv.org/pdf/1912.02859. Definition5 Eq37 is actual ALDI with rectangular empirical square root; discussion immediately after Eq37 at pp8–9 already identifies confinement to the linear span of initial positions when N≤D and the lower-dimensional reduction; Eq36 directly gives the log covariance determinant gradient; Proposition10 proves full rank nondegeneracy, and Remark12 printed p13 explicitly states qualitative ergodicity on each of the two components when N=D+1 (not treated separately). These are prior, and not claimed here as first observations. Tan–Chen's geometric result for full rank N≥d+2 is also prior. New is the uniform proof across all invariant ranks/dimensions retaining the ambient correction, exact determinant-biased probability on intrinsic affine hull, and full geometric rate on minimal-rank components. Prior indexed searches for source ID/name, rank-deficient ALDI determinant stationary law, componentwise geometric ergodicity and WRS/Diderot/AIProofWatch/Zenodo/trureturing found source and original ALDI but no exact stronger theorem. Current live repo code search exact2609.03326 returned zero; direct specialist library and author checks on 28 December 2026 returned no exact matching result in WRS or Diderot. No absolute priority certification.

## Theorem
Take ambient d≥1 and N≥1, with f:R^d→R C², ||∇²f||≤L and ∇²f≥μ I outside a compact ball, μ>0. Consider the source continuous diffusion
 dx_i=[−C(X)∇f(x_i)+(d+1)/N(x_i−bar x)]dt+√(2C(X)) dW_i,
 C(X)=N^-1 Σ_i (x_i−bar x)(x_i−bar x)^T.
Independent Brownian noises; equivalently use original ALDI rectangular noise factor. For every finite initial ensemble, let A be its affine hull, r=dim A. If r=0, the entire ensemble is fixed. Otherwise r≤min(d,N−1), and the affine hull remains exactly A for all finite times almost surely; the intrinsic empirical covariance C_A stays positive definite. Choose orthonormal affine coordinates on A≅R^r and write F=Σ f|_A(x_i). The intrinsic full-rank state space M_A has one connected component if N≥r+2, two orientation components if N=r+1. The diffusion preserves its initial component Ω.

On each Ω it has unique invariant law, reversible and geometrically ergodic (weighted total variation for a proper Lyapunov function, hence ordinary exponential TV from each deterministic initial ensemble), given by
   μ_Ω(dX)=Z_Ω^-1 1_Ω(X) det(C_A(X))^{(d−r)/2} exp(−F(X)) dX.       (1)
Here dX is N-fold intrinsic Lebesgue measure on A. It has a positive L² spectral gap on each component. When r=d the determinant power vanishes, and N=d+1 gives exactly product target conditioned on initial orientation, not the full product limit. For r<d the ambient correction induces a genuine determinant bias relative to the product of the restricted target; it must not be called correct ambient posterior sampling. The determinant power and geometric proof hold for arbitrary deterministic initial rank, including N≤d and lower-dimensional affine hull not passing through zero. Rates depend on the fixed parameters, no uniform rate across all A or f asserted. In particular every deterministic initial ensemble has a precise limiting law on its invariant stratum, including singleton frozen case.

## 1. Intrinsic dynamics and topology
Work first with the original rectangular noise factor, columns δ_i/√N where δ_i=x_i−bar x, so local strong existence and uniqueness hold (noise coefficient linear and drift locally Lipschitz). Let A=a+H. Every coefficient at X∈A^N belongs to H, and setting ambient x_i=a+U z_i with U an orthonormal frame gives exactly the following closed intrinsic SDE (with g_i=∇ f_A(z_i), f_A=f∘(a+U·)):
 dz_i=[−C g_i+(d+1)/N δ_i]dt+√(2C) dB_i.
The coefficient retains original d, not r. The restriction f_A also has Lipschitz gradient and is strongly convex outside a compact ball, by isometry and ambient distant convexity. Thus until loss of intrinsic rank or explosion, the constructed intrinsic solution is also ambient solution by uniqueness. Below Lyapunov shows neither occurs. If r=0 all drift and noise vanish. For the symmetric square-root interpretation, covariance of rectangular factor is identical; alternatively no solution can leave A by localized Itô on E=Σ|P_H⊥(x_i−a)|². On bounded sets, ||P_H⊥ C||≤C_R E^1/2 by Cauchy–Schwarz and bounded δ_i; hence drift derivative of E bounded by C_R E. Noise contribution is 2N tr(P_H⊥ C P_H⊥)=2Σ|P_H⊥δ_i|²≤2E. Stopped Grönwall from E0=0 implies E=0. With positive definite intrinsic C the symmetric intrinsic square root is smooth locally, so uniqueness applies before rank loss, excluded below. Thus no ambiguity of rank-preserving law.

Let m=N−1. Orthogonally transform N particle rows, first row proportional to mean and the remaining m rows of centered coordinates represented by matrix Y∈R^{m×r}. Then C=Y^T Y/N. Full intrinsic rank means Y has full column rank r. Polar decomposition Y=QS, S positive definite r×r, Q orthonormal r-frame in R^m. SPD space is connected; Stiefel frame space is connected when m>r since SO(m) acts transitively (adjust determinant by complement reflection), and two components when m=r, classified by det Q=±1. Mean independent topological factor R^r. Each component is open and connected in intrinsic N r coordinates. Continuous trajectories preserving rank cannot jump orientation. This recovers known minimal-ensemble obstruction and extends it to every initial stratum.

## 2. Generator, energy and intrinsic invariant density

Let T=tr C, K=N^-1 Σ_i δ_i g_i^T (not necessarily symmetric), D=N^-1 Σ_i g_i^T C g_i. In intrinsic dimension r, direct divergence of covariance w.r.t. z_i gives div_i C=(r+1)δ_i/N. Jacobi derivative ∇_i logdet C=2 C^-1 δ_i/N (same prior Eq36). Thus the actual drift equals div_i C+C∇_i log ρ with
 ρ=det(C)^{(d−r)/2}e^-F.
Indeed second expression contributes (d−r)δ_i/N−C g_i, totaling (d+1)δ_i/N−C g_i. Thus the generator on each Ω has exact divergence form
 Lh=ρ^-1 Σ_i ∇_i·(ρ C ∇_i h),
so symmetric in μ_Ω on C_c^∞(Ω) and Dirichlet form E(h,h)=∫Σ_i ∇_i h^T C∇_i h dμ. Normalization finite positive: f_A has global quadratic lower bound up to constant; det(C)^{(d−r)/2}≤(T/r)^{r(d−r)/2} polynomial, and ρ positive on Ω. The diffusion killed on compact exhaustion has symmetric sub-Markov kernels w.r.t. μ by uniformly elliptic local Dirichlet form (integration by parts). Passing exhaustion to whole component gives symmetric conservative kernel by global nonexplosion/rank preservation proved below. Symmetry and P_t1=1 imply invariance exactly. This avoids assuming formal zero boundary flux alone sufficient.

We need three deterministic bounds. First, centered gradient variance satisfies N^-1 Σ|g_i−bar g|²≤L² T (evaluate using g(bar z) then minimize over reference). Thus |tr K|≤LT and for any unit eigenvector e of C with eigenvalue λ, |e^T K e|≤L√(λ T) by scalar Cauchy–Schwarz. Second, distant convexity implies for any x,y,
 (x−y)·(g(x)−g(y))≥ μ|x−y|²−C |x−y|,
since the segment inside compact ball has length at most fixed diameter, and Hessian elsewhere ≥μ I, inside bounded below by −L. Average over ordered pairs and divide by2N², using mean pair squared length2T and mean pair length≤√(2T), to get tr K≥ μ T−C√T. For large T this is positive ≥μ T/2. Applying Cauchy–Schwarz to C^-1/2 δ_i and C^1/2 g_i, one obtains (tr K)²≤r D since mean ||C^-1/2 δ_i||²=r. Therefore D≥c0 T²−C0 for all X. Third, if T and tr C^-κ both bounded, covariance minimum eigenvalue bounded below; if |mean|→∞, then each z_i differs from mean by ≤√(NT), and ||g(z_i)|| grows at least linearly from distant convexity, so D→∞. This is exactly the source energy control mechanism, explicit here for intrinsic rank.

Direct generator gives
 LF=−N D+(d+1)tr K + Σ_i C:∇² f_A(z_i)
 ≤−ND+(N+d+1)L T,
 Γ(F,F)=Σ_i g_i^T C g_i=ND.
Hence
 L exp(aF/N)/exp(aF/N)≤−a(1−a/N)D+a C_1 T.             (2)
Here Γ is half the quadratic covariation rate, constants fixed.

## 3. New spectral trace Lyapunov: exact boundary estimate
Choose 0<κ<1/2 and S=tr C^-κ = Σ_j λ_j^-κ. We derive a generator upper bound directly; no inverse-trace-power approximation. For Y centered m×r matrix and G corresponding centered gradient row coordinates,
 dY=[−G C+(d+1)/N Y]dt+√2 dW C^1/2,
where W is m×r iid Brownian. Consequently
 dC=[−K C−C K^T+2(d+N)/N C]dt
      + √(2/N) C^1/2(dB+dB^T)C^1/2.                (3)
Here K=Y^T G/N (if the chosen transposition convention reverses K, its diagonal eigenbasis entries and all trace formulas are unchanged). The matrix Brownian form follows since N^-1/2 C^-1/2 Y^T has orthonormal rows, so its stochastic integral against W is r×r standard matrix BM by Lévy characterization, stopped locally. All covariance identities also follow directly without this representation.

At distinct eigenvalues work in instantaneous eigenbasis: diagonal martingale variance rate 8λ_i²/N; off-diagonal variance 4 λ_i λ_j/N. Hessian derivative of a spectral trace, or ordinary symmetric eigenvalue perturbation formula, gives eigenvalue drift 2(d+N)λ_i/N−2λ_i K_ii+(4/N)Σ_{j≠i}λ_i λ_j/(λ_i−λ_j). Thus applying scalar function φ(λ)=λ^-κ and adding,
 LS= [−2κ(d+N)/N+4κ(κ+1)/N] S +2κ tr(C^-κ K)
   +(4κ/N) Σ_{i<j} [λ_i^-κ λ_j−λ_j^-κ λ_i]/(λ_j−λ_i).          (4)
For λ_i≤λ_j put x=λ_i/λ_j∈(0,1]. The quotient equals λ_i^-κ(1−x^{κ+1})/(1−x), with continuous limit (1+κ)λ_i^-κ when equal. Since x^κ≥x for κ≤1,
 (1−x^{κ+1})/(1−x)≤1+x^κ,
so each pair quotient ≤λ_i^-κ+λ_j^-κ. Sum yields
 LS≤−b_κ S+2κ tr(C^-κ K),   b_κ=2κ(N+d−2r−2κ)/N>0.          (5)
Positivity follows N≥r+1,d≥r,κ<1/2. The spectral trace function smooth on positive definite cone, and generator continuous there, so extension from simple to repeated eigenvalues legitimate; pair quotient continuous and no individual-eigenvalue differentiability assumption. This is the key improvement. In particular even N=d+1, r=d, coefficient positive 2κ(1−2κ)/N.

The cross term with energy is also exact: ∇_i S=−(2κ/N)C^-κ−1 δ_i; hence Γ(F,S)=−2κ tr(C^-κ K). Let V=e^{aF/N} S with a small positive, a<N/2. Product rule and (2),(5) give
 LV/V≤−bκ−a(1−a/N)D+a C1 T
        +2κ(1−2a/N) tr(C^-κ K)/S.                (6)
The last ratio obeys both
 |tr(C^-κ K)|/S ≤ L√T [Σ λ_i^{1/2−κ}]/S ≤ LT,
 and ≤ rL T^{1−κ}/S,                              (7)
because each λ_i≤T and κ<1/2. No dimension-dependent loss in the negative bκ near collapse; the second bound vanishes when S→∞ at bounded T. This is why trace of powers differs crucially from powers of trace.

## 4. Uniform proper Foster–Lyapunov inequality
Use D≥c0 T²−C0 and a≤N/2 to write
 −a(1−a/N)D+a C1 T ≤−a D/4+a C2
by bounding −D/4+C1T uniformly over T. Choose a so small that a C2≤bκ/4. Equation (6) then gives
 LV/V≤−3bκ/4−a D/4+2κ |tr(C^-κ K)|/S.
Using (7) first bound LT and quadratic lower for D, for all sufficiently large T≥T0(a,κ) the last two terms have sum≤0. If T≤T0, second bound in (7) makes last term≤bκ/4 whenever S≥S0, fixed. In remaining set T≤T0,S≤S0, last term uniformly bounded and D→∞ as |mean|→∞, as proved above. Thus for |mean| beyond fixed M0 again LV/V≤−bκ/2. Remaining configurations form a compact subset K of the full-rank state space: bounded mean/anomalies, eigenvalues bounded below by S0^-1/κ, restrict to chosen orientation (closed away from zero determinant). Consequently
 LV≤−(bκ/2)V+B 1_K
after enlarging B via bounded continuous generator on K. V proper: as rank collapses S→∞, f_A globally bounded below so exponential cannot cancel; as ||X||→∞, f_A≥c|x_i|²−C, and Jensen S≥r^(1+κ)T^-κ, so exponential dominates polynomial even if T→∞. Positive continuous proper V has positive lower minimum; normalize V≥1. 
Local solution exists up to exit of compact exhaustion; generator bound yields uniform finite-horizon E V at stopped exits (via Dynkin or supermartingale with e^-ct), hence probability of leaving every exhaustion by any finite time zero by properness. This proves global nonexplosion and no rank loss, completing §1 and conservativeness in §2, without relying on full-ambient-rank theorem.

## 5. Geometric convergence and consequences
Inside each connected open Ω coefficients smooth enough locally (C positive definite, f_A C²), uniformly elliptic on compacts. Standard local transition positivity (elliptic support/density on connected domain via compact tubes), strong Feller, compact petite/minorization sets and continuous-time irreducibility hold as in Tan–Chen §2/AppB, now applied to intrinsic component. Invariant μΩ established §2, and proper Foster–Lyapunov inequality §4 gives geometric ergodicity by same Harris/Meyn–Tweedie theorem as source. If desired V is μ-integrable directly: for a sufficiently small a, density product has Gaussian decay; since our κ<1/2 and d≥r, factor Sκ near rank loss integrable, e.g. bound λ_min^-κ by constant times sum of inverse squared column-to-span distances of Y. Given other columns, missing row dimension m−r+1=N−r≥1, Gaussian small-ball density bound ∫|u|^-2κ finite. Determinant positive power polynomial does not hurt. Thus standard weighted convergence applies. L² spectral gap follows by symmetric form local Poincaré-plus-Lyapunov, precisely the source Appendix E method: −LV/V≥c−b'1_K, and integration by parts/test h²/V implies ∫ h²(−LV/V)dμ≤E(h,h). A connected compact containing K can be covered by finitely many balls in Ω and has local Poincaré control; choose local average of global-centered test and combine to get global variance≤const E. This is prior method, made applicable through new stronger drift, not an exact gap constant.

For illustration ambient standard Gaussian f(x)=||x||²/2 restricted to an affine A, choose origin closest to zero. Mean and anomaly coordinates decouple under μΩ; anomaly matrix Y has density ∝det(Y^T Y)^{(d−r)/2}e^-tr(Y^T Y)/2. Standard Gaussian-Wishart polar Jacobian gives C_A=N^-1 Y^T Y Wishart with degrees m+d−r=N−1+d−r (scale 1/N), including orientation conditioning when m=r, since orientation independent of Gram under row reflection and Gaussian density. Thus E C_A=(N−1+d−r) I_r/N, while naive restricted product predicts (N−1) I_r/N. In rank-deficient case exact stationary covariance inflation (d−r)/N comes from using ambient instead of intrinsic correction; no claim about individual labeled-particle marginal orientation effects. If one deliberately changed correction coefficient to (r+1)/N, same intrinsic theorem with d replaced by r would converge to restricted product on the component, but that is a different SDE. No numerical or hardware prescription.

These statements classify deterministic initial strata and limiting laws. For any invariant probability, it can be viewed as a mixture over conserved affine hull and, when applicable, orientation components: choose a measurable orthonormal coordinate system for each affine hull (lexicographic Gram–Schmidt of projected coordinate axes), encode hull by orthogonal projection and closest point to origin, and encode square orientation when N=r+1. These are invariant measurable parameters. Disintegrate over these standard Borel parameter spaces. Invariance on countably many rational t and a countable measure-determining class implies conditional invariant probability a.e., extended to all t by stochastic continuity. Each is the unique component law above (or frozen point). Conversely mixtures of the component laws are invariant by linearity. Thus there is no hidden full-space ergodicity claim for rank-deficient starts or minimal ensemble; no global convergence from arbitrary mixtures to the full product unless the initial stratum distribution is appropriate.

Scope: continuous time under source Assumption1 only; no discretization, gradient-free, superquadratic tail proof, or dimension-uniform spectral rate claimed. Prior ALDI subspace invariance/qualitative component ergodicity and Tan–Chen full connected geometric theorem explicitly credited. Two independent cold mathematical and source audits passed.