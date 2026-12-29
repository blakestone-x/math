# Exact inversion of analytic stationary Gaussian covariance from one quadratic phase correlation

Candidate December 29, 2026, mathematical model only. Source Gustavo Ramon Silva da Conceição and Joel Félix Silva Diniz Filho, *Count thresholds for discriminating Kubo, exchange and anharmonic dephasing from spontaneous line shapes*, arXiv:2612.37552v1, https://arxiv.org/html/2612.37552v1. Source §II Eq(8)–(9) quadratic exchange uses δων=g q² for stationary underdamped Brownian oscillator, Φ(t)=E exp(+i∫δω), line shape normalized Fourier integral (1/π)Re ∫_0∞ exp[−i(ω−ω_h)t−Γ0 t]Φ(t)dt. Section IX identifies loss of the separate g and Ω parameters in the envelope limit and uses a finite-data identifiability discussion. We show exact structural injectivity for the full, not envelope, scalar analytic covariance model, with a constructive Taylor inverse even with unknown linear shift and width. This is not a claim about finite noisy spectra, detector/sensor/hardware design, practical sensitivity, or a counterexample to the source's envelope degeneracy. Classical forward Gaussian-quadratic determinant formulas are prior: Cameron–Martin, Bull AMS51 (1945)73–90, Siegert, IRE Trans. Info. Theory4(1958)4–14, Bryc–Dembo J. Theor. Probab.10(1997)307–332, all cited in source, as are linear Gaussian Kubo formulas and source forward Riccati. Related inverse accelerant/Krein resolvent methods are classical; the proof here is a direct triangular Taylor reconstruction for a single complex quadratic characteristic functional. Direct internal source ID0 and WRS exact ID0, conventional indexed exact inverse searches found no matching theorem (prior lane); priority provisional, independent audits pending.

## 1. General theorem

Let q=(q_t) be a centered real stationary Gaussian process with continuous covariance C(t)=E q_t q_0, C(0)>0. Assume its restriction to t>=0 is real analytic on (0,∞) and has a one-sided real-analytic Taylor series at zero, i.e. agrees on [0,ε) with a convergent real power series. No two-sided analyticity at zero is required; C(-t)=C(t) by real stationarity. Take a real nonzero g, and unknown real w and Γ>=0. For t>=0 define
 Φ(t)=E exp(i g ∫_0^t q_s² ds),
 F(t)=exp[(−Γ+i w)t] Φ(t).
Then exact knowledge of F on any right neighborhood of zero determines uniquely Γ, w and the entire scaled covariance K(t)=g C(t) for all t. It thus determines the sign of g (since C(0)>0) and determines the Gaussian covariance up to the unavoidable positive amplitude rescaling paired with inverse rescaling of g. More precisely, it determines K on the given domain by an explicit triangular Taylor recursion; real analytic identity propagates this determination to every t>=0. No claim of numerical stability, finite derivative approximation or finite-data identifiability.

If the exact full normalized line shape of the source is known, with Γ>0 (or more generally integrable correlation), then F is determined by Fourier inversion of its Hermitian extension, so the same identifiability holds from that full curve. The result also holds at Γ=0 when the line is interpreted as its exact spectral probability measure (Bochner), even if it lacks a density.

In the degenerate case g=0 or C(0)=0, K=0 and F is the simple exponential exp[(−Γ+i w)t]; this identifies only the linear factors and the fact the quadratic process is absent, not g and C separately. This case is distinguishable from K≠0 by the quadratic log coefficient. We assume processes centered and scalar real; arbitrary noncentral, multivariate quadratic forms or nonanalytic covariance are not asserted.

## 2. Exact forward determinant and analyticity of log F

On [0,t], the random function q is square integrable almost surely in its L² sense: E∫_0^t q_s² ds=t C(0). A jointly measurable version exists for a continuous-covariance Gaussian process (mean-square continuity and separability); equivalently the integral is the squared norm of its L²-valued Gaussian random element obtained by mean-square approximation with piecewise constant samples. Its covariance operator C_t on L²[0,t] is positive trace class with kernel C(s−v) and trace t C(0). This follows directly from the random-element covariance definition and E||q||² finite, using an orthonormal basis and monotone convergence. Define signed self-adjoint trace-class K_t=g C_t. By the spectral theorem for a Gaussian Hilbert random element, ||q||²=Σ_j λ_j Z_j² for eigenvalues λ_j>=0 and independent standard real Gaussians, with zero modes irrelevant and almost sure summability (finite expectation). The scalar Gaussian integral and dominated convergence show
 Φ(t)=det(I−2i K_t)^(−1/2)
with the branch normalized to 1 at t=0, equivalently product of (1−2i g λ_j)^−1/2 with the scalar branches continuous from zero coupling. This formula is classical and used here only as a forward identity.

Write L(t)=log F(t), its continuous analytic branch near t=0 with L(0)=0. Since |K(t)|<=|g| C(0)=|A| by covariance Cauchy–Schwarz, the operator norm of K_t is <=t |A| (Schur or Hilbert–Schmidt bound). For small t the log-determinant admits the absolutely convergent trace expansion
 L(t)=(−Γ+i w)t + (1/2) Σ_{r=1}∞ (2i)^r/r Tr(K_t^r).
In particular r=1 gives iAt, A=K(0). The r>=2 trace equals
 Tr(K_t^r)=∫_{[0,t]^r} ∏_{j=1}^r K(s_j−s_{j+1}) ds,
 s_{r+1}=s_1.
For r=2 this is the Hilbert–Schmidt trace identity; higher r follows by composing continuous kernel operators and trace-class trace, or by cyclic Hilbert–Schmidt trace with iterated composition and Fubini. All kernels bounded on the compact interval. Equivalently for t>0 it is
 t^r ∫_{[0,1]^r} ∏_{j=1}^r K(t|x_j−x_{j+1}|) dx,
where K is the one-sided restriction. Near zero use its given analytic extension. For complex t in a sufficiently small common disk, each integral defines an analytic function via uniform power series, bounded in magnitude by (M|t|)^r for fixed M bounding K on the disk. Hence the trace series for r>=2 converges normally on a smaller disk. This gives a genuine one-sided analytic extension of L(t), justifies coefficient extraction and all orders below, and needs no stochastic evaluation at complex t. All trace coefficients are real since K has real Taylor coefficients.

With K(t)=Σ_{m>=0}a_m t^m, a_0=A, the real part of L likewise has Taylor coefficients from exactly the even r, and the imaginary part from the odd r and the linear factors. The real/imaginary parts below mean the real/imaginary Taylor coefficients (or the ordinary restrictions to real t).

## 3. Exact triangular inverse

Let R_j=[t^j]Re L(t), I_j=[t^j]Im L(t). Directly:
 R_1=−Γ, I_1=w+A,
 R_2=−A²,
 I_3=−(4/3)A³.
Indeed the r=2 coefficient in log is −Tr K_t², whose leading term is −A² t². The r=3 coefficient is −4i/3 Tr K_t³, with leading term −4i A³ t³/3; r=1 trace is exactly At and baseline has only first order. Thus A is recovered with its sign from I_3 (real cube root), independently also magnitude from R_2. Then recover Γ=−R_1 and w=I_1−A. If R_2=0 then A=0, which under positivity of covariance implies K identically zero (|K(t)|<=|A|). Conversely nonzero K has R_2<0.

For each m>=1 the coefficient R_{m+2} determines a_m uniquely from previously recovered a_0,...,a_{m−1}. Write B_m for the contribution to R_{m+2} of all even trace orders r>=4. Only r<=m+2 contribute, because Tr K_t^r starts at t^r. Within each such trace order, after the rescaling of the previous section, its coefficient in degree m+2 uses Taylor coefficients of K of orders at most m+2−r<=m−2. In particular B_m is a completely determined finite expression in earlier coefficients: it is the finite sum over those r of the known multiplier (−1)^(r/2) 2^{r-1}/r times integrals of products of powers |x_j−x_{j+1}| obtained from the previously known finite Taylor polynomial. (For r=2 multiplier −1; for r=4 +2.)

The only contribution containing a_m comes from r=2:
 Tr K_t²=2∫_0^t(t-s)K(s)² ds.
Its coefficient in degree m+2 is
 2/( (m+1)(m+2) ) · (2 A a_m + Σ_{j=1}^{m−1}a_j a_{m−j}).
Consequently
 R_{m+2}=B_m − [2/( (m+1)(m+2) )](2 A a_m+ Σ_{j=1}^{m−1} a_j a_{m−j}),
so
 a_m = [((m+1)(m+2)/2)(B_m−R_{m+2})−Σ_{j=1}^{m−1} a_j a_{m−j}]/(2A).
All denominators are nonzero for A≠0. The recovery is recursive and exact; the finite cube integrals in B_m are well-defined constants depending only on earlier coefficients. Equality of two F germs forces equality of all a_m, hence equality of K near zero by analyticity. Real analytic uniqueness on the connected interval (0,∞) propagates equality globally. Evenness then gives negative times. This proves exact structural identifiability, before any need for a particular oscillator parameterization.

## 4. Full line shape and oscillator formula

Extend F to t<0 by F(t)=overline{F(−t)}. In source convention the full normalized line curve is
 I(ω)=1/(2π) ∫_R e^(−iω t) F(t)dt
when F integrable, equivalent to 1/π Re ∫_0∞ e^(−i(ω−w)t) exp(−Γt) Φ(t)dt. For Γ>0 integrability follows from |Φ|<=1. Fourier uniqueness for L¹ functions and continuity imply equality of normalized full curves entails equality of F. Also F is positive definite for Γ>=0: define the random phase on R ψ(t)=exp(i g∫_0^t q_s² ds), with the usual signed integral for negative times; stationarity gives E[ψ(t)overline{ψ(s)}]=Φ(t−s) with the Hermitian extension, hence a positive definite kernel. The factor exp(−Γ|t|+i w t) is the characteristic function of a shifted Cauchy law (a point mass at Γ=0), so their product is positive definite. Bochner's theorem and Fourier uniqueness of probability measures therefore yield the same conclusion if a line is given as the full exact normalized spectral measure. An unknown overall intensity is removed by normalization to F(0)=1. No inference from a restricted frequency window or noisy data is asserted.

Source quadratic exchange: q is a stationary solution of
 q¨+γ q˙+Ω²q=ξ(t),  E ξ(t)ξ(s)=2γT δ(t−s),
with γ>0, Ω>0, T>0 known thermal amplitude (unit mass). For source underdamped Ω²>γ²/4, Eq(9) gives C(t)=(T/Ω²)c(t), c(0)=1 and c'(0+)=0, and c solves c''+γc'+Ω²c=0 on t>0. Thus c''(0+)=-Ω², c'''(0+)=γΩ². These identities also follow for critical and overdamped stationary oscillator because the normalized covariance solves the same ODE; the stated corollary includes all positive γ,Ω in that ideal Gaussian model. The analyticity hypotheses hold on the right.

Put A=g T/Ω² ≠0. The coefficients a_1=0, a_2=−AΩ²/2, a_3=AγΩ²/6. For the fourth and fifth real log coefficients the only traces are orders 2 and 4. At fourth order, Tr K^4 leading t^4 equals A^4, and at fifth order its coefficient is zero since a_1=0. The r=2 integral gives
 R_4=2A^4+(A² Ω²)/6,
 R_5=−(A² γ Ω²)/30.
Therefore a finite fifth-order germ explicitly recovers the oscillator:
 A=real_cube_root(−3 I_3/4),
 Ω²=6(R_4−2A^4)/A²,
 γ=−30 R_5/(A² Ω²),
 g=A Ω²/T (if T known),
 Γ=−R_1, w=I_1−A.
Under the assumptions these expressions have the required positive Ω²,γ. If thermal scale T is unknown, the identifiable quantity is gT=A Ω², not g alone. This answers exact full-model structural identifiability including the source's unknown linear center/width, which is distinct from source §IX envelope limit where high-frequency covariance terms have been discarded. For example an exactly linear Gaussian frequency modulation with stationary mean has no nonlinear imaginary log terms, unlike I_3≠0 here; the source already discusses asymmetry as a discriminator, so no new claim on that basic distinction.

## 5. Scope

The proof is a mathematical injectivity and reconstruction result on an analytic scalar Gaussian covariance class from exact phase-correlation data. It does not give a noise-stability guarantee, sample-count threshold, finite-data consistency, experimental validation, an inverse problem for arbitrary nonanalytic stationary kernels, or physical device recommendations. Classical determinant/trace/coarea-free Gaussian forward theory and source model equations are credited. Direct novelty remains provisional pending external review; no public edits.