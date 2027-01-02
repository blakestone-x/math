# Copywise separable local asymptotic experiments: uniform Gaussian dominance and observable Fisher information

January 2, 2027

## Abstract

We characterize the local statistical experiment obtained from arbitrary fully separable measurements on many identical faithful finite-dimensional quantum systems. For a local one-parameter family τ+θX/sqrt(n), the classical Gaussian shift with the symmetric-logarithmic-derivative (SLD) Fisher information asymptotically dominates, uniformly on compact parameter sets, every finite-outcome separable POVM across the copies. Conversely repeated SLD measurement converges to that Gaussian model in Le Cam distance. Thus the optimal local experiment for arbitrary copywise separable tests, not only sequential measurements or locally unbiased estimators, is exactly the usual classical Gaussian shift. This establishes measurement-class-relative asymptotic sufficiency in the one-parameter and commuting-SLD cases of the general direction proposed by Lahiry (2026). A vector-parameter version gives a universal Gaussian upper experiment with the SLD Fisher matrix, and every subsequential observed-information matrix lies in the compact set of single-copy attainable Fisher matrices. Every deterministic information limit in that compact set is attained by one repeated single-copy measurement. The full SLD Gaussian upper experiment is attainable precisely when the relevant SLD observables jointly commute.

The proof uses product effect refinement and tensor normalization, whose distinct-site Fisher covariance cancellation goes back to Gill and Massar, together with an exact exponential likelihood identity and a conditional Gaussian augmentation. It does not replace the unrestricted quantum LAN theorem, whose limit is in general quantum-classical rather than a physically attainable classical SLD Gaussian experiment. In one parameter it yields exact limiting Bayes risks, including arbitrary priors at the n^{-1/2} separation scale, complementing the moderate-deviation SEP Chernoff result.

## 1. Setup and statements

Let H=C^d. Fix a faithful state τ>0 and real-linearly independent traceless Hermitian matrices X_1,...,X_k. For a compact parameter set Θ⊂R^k define the state family

    ρ_{n,θ} = τ+n^{-1/2} Σ_{a=1}^k θ_a X_a.                   (1)

For all sufficiently large n these are faithful states for every θ∈Θ. Each of n parties receives one independent copy of ρ_{n,θ}; a finite-outcome fully separable measurement on the n-copy Hilbert space is a POVM M={M_z} with each effect a finite sum of positive product operators across the copies. The outcome count may grow arbitrarily with n. This includes all finite-round LOCC measurements across the copies; we do not require a recursive local realization. Since the separable positive cone is closed in finite dimension, the finite product representation can also be obtained whenever separability was defined via its closure (normalize the trace and apply compactness of the convex hull of product states).

For each a define the SLD L_a=L_a* by X_a=(τL_a+L_a τ)/2. Define the real symmetric Fisher matrix F by

    F_{ab}=Re Tr τ L_a L_b.                                     (2)

It is positive definite under the linear independence assumption. Indeed h^T F h=Tr τ L_h² for L_h=Σ h_a L_a is zero only if L_h=0, hence X_h=0 and h=0. If the tangent matrices are dependent one can restrict to a basis of their real span; no essential generality is lost.

For a separable measurement M on n copies, write P_{n,θ}^M for its classical outcome law. Let G_{F,θ} denote the normal distribution on R^k with mean Fθ and covariance F. Equivalently, observing F^{-1}Z yields mean θ and covariance F^{-1}. For two parameter-indexed classical experiments E and D on standard Borel output spaces, let the one-way deficiency δ(E,D;Θ) mean the infimum, over Markov kernels K from E's output space to D's output space, of

    sup_{θ∈Θ} ||K E_θ - D_θ||_TV.

Thus δ(E,D)=0 means E can simulate D arbitrarily closely in total variation at all the given parameters, not the reverse. Le Cam distance means the maximum of the two directional deficiencies. No quantum channels or quantum comparison order are meant by these classical definitions.

**Theorem 1 (uniform separable local experiment domination).** For every compact Θ,

    lim_{n→∞} sup_{M finite-outcome SEP}
        inf_{K Markov} sup_{θ∈Θ}
           ||K G_{F,θ} - P_{n,θ}^M||_TV = 0.                  (3)

The Markov kernel can depend on the known base state, tangent matrices, n and measurement M, but not on θ. Thus one universal classical Gaussian upper experiment asymptotically dominates all observed separable experiments, not merely their Fisher information. For k=1, repeated spectral measurement of L_1 gives experiments converging in Le Cam distance to G_{F,θ}. More generally, if the L_a commute pairwise, repeated measurement of a common spectral decomposition gives the same conclusion. Conversely, if Θ contains a neighborhood of zero and the L_a do not commute pairwise, no sequence of SEP measurements can converge in Le Cam distance to the full SLD Gaussian experiment.

A full characterization of the possible multiparameter limiting experiments is not asserted; (3) is a one-way upper comparison, and the actual multiparameter optimum may depend on the decision task. When the SLDs commute, if M_n is the repeated joint spectral measurement, then sup_{N∈SEP} δ(P^{M_n}_n,P^N_n;Θ)→0 by composing its kernel to G_F with the uniform kernel from G_F to N in (3). This is exactly the class-relative asymptotic-sufficiency condition proposed by Lahiry [8, pp. 38–39, concluding discussion], with the admissible class taken as finite-outcome SEP. In particular it applies to the one-parameter case and also to the LOCC subclass; we do not make this attainable sufficiency assertion for incompatible SLDs.

To state the observed-information constraint, define the single-copy attainable Fisher region

    I_τ = { Σ_i Tr(τ E_i) u(E_i)u(E_i)^T : {E_i} is a finite one-copy POVM },

    u(E)_a = Tr(X_a E)/Tr(τ E) for nonzero E≥0.                (4)

This is a compact convex set of positive semidefinite k×k matrices, bounded above by F in Loewner order. It includes singular matrices, and can be described as a finite-dimensional convex hull with an exact mean constraint (Section 5).

Given any SEP measurement on n copies, refine its outcomes into positive product effects. Under the reference law at θ=0, define the score vector and observed information matrix by (8) below.

**Theorem 2 (observed information and deterministic limits).** For every sequence of finite-outcome SEP product refinements, every subsequential weak limit (W,V) of the reference score and observed information satisfies

    V∈I_τ almost surely,    0≤V≤F,
    E exp(h^T W-(1/2)h^T V h)=1 for every h∈R^k.              (5)

All such limits give classical experiments with likelihood ratios exp(θ^T W-θ^T Vθ/2), and each is an exact classical garbling of G_{F,θ}. If the observed-information matrices converge in probability to a deterministic J, then J∈I_τ and the refined measurement experiments converge in Le Cam distance to the Gaussian shift with mean Jθ and covariance J (possibly supported on a proper linear subspace). Conversely every matrix J∈I_τ is attained by repeating a suitable one-copy measurement and has exactly that limiting experiment. Therefore this classifies all deterministic observed-information Gaussian limits of SEP product refinements.

The information limit of a general SEP refinement need not be deterministic; for instance, adaptive protocols can select measurement settings depending on previous outcomes. We do not claim that every random (W,V) satisfying (5) can be realized.

## 2. Product refinement, tensor reference law, and observed scores

Consider a product-refined POVM, dropping zero factors:

    M_z=⊗_{i=1}^n E_{z,i},  E_{z,i}≥0 nonzero, 
    Σ_z M_z=I^{⊗n}.                                           (6)

For a general SEP POVM refine each of its finitely many outcome effects into positive product terms and keep the original outcome as a deterministic coarsening of z. Thus it suffices to simulate refined outcomes.

Write e_{z,i}=Tr τ E_{z,i}>0. Under the product reference state τ^{⊗n} the probability of z is

    ν_n(z)=∏_i e_{z,i}.

The likelihood ratio of the outcome under ρ_{n,θ}^{⊗n} relative to ν_n is exactly

    L_{n,θ}(z)=∏_{i=1}^n [1+n^{-1/2} θ^T u(E_{z,i})].        (7)

Define

    W_n(z)=n^{-1/2} Σ_i u(E_{z,i}),
    V_n(z)=n^{-1} Σ_i u(E_{z,i}) u(E_{z,i})^T.                (8)

All local u vectors have a common finite norm bound independent of the effects and n, because τ≥m I for some m>0 and the tangent matrices are fixed. For θ in a fixed compact set, the scalar Taylor expansion of log(1+x) with cubic remainder gives uniformly for every refined outcome

    log L_{n,θ} = θ^T W_n -(1/2) θ^T V_n θ + O_Θ(n^{-1/2}). (9)

Indeed the per-factor argument in log(1+x) has uniform absolute value O(n^-1/2), and there are n terms. This uniform deterministic remainder is essential: it holds for any product refinement, no matter the size or correlations of its outcome law.

For every pair of matrices A,B define local scalar scores

    q_A(E)=Tr A E/Tr τ E,   q_B(E)=Tr B E/Tr τ E.

When A,B are Hermitian these are real. Tensor identity (6) implies for distinct sites i≠j

    E_{ν_n} q_A(E_{z,i})=Tr A,
    E_{ν_n} [q_A(E_{z,i}) q_B(E_{z,j})]
         = (Tr A)(Tr B).                                      (10)

Multiplying ν_n by one or two ratios replaces the relevant τ factors in its tensor trace by A and/or B, and summing over z substitutes identity by (6). This is valid without positivity of A or B. In the Fisher-information setting the corresponding distinct-copy cancellation for nonentangled (fully separable effect) measurements is already proved in Gill–Massar [2, Section IV.D, Eqs. (60)-(63)]; we explicitly credit that antecedent. Here we use (10) also for matrix-valued constraints on the observed information and empirical effects, and couple it to the full likelihood identity (7).

Define Hermitian matrices

    Y_{ab}=(L_a τ L_b+L_b τ L_a)/2,

and for each E≥0 nonzero put v(E)_{ab}=Tr(Y_{ab} E)/Tr τ E. Its entries are real and uniformly bounded. Since Tr Y_{ab}=Re Tr τ L_a L_b=F_{ab},

    E_{ν_n} v(E_{z,i})=F.

By the same Hilbert–Schmidt Cauchy–Schwarz argument as the local Chernoff companion, for any real vector h,

    (h^T u(E))²≤ h^T v(E) h.

Indeed put X_h=Σ h_a X_a, L_h=Σ h_a L_a and Y_h=L_h τ L_h. Then Tr X_h E is the real part of the inner product of τ^{1/2}E^{1/2} and τ^{1/2}L_h E^{1/2}, whose squared norms are TrτE and Tr Y_h E. Thus as real matrices,

    u(E)u(E)^T ≤ v(E).                                         (11)

From (10) applied to the traceless X_a, E W_n=0 and E W_n W_n^T=E V_n≤F. Hence the laws of W_n are tight and the covariance is uniformly bounded. Apply (10) also to A=B=Y_{ab}. Distinct-site covariances of each v(E) entry vanish, so the mean squared fluctuation of its empirical average is O(1/n), uniformly in all refinements. Therefore

    (1/n) Σ_i v(E_{z,i}) → F in L² and probability,              (12)

entrywise and in any matrix norm. From (11), 0≤V_n≤the matrix in (12). Also V_n is uniformly bounded deterministically. Every sequence of reference laws of (W_n,V_n) is consequently tight; on every weakly convergent subsequence its limit (W,V) satisfies 0≤V≤F almost surely. To justify the upper inequality, combine (12) with the closedness of the Loewner cone, or test a finite dense countable set of real directions and use the probability estimate for V_n exceeding F+εI.

## 3. Exact exponential identity and Gaussian augmentation

### 3.1 Uniform exponential integrability

The tightness argument alone does not suffice to pass unbounded likelihoods to weak limits. We establish a uniform exponential bound that holds for every product refinement.

For each outcome and site define the posterior state (a mathematical state on one copy)

    ω_{z,i}= τ^{1/2} E_{z,i} τ^{1/2}/e_{z,i}.

It is positive of trace one. Tensor normalization (6) gives exactly

    Σ_z ν_n(z) ⊗_i ω_{z,i} = τ^{⊗n}.                           (13)

For a fixed vector h∈R^k put A_h=τ^{-1/2} X_h τ^{-1/2}; it is Hermitian and Tr τ A_h=Tr X_h=0. Its expectation under ω_{z,i} is h^T u(E_{z,i}). Scalar Jensen's inequality for the spectral probability distribution of A_h under ω_{z,i} yields

    exp(n^{-1/2} h^T u(E_{z,i}))
       ≤ Tr[ω_{z,i} exp(A_h/sqrt(n))].

Multiplying over i and summing using (13) proves

    E_{ν_n} exp(h^T W_n)
       ≤ [Tr τ exp(A_h/sqrt(n))]^n.                             (14)

The right-hand side is uniformly bounded by exp(C||h||²), with C independent of n and the measurement. For instance under the spectral law of A_h in τ the mean is zero and the support lies in a real interval of length at most C_1||h||. The second derivative of its log moment-generating function is the tilted variance, bounded by the squared interval length divided by four. Integrating that bound twice from zero gives log Tr τ exp(u A_h)≤C_1² u²||h||²/8 for all real u, yielding the claim. This is the elementary bounded-variable exponential inequality.

In particular for every fixed B≥0,

    sup_{n,M} E_{ν_n} exp(B ||W_n||) <∞.                        (15)

Indeed ||w||≤Σ_a |w_a| and exp(BΣ |w_a|)≤Σ_{ε∈{±1}^k} exp(B ε^T w), then use (14). Increasing B shows these exponential functions are also uniformly integrable where needed. No independence of scores was used in (14).

### 3.2 Passing the normalized likelihoods to any limit

Let (W_n,V_n) converge weakly along a subsequence to (W,V). For any fixed h∈R^k, (1) is a state at parameter h for all sufficiently large n. Normalization of the measured likelihood gives E_{ν_n} L_{n,h}=1. By (9), the exponential approximation exp(h^T W_n-h^T V_n h/2) differs from L_{n,h} by a multiplicative factor tending uniformly to one. By (15) the approximations are uniformly integrable. Weak convergence and continuity of the exponential function therefore imply

    E exp(h^T W-(1/2)h^T V h)=1.

The same subsequence works for each fixed h; no h-dependent subsequence was taken. If desired, first verify the identity on rational h and extend by continuity, since (15) also passes to a finite exponential moment bound for W. This proves the claimed identity in (5).

Let ν be the law of (W,V) and define a classical experiment on its outcome space by the density

    L_θ(W,V)= exp(θ^T W - (1/2)θ^T V θ) relative to ν.          (16)

The identity just proved shows this is a probability measure for every θ. The experiments of the original measurements converge to (16) along the chosen weak subsequence in the sense made precise in Section 4.

### 3.3 Exact Gaussian augmentation

Under the base law ν, construct an independent k-dimensional standard normal vector G. Since V≤F, the unique positive semidefinite square root (F-V)^{1/2} is well-defined, continuous on the matrix cone, and hence measurable in V. Put

    Z=W+(F-V)^{1/2}G.                                          (17)

Its (real) moment-generating function at h is

    E exp(h^T Z)
       = E exp(h^T W+(1/2)h^T(F-V)h)
       = exp((1/2)h^T F h),                                    (18)

by (5). The mgf exists for every real vector h, so it characterizes this distribution as N(0,F). This also follows coordinatewise from the uniqueness of the one-dimensional mgf and the Cramér–Wold theorem; F is positive definite by assumption.

Under the joint reference law of W,V,Z, tilt by the Gaussian likelihood

    exp(θ^T Z - (1/2)θ^T F θ).                                  (19)

The marginal Z then has law G_{F,θ}=N(Fθ,F). More importantly, conditional on (W,V), (17) gives the exact expected weight

    E[ exp(θ^T Z-(1/2)θ^T F θ) | W,V ]
       = exp(θ^T W-(1/2)θ^T V θ)=L_θ(W,V).                    (20)

Thus the marginal law of (W,V) is exactly (16) under this tilted joint law. Since R^k×the symmetric matrix space is a standard Borel space, there is a regular conditional probability kernel K_∞ from Z to (W,V) under the untilted joint reference law. Tilting by (19), which depends only on Z, does not change this conditional kernel. It follows that for every θ simultaneously

    K_∞ G_{F,θ} = ν_θ.

This is an *exact classical garbling* of every limit experiment (16) from the full SLD Gaussian shift. We do not assert that this shift itself can be physically realized for incompatible multiparameter SLDs. The construction is a statistical upper experiment. Its derivation works from the normalized likelihood identity and the observed-information bound, without an assumption that W conditional on V is normal; indeed such an assumption would incorrectly exclude adaptive stopping-dependent limits.

## 4. Compact-parameter Le Cam comparison

### 4.1 Approximate sufficiency of the score-information statistic

For a fixed sequence of product-refined measurements, let S_n=(W_n,V_n) and let ν_n^S be its base statistic law, the pushforward of ν_n. Under parameter θ, the exact statistic law has density

    m_{n,θ}(S_n)= E_{ν_n}[L_{n,θ} | S_n] 
                   relative to ν_n^S.                          (21)

The original outcomes can be reconstructed by the base conditional law R_n(dz|S_n), a Markov kernel independent of θ. We show that the resulting simulation error tends to zero uniformly on any fixed compact Θ. Let

    g_θ(w,v)=exp(θ^T w-(1/2)θ^T vθ).

By (9), for all original outcomes and θ∈Θ,

    e^{-ε_n} g_θ(S_n) ≤ L_{n,θ}(z) ≤ e^{ε_n} g_θ(S_n),
    ε_n≤C_Θ n^{-1/2}.                                         (22)

Taking the same conditional expectation shows (22) also holds with m_{n,θ} in place of L_{n,θ}. Therefore 

    ∫ |L_{n,θ}-m_{n,θ}(S_n)| dν_n
       ≤ (e^{2ε_n}-1) ∫ m_{n,θ}(S_n) dν_n
       = e^{2ε_n}-1,

uniformly on Θ (loosening the smaller possible negative-side bound). The simulated distribution R_n applied to the exact statistic law has likelihood m_{n,θ}(S_n) relative to ν_n. This proves the total variation simulation error is O_Θ(n^{-1/2}), while the opposite direction, taking the statistic of the original outcome, is exact. Thus the product-refined experiment and its statistic are asymptotically equivalent in Le Cam distance, uniformly on compact parameter sets and over the POVM choice. This proof uses a probability law with exact normalized likelihood (21), so it does not identify the unnormalized exponential approximation in (22) as an actual finite-sample experiment.

### 4.2 From weak base convergence to two-way experiment convergence

Let a subsequence of the base statistic laws ν_n^S converge weakly to ν, the law of S=(W,V). The weak convergence occurs on a fixed finite-dimensional Euclidean space (vector and real symmetric matrix entries). By the Skorokhod representation theorem, there exist couplings γ_n of ν_n^S and ν under which random variables S_n and S converge almost surely, after identifying them on a common probability space. It is enough to take these pairwise couplings, and their two conditional distributions give Markov kernels in either direction between the statistic spaces.

For θ∈Θ the function g_θ(w,v) is continuous jointly in θ,w,v. Since Θ is compact, pointwise convergence S_n→S implies

    sup_{θ∈Θ} |g_θ(S_n)-g_θ(S)|→0

almost surely. All V_n and V are bounded deterministically by a fixed norm (the latter even satisfies V≤F), while W_n has the uniform exponential moment estimates (15). It follows that these suprema of likelihood differences are uniformly integrable. In detail, each is bounded by a constant times exp(B||W_n||)+exp(B||W||) for B=max_{θ∈Θ}||θ||, and a larger fixed exponential moment makes this family uniformly integrable. The limit W has the same exponential bound by weak convergence and truncation. Thus convergence also holds in L¹ under γ_n. By (22), the additional L¹ difference between g_θ(S_n) and the exact normalized m_{n,θ}(S_n) is O_Θ(n^-1/2), uniformly in θ. We obtain

    E_{γ_n} sup_{θ∈Θ} |m_{n,θ}(S_n)-g_θ(S)| → 0.              (23)

For each kernel induced by either conditional direction of γ_n, the total variation difference between its output under the input experiment at θ and its target experiment law at θ is at most one-half the expectation of the likelihood difference in (23). For example, on the joint reference coupling, lifting the exact statistic experiment tilts by m_{n,θ}(S_n), whereas lifting the limit experiment tilts by g_θ(S); their joint total variation distance is the stated half L¹ difference, and taking the output marginal contracts it. The same argument covers the reverse conditional direction. Therefore the statistic experiments converge in Le Cam distance on Θ to ν_θ defined by (16). Combining with the base conditional reconstruction of Section 4.1 proves the analogous equivalence between the refined experiments along the subsequence and the limit experiment.

This argument avoids invoking a general compact-parameter randomization theorem for unspecified likelihood processes: the explicit exponential approximation and exponential tightness give the uniform coupling estimate directly.

### 4.3 Uniform dominance over all separable measurements

Let Θ be fixed. Suppose (3) were false. Then some ε>0 and infinitely many n would admit finite-outcome SEP measurements with deficiency from G_F at least ε (or ≥ε/2 by approximate maximization), where G_F denotes the parameterized Gaussian experiment in (3). Choose one such sequence and refine each measurement to a product POVM. Coarsening the refined outcome recovers the original measurement law at every θ, so it suffices to construct the desired Markov kernels to the refined outcomes.

The tightness in Section 2 gives a further subsequence with a limit S=(W,V). Section 3.3 gives an exact kernel K_∞ from G_F to that limit experiment. Section 4.2 yields kernels from the limit experiment to the finite-n statistic experiments, with uniform total variation errors tending to zero. Composing these with K_∞, the base conditional kernels R_n of Section 4.1, and the original outcome coarsening produces Gaussian-to-original-outcome kernels with errors tending to zero uniformly on Θ. This contradicts the assumed ε lower bound. Therefore (3) holds for the full supremum, although the kernels need not have a uniform explicit finite-n computational complexity or an asserted convergence rate.

The use of subsequences is unavoidable for some adaptive measurements with information depending on observed outcomes; we do not require their single unique Gaussian experiment limit. The theorem asserts domination of every such experiment by the same upper Gaussian model, which is a stronger operational conclusion than an upper Fisher covariance bound alone.

## 5. Single-copy Fisher region and observed-information limits

### 5.1 The compact Fisher region

For any positive matrix B with Tr τ B=1 define u(B)_a=Tr X_a B, as in (4). The set of such B is compact: τ is faithful, so positivity bounds their ordinary trace and norm, and the trace constraint is closed. Consider the compact set of pairs

    K = { (B, u(B)u(B)^T) : B≥0, Tr τ B=1 }

in a finite-dimensional real vector space of Hermitian matrices and real symmetric matrices. Its convex hull is compact by finite-dimensional Carathéodory. Then

    I_τ = { J : (I,J) ∈ conv K }.                               (24)

To verify this, for any finite POVM {E_i} discard zero effects and set p_i=Trτ E_i, B_i=E_i/p_i. Then p_i>0, Σp_i=1, B_i∈K's first-coordinate set, and Σp_i B_i=I. Its Fisher matrix is Σ_i p_i u(B_i)u(B_i)^T. Conversely every finite convex combination on the right with first coordinate I defines the POVM E_i=p_i B_i. Carathéodory ensures finite suffices for the entire convex hull, including limits. Thus I_τ is compact and convex. Each of its elements J satisfies 0≤J≤F by (11) applied to the POVM and summed with p_i.

For clarity, the ordinary (mean) Fisher information matrix of the product-refined n-copy experiment (1) at θ=0 is exactly E V_n by (10), since its score is W_n. In fact E V_n already belongs to I_τ at every n: form the single-copy POVM with outcomes (z,i) and effects ν_n(z) E_{z,i}/[n e_{z,i}]. Its sum is I by tensor normalization (10) tested against every Hermitian matrix, and its Fisher matrix is E V_n. This finite mean reduction is in the same Fisher-information context as Gill–Massar; the additional statement below is the almost-sure limiting membership of the *observed* random matrix V, which is stronger than only bounding its expectation.

### 5.2 Reconstruction from empirical local effects

For outcome z of a refinement (6), define

    B_{z,i}=E_{z,i}/e_{z,i},  D_n(z)=(1/n) Σ_i B_{z,i}.         (25)

Each B is positive, has Tr τ B=1, and has a deterministic uniform norm bound. Test against an arbitrary fixed Hermitian A. The scalar Tr A B_{z,i}=q_A(E_{z,i}) has mean Tr A, and distinct-site covariances vanish by (10). Taking a finite basis of Hermitian matrices and using their uniform boundedness yields

    D_n → I in L² and probability,                              (26)

with squared mean norm error O(1/n) uniformly over all refinements. In particular, with probability tending to one, D_n is positive definite and ||D_n-I||≤1/2. On this event define a normalized local POVM depending on the outcome z by

    F_{z,i}=D_n(z)^(-1/2) B_{z,i} D_n(z)^(-1/2)/n.              (27)

Its effects sum exactly to I, and they are nonzero positive matrices. Its Fisher matrix J_n(z) lies in I_τ by definition. On the exceptional event choose any fixed POVM and its Fisher matrix in I_τ.

On the good event, continuous functional calculus on eigenvalues in [1/2,3/2] gives ||D_n^(-1/2)-I||≤C ||D_n-I||. Because all B_i have uniformly bounded norm and Tr τ B_i=1, one has uniformly in i

    Tr τ (n F_{z,i})=1+O(||D_n-I||),
    Tr X_a (n F_{z,i})=u(B_{z,i})_a+O(||D_n-I||).               (28)

The first quantity is also bounded away from zero independent of n on the good event, by faithfulness and the uniform lower eigenvalue of D_n^(-1/2). To see this without a commutation assumption, for positive B with TrτB=1,
Tr[τ D_n^(-1/2) B D_n^(-1/2)]≥λ_min(τ)||D_n||^{-1} Tr B, and Tr B≥1/||τ||. Thus dividing the second line by the first in the Fisher score is uniformly stable. Consequently 

    J_n(z) = Σ_i Tr τ F_{z,i} · u(F_{z,i})u(F_{z,i})^T
            = V_n(z)+O(||D_n(z)-I||),                          (29)

with a constant depending only on the fixed data. Equation (26) proves dist(V_n,I_τ)→0 in probability, uniformly over the POVM choices. Compactness of I_τ and weak convergence of the joint laws (W_n,V_n) then imply V∈I_τ almost surely for every limit. This proves the remaining assertion of (5).

### 5.3 Deterministic information limits and attainability

If any sequence of SEP product refinements has V_n→J in probability for a deterministic matrix J, the preceding result forces J∈I_τ. For every weak limit the exponential identity (5) then reads E e^{h^T W}=e^{(1/2)h^T J h}; hence W has the centered normal distribution with covariance J, possibly singular. The limit law of (W,V) is uniquely (N(0,J),J). Tightness implies convergence along the original sequence, and Section 4.2 with Section 4.1 proves Le Cam convergence on every compact Θ to this limit experiment. The likelihood tilt exp(θ^T W-θ^T Jθ/2) shifts the mean to Jθ and retains covariance J, also in the singular case. This can be checked by choosing a square root of J and the characteristic function of the normal distribution. Thus the experiment is exactly the Gaussian shift with information J.

Conversely for every J∈I_τ the compact-region description gives a single finite POVM having Fisher matrix J. Repeating it independently on all copies, the reference scores u(E_i) have mean zero and covariance J. They are bounded, so the ordinary multivariate central limit theorem gives W_n⇒N(0,J), and the law of large numbers gives V_n→J in probability. The preceding argument gives the same Le Cam convergence. This establishes the complete deterministic information-limit statement of Theorem 2.

## 6. One-parameter optimality and multiparameter sharpness

### 6.1 Commuting case

If k=1, measure the spectral projections of L_1 on each copy. More generally if the L_a commute pairwise, let {P_i} be their common spectral projections, and l_i∈R^k the vector of eigenvalues on P_i. For each a,

    Tr X_a P_i = Tr τ P_i · l_{ia}

by the SLD relation and commutation of P_i with L_a. Thus the score of this one-copy measurement is l_i. Its classical Fisher matrix is Σ_i TrτP_i l_i l_i^T=F; the equality follows by simultaneous spectral decomposition of L_a L_b. Repetition consequently converges in Le Cam distance to G_F by Theorem 2. This proves the positive attainability assertion of Theorem 1.

For later use, the equality F∈I_τ holds precisely when the SLD matrices commute pairwise, for faithful τ. The converse is the standard Fisher-matrix equality principle, which can also be seen directly from our notation. If a POVM has Fisher matrix F, then all the nonnegative deficits from (11), weighted by e_i=Trτ E_i>0, sum to zero. In particular for every a and every nonzero effect, equality holds in the one-dimensional Cauchy–Schwarz inequality for τ^{1/2}E_i^{1/2} and τ^{1/2}L_a E_i^{1/2}. Equality of the absolute square of the real part with the product of the norms forces real proportionality, with the proportionality scalar exactly u(E_i)_a (this includes the zero L_a E_i^{1/2} case). Since τ^{1/2} is invertible,

    L_a E_i^{1/2} = u(E_i)_a E_i^{1/2}.

The range of each E_i is therefore contained in a simultaneous eigenspace of all L_a. Their ranges together span the full Hilbert space because ΣE_i=I. Hence the L_a commute on a spanning set, and so commute pairwise. This proves the criterion including the equality direction without needing an optimality theorem about estimators.

### 6.2 Full Gaussian unattainability for incompatible SLDs

Suppose Θ contains an open neighborhood of zero and a sequence of finite-outcome SEP measurements converges in Le Cam distance to the full Gaussian G_F. Refine each to a product POVM. Since the original outcome is obtained from the refinement by deterministic coarsening, deficiency from the refined experiment to G_F is no larger than that from the original to G_F. Along a further subsequence its product score limits exist. By Section 4.2 the refined experiments converge in Le Cam distance to a limit ν_θ on S=(W,V) described by (16). By the triangle inequality for deficiency (composition of kernels contracts total variation), the one-way deficiency from this limit experiment to G_F is zero. We already know the reverse direction is zero by the exact augmentation (20).

This implies equality of the Hellinger affinities of every pair of parameters in Θ. Indeed any Markov kernel can only increase the root affinity H(P,Q)=∫ sqrt(dP dQ), by Cauchy–Schwarz applied to its joint measure; a sequence of kernels with total variation approximation error tending to zero preserves the limiting affinity by continuity in total variation (the square-root L² difference is bounded by the L¹ difference). Apply the inequality both directions using zero deficiencies. In particular take parameters 0 and θ→0.

For the limit experiment (16), the exponential identity differentiates at h=0 since W has all exponential moments and V is bounded. Its first derivative gives E W=0 and its second derivative gives

    E W W^T=E V.                                               (30)

The Hellinger affinity between ν_0 and ν_θ is

    E exp((1/2) θ^T W -(1/4) θ^T V θ)
       =1-(1/8) θ^T E V θ+O(||θ||³).                          (31)

To verify this expand the exponential and use E W=0 and (30); the linear-in-V term is −(1/4)θ^T EVθ and the square-in-W term is +(1/8)θ^T EVθ. The remainder is uniform on a small neighborhood by the finite exponential moments and bounded V. The corresponding affinity of G_F is exp(−θ^T F θ/8). Equality for all sufficiently small θ gives EV=F. Since 0≤V≤F almost surely, the positive semidefinite F-V has zero expected trace and thus V=F almost surely. But V∈I_τ almost surely by Section 5.2. Consequently F∈I_τ, which forces commuting SLDs by Section 6.1.

This contradiction proves that when the SLDs are incompatible no SEP sequence can be asymptotically equivalent to the full SLD Gaussian upper experiment. This is a statement about attainability of a particular upper classical experiment, not an assertion that a unique optimal multiparameter separable decision procedure exists or that collective quantum measurements attain that classical information matrix.

In fact, if the SLDs do not commute and Θ contains a neighborhood of zero, the deficiencies from SEP measurements to G_F are bounded away from zero uniformly over all sufficiently large n. Otherwise one could select a sequence with deficiencies tending to zero; the same compactness and subsequence argument would give a limit with zero deficiency to G_F, contradicting the preceding reasoning. This qualitative positive separation need not have an explicit numerical lower constant in the present theorem.

### 6.3 Local binary risks and general finite decisions

For one parameter and F>0, the exact Gaussian comparison immediately gives all finite local Bayes risks for SEP and LOCC. For example let n→∞, t_n sqrt(n)→c≥0, and compare the two states τ±t_n X with priors π_n→π∈[0,1]. Their local parameters are ±c_n with c_n=t_n sqrt(n)→c, which lie in a fixed compact interval. The dominating Gaussian models have means ±cF and variance F. For c>0 and 0<π<1 their optimal error is

    π Φ((a- cF)/sqrt F) +(1-π) Φ((-a- cF)/sqrt F),
    a= (1/(2c)) log((1-π)/π),                                  (32)

where Φ is the standard normal distribution function. The likelihood ratio of the positive-mean Gaussian to the negative-mean Gaussian at z is exp(2cz), so the threshold for deciding the positive hypothesis is z≥a. Formula (32) follows from these two Gaussian tail probabilities. For π=0 or 1 the error is zero, and for c=0 the two states have an identical limiting Gaussian distribution and the limiting error is min(π,1-π). In the equal-prior case (32) reduces to Φ(-c sqrt F).

To justify exact transfer of the optimum, any separable two-outcome test is uniformly simulable from the Gaussian model by (3), up to an error tending to zero in each decision probability. Conversely the repeated SLD experiment can simulate the Gaussian model uniformly in θ by Section 6.1. Bayes optimal decisions are classical Markov kernels, and total variation simulation errors change any bounded Bayes loss by at most its bound times the error (here the loss is at most one). Parameter convergence c_n→c and π_n→π preserve the Gaussian risk by continuity of the normal shift in total variation and linear continuity in the priors. Thus (32) is the exact limiting optimal error for arbitrary SEP across copies and therefore also LOCC and FIX. The same reasoning gives all finite local parameter hypothesis tests and bounded finite-action decision problems, not only equal-prior binary testing.

For commuting SLDs this exact experiment comparison extends to all finite local parameter vectors. In the noncommuting multiparameter setting Theorem 1 gives only the universal Gaussian lower bound on attainable risks; exact optima may be larger. Theorem 2 characterizes the deterministic-information attainable Gaussian shifts, without claiming that random-information adaptive limits cannot improve a particular decision task among those shifts.

## 7. Sources and relationship to established work

[1] Jonas Kahn and Mădălin Guţă, *Local asymptotic normality for finite dimensional quantum systems*, Communications in Mathematical Physics 289 (2009), 597–652, https://arxiv.org/abs/0804.3876 . Actual abstract and formulation concern equivalence of unrestricted collective quantum experiments to a quantum-classical Gaussian shift, including displaced oscillator components. Our statement restricts to copywise separable measurement outcomes and establishes a classical dominating experiment; it does not claim that unrestricted quantum LAN has been replaced by a classical model. The earlier qubit quantum LAN of Guţă and Kahn, arXiv:quant-ph/0512075, similarly concerns collective local experiments.

[2] Richard D. Gill and Serge Massar, *State estimation for large ensembles*, Physical Review A 61 (2000), 042312, https://arxiv.org/abs/quant-ph/9902063v2 . The actual Section D on separable measurements on many mixed states, pp. 12–13, Eqs. (55)–(63), refines to product effects (their “nonentangled” POVM terminology also covers product-effect tests not obtainable by sequential local protocols) and explicitly proves the cancellation of cross-site Fisher-score terms by full tensor identity normalization, Eqs. (61)–(62). This is the exact finite covariance antecedent for (10). Their objective is Fisher information and quadratic estimation risk and includes the Gill–Massar information constraint; we do not claim to originate that cancellation or one-copy Fisher theory. The new use is the full likelihood and random observed-information limit, exponential identity, Gaussian augmentation, and uniform Le Cam comparison. The saturation criterion for simultaneous measurement of commuting SLDs is also an established quantum-estimation fact and is included with a self-contained proof for scope.

[3] Lucien Le Cam and Grace Lo Yang, *Asymptotics in Statistics: Some Basic Concepts*, Springer (2nd ed., 2000); Aad van der Vaart, *Asymptotic Statistics*, Cambridge University Press (1998), Chapters 7 and 9. These are classical antecedents for local experiments, LAN, Markov comparison and deficiency; repeated fixed-measurement classical Gaussian convergence is not claimed as new. Here we supply the explicit compact-parameter coupling argument (23) for arbitrary product-refined measurement sequences and the exact augmentation (20).

[4] J. Calsamiglia, R. Muñoz-Tapia, Ll. Masanes, A. Acín and E. Bagan, *The quantum Chernoff bound as a measure of distinguishability between density matrices: application to qubit and Gaussian states*, Physical Review A 77 (2008), 032311, https://arxiv.org/abs/0708.2343v2 . Their Sections IV.C and V.B derive the same SLD/Bures local coefficient for repeated identical single-copy measurements versus the different Wigner–Yanase collective Chernoff metric. This is classical fixed-measurement metric prior, not an operational theorem comparing all fully separable tests uniformly on local parameter sets.

[5] Masahito Hayashi, *Discrimination of two channels by adaptive methods and its application to quantum system*, IEEE Transactions on Information Theory 55 (2009), 3807–3820, https://arxiv.org/abs/0804.0686 . The adaptive single-pass fixed-pair binary Chernoff result and distinction with two-way/separable protocols motivate the newer QIQCOP across-copy question. Yuxuan Zhang and Mao-Sheng Li, *Feedback-enhanced quantum Chernoff discrimination*, v2.0 October 29, 2026, https://yuxuanzhang1995.github.io/assets/pdf/agentic/chernoff-two-pass.pdf, construct strict finite-separation two-pass LOCC improvements and explicit flagged examples; our local results do not imply global fixed-measurement optimality.

[6] Lluis Eriksson, *The exact Chernoff exponent for copywise LOCC and its strict gap from collective measurements*, AIRR ARR-2026-1D9P0MZRNR86HRWW v1, December 24, 2026, https://airr.science/papers/ARR-2026-1D9P0MZRNR86HRWW/ARR-2026-1D9P0MZRNR86HRWW-v1.pdf . Actual abstract and Theorem 1 give the variational fixed-pair general copywise LOCC exponent and leave SEP open. Our operational local SEP result is distinct and no assertion about the exact far-pair SEP Chernoff exponent is made.

[7] Companion manuscript on the exact local SEP SLD Chernoff metric and moving-prior moderate-deviation profile, January 2, 2027, https://github.com/blakestone-x/math/blob/785674b1adf117c8a8615d872f3315915b500786/Mathematical-Physics/CalsamigliaHayashi-ZhangLi-Eriksson-CopywiseSeparableChernoffDiscrimination-ExactLocalSLDMetric-MovingPriorModerateDeviationProfile-20270102/proof.md . It derives the uniform nt²→∞ local risk estimate using the same tensor normalization coupled to a different nonlinear tangent inequality. Here we address the n^{-1/2} scale and arbitrary compact parameter statistical experiment comparison rather than using that estimate as a proof of the finite local risks.

[8] Samriddha Lahiry, *Classical Sufficiency in Quantum Statistical Experiments*, arXiv:2609.29348v1, September 24, 2026, https://arxiv.org/abs/2609.29348 . Actual pp. 38–39 of the concluding discussion introduce the model-relative post-processing deficiency and sup over a prescribed measurement class, propose asymptotic sufficiency for classes including separable, local and sequential measurements, and identify rigorous control of the induced measurement classes in a qLAN approach as a further direction. His exact invariant spectral and displaced-thermal reductions are separate. Our commuting-SLD and one-parameter assertion realizes his asymptotic-sufficiency formulation for the fully separable copywise class by an explicit classical limit comparison; it does not follow from unrestricted quantum LAN alone. We credit the precise proposed research direction and terminology.

The prior screen at 06:37 UTC January 2, 2027 used live WRS14,045 and AIRR5,355 full records for broad separable/local asymptotic normality/Gaussian shift aliases, finding no matching exact classical SEP Gaussian comparison; the general collective QLAN and known LOCC Chernoff papers are explicitly credited. Current direct source searches gave standard unrestricted quantum LAN, classical Le Cam comparison, and Gill–Massar/Fisher metric theory, and no exact arbitrary fully separable product-refinement local experiment dominance. Both independent prior and discovery reviewers reconstructed the complete 40,842-byte mathematical argument (all sections), including exact product likelihood normalization, posterior-state moment bound, augmentation, compact-uniform Skorokhod couplings, Fisher region and commuting obstruction. The director independently cold-reconstructed the same proof with no identified gap. The prior/current scoped source check is as stated above. Fresh own canonical scan at immutable main 785674b1adf117c8a8615d872f3315915b500786 across complete nontruncated subtrees Analysis (4,266 paths), Mathematical-Physics (3,585), Quantum-Information (767), and Probability (14,292) found only the SEP moderate-deviation predecessor and an unrelated nonseparable Langevin title; no exact LAN Gaussian dominance or observed Fisher-region manuscript. Canonical parent is now pinned to its immutable publication. 
