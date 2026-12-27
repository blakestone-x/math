# Envelope-free all-dimensional marginal spectral-profile persistence theorem

Internally independently audited theorem; external priority provisional. Direct source Feldheim–Feldheim–Muirhead, *Persistence and entropic repulsion of stationary Gaussian fields with spectral singularity at the origin*, current arXiv2605.20587v1, §1.6.4 Question3 and Eq.(1.22). Previous companions (i) isotropic pointwise density positive theorem, (ii) oscillating annular anisotropic counterexample to fixed universal radial-mass constant, (iii) full one-dimensional radial-mass AC proof via independent Gaussian defect correction. This extension makes the latter mechanism weighted and removes all pointwise/log-envelope conditions on the **original** density, replacing them by a subsequential **vague limit of rescaled spectral measures** with bounded strictly positive density. It overlaps the energy lane's contemporaneous log-envelope weak-* theorem only in the corresponding envelope subclass; that theorem and earlier proof mechanisms are credited, not independent new named-conjecture counts. Under rotation symmetry of the actual spectrum the vague limit condition follows from radial mass alone, giving the **entire rotation-invariant AC case in every dimension**. The earlier d≥2 radial-mass-only counterexample remains valid because its two different vague profile limits give different variational constants; this theorem does not claim universal c' for arbitrary nonradial μ. Source and recent prior gates as in the referenced companions, no settled priority/external acceptance.

## 1. Precise theorem

Let X be a centered continuous real stationary Gaussian field on R^d or a stationary Gaussian lattice field on Z^d, spectral convention exp(−2πi ξ·x), spectral measure μ finite symmetric absolutely continuous (on the torus for lattice), variance m>0. Assume β>0, C>0 and

μ(B(δ)) ~ C δ^d(log(1/δ))^β as δ↓0.           (1.1)

Put Λ_T=T^d/(log T)^β, H_T=√(loglog T), S_T=Λ_T loglog T. Define rescaled measures μ_T(B)=Λ_T μ(B/T) on R^d, extending by zero outside rescaled torus in lattice case. Suppose along some sequence T→∞, μ_T converges vaguely to a(z) dz, where a is measurable even and satisfies global bounds 0<a_-≤a(z)≤a_+<∞ almost everywhere. No similar original density bounds are assumed! For R>0 define e_a(R)=inf over probability measures ν on B(R) of ∫ a(z)|hatν(z)|² dz. Let C_a=1/e_a(1).

Then along that sequence, for arbitrary R_T→R>0,

Cap_X(B(TR_T))/Λ_T →1/e_a(R).              (1.2)

For lattice, the ball is intersected with Z^d. For any moving scalar level u_T/H_T→b∈R, let p_T=P(X(x)≥u_T for all x∈B(T)). Then

−log p_T/S_T → (b+√(2mβ))_+² C_a/2.             (1.3)

For zero level, this means −log p_T/(Cap_X(B(T)) loglog T)→mβ along the sequence. No finer asymptotics asserted for the vanishing-coefficient branch. If all vague cluster limits are of bounded positive-density type with bounds permitted to depend on limit, the same capacity-normalized law holds on full T (apply every sequence and subsubsequence). If the original μ is rotation invariant, then μ_T⇒A dz vaguely for A=C/|B_d|, by radial distribution convergence and rotational symmetry; the unique limit has e_a(1)=A/|B_d| by Plancherel. Thus in this full rotation-invariant AC case,

Cap_X(B(T)) ~ |B_d|² Λ_T/C,
−log p_T/S_T → |B_d|² (b+√(2mβ))_+²/(2C).

The rotation-invariant lattice statement refers to low-frequency Euclidean rotation symmetry sufficient to identify all rescaled limits (e.g. symmetry under rotations of frequencies in a neighborhood of zero), not global torus symmetry. For d=1 symmetry of a real field is sufficient, hence matches prior full d1 theorem. Actual positive-level claim needs AC and continuous sample paths as above, not original density boundedness, strict positivity, smoothness, or a smooth minorant.

## 2. Radial-mass control and exact vague capacity limit

From (1.1), uniformly large T and all R≥1,

μ_T(B(R))≤K R^d.                              (2.1)

For R/T within fixed sufficiently small δ0, use Λ_T C' (R/T)^d log^β(T/R) ≤C'R^d; for R/T>δ0, use Λ_T m≤ const R^d. At bounded R compact masses are therefore controlled. Rotationally symmetric case: radial distribution functions converge μ_T(B(R))→CR^d for each R>0; integrate the spherical average of any compact continuous test, using ordinary weak convergence of radial distributions on compacts, obtaining unique A dz. In general no angular inference from radial mass, hence explicit vague-profile assumption.

For probability ν on B(R), energy with a bounded coercive implies finite energy iff ν is L² density, by distributional Plancherel. Minimum e_a(R) exists by weak compactness and Fatou, positive >=a_-/|B(R)| and finite by uniform density. Smooth nonnegative densities strictly inside ball approximate any such admissible density in L² by shrinking spatially slightly then convolving by a positive mollifier; normalization preserved and supports stay inside. Thus they also approximate E_a. Continuity from the right e_a(R+h)→e_a(R) as h↓0 follows compactness/Fatou (monotonicity gives opposing one-sided inequality).

Let f be any smooth real probability density compactly supported strictly inside B(R). In continuum use ν_T=T^-d f(x/T) dx; its scaled Fourier transform is hat f(z). This is rapidly decreasing; by (2.1), tail integral ∫_{|z|>M}|hat f(z)|²dμ_T≤K_N M^{d−2N} for N>d/2, uniformly large T by dyadic summation. On compact z the vague limit applies. Hence Λ_T E_μ(ν_T)→E_a(f). Lattice version: normalize masses f(j/T) on j∈Z^d. Their scaled Fourier transform equals

[Σ_{k∈Z^d} hat f(z+Tk)]/[Σ_{k∈Z^d}hat f(Tk)]

by Poisson summation. Denominator→hat f(0)=1, numerator→hat f(z) uniformly on compact. On rescaled torus z∈[−T/2,T/2]^d all nonzero lattice shifts satisfy |z+Tk|≥(T/2)|k| coordinatewise norm, hence their rapid Fourier sum is O_N(T^-N), also bounded by C_{N,d}(1+|z|)^-N because |z|≤√d T/2. Together central term yields uniform rapid tail and same limit by (2.1). This discretization is positive and support contained in corresponding ball for large T.

Conversely take nearly minimizing probabilities on B(TR_T) rescaled to measures ν_T supported in B(R_T), R_T→R. Weakly convergent subsequence ν_T⇒ν on B(R), Fourier transforms uniformly converge on compact frequencies (common bounded spatial support yields equicontinuity). For any compact continuous cutoff ω between0 and1, integral ω|hatν_T|² dμ_T→∫ ω|hatν|² a dz by vague convergence and uniform convergence. Exhausting cutoffs and monotone convergence gives liminf scaled energy≥E_a(ν)≥e_a(R). Smooth test densities strictly inside B(R) are eventually admissible, and approximate the infimum, giving limsup≤e_a(R). Invert to prove (1.2). This entire capacity argument did not need original AC (except later persistence upper).

## 3. Dual majorant constructed directly against rescaled spectral measures

For any ϵ>0 construct real **continuous compactly supported even** w on frequency space such that

ψ(x)=∫ e^{2πi z·x} w(z) a(z) dz ≥1 on B(1),
∫|w|² a dz ≤C_a+ϵ.                          (3.1)

Proof: for R>1 choose minimizer f_R of E_a on B(R). Reflect-average it if needed; convexity and even a preserve minimality, so take real even f_R. It is L². Write A_a for bounded positive Fourier multiplier. Variation against each nonnegative L² probability v on B(R) in (1−t)f_R+t v yields ∫ v A_a f_R≥e_a(R), hence A_a f_R≥e_a(R) a.e. on B(R). Real even h=A_a f_R/e_a(R) therefore majorizes1 a.e., and ∫|hat h|²/a=1/e_a(R). Convolve with even nonnegative smooth mollifier supported in ball radius<(R−1)/2 to get h_m≥1 on B(1), with inverse-multiplier norm no bigger. Fourier L¹ by Cauchy–Schwarz against mollifier transform. Truncate using even continuous smooth compact frequency cutoffs, maintaining or lowering norm and uniformly approximating h_m. This gives bandlimited continuous real even h_b with h_b≥1−δ and ∫|hat h_b|²/a≤1/e_a(R). Its weight w_b=hat h_b/a may be merely measurable but is L²(a dz), compactly supported. Approximate it in L²(a dz) by real even continuous compact functions on a fixed slightly enlarged frequency support: bounded a above and below reduces to ordinary L² approximation. On fixed support L²(a dz)⇒L¹(a dz), so inverse Fourier integrals uniformly converge. Thus there exists continuous compact w with profile ≥1−2δ and cost arbitrarily close above to 1/e_a(R); divide by 1−2δ. Send δ→0 and R↓1 via right continuity above, proving (3.1). All constants fixed before taking T.

Actual Gaussian RKHS function h_T^0(x)=∫ e^{2πiz·x/T} w(z)dμ_T(z) satisfies h_T^0(Ty)→ψ(y) uniformly for |y|≤1 by vague convergence on fixed support and compact equicontinuous test family. Its actual representative is Λ_T w(Tξ), cost ≤Λ_T∫|w|²dμ_T→Λ_T∫|w|² a. Divide by 1−uniform error to ensure h_T≥1 on full B(T) (also lattice restriction), with norm squared ≤Λ_T(C_a+ϵ+o(1)). No inversion of original density, no requirement that it be positive on any interval, and no pointwise convergence used.

## 4. Lower probability bound

This is the prior Gaussian correlation and Cameron–Martin argument, now using the direct-measure majorant. Set cβ=√(2mβ), ell=(b+cβ+2δ)_+ for fixed δ>0. Shift ell H_T h_T. On symmetric event A_T={sup_{B(T)} |X|<(cβ+δ/2)H_T}, the shifted field exceeds u_T for all large T. Cover by O(T^d) unit cubes (lattice sites); Borell–TIS with finite one-cube expected absolute supremum by continuity/Fernique gives one-cube failure (log T)^(-β−ε+o(1)) for some ε>0. GCI applied to finite symmetric convex constraints and dense limits, with an arbitrarily slightly smaller closed threshold for strict event, gives −log P(A_T)=o(S_T). This uses no covariance sign assumption. Cameron–Martin formula with Gaussian functional L_h of variance squared RKHS norm, exclude upper tail beyond √(2||h||²(−log P(A_T)+log2))=o(S_T) (variance0 trivial), gives lower probability with negative log ≤(ell²/2)(C_a+ϵ+o(1))S_T+o(S_T). Send δ,ϵ→0. Thus limsup negative log ≤coefficient in (1.3). This side and the capacity limit need only finite symmetric μ with specified vague profile, not AC.

## 5. Weighted optimal-energy samples and a small bad subspace without smooth minorants

Fix η∈(0,m), v=m−η. Since total μ absolutely continuous, choose real even bounded compactly supported g≤ρ with m_g=∫g≥m−η/2 (truncate density and support). It lies in L², hence K_g=Fourier(g) square-integrable (lattice ℓ²). No smooth minorant exists in general and none is required.

Choose a fixed smooth nonnegative probability density f compactly supported strictly inside B(1), with energy arbitrarily close to e_a(1). We can and do ensure that its support is a ball B(R), R<1, and f strictly positive on its interior: first take smooth interior approximate minimizer f0 supported in a smaller ball, then mix with arbitrarily small weight of standard smooth positive radial bump vanishing to all orders at chosen R> radius support f0. This keeps energy arbitrarily near optimum by bounded a and L² proximity. Fix c∈(0,β/d), L=(log T)^c. Use grid cells of side L (integer floor L for lattice), partition spatial domain into half-open cells. Let λ_T be weighted smooth probability T^-d f(x/T) dx in continuum, or normalized discrete mass f(j/T) at each lattice site. Retain all cells with positive λ_T mass w_i, n cells; n~|B(R)|T^d/L^d since f positive throughout interior and zero outside, and boundary has zero measure. All weights sum1 and w_max≤C L^d/T^d=O(1/n). Independently sample x_i in each cell with conditional λ_T restricted to that cell (retained cells only). Then expected weighted empirical probability ν=Σw_iδ_xi is **exactly** λ_T, not a step approximation. Independence yields

E_samples E_μ(ν) ≤ E_μ(λ_T)+m Σ w_i² = (E_a(f)+o(1))/Λ_T,

since w_max=o(Λ_T^-1), by c d<β and previous smooth-test energy limit.

Need simultaneously covariance good enough. Choose ε_T↓0 slowly and call a cell good if wholly contained in B(T(R−ε_T)). All good retained cells have f(x/T)≥l_T=min_{|y|≤R−ε_T}f(y)>0, and other cells are o(n) by grid boundary volume estimate. Choose ε_T tending zero sufficiently slowly so l_T^-2/L^d→0 (possible because for each fixed ε the minimum positive and L→∞). On a good full cell, sampling density ≤C/(l_T L^d), since normalizing its mass cancels T^-d; lattice same conditional atom bound from exact number of sites in full cell. Let Σ_{g,G} be principal covariance on the good cells. For good independent sample sites, each off-diagonal second moment ≤C/(l_T² L^{2d}) times integral of |K_g(x−y)|² over the two cells, so

E_samples ||Σ_{g,G}−m_g I||_F²/n
≤ [C/(n l_T² L^{2d})] ∫_{B(RT)}∫_{B(RT)} |K_g(x−y)|² dxdy
≤ C' ||K_g||₂²/(l_T² L^d)→0.

Lattice same with sums using count O(T^d) and ℓ². The diagonal m_g exact. Markov gives an event G_T of probability 1−o(1) depending only on positions, on which normalized Frobenius defect=o(1). Since energy nonnegative, its conditional expectation on G_T is at most unconditional mean divided by P(G_T), hence at most (E_a(f)+o(1))/Λ_T. Choose a deterministic sample in G_T with energy ≤this bound up to arbitrary o(Λ_T^-1) if infimum not attained. Thus both needed properties hold; no assumption of independent favorable sample events.

For the selected sample let Σ_g be complete n×n covariance from g, including bad boundary cells. By spectral theorem, the number of eigenvalues of the good principal submatrix <v=m−η is ≤4||Σ_{g,G}−m_g I||_F²/η²=o(n). By min-max/interlacing, the number of eigenvalues of full Σ_g <v is at most this plus n−n_good=o(n): equivalently embed the ≥v subspace of the principal submatrix by zero coordinates into full space to obtain that many dimensions on which the quadratic form ≥v. Let Π be full bad spectral projection, rank Π=o(n). We did not drop any sampled point from the empirical measure or from the persistence estimate, which is important for the exact optimal coefficient.

## 6. Weighted Gaussian defect correction and upper probability bound

Introduce independent centered Gaussian W with covariance vΠ, independent of original sampled values X, and σ_i=√(vΠ_{ii}). Then augmented covariance Σ+vΠ≽vI, since Σ contains PSD residual ρ−g and Σ_g+vΠ≽vI. Thus X_i+W_i has exact distribution Y_i+√v Z_i, where Z_i are independent iid standard normals, Y independent centered Gaussian covariance Σ+vΠ−vI. Weighted σ-bar =Σ w_i σ_i≤(Σw_iσ_i²)^1/2≤(v w_max rankΠ)^1/2=o(1). No individual uniform variance bound needed.

Fix K with K²/2>β+1. Let C_T be simultaneous coordinate-dependent correction event |W_i|≤K σ_i H_T for every i; zero-variance coordinates automatically satisfy. GCI gives P(C_T)≥(1−2Φ̄(KH_T))^n, with −log P(C_T)=o(S_T) by n=O(T^d/L^d) and Mills bound. Since W independent of the original field, both events jointly have probability p_T P(C_T). On their intersection every augmented sampled value≥u_T−Kσ_i H_T. Therefore

p_T P(C_T)≤P(Y_i+√v Z_i≥u_T−Kσ_iH_T for all i).

Conditioning on Y, log of right conditional probability is sum logΦ((Y_i−u_T+Kσ_iH_T)/√v). Because each logΦ≤0 and w_i≤w_max,

sum logΦ_i ≤ w_max^-1 Σ w_i logΦ_i
≤ w_max^-1 logΦ((barY−u_T+K barσ H_T)/√v),

by Jensen and logΦ concavity. Weighted average covariance obeys

Var(barY) ≤ Var(Σw_i(X_i+W_i)) ≤ E_μ(ν)+v Σ w_i²≤(E_a(f)+o(1))/Λ_T,

since Π has op norm1 and weights squared sum≤w_max=o(Λ_T^-1). Choose 0<r<√(2v(β−cd)). When barY<u_T−K barσ H_T+rH_T, conditional probability upper ≤exp[−w_max^-1 Φ̄(rH_T/√v)] whose exponent dominates S_T by w_max^-1≳T^d/log^{cd}T and Mills bound. Otherwise mean threshold/H_T→b+r, so for b+r>0 Gaussian tail gives exp[−((b+r)²/(2 E_a(f))+o(1))S_T] (zero variance also trivial); for nonpositive b+r use zero lower exponent. Divide by correction event probability subleading to obtain liminf negative log / S_T≥(b+r)_+²/(2 E_a(f)). Send η,c→0, r→√(2mβ), then choose smooth positive-interior f with energy→e_a(1). Matching earlier lower probability gives (1.3).

## 7. Full sequence and exact scope

For any arbitrary divergent sequence of T, radial mass bound (2.1) gives precompactness of μ_T in vague topology (local finite measures on second-countable Euclidean space). If every resulting vague cluster limit is bounded positive density type, apply the theorem on a subsubsequence; both capacity and persistence coefficients match same e_a, so at b=0 ratio −log p_T/[Cap_X(B(T)) loglog T]→mβ universally. This criterion does not require uniform original density or smooth minorants; it includes the energy lane envelope subclass whenever it guarantees those vague profiles. Rotation-symmetric case uniquely μ_T⇒A dz, as shown, proves full radial mass-only Q3 under actual radial symmetry even when original radial density has arbitrarily narrow spikes/gaps and unbounded behavior elsewhere. In d=1 symmetry automatic by reality, hence previous manuscript recovers with simpler uniform sample proof.

No claim all angular profiles are bounded or coercive under radial mass; possible singular limits and degenerate angular densities remain outside theorem. No claim original source fixed c' for general anisotropic d≥2; earlier sparse annular construction gives distinct profile constants. No general singular-spectral-component persistence or local entropic-repulsion statement. All extensions are a common program, not extra independent named solve. 
