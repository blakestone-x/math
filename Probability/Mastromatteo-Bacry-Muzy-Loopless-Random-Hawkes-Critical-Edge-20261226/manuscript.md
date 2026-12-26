# A loopless random Hawkes ensemble with arbitrary critical spectral-edge exponent and Poisson relaxation crossover

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source audits passed: [energy-audit.md](energy-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 7c6aac0e395728e8295b06ac0e48bd9a02816d5fea5fb8d61ea9b3b44ff9b371. The historical candidate wording below describes pre-audit state; internal audit is complete. Priority remains provisional; neither Lean formalization nor human peer review is claimed. See [priority review](priority-screen.md). As requested in the energy audit, the coarse lower-cutoff bound now uses q_n rather than q_n²; both vanish.

Candidate Dec 26 2026. Source I. Mastromatteo, E. Bacry, J.-F. Muzy, *Linear processes in high-dimension: phase space and critical properties*, arXiv:1412.6998v1, Phys Rev E 91 042142 (2015), https://arxiv.org/pdf/1412.6998v1. §4.2.4 p28 printed text explicitly asks for random nonnegative matrices with (i) vanishing fluctuations of largest eigenvalue, (ii) top eigenvalue touching bulk, and (iii) density vanishing at edge; it suggests controlling effective ER degree fluctuations. Source already gives deterministic lattice exponents D/2−1 (Eq36, App A.2), regular random graph density and failure to attain all conditions (Eq75–76), and general spectral covariance formula Eq21,24,72–74. Those are credited, not rediscovered claims. Here we give a genuinely random weighted *loopless* ER-derived ensemble with exact row normalization, every positive edge exponent (not just lattice half-integers), and rigorous relative control of microscopic edge gaps, Poisson slow-mode limit, and two finite-size critical correlation scalings. This solves the stated random-ensemble existence question in the weighted graph class; it is not a theorem for the original unweighted unmodified ER adjacency, nor a fixed-degree unweighted ensemble. No physical experiment is claimed.

Direct source-ID GitHub searches blakestone-x/math and lefttosolve2/open-math-agents yielded zero indexed results. Fresh source/title/author searches, Hawkes/random positive stochastic edge-spectrum and specialty archive indexed queries (WRS/TrueTuring/Hexagon/AIProofWatch) did not retrieve this exact construction. The classical rank-one complete-graph weighted Laplacian, matrix Bernstein (Tropp arXiv:1004.4389), eigenvalue minmax, iid extreme PPP, and spectral covariance identity are credited; no priority guarantee or external acceptance.

## 1. The actual random model

For each n≥2, let G_n=G(n,p_n) on n cells with np_n/log n→∞; condition on connectedness if desired (probability→1), ensuring irreducibility for every realized matrix. Let A be its real symmetric 0/1 adjacency with zero diagonal. Independently take iid b_i∈(0,a] with 0<a≤1/2, absolutely continuous density h, and
 h(x)∼C x^γ as x↓0, C>0, γ>0.
Any γ>0 is possible, e.g. h(x)=(γ+1)a^{−γ−1}x^γ on (0,a). Put S=Σ b_i, s_i=Σ_j A_ij b_j, M=max_i s_i. On connected G, M>0, and define t_i=b_i s_i/M∈(0,b_i]. The actual matrix P on N=2n vertices has two vertices (i,+),(i,−) per cell. Its entries are
 P_{(i,+),(i,−)}=P_{(i,−),(i,+)}=1−t_i;
 P_{(i,ε),(j,η)}=A_ij b_i b_j/(2M) for i≠j and all ε,η∈{+,−};
 P_{(i,ε),(i,ε)}=0.
Thus P is nonnegative, real symmetric, loopless, and all weighted row sums are exactly 1. Positive pair couplings and connected skeleton imply irreducibility. The unweighted support degree is 1+2 deg_G(i), relative degree fluctuations vanish uniformly in this regime, while weighted degree fluctuations are exactly zero. Edge weights/slow rates remain truly random, and for p_n→0 support density tends0. By allowing disconnected skeleton one may set M=1 when M=0, pair weight1, and formulas still define a stochastic matrix; all convergence in probability below unchanged because bad event probability→0. We use the connected-conditioned version for clean finite uniqueness statements.

For every 0<α<1 define interaction matrix J=αP. It is stable (spectral radius α) and nonnegative; for exponential Hawkes kernel φ(t)=β exp(−β t) 1_{t>0}, a genuine stationary multivariate linear Hawkes system exists with uniform baseline μ=(1−α)Σ where Σ>0 is fixed (then mean intensity Σ at every coordinate). This baseline normalization is necessary when comparing covariances across α→1; with fixed positive μ the mean diverges by the usual factor 1/(1−α). For VAR one may simply use homogeneous noise amplitude Σ.

**Theorem A (source existence and exact edge density).** P has largest eigenvalue exactly1 for every realization, simple on connected support. Its empirical eigenvalue law converges weakly in probability to
 ρ(dx)=(1/2) Law(1−b)(dx)+(1/2) Law(−1+b)(dx).
In particular the upper support reaches1 and its density obeys ρ(λ)∼(C/2)(1−λ)^γ for λ↑1. The interaction αP has deterministic top α and exact limiting scaled law, so all three §4.2.4 criteria hold. For all n it has zero diagonal and controlled weighted degree, with random support of ER-derived type rather than lattice. 

**Theorem B (microscopic slow modes).** Let 0=ℓ_1≤ℓ_2≤⋯≤ℓ_n be the gaps from1 in the cell-symmetric block of P, and q_n=n^{−1/(γ+1)}. Then
 Ξ_n=Σ_{i=2}^n δ_{ℓ_i/q_n} ⇒ Ξ
vaguely on (0,∞), with limiting PPP intensity C x^γ dx, and the smallest rescaled nonzero gap tends to Weibull law P(X_min>x)=exp[−C x^{γ+1}/(γ+1)]. This includes actual second eigenvalue of the full P, since its cell-antisymmetric block is strictly negative and cell-symmetric block nonnegative. Eigenvalue realizations remain random at the edge despite exact deterministic top1.

**Theorem C (critical covariance).** Use source continuous (non-delta) averaged auto-covariance c_{n,α}(τ), for each finite α<1, with normalization Σ above. Let δ_n=1−α_n→0. For each fixed τ≥0, the covariance after subtracting the Perron contribution
 p_{n,α_n}(τ)= (βΣ/(2n)) [(1/(2δ_n))−δ_n/2] exp(−βδ_n τ)
converges in probability to
 c_*(τ)=βΣ ∫[(1/(2(1−λ)))−(1−λ)/2] exp(−β(1−λ)τ) ρ(dλ).
The integral is finite even at τ=0. As τ→∞,
 c_*(τ)∼(βΣ C/4) Γ(γ)(βτ)^−γ.
Thus finite critical fluctuation covariance with an arbitrary positive power-law time exponent from a short-memory single-exponential kernel and all nonnegative couplings is obtained. If n δ_n→∞ then no Perron term remains; if nδ_n→d∈(0,∞), the full fixed-time covariance limit is c_*(τ)+βΣ/(4d); if nδ_n→0 it diverges to +∞. Ordered N→∞ then α↑1 has c_*. No claim of finite-dimensional stationary critical process at α=1.

In addition, if δ_n/q_n→s≥0, then for any fixed t>0 the random bulk covariance on its slowest-mode timescale converges in distribution:
 n q_n [c_{n,α_n}(t/q_n)−p_{n,α_n}(t/q_n)]
 ⇒ (βΣ/4) Σ_{x∈Ξ} exp(−β t(s+x))/(s+x).
Joint convergence for finitely many t>0 uses the same Ξ. When s>0 the full scaled covariance adds deterministic βΣ exp(−βts)/(4s); when s=0 that contribution diverges and bulk removal is essential. The random sum is a.s. finite, with finite mean (γ>0) even for s=0. This is a genuinely microscopic random crossover distinct from the thermodynamic power-law exponent.

## 2. Exact two-block reduction (finite every graph)

Use orthonormal cell basis e_i^s=(e_{i,+}+e_{i,−})/√2, e_i^a=(e_{i,+}−e_{i,−})/√2. The two subspaces are invariant since every inter-cell block is a constant matrix. Direct multiplication gives the cell-antisymmetric block diagonal D_- with diagonal −(1−t_i)∈[−1,−1/2], and the cell-symmetric block
 P_+=I−L,
 L=diag(t_i)−(1/M) diag(b) A diag(b).
This L is a weighted graph Laplacian with strictly positive edge weights b_i b_j/M; it is PSD, L1=0 and connectedness gives exactly one zero. Every weighted row degree t_i≤a≤1/2, so by the quadratic identity
 x^T L x=Σ_{i<j} A_ij b_i b_j (x_i−x_j)^2/M≤ 2Σ t_i x_i²≤||x||².
Thus P_+ has spectrum in [0,1], and second eigenvalue of P is 1−ℓ_2. Exact Perron top and simplicity also follow directly.

The key is controlling L *relatively*, including arbitrarily small b_i, rather than using only additive operator error. Compare to complete rank-one Laplacian
 L_0=diag(b)−bb^T/S.
Its nullspace is span1, and on subspace b^T x=0 its quadratic form is exactly Σ b_i x_i². Both L and L0 are unchanged in quadratic form by x→x+k1. For any x subtract weighted average (b^T x)/S so it lies in b-orthogonal subspace; all comparisons below extend to every x.

## 3. Relative spectral comparison from actual ER

Conditional on b, s_i is a sum of independent bounded Bernoulli-weighted variables with mean p_n(S−b_i). Scalar Bernstein plus union bound gives with probability→1
 max_i|s_i−p_n S|≤C' (√(np_n log n)+log n+p_n a).
The LLN gives S/n→E b>0, and np_n/log n→∞ implies M/(p_n S)→1 and max_i|s_i/M−1|→0 in probability. By matrix Bernstein (Tropp's inequality for sum of independent self-adjoint matrices), B=A−p_n(11^T−I) satisfies ||B||≤C'(√(np_n log n)+log n) with probability→1: the summands (A_ij−p_n)(e_i e_j^T+e_j e_i^T) have norm≤1 and sum of expected squares at most np_n I, so the stated bound follows. Hence ||B||/M→0 and p_n/M→0.

On b^T x=0, direct expansion gives
 x^T Lx=Σ_i b_i(s_i/M)x_i² +(p_n/M)Σ_i b_i²x_i²−(1/M)(diag(b)x)^T B(diag(b)x).
The rank-one term of EA disappears because b^T x=0. Since Σ b_i² x_i²≤a Σ b_i x_i², one has simultaneously for every x,
 (1−ε_n) L0 ≼ L ≼ (1+ε_n) L0,
 ε_n=max_i|s_i/M−1|+a(p_n+||B||)/M→0 in probability.             (1)
Both sides annihilate constants, so this holds on all of R^n, not only weighted-zero vectors. Conditioning on connectedness preserves all high-prob estimates because connectivity probability→1 (standard smaller-cut union bound when np/log n→∞). The relative error remains small even for extremely tiny b_i where additive norm bounds alone would not establish microscopic gaps.

By minmax (1), ℓ_i/L0_i between 1±ε_n for all positive gaps, sorted ascending. L0 is a negative rank-one perturbation of diag(b), so if b_(1)≤⋯≤b_(n) are sorted marks,
 0=λ_1(L0), b_(k)≤λ_{k+1}(L0)≤b_(k+1) for 1≤k≤n−1.           (2)
Moreover for every k<n,
 λ_{k+1}(L0)≤b_(k)/(1−k/n).                                   (3)
For proof take the k-dimensional subspace of vectors x=y−(Σy_i/n)1 where y is supported on the k smallest marks. It lies in 1^⊥ and dimension k because k<n. Since L0 kills1, x^T L0 x=y^T L0 y≤b_(k)||y||², whereas ||x||²=||y||²−(Σy_i)²/n≥(1−k/n)||y||² by Cauchy–Schwarz. Adding the constant vector gives a k+1-dimensional trial subspace with the same Rayleigh bound (orthogonal sum); minmax proves (3). In particular every fixed k satisfies ℓ_{k+1}/b_(k)→1 in probability, multiplicatively and jointly across finitely many k.

## 4. Bulk and actual Poisson gap process

The empirical law of L0 differs from diag(b) in distribution function by at most 1/n (rank one interlacing). Relative (1) and bounded spectrum make their empirical distributions asymptotically the same against continuous test functions; iid LLN gives limit Law(b). Also max_i|t_i−b_i|≤a max_i|s_i/M−1|→0, so the negative block converges to Law(−1+b). Combining equal-sized blocks proves Theorem A and positive-edge density h(1−λ)/2. Scaling α multiplies eigenvalues and moves support to α without fluctuation.

For q_n=n^{-1/(γ+1)}, exact iid rare-event law gives nP(b≤q_n x)→C x^{γ+1}/(γ+1), and multinomial bin counts converge jointly to independent Poisson. This is the PPP Ξ for sorted marks on (0,∞), including tightness of counts below every fixed R and no limiting atom at0. For the actual gaps, on ε_n≤1/2, ℓ_{k+1}≥b_(k)/2 by (1),(2); hence number of gaps≤Rq_n bounded by number marks≤2Rq_n, which is tight. For finitely many ordered smallest marks, (1),(3) give multiplicative closeness uniformly over k≤K for any fixed K. Let K→∞ using count tightness and no deterministic bin boundary atoms; all finite-bin distributions of actual gaps converge, proving PPP. The smallest positive gap convergence follows by the same argument using interval (0,R] and vanishing near-zero counts. Exact top1 is separate, not included as an atom.

## 5. Macroscopic covariance and finite-size critical threshold

For J=αP and exponential kernel, source Eq24 gives the normalized trace continuous covariance
 c_{n,α}(τ)=(βΣ/(2n)) Σ_{λ∈spec J} g(1−λ) exp(−β(1−λ)τ),
 g(u)=1/(2u)−u/2.
For completeness this follows from spectral diagonalization and scalar Fourier covariance multiplier Σ(β²+ω²)/(β²(1−λ)²+ω²); removing the constant shot-noise term and inverse Fourier transform gives precisely βΣ λ(2−λ)/(2(1−λ)) times exponential. Symmetry of J and uniform innovation covariance ΣI ensure this for VAR, or for Hawkes via the standard Bartlett spectral identity with uniform stationary intensity Σ and baseline (1−α)Σ. The linear covariance identity is classical and source-credited. At τ=0 c denotes continuous part, not delta mass. Negative eigenvalues can give negative continuous contributions but create no singularity. All finite n α<1 are truly stable as spectral radius α.

Set δ=1−α. Perron functional contribution is as in statement since gap exactly δ. For other symmetric modes, gap d_k=δ+αℓ_{k+1}, 1≤k<n. For α_n→1 on ε_n≤1/2, from (1),(2), d_k≥b_(k)/4 eventually. Negative modes have gaps in [1,2]. Fix τ≥0 and cut out gaps<η. For the rest the test functions are bounded and converge uniformly on gap≥η, so empirical law Theorem A proves convergence of truncated bulk covariance (choose cutoff continuity points). Near zero, a deterministic bound on high-prob event is
 (1/n)Σ_{k:d_k<η} |g(d_k)| ≤ C'/n Σ_i b_i^-1 1{b_i<4η},
which tends in probability to at most C'E[b^-1 1{b<4η}], and this vanishes as η↓0 because h(x)∼C x^γ with γ>0. This gives critical c_*(τ) for every δ_n→0 (no rate assumption), after subtracting exactly one Perron term. Uniformity in τ on compact intervals also follows by bounded derivative of g(d)exp(−βdτ) in τ for d∈(0,2] (d g(d)=(1−d²)/2 bounded); finite-mesh convergence. The Perron contribution asymptotic at fixed τ is βΣ/(4nδ), so the three regimes follow immediately. Normalize with Σ fixed; the fixed baseline unnormalized covariance is multiplied by μ/δΣ and has the extra known divergence.

For τ→∞, only upper edge λ↑1 contributes slowly; all terms with gap≥η decay exponentially. With ρ density near edge equal h(x)/2, integrand positive leading βΣ C/4 x^{γ−1} e^{−β xτ}. Laplace substitution z=βτx and dominated convergence using local density asymptotic yield βΣ CΓ(γ)(βτ)^−γ/4, including exact constant. Source already predicts generic edge→time exponent; here given explicit random loopless model for every γ plus its finite-size law.

## 6. Microscopic long-time covariance with PPP

Let δ_n/q_n→s≥0 and t>0 fixed. For nonzero symmetric modes with ℓ_{k+1}/q_n→x in any fixed compact subinterval of (0,∞), d_k/q_n→s+x and
 q_n g(d_k) exp(−β d_k t/q_n)→(1/2) exp(−βt(s+x))/(s+x)
uniformly in x on that compact. Multiplying source trace by n q_n yields overall βΣ/4 times PPP sum on compact intervals by Theorem B. Negative modes have all gaps≥1, and their absolute contribution to the scaled trace is O(n q_n exp(−β t/q_n))→0.

Here tails must be controlled to obtain the actual sum, especially s=0. Work on the event ε_n≤1/2, α_n≥1/2, and δ_n/q_n bounded, probability→1. Put z_k=b_(k)/q_n. Then d_k/q_n≥z_k/4, so
 |q_n g(d_k)e^{-β d_k t/q_n}|≤C_t [(1/z_k)+ q_n] exp(−βt z_k/4).
For modes with d_k/q_n<η, necessarily z_k<4η. On this event their sum is bounded by C Σ_i (q_n/b_i+q_n)1{b_i<4ηq_n}; expectation O(η^γ+q_nη^{γ+1}) uniformly large n, since n q_n^{γ+1}=1. It vanishes with η↓0. Alternatively omit modes with ℓ/q<η, then z_k<2η identically on event; bound unchanged. For modes with ℓ/q>R, simply split k into z_k>R/4, plus any z_k≤R/4. The first group expected bound tends to zero as R→∞: on b_i≤η0 small fixed, density ≤C b_i^γ, substitution b=q_n z bounds by C∫_{R/4}∞(1/z+q_n)z^γe^{-ct z}dz; b_i≥η0 terms are O(n exp(−ctη0/q_n)) up to bounded factors. The second group is absent with probability→1 for fixed R, because number of marks≤Rq_n/4 is tight while for every fixed K, ℓ_{k+1}≤(1+ε_n)b_(k)/(1−k/n) for k≤K by (3), and that bound ≤ Rq_n/2 there eventually. Formally first take n→∞ then K→∞, with fixed R. Thus upper-tail contribution tends to zero in probability as R→∞, and the limiting PPP sum satisfies identical expected tail estimates via intensity. This completes converging-together for bulk and joint finite-dimensional times t>0, since all estimates can use minimum of finitely many positive t. The resulting PPP integral is finite a.s. by finite expected absolute sum; for s≥0 its expectation is βΣ C/4 ∫_0∞ x^γ exp(−βt(s+x))/(s+x)dx<∞. At s=0 this equals βΣ CΓ(γ)(βt)^−γ/4, matching thermodynamic scaling constant. The Perron term at scaled time satisfies n q_n p( t/q_n) = βΣ/4 (q_n/δ_n−q_n δ_n)exp(−βtδ_n/q_n), which tends to displayed deterministic term for s>0 and diverges for s=0. No assertion of process-level convergence of the Hawkes point process itself; these are exact covariance statistics of stationary systems and spectral randomness.

## 7. Scope and prior

The construction realizes a random nonnegative interaction ensemble satisfying all three explicit source criteria, with weighted ER-type support and without self-loops, and proves additional microscopic relative edge/Poisson and critical covariance statements rather than merely invoking deterministic lattice results. It changes edge weights and replaces each cell by a pair; therefore it does not resolve variants demanding *unweighted* original ER adjacency or fixed finite average degree. The exponent is tunable via genuine random pair escape marks; no infinitely slow memory kernel or negative couplings is introduced. No claim at a strictly critical finite-n stationary positive-immigration Hawkes process. No extrapolation to empirical financial/neural data. Standard source formulas, matrix concentration, minmax and iid PPP are prior; novel contribution is explicit loopless row-normalized construction and relative microscopic spectral/covariance analysis, pending independent audit and priority verification.
