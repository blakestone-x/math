# Raking-ratio empirical processes with arbitrarily many iterations: uniform analytic delta method, exact bias and limiting covariance

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `a776c7d240f4e81d3d0ea85b103b6d70477a0aba474dc19641e119dd03baea74`. 


Internally mathematically audited, 2026-12-26. Primary source Mickaël Albertus and Philippe Berthet, “Auxiliary information: the raking-ratio empirical process,” arXiv:1803.06907 https://arxiv.org/pdf/1803.06907, §1.1 PDF p3 open question leading bias/variance when sample size n is large compared with iteration number N. Their Theorem 2.1 controls fixed upper bound N0; Proposition5 gives bias/covariance bounds with constants depending on N0; Proposition6 fixed-depth Gaussian approximation; Theorem2.2 at PDF p16 treats the N→∞ Gaussian-process limit for two partitions under ER, taking the n-limit first. All of these fixed-depth and two-partition Gaussian results are prior. Their introduction credits classical Kullback–Leibler projection convergence (Ireland–Kullback) and deterministic geometric IPF convergence (Franklin–Lorentz). Their 2020 same-author follow-up, Albertus, “Raking-ratio empirical process with auxiliary information learning,” https://doi.org/10.1051/ps/2020017, §2, still uses fixed-depth Gaussian strong approximation and cites the original two-partition infinite-depth result. Classical calibration/GREG first-order residual variance and alternating orthogonal projection theory are prior, not claimed new.

Here we prove a simultaneous result **uniformly over every iteration count N∈N₀∪{∞}, with no restriction on N versus n**, for any fixed finite cyclic family of finite partitions, including structural zeros. In particular for any sequence N(n)→∞, even data-dependent convergence in probability, the actual raked empirical process has the residual Gaussian limit identified by projection onto all known-margin indicators. For deterministic N, we give an explicit exact n^-1 leading bias and n^-1 leading covariance with uniform O(n^-2) errors for bounded f,g, derived by a uniformly analytic finite-dimensional iteration. This addresses and strengthens the source's §1.1 question in the periodic setting; we do not claim arbitrary nonperiodic growing families, learned/noisy margins, unbounded test classes, or high-dimensional cell counts. Source title, author, exact ID live main searches zero before proof and immediately before freezing; direct conventional search of follow-up literature, exact title and arbitrary iterations found the two original papers and standard calibration/iterative proportional fitting, no exact matching uniform second-order theorem located. Priority provisional, no first-priority claim. 

**Scope clarification:** all analytic neighborhoods are in the normalized affine mass-one space p+E; real KL projection statements refer to probability laws. Deterministic schedules only for second-order expansions; adaptive schedules first-order.

## 1. Setting

Let X₁,...,X_n iid law P on a measurable space. A₁,...,A_r, r≥1, are fixed finite measurable partitions with known exact P-margins, used periodically in order 1,...,r,1,... . Discard partition elements with P-mass zero and joint-refinement atoms of P-mass zero; all observations almost surely belong to the remaining nonempty finite family C_1,...,C_d with p_z=P(C_z)>0. Structural zeros in the original contingency table are thus allowed. The mass vector p=(p_z) is a probability. For an atom-index block B in a partition A_j write p_B=∑_{z∈B}p_z>0. Empirical mass q=(P_n(C_z)) has q=p+δ and ∑δ_z=0.

On positive mass vectors in the probability simplex, one raking step is
   (R_j(q))_z = q_z p_B/q_B,  z∈B, B∈A_j.               (1)
Define F_0=id and F_N=R_{((N−1) mod r)+1} ∘ F_{N−1}. The raked empirical measure P_n^(N) keeps the empirical conditional distribution inside each joint atom, and assigns mass F_N(q)_z to it. Thus
   P_n^(N)(f)=∑_z F_N(q)_z P_n(f1_{C_z})/q_z.          (2)
This is exactly the source iterative reweighting by known partition ratios. On exceptional events where some empirical atom has zero count, assign fallback P_n to every N (or any probability with uniformly bounded statistic by ||f||∞). These events have probability ≤∑(1−p_z)^n, so this convention is asymptotically immaterial; no finite-sample zero denominators hidden. On q in a sufficiently small neighborhood of p every step is well-defined and positive, including limit N=∞ proved below. On positive q farther away, use the usual classical IPF limit or any bounded fallback for ∞; only local theory is needed.

Let E={x∈R^d:∑x_z=0} with Fisher inner product ⟨x,y⟩_p=∑ x_z y_z/p_z. For j let
  K_j={x∈E:∑_{z∈B} x_z=0 ∀B∈A_j}, K=∩K_j.
Use complexification E_C and corresponding Hermitian norm when analyticity needed. Define
  L_j x = x_z−p_z x_B/p_B  (z∈B),                       (3)
where x_B=∑_{z∈B}x_z. This is orthogonal projection onto K_j: its output has each block sum zero, its difference from x is constant ratio to p_z on each block, orthogonal to vectors with those block sums zero. Derivative of R_j at p is L_j directly by quotient rule. Let A_N=L_{((N−1) mod r)+1}...L_1 in cyclic convention (product repeated); A_0=I. Every L_j fixes K and preserves K^⊥. Full cycle T=L_r...L_1 fixes K and satisfies
   θ=||T|_{K^⊥}||_p<1                                 (4)
unless K^⊥={0}, when put θ=0. Indeed if a unit vector in K^⊥ retains norm after entire product, every orthogonal projection retained norm at each step, so original vector belongs to every K_j and hence K, contradiction. Compactness finite dimension ensures strict maximum. Complex extension has same norm because real matrix singular values unchanged. Thus A_N→Π_K (orthogonal projection onto K), with error ≤θ^floor(N/r) if θ>0 (or zero after one full cycle if θ=0). This is the general finite-family linear projection limit, consistent with source two-partition formulas, not dependent on irreducibility conditions of product matrices.

## 2. Uniform nonlinear local analyticity for all iteration counts

This is the crucial interchange-of-limits step. Let F=R_r...R_1 one full cycle. It is rational holomorphic near p in the affine complex hyperplane p+E_C because denominators nonzero there, all intermediate maps near p by continuity. For k∈K_C small, F(p+k)=p+k, indeed every R_j fixes it exactly, as all margins already correct. Decompose δ=k+y with k∈K_C, y∈K_C^⊥ (complex extensions). Taylor along y, note D F(p)=T and T y∈K^⊥:
   F(p+k+y)−p = k+T y+e(k,y),
   ||e(k,y)||_p≤ C(||k||_p+||y||_p)||y||_p             (5)
for ||k+y|| small. Proof integrate derivative difference along segment p+k+t y:
   e=∫₀¹ [D F(p+k+t y)−D F(p)] y dt,
and derivative locally Lipschitz on a closed smaller ball because rational holomorphic. Constants work for complex vectors. Orthogonal splitting gives ||k||+||y||≤2||δ||, so all bounds local.

Fix θ<ρ<1 (if θ=0 choose any ρ∈(0,1)). Choose radius R small so on ||k||+||y||≤R, C R≤ρ−θ. If iterative state k_m+y_m stays there, (5) gives
   ||y_{m+1}||≤ρ||y_m||,
   ||k_{m+1}−k_m||≤ C R||y_m||.
For initial norm ||δ||≤η with η so small that
   2η+C Rη/(1−ρ)<R
and same fixed local domain, induction proves both coordinates remain inside, because y_m≤ρ^mη and k_m≤η+C Rη/(1−ρ). Therefore all iterates are well-defined holomorphic on the common complex ball η and uniformly bounded. More sharply after initialization ||k_m||+||y_m||≤C₀||δ||, so using (5) again
   ||k_{m+1}−k_m||≤C₁||δ||² ρ^m,
   ||y_m||≤||δ||ρ^m.                                (6)
All constants depend only on fixed partitions and p. The tangent k_m converges to k∞ ∈ K_C, and
   ||F^m(p+δ)−(p+k∞)||≤C₂||δ||ρ^m.                  (7)
For partial steps R_1,...,R_s, s<r, each fixes p+K and is Lipschitz uniformly near p; apply them to (7). Therefore F_N(p+δ)→F∞(p+δ)=p+k∞ uniformly holomorphically on the complex η-ball, with error ≤C||δ||ρ^floor(N/r). For real positive q these iterates and limit are positive probability mass, and all constraints satisfied at limit. This local argument itself proves the relevant convergence; no reliance on a global IPF boundary claim.

Cauchy estimates in fixed finite-dimensional complex ball (choose coordinate polydiscs inside smaller ball) now give uniform bounds on all derivatives of F_N, N≤∞, on a smaller neighborhood and geometric convergence of each fixed derivative at p to F∞'s derivative. Consequently for every N including infinity the Taylor remainder O(||δ||^j) through degree j−1 is uniform in N. In particular
   F_N(p+δ)=p+A_Nδ + (1/2) B_N[δ,δ] + O(||δ||³),      (8)
with A∞=Π_K, B_N=D²F_N(p) uniformly bounded and geometrically convergent to B∞. Higher expansion through degree3 has uniform O(||δ||⁴). Explicit recurrence: B_0=0, and j is next partition,
   B_{N+1}[x,y] = L_j B_N[x,y] + H_j[A_N x,A_N y],
   (H_j[x,y])_z = 2p_z x_B y_B/p_B² − (x_z y_B+y_z x_B)/p_B. (9)
The latter follows by twice differentiating q_z p_B/q_B. Thus both exact leading bias below and all other Taylor coefficients can be evaluated by finite matrices; convergence of B_N follows from analytic argument, not assumed contraction of a Hessian recursion. The analytic finite-dimensional step is new source-specific leverage.

## 3. Uniform empirical process linearization and infinite-stage Gaussian law

Let bounded class F of real functions on sample space satisfy that class F* comprising F, all f1_{C_z}, and all 1_{C_z} is P-Donsker; assume ordinary separability/measurability conditions or use outer probability standard empirical-process conventions. The source's bounded VC/BR classes with finite atom intersections covered by corresponding entropy condition satisfy this. Put G_n=√n(P_n−P) and μ_z(f)=P(f|C_z). Let M_F be common bound on |f|. From (2),
   P_n^(N) f = ∑_z F_N(q)_z μ_z(f)
             + ∑_z [F_N(q)_z/q_z] [P_n(f1_{C_z})−q_z μ_z(f)] .
The second bracket equals (P_n−P)(f1_Cz−μ_z(f)1_Cz). By uniform (8), F_N(q)_z=p_z+O(||δ||), and since all p_z>0, ratio is 1+O(||δ||) uniformly N and z on local ball. Hence
  √n(P_n^(N)−P)f
       = G_n(f)+∑_z μ_z(f)[(A_N−I)G_n(C)]_z + r_{n,N}(f), (10)
  sup_{N≤∞} sup_{f∈F} |r_{n,N}(f)|=O_P(n^-1/2).
Indeed ||δ||=O_P(n^-1/2), finite coordinate centered counts G_n(C)=O_P(1), and sup_{f∈F,z}|G_n(f1_Cz−μ_z(f)1_Cz)|=O_P(1) by joint Donsker and bounded μ. Exceptional local-ball complement probability exponentially small by finite-dimensional multinomial Hoeffding (or convergence in probability enough here). Formula exact linearization of *actual* empirical algorithm uniformly N, not sequential Gaussian approximation alone.

Define a linear map from ℓ∞(F*) to the array indexed by (N,f), by the right side of (10) with remainder omitted. Uniform ||A_N||≤1 in Fisher norm and bounded μ give a bounded linear operator in sup norm, including N=∞. The continuous mapping theorem therefore gives joint weak convergence of the entire infinite array in ℓ∞({0,1,...,∞}×F) to
  G^(N)(f)=G(f)+μ(f)^t(A_N−I)G(C),                     (11)
where G is P-Brownian bridge. This agrees exactly with the source fixed-N recursive Gaussian process by differentiating each raking step, and now also holds jointly over all depths with uniformly small empirical remainder. If a coupling G_n to G under stronger source entropy conditions already provides rate v_n, then (10) gives uniform all-depth coupling rate O_P(v_n+n^-1/2), since the map is bounded; no new base Gaussian coupling theorem claimed.

Let V⊂L²_0(P) be span of centered known-margin indicators 1_B−p_B from the fixed partitions. For a zero-mass vector x, identify coordinate function s_x on atoms via s_x(C_z)=x_z/p_z, giving isometry to centered atom functions with L²(P) norm. K_j is the orthogonal complement of the jth partition's centered indicator span inside atom functions. Thus K^⊥ corresponds exactly to V. Orthogonal projection Π_K acts on mass vectors as I minus projection onto V. For bounded f, μ(f) identifies conditional atom-function P(f|joint atoms), and projection of centered f onto V equals projection of centered μ(f) because V contains only atom-measurable functions. Therefore (11) at ∞ is
   G^(∞)(f)=G(f−Π_V f),                                (12)
where Π_V f means projection of f−P f onto V. Equation (12) can also be checked by duality in (3): μ^t L_j x =∑ (μ_z−E_P[μ|A_j](z)) x_z. The Gaussian is residual Brownian bridge, with covariance
   Cov(G∞(f),G∞(g)) = Cov_P(f,g)−⟨Π_V f,Π_V g⟩_{L²(P)}. (13)
No ER assumption / connected positive joint support required beyond fixed positive atoms. Finite family of margins may have linear dependencies, taken care of by subspace projection. Formula (13) gives exact simultaneous variance reduction for any fixed linear combination. For finite N, Cov also no greater than original in PSD order because A_N contractive and within-atom residual orthogonal to atom functions; not necessarily monotone in N.

Since A_N→Π_K geometrically and G(C) finite, (11) tightens to uniform f a.s. limit with bound C||G(C)|| θ^floor(N/r) (interpret 0 after one full cycle if θ=0). For arbitrary random N(n)→∞ in probability (even chosen from whole data), difference between (10) and its N=∞ version tends0 in probability in ℓ∞(F): it is bounded by C θ^floor(N(n)/r)||G_n(C)|| plus O_P(n^-1/2). Hence the full empirical process at adaptive diverging depths converges to (12). **No condition N≪n**. The finite-array joint limit also covers any deterministic fixed N. No assertion of adaptive-depth second-order bias below, since random stopping can correlate with empirical perturbation.

## 4. Exact uniform second-order mean and covariance, all deterministic depths

Let σ_z(f,g)=Cov_P(f,g|C_z) and Σ=diag(p)−pp^t, multinomial covariance of centered atom vector of one draw. For a symmetric bilinear map B:E×E→E let traceΣ B = E[B(Z,Z)] where Z=e_{cell}−p (equivalently any centered vector with covariance Σ). This avoids coordinate basis dependence. For any deterministic N (allowed depending on n; including ∞), conditional on cell counts with all positive, the subsamples inside cells are independent iid from corresponding conditional laws; this follows by conditioning first on labels and permuting sample indices. Thus
   E(P_n^(N) f | q)= μ(f)^t F_N(q),
   Cov(P_n^(N)f,P_n^(N)g|q)= (1/n) ∑_z [F_N(q)_z²/q_z] σ_z(f,g). (14)
On the local-ball-complement event, bounded test functions and probability weights ensure conditional and unconditional errors exponentially small (for the conditional covariance, simply use uniform bound by 4 M_F² rather than q^{-1} if zeros; local formulas on event only). Since δ includes iid average of bounded centered vectors, Eδ=0, E(δ⊗δ)=Σ/n, every coordinate signed third moment O(n^-2) (only all three index labels equal survive), and E||δ||⁴=O(n^-2) (one quadruple or two pairs survive). Truncating expectations to local ball changes bounded polynomial moments exponentially because δ uniformly bounded. All constants independent of N,f,g.

Expand the first conditional mean in (14) by uniform Taylor through degree3 with O(||δ||⁴) remainder. First-order expectation zero, cubic O(n^-2), remainder O(n^-2), so
   E P_n^(N)f − P f = (1/(2n)) μ(f)^t traceΣ B_N + O(n^-2). (15)
This is uniform over all deterministic N≤∞ and bounded f. B_N given explicitly by (9), with limiting bias coefficient B∞ converging geometrically. At N=0 bias0 exactly. Since source's fixed-N process gives first-order mean zero, (15) computes genuine next-order coefficient rather than just an upper bound; it need not vanish.

For covariance of conditional means expand to second order: write F_N(q)−p=A_Nδ+(1/2) B_N[δ,δ]+O(||δ||³). Cov of linear terms =A_NΣ A_N^t/n. Cross linear-quadratic expectations are signed third moments O(n^-2); linear × cubic norm ≤C E||δ||⁴=O(n^-2); quadratic squares O(n^-2), squared means O(n^-2). Hence
   Cov(μ(f)^t F_N(q),μ(g)^t F_N(q))
       =(1/n) μ(f)^t A_NΣ A_N^t μ(g)+O(n^-2).          (16)
For the conditional covariance term in (14), R_{N,z}(q)=F_N(q)_z²/q_z analytic locally, derivatives uniform because denominator bounded away from0; value at p is p_z. Its first-order expectation zero and quadratic remainder O(E||δ||²)=O(1/n). Multiplying the 1/n factor from (14), total
   Cov(P_n^(N)f,P_n^(N)g)
     =(1/n)[ ∑_z p_z σ_z(f,g) + μ(f)^t A_NΣ A_N^t μ(g)]
       + O(n^-2).                                      (17)
This is law of total covariance, all constants independent of deterministic N including ∞ and f,g bounded. Bracket exactly Cov(G^(N)(f),G^(N)(g)) from splitting source Brownian bridge into within-cell residual and atom empirical component (independent jointly Gaussian because orthogonal). Thus exact first-order covariance and MSE (bias squared O(n^-2)) uniform over N; at N(n)→∞ asymptotic variance bracket (13), no restrictions on growth. If desired bias coefficient at N→∞ exactly μ^t traceΣ B∞/2, limiting uniformly in f. More generally analytic Taylor coefficients of F_N provide convergent finite-dimensional formula for every fixed-order expansion of bounded conditional mean and covariance using higher multinomial centered moments; not claiming here a full infinite-order asymptotic convergent series in n.

## 5. Source scope and limitations

The central theorem uses fixed finite family and exact known margins, a stable local neighborhood of true population p after deleting genuinely null atoms, so statistical error is uniformly small regardless of number of cycles. It is stronger than source fixed N and sequential Gaussian limit for two margins, and computes exact second-order bias and O(n^-2) covariance remainders with explicit matrix recurrences. Classical deterministic IPF convergence, finite-depth raking Gaussian recursion, two-margin Gaussian limit and calibration projection influence functions are credited prior. The distinct claim is all-depth local analytic control and resulting simultaneous empirical process / uniform second-order expansions for every finite family. No claim on unknown/estimated margins, growing atom counts, arbitrary nonperiodic partitions, all unbounded f, or exact finite-sample distribution. No external priority assertion. Independent proof and current literature audits required.
