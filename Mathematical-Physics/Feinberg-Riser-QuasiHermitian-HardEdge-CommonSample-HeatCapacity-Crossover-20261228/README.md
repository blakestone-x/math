# Generalized vibrational pencils: same-realization hard-edge transfer and finite-size quantum heat capacity

Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews passed. No hardware claim or external peer-review claim. Exact mathematical spectrum/thermodynamics of the random matrix model, not proof for actual composite pendula. Priority provisional. The already known correlated-Wishart hard-edge distributions are explicitly prior; the new result below is a quantitative same-realization matrix-pair transfer for arbitrary independently isotropic metrics and stiffness laws, plus full low-temperature finite-size random heat-capacity crossover for the actual source ensemble.

## 1. Source and prior

J. Feinberg, R. Riser, *Dynamics of Disordered Mechanical Systems with Large Connectivity, Free Probability Theory, and Quasi-Hermitian Random Matrices*, Ann. Phys. 435, 168456 (2021), DOI 10.1016/j.aop.2021.168456, arXiv:2106.01117v1, https://arxiv.org/pdf/2106.01117. Direct latest abstract only v1. Their earlier arXiv:2012.05964v1, https://arxiv.org/abs/2012.05964, already gives the large-system vibrational density. The original [arXiv HTML](https://arxiv.org/html/2106.01117v1) §II around line 184 explicitly leaves finer spectral statistics open, and the ensuing matrix-model equations model independent square complex Ginibre C_1,C_2, K=C_1^*C_1, M=C_2^*C_2+m_0 I, m_0>0, variances σ_K²/N, σ_M²/N. Frequencies are positive square roots of ordered eigenvalues of M^{-1}K. Their real comparator is the corresponding independent real Gaussian model. Section IV (oscillator energy (65), empirical density (67), ensemble energy (69) and following capacity formulas in the HTML edition) gives ensemble thermodynamic-limit thermal energy/specific heat from averaged density, not the random finite-size low-temperature regime studied here. The continuum low-T law is linear for the stated nonzero frequency density, distinct from single-sample finite-size activation. No assertion for their concrete pendula in §II, including their separate participation-ratio question there.

Prior: Wirtz–Guhr arXiv:1306.4790v2 and 1310.2467 exact smallest correlated Wishart real/complex gap laws and microscopic universality; Hachem–Hardy–Najim arXiv:1409.7548 Theorem5, 1507.06013 complex correlated Wishart hard/soft/cusp limits and hard-edge expansion. The conditional source Wishart pencil is a correlated Wishart matrix with population M^{-1}; its traditional marginal hard-edge scale and law are therefore prior-derived, not a new Bessel universality theorem. Ramirez–Rider *Diffusion at the random matrix hard edge*, arXiv:0803.2043 gives fixed-index hard-edge eigenvalue convergence for beta-Laguerre, here real/complex. Standard Haar second moments, Hoffman–Wielandt, Davis–Kahan and rectangular inverse Wishart formulas used below; inverse Wishart diagonal identity is also proved directly. The claimed distinctly stronger conclusion is a pathwise comparison against the very same stiffness draw, not just distribution, valid even for non-Wishart stiffness and no boundedness assumption on mass spectrum under effective-rank condition. Also a finite-size temperature crossover, its random law and all positive moments, and the sample-specific activated regime. Direct conventional searches for hard-edge common-sample spectral coupling, Feinberg–Riser finite-size heat capacity, Bessel thermal crossover found correlated Wishart distribution and generic spectral works but no matching transfer or thermal theorem. Live repo exact 2106.01117 yielded zero. Direct WRS full text 13,837 PDF versions/100,595 pages queried exact2106.01117 and Feinberg Riser, zero each; Diderot 330 papers exact ID and Feinberg zero; Luminary 806 papers exact ID and Feinberg zero. Indexed specialty searches exact source on WRS/Diderot/Luminary/AIProofWatch/Hexagon/LTS returned zero. Not an exhaustive novelty certificate.

## 2. General same-sample theorem

For each N let K_N,M_N be positive definite Hermitian (real symmetric in the real case). Assume that conditional on their spectra there is independent uniform Haar relative eigenbasis; it suffices that they are independent and one is orthogonally/unitarily invariant. Write 0<κ_1≤...≤κ_N for the ordinary eigenvalues of K, 0<λ_1≤...≤λ_N for those of M^{-1/2} K M^{-1/2} (equivalently M^{-1}K), μ_N=Tr M/N>0, e_N=Tr M²/(Tr M)². No deterministic regularity, uniform ellipticity or limiting empirical law is needed for this part. Then conditional on spectra, for N≥2,

E[ Σ_i (λ_i^{-1}/μ_N−κ_i^{-1})² | spectra ] ≤ 2 e_N (Tr K^{-1})².   (1)

The same bound holds for the squared Hilbert–Schmidt norm of the matrices μ_N^{-1} K^{-1/2} M K^{-1/2}−K^{-1}. In particular, if e_N→0 in probability and Tr K^{-1}/s_N is tight for some deterministic scale s_N>0, the full ordered reciprocal spectra normalized by s_N have ℓ² difference tending to zero in probability (pad by zeros to regard as sequences). If additionally the ordinary normalized reciprocal trace tail is uniformly tight in ℓ¹, meaning for each ε>0 lim_{r→∞}limsup_N P(s_N^{-1}Σ_{i>r}κ_i^{-1}>ε)=0, the same ℓ¹ difference tends to zero in probability. This transfers any ℓ¹ weak limit of ordinary reciprocal eigenvalues to the exact same-realization generalized eigenvalues.

If, for fixed i, κ_i^{-1}/s_N has asymptotically positive separation from all the neighboring reciprocal eigenvalues in probability, in the sense lim_{η↓0}limsup_N P(gap_i/s_N<η)=0, and κ_i^{-1}/s_N is bounded away from zero in probability in the same sense, then the corresponding Euclidean normalized physical mode v_i solving K v=λ_i M v has angle to the original stiffness eigenvector e_i (up to sign/complex phase) tending to zero in probability. Assumptions are satisfied for fixed low indices at the square real/complex Gaussian hard edge. If e_N=O_P(1/N), Tr K^{-1}=O_P(s_N), the reciprocal ℓ² difference is O_P(N^{-1/2}) on scale s_N and the same rate holds for fixed low-mode vectors when the inverse normalized gap and inverse κ_i^{-1}/s_N are tight. No claim about high-index eigenvectors or all local spacings.

Proof. Work in K eigenbasis D=diag κ_i. By positivity, generalized inverse eigenvalues are precisely those of D^{-1/2} M D^{-1/2}; order decreasing matches smaller λ_i. Conditional spectra, M=U diag(m) U* independent Haar. Put C=M−μ I. E C=0. For a Haar unit coordinate vector, in complex dimension N, E|(C)_{ii}|²=Tr C²/[N(N+1)], and in real dimension E|(C)_{ii}|²=2Tr C²/[N(N+2)]. These follow by normalized real/complex Gaussian sphere coordinates, whose squared entries have Dirichlet parameters 1/2 or 1; diagonal trace zero. For offdiagonal entries, permutation invariance and sum_{i,j}|C_ij|²=Tr C² give E|C_ij|²≤Tr C²/[N(N−1)]. All bounded by 2Tr C²/N². Therefore

E||μ^-1 D^-1/2 C D^-1/2||_HS²
≤2 Tr C²/(N² μ²) (Σ κ_i^-1)²
≤2 e_N (Tr K^-1)².

Hoffman–Wielandt for Hermitian matrices gives (1). Tight trace normalization plus e_N→0 and conditional Markov proves convergence; rate follows similarly. For ℓ¹, for fixed r use Cauchy–Schwarz on first r entries. For generalized reciprocal PSD A=μ^-1 D^-1/2 M D^-1/2, Ky Fan gives tail sum of eigenvalues ≤Tr((I−P_r) A) for coordinate projection P_r on lowest r K eigenvectors. Conditional expectation of latter exactly Σ_{i>r}κ_i^-1. Thus conditional Markov on the event of small ordinary tail gives tight generalized reciprocal trace tails, and finite-head comparison completes ℓ¹. This argument does not need expectation finiteness of total trace, crucial at square Gaussian hard edge.

For modes let w_i be unit eigenvector of A with eigenvalue λ_i^-1/μ; original physical vector is proportional to D^-1/2 w_i, since D^-1/2 M D^-1/2 w=λ^-1 w implies D (D^-1/2 w)=λ M(D^-1/2 w). By simple separated eigenvalue perturbation (Davis–Kahan), after phase choose w_i−e_i small, bounded by C ||A−D^-1||_op/ gap_i whenever perturbation <gap_i/3. Since ||D^-1/2|| / ||D^-1/2 e_i|| = sqrt(κ_i/κ_1) and κ_1^-1/s_N≤Tr K^-1/s_N, this ratio tight under stated positivity. Normalizing D^-1/2 w_i does not worsen distance by more than twice this ratio times ||w_i−e_i|| once small (use ||x/||x||−y/||y||||≤2||x−y||/||y||). Hence angle claim. All statements valid conditional spectrum and independent Haar relative basis, not claiming such relative isotropy for actual non-Gaussian mechanical pendula.

## 3. Application to source real and complex Gaussian pencils; exact scale and strong coupling

Write K=(σ_K²/N) GG*, G square real standard normal (variance one) or standard circular complex Ginibre (E|G_ij|²=1), M=m_0 I+(σ_M²/N) BB* independent same symmetry class. Orientation GG* vs G*G agrees in law, keep source matched. σ_K>0, σ_M≥0 and m_0>0 fixed. μ_N→μ=m_0+σ_M² in probability, actually μ_N−μ=O_P(1/N) by Gaussian sum-of-squares variance. ||M|| has bounded moments of every fixed positive order by Gaussian operator norm bound (standard net proof: fixed unit x,y Gaussian x*By, union over fixed radius nets with exp(CN) elements gives P(||B||/√N>t)≤C exp(−c N t²) for t≥large constant). Therefore e_N≤||M||/Tr M≤||M||/(m_0 N)=O_P(1/N). The real and complex results apply separately; no confusion of symmetry classes.

Define B_1<B_2<... as the limiting ordered hard-edge points of the appropriate square Gaussian ensemble, normalized as B_{N,i}=N² κ_i/σ_K²=N λ_i(GG*), not the convention multiplying by an extra 4. Classical fixed-index convergence of Gaussian real/complex hard edge, e.g. Ramirez–Rider 0803.2043, gives all fixed-dimensional B_{N,i}⇒B_i, positive and simple a.s. Real and complex processes differ, retain respective laws. In particular first finite number reciprocal coordinates tight. To control entire reciprocal trace, fix integer r≥2 and remove r rows and corresponding columns from K. The remaining (N−r)-square principal minor K^{(r)} is Gaussian Wishart with N samples and N−r rows. Interlacing gives

Σ_{i=r+1}^N κ_i^-1 ≤ Tr[(K^{(r)})^-1].   (2)

Indeed κ_i≥κ'_{i−r} for i>r by interlacing. The inverse diagonal of GG* rectangular is reciprocal to squared length of the given row's projection orthogonally to span of all other rows; this follows by Schur complement. Conditional on other rows, projection rank N−[(N−r)−1]=r+1, independent Gaussian, so the conditional denominator is χ²_{r+1} in real case and Gamma(r+1,1) in complex. Thus for any fixed p≥1 and r>2p+2, the inverse pth moment is ≤C_p r^{-p}, directly gamma integration. Jensen for the sum of positive diagonals shows

E[ (N^-2 Σ_{i>r} κ_i^-1)^p ] ≤ C_{p,σ_K} r^{-p},  N>r.    (3)

Indeed K scale σ_K²/N, so minor trace normalized N^-2 is σ_K^-2 N^-1 sum (N−r) inverse diagonal entries, Jensen; for N≤r empty tail. Their independence is not required. For fixed r, first r normalized inverse κ tight by hard-edge result; (3) gives ℓ¹ tight tails and Tr K^-1=O_P(N²). No moment of first inverse eigenvalue asserted: square Wishart can have infinite expectation. Fatou via finite-index convergence gives Σ B_i^-1<∞ a.s. and tail p-moment O(r^-p) for each p with sufficiently large r. The entire normalized reciprocal B spectrum converges in ℓ¹ by finite-dimensional limits and these tails.

Theorem (1) gives the exact same-source-draw coupling
||(λ_i^-1/μ_N)−(κ_i^-1)||_{ℓ²}/N²=O_P(N^-1/2).
Also ℓ¹ difference /N²→0 in probability, and lowest fixed number mode directions align up to phases at O_P(N^-1/2). The same statements replacing μ_N by μ are valid, using trace scale tight and μ_N−μ=O_P(N^-1). In particular for every fixed k,

(N² λ_i, N ω_i)_{i≤k} ⇒ (σ_K² B_i/μ, σ_K sqrt(B_i/μ))_{i≤k},

and the corresponding bare normalized frequencies divided by sqrt μ from SAME K have difference O_P(N^-1/2) on the N frequency scale, by reciprocal and square-root smoothness on tight-away-from-zero fixed hard-edge coordinates. This is stronger than merely identifying the already known correlated-Wishart hard-edge marginal law. Since these physical Euclidean normalized modes individually are Haar directions by joint simultaneous conjugation invariance, their individual IPR distribution follows sphere law exactly; we do not claim a novel IPR distribution or relative alignment in arbitrary noninvariant pendula.

## 4. Random finite-size heat capacity crossover

Set k_B=ℏ=1 (restore by replace ω/T by ℏω/(k_B T), multiply capacity by k_B). For each actual source draw the total dimensionless quantum harmonic heat capacity, not per-mode normalization and independent of zero-point energy, is

C_N(T)=Σ_{i=1}^N f(ω_i/T),  f(x)=x²e^x/(e^x−1)², f(0)=1.

This follows by differentiating each oscillator energy ω[1/2+(e^{ω/T}−1)^-1]. Source §IV averages before thermodynamic limit; here temperature decreases at scale 1/N. Let a_i=σ_K sqrt(B_i/μ). For τ in (0,∞), define C_*(τ)=Σ_{i≥1} f(a_i/τ). Then for every compact [τ_0,τ_1]⊂(0,∞),

C_N(τ/N) ⇒ C_*(τ) in C([τ_0,τ_1]); moreover every positive supremum-norm moment converges and joint moments at finitely many times converge. In particular N times the per-mode specific heat converges to this random function. This is a finite-size scaling limit computable as a linear statistic of the appropriate hard-edge process, not merely expected leading continuum density. The covariance and higher moments of this process are determined by known hard-edge correlations, not claiming a first Bessel linear statistic mechanism. 

Proof. f continuous smooth positive and f≤1; sup_{x>0} x² f(x)<∞, so f(a/τ)≤C τ_1²/a² uniformly τ in compact. For generalized λ, reciprocal ordered eigenvalues of K^-1/2 M K^-1/2 are bounded entrywise in order by ||M|| κ_i^-1 by Loewner order and minmax. Then

sup_{τ∈[τ0,τ1]} Σ_{i>r} f(Nω_i/τ) ≤ C τ_1² ||M|| N^-2 Σ_{i>r} κ_i^-1.

The independent norm M has uniformly bounded p-moments; (3) gives L^p norm of tail ≤C_{p,τ1}/r for p≥1 and r sufficiently large, and hence control also for p<1 via Jensen. Analogous limit tail from Fatou (3). For each fixed r, vector (Nω_i)≤r converges in distribution and map from positive vector to continuous summed f functions in compact τ is continuous; truncation and tail estimates give C-space limit. Limit series uniformly convergent a.s. on compact by Σ B_i^-1 finite. For any desired p>0 choose p'>max(1,p), fix r large; first r terms ≤r and tail bounded in L^{p'}, so supremum norm powers p uniformly integrable and their expectations converge. Joint moments likewise using bounded-by-sup and Cauchy–Schwarz or Hölder for appropriate total degree. This remains true for sequences τ_N→τ∈(0,∞). None of these proofs uses finite expectation of the very first inverse eigenvalue.

## 5. Lower-temperature activated regime, arbitrary N T_N→0

Let τ_N=N T_N→0 and y_i=Nω_i. Then the actual sample lowest-mode dominates:

C_N(T_N)/f(y_1/τ_N) →1 in probability,

and −τ_N log C_N(T_N)−y_1→0 in probability, hence −N T_N log C_N(T_N) ⇒ a_1, the appropriate hard-edge frequency law. This is a random activation scale, not ensemble average Boltzmann exponent or a hardware statement.

Proof. Put t=y_1/τ_N→∞ in probability, r_i=y_i/y_1≥1. From exact f, f(t r_i)/f(t) ≤ r_i² exp(−t(r_i−1)), because (1−e^-t)/(1−e^-tr_i)≤1. For t≥4 and r≥r_2>1, r^4 exp(−t(r−1)) is decreasing, hence

Σ_{i≥2} f(tr_i)/f(t) ≤ r_2^4 exp[−t(r_2−1)] Σ_{i≥2}r_i^-2.

Here r_2 and inverse gap (r_2−1)^-1 tight from almost surely positive simple first two hard-edge frequencies; sum r_i^-2=y_1²Σ_{i≥2}(N²λ_i)^-1 is tight by norm M and inverse-trace tightness, or preceding ℓ¹. On arbitrary high-probability events gap≥η, r_2≤R, t grows, last tight sum gives ratio→0. Finally log f(t)=2log t−t−2log(1−e^-t), and τ_N log t→0 in probability since y_1 tight and bounded away from zero in probability. Then log ratio→0 and the stated activated limit. No use of unjustified interchange N/T exponent scales.

## 6. Scope and next steps

The matrix comparison can transfer other hard-edge limits whenever relative Haar isotropy holds and inverse trace tightness is supplied; mass effective rank condition is weaker than a uniformly bounded spectrum. It does not establish bulk or upper-edge spectral universality beyond known correlated Wishart theory. At temperatures τ_N→∞ simultaneous with N→∞ the macroscopic linear specific heat crossover would require a mesoscopic low-spectrum counting theorem; no claim for this additional simultaneous regime is made here. The established finite-τ random law and activated low-τ law answer a distinct finer finite-size spectral/thermal question in exact source random model. Two independent cold mathematical/source audits passed (source numbering corrected); no practical device performance or empirical claim.

## Every mesoscopic temperature scale

[Mesoscopic heat-capacity theorem](Mesoscopic-Linear-Heat-Capacity.md) covers all prescribed simultaneous T_N→0 with N T_N→∞, exact linear coefficient, uniform compact-temperature convergence and all positive moments under the stated bounded-norm-moment hypothesis. Prior local laws and macroscopic coefficient credited. Two independent cold reviews passed. Together with the microscopic and activated limits above this treats all three low-temperature regimes of the Gaussian model, not a material/device validation.
