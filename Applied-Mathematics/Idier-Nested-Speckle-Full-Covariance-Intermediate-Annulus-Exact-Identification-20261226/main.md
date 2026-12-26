# Full Fourier identifiability in unknown-speckle imaging from the full covariance: the intermediate annulus is not ambiguous

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `3fe2d0aa1add8e88d39d17c05b5aa8efa3b28c51bbf4e10d789704265a98d39c`. The original square-root compression is prior (Idier et al. Prop 3, §V.B); distinct cross block and kernel argument. No variance-only claim.


Candidate for independent mathematical and priority review, 2026-12-26. Primary source J. Idier, S. Labouesse, M. Allain, P. Liu, S. Bourguignon and A. Sentenac, *On the Superresolution Capacity of Imagers Using Unknown Speckle Illuminations*, IEEE Transactions on Computational Imaging 4(1) (2018), 87–98, DOI 10.1109/TCI.2017.2771729, arXiv:1512.06260v3 (Nov 2017), https://arxiv.org/pdf/1512.06260. In §IV.A Properties 2–3 and Figure 1 (PDF pp4–5), for speckle spectral support contained in detector passband, the source proves identification on the speckle difference set and gives the detector-minus-speckle set as an upper information bound. It explicitly conjectures that the intermediate frequencies are only partially identifiable from the first two statistics. We show instead that **every frequency in the full detector-minus-speckle set is uniquely identifiable** from the full covariance, under exactly this nested spectral assumption and the source's nonnegative integrable object model. The gap is filled by retaining the off-diagonal cross-frequency block after taking the positive square root used in their Property 3. The conclusion concerns exact infinite-data covariance, not variance-only imaging, finite noisy observations, experimental resolution, or hardware performance.

Direct source-ID repository screen 1512.06260 and Idier/title queries returned zero matches. Conventional recent primary search: same-author Labouesse et al. *Superresolution capacity of variance-based stochastic fluorescence microscopy: From random illumination microscopy to superresolved optical fluctuation imaging*, PRA 109,033525 (2024), DOI 10.1103/PhysRevA.109.033525, and their 2021 EUSIPCO variance-identifiability work concern the diagonal variance, not the complete two-position covariance. Current review *Advances and challenges in super-resolution random illumination microscopy*, Light: Science & Applications, DOI 10.1038/s41377-026-02496-y, emphasizes practical variance resolution and correlation-length matching. These are distinct from the proposed full cross-covariance identity. Direct indexed specialist and exact title/partial-identifiability searches yielded original paper, dissertation and followups, not an exact competing cross-block theorem. Priority provisional, no first claim until further review. Prior Property 3 PSD square-root reconstruction and standard operator spectral calculus explicitly credited.

## 1. Exact model and statement

The spatial dimension l≥1 is fixed. Let h:R^l→C be integrable and square integrable, with Fourier transform H continuous and supported in a bounded baseband. Write D={u:H(u)≠0}; this is a bounded open set. We use Fourier convention ρhat(u)=∫e^(−2πiu·x)ρ(x)dx. The object ρ is a finite nonnegative integrable function, tending to zero at infinity as in source; positivity and L¹ are the properties used. Let E be stationary second-order illumination with constant known mean E_0 and known covariance spectral measure μ, a finite nonnegative Borel measure on R^l. Thus γ_E(x)=∫e^(2πis·x) μ(ds). The original source uses μ(ds)=γhat_E(s)ds, with nonnegative integrable density. We allow finite atomic/singular/mixed spectra too. Assume the nested condition μ(R^l\D)=0. This is precisely the source D_spec⊆D up to spectral null sets, and suffices also if measure's topological support touches the passband boundary. Let S=supp μ denote closed topological support, not a pointwise choice of density version. If μ=0 take S empty.

Observation y=h*(ρE), with known additive noise covariance removed, as in source (2)–(10). The noiseless mean and covariance are assumed exactly known, including every spatial covariance pair. The ideal infinite spatial grid/PSF Nyquist condition of source §II(iv) is enough, as verified below. Let D_1=D if E_0≠0 and empty otherwise. Define
 W = closure[ (D−S) ∪ (S−D) ∪ D_1 ∪ (−D_1)].
Here D−S={u−s:u∈D,s∈S}; S−D added because object real and Fourier conjugacy, and closure added because ρhat continuous. When μ=0 difference sets empty.

**Theorem.** Two admissible nonnegative objects give identical mean and full covariance iff their Fourier transforms agree at every point of W. Thus W is exactly the globally uniquely identifiable frequency set: every point in W is determined by the data, while outside W there are two admissible objects with identical data and different Fourier value at that point. In particular, centered open disk/ball supports D=B_a(0), spectral measure supported on closed B_b(0) with full support there, 0<b<a, yield W=closed B_(a+b)(0), with or without nonzero mean. The previously undecided annulus max(a,2b)<|u|<a+b (when E_0≠0) is fully identifiable. No other spectral support geometry assumptions or object strict positivity are needed.

This extends the source Property 3 identification of S−S, and attains their Property 2 upper set for the usual symmetric open supports (up to unavoidable Fourier-conjugate symmetry and continuity at support boundary). It proves the *opposite* of the source intermediate-annulus conjecture in the stated nested-support setting. It does not solve the separate case when illumination spectrum not contained in D.

## 2. Covariance as an exact Gram kernel

For u,v∈D, the Fourier content of the full covariance, divided by H(u) conjugate H(v), gives
 C_ρ(u,v)=∫ ρhat(u−s) overline[ρhat(v−s)] μ(ds).        (1)
This is the sesquilinear notation for source (9)–(10) after replacing their second frequency u' by −v, and using reality of ρ. Noise has been subtracted. One can justify directly as follows: the signal second moment covariance involves ρ(x)ρ(x')h(r−x)overline[h(r'−x')]γ_E(x−x'). Its absolute integral in r,r',x,x' is bounded by ||h||_1²||ρ||_1² μ(R^l), so Fubini for the double Fourier transform is valid. Inserting finite spectral measure gives (1). The mean transform E_0 H ρhat follows similarly. The kernel C_ρ is bounded by ||ρ||_1² μ(R^l) and jointly continuous on all frequency pairs by bounded dominated convergence. The double Fourier transformed covariance H(u)overline H(v) C_ρ(u,v) is bounded and supported in D×D, hence integrable and square integrable. If D is contained in the normalized Nyquist baseband as in source, samples on the infinite integer grid are its Fourier coefficients over the baseband in 2l dimensions. Fourier uniqueness in L² gives exact transformed covariance a.e.; dividing nonzero H factors gives C_ρ a.e. on D×D. Continuity gives all values there. The same argument holds for the mean. Thus no extra continuous-position data assumption beyond the source ideal sampling is needed.

Let ℱ=L²(μ) and ℰ=L²(D,du). Define A_ρ:ℱ→ℰ by
 (A_ρ f)(u)=∫ρhat(u−s) f(s) μ(ds).
Because μ finite and D bounded, this is Hilbert–Schmidt with squared norm at most |D| μ(R^l)||ρ||_1². Its adjoint has the conjugate-transposed kernel. The operator A_ρ A_ρ* on ℰ has kernel (1) on D×D.

On ℱ define B_ρ with kernel
 B_ρ(s,s')=ρhat(s−s').
This is a bounded Hilbert–Schmidt operator, also positive self-adjoint: if φ_f(x)=∫ e^(2πis·x) f(s) μ(ds), the integral exists since μ finite and f∈L²(μ), yielding bounded continuous φ_f. Fubini gives
 ⟨f,B_ρ f⟩=∫ ρ(x)|φ_f(x)|² dx≥0.                  (2)
We use inner-product convention conjugate-first; the identity follows by Fourier substitution. B_ρ is even trace class because B_ρ=T*T for Hilbert–Schmidt T:ℱ→L²(dx), Tf(x)=sqrtρ(x) φ_f(x), with ||T||_HS²=||ρ||_1 μ(R^l). No need of trace class for uniqueness.

Since μ is concentrated on D, both kernels
 F_ρ(s,s')=C_ρ(s,s') (μ×μ-a.e.),
 G_ρ(s,u)=C_ρ(s,u) (μ×du-a.e., u∈D)
are exactly available: C_ρ is known at every point of D×D, including any atomic or singular spectrum. Their integral operators are respectively
 F_ρ=B_ρ², G_ρ=B_ρ A_ρ*.                            (3)
Indeed direct multiplication integrates the common spectral variable with μ; self-adjoint B_ρ uses ρhat(−w)=overline ρhat(w). These are Hilbert–Schmidt because of bounded kernels and finite spaces. This formulation avoids treating multiplication by sqrt spectral density as a bounded operator, so unbounded nonnegative L¹ densities cause no problem.

Equation (3)'s first identity and positivity give B_ρ=F_ρ^(1/2), unique bounded positive square root. For absolutely continuous μ this is exactly the source Property 3 positive-square-root mechanism, unitarily equivalent to their sqrt-density-weighted kernel (Appendix B). We do not claim that step as new.

## 3. Off-diagonal recovery, valid also for singular B

The essential extra step is the second identity G=B A*. Because of object nonnegativity,
 ker B_ρ ⊆ ker A_ρ.                                  (4)
Proof: if B_ρ f=0, (2) implies ρ(x)|φ_f(x)|²=0 a.e., hence ρ φ_f=0 a.e. since ρ≥0 finite. This product is integrable (φ_f bounded); its Fourier transform at u∈D is exactly A_ρ f(u). Thus Af=0. Consequently ran A_ρ* lies in (ker B_ρ)^⊥, which is the closure of ran B_ρ (self-adjointness).

If two objects have same full covariance, (3) gives equal F and G and hence equal B. The columns of (A_1*−A_2*) have ranges in (ker B)^⊥ by (4), while B(A_1*−A_2*)=G−G=0, so range also lies in ker B. Intersection is {0}. Thus A_1=A_2 exactly. This is a global uniqueness argument and does not require a bounded inverse, nonzero spectral gap, injective B, or strictly positive ρ everywhere.

There is also an explicit exact-data regularized recovery:
 A_ρ* = lim_(η↓0) (B_ρ+η I)^−1 G_ρ                (5)
in Hilbert–Schmidt norm. Indeed RHS=(B+η I)^−1 B A*, operators (B+η I)^−1 B are contractions tending strongly to orthogonal projection onto (ker B)^⊥ by spectral calculus. They equal identity asymptotically on each A* column by (4). For Hilbert–Schmidt A*, dominated convergence over an orthonormal basis of ℰ gives convergence in HS norm. This remains true for compact B with spectrum accumulating at zero; no claim the unregularized inverse is bounded.

## 4. The exact frequency set and converse

Equality of two Hilbert–Schmidt operators A_1=A_2 means equality of their kernels for du×μ-a.e. pair (u,s)∈D×R^l. Writing w=u−s and Fubini:
 0=∫_D∫ |ρhat_1(u−s)−ρhat_2(u−s)|² μ(ds)du
  =∫ |ρhat_1(w)−ρhat_2(w)|² m(w) dw,
where m(w)=∫ 1_D(w+s) μ(ds). The set m(w)>0 equals D−S. Indeed if w+s_0∈D for any s_0 in topological support S, D open gives a neighborhood of s_0 mapped into D with positive μ mass. Conversely positive μ mass in the open set D−w implies intersection with support S (μ outside S is zero). Thus D−S open. The continuous Fourier difference vanishes almost everywhere there, hence everywhere there: at a nonzero point it has positive modulus on a neighborhood of positive Lebesgue measure where weight m>0, contradicting integral equality. By reality, it also vanishes on S−D and by continuity their closures. Mean equality gives additionally D_1 and −D_1 and closures. This proves equality on W.

Conversely if Fourier transforms agree on W, then for μ-a.e. s and every u∈D, s∈S hence u−s∈D−S⊆W. Thus A kernels coincide, so C and data covariance coincide by (1), and mean equality follows on D_1. This proves the iff, also when μ=0 (then A zero).

For any fixed w_0 outside W, the set W is closed and symmetric so choose a real even nonnegative C∞ compactly supported Fourier bump b around ±w_0, with b(w_0)>0 and both supports contained in complement W. If w_0=0 the same can be a single even bump. Its inverse Fourier g is real Schwartz, nonzero; let ρ_1=|g|+g and ρ_2=|g|−g. These are finite nonnegative L¹ functions tending to zero at infinity; they differ exactly by 2g. Thus their Fourier difference 2b vanishes on W, but at w_0 not. By preceding converse they give identical data. If a smooth strictly positive baseline is desired, choose a smooth positive integrable majorant of |g| (for example C(1+|x|²)^−N with N>l/2 and C sufficiently large, using Schwartz bound), then ρ_1=f+g, ρ_2=f−g both smoothly positive. This witnesses failure of universal unique identification at every outside frequency. It does not assert that any arbitrary particular data place no indirect positivity constraints on outside frequencies.

For common symmetric ball supports as in source Fig1, D−S is open ball radius a+b (since D open radius a and S closed radius b, including b exactly), and it is symmetric. D_1 is contained therein. W is its closure. The uniformly known source square-root set S−S radius 2b and mean up to a leave a genuine annular gap max(a,2b)<r<a+b for every 0<b<a. We recover every such component with full covariance. No spatial support/truncation/sparsity prior is imposed on object.

## 5. Exact finite-dimensional version in the source discretization

The same result is an operator identity even without convolution. Let H be arbitrary finite-dimensional observation matrix (rectangular allowed), Q=Γ_E^(1/2)≥0 known, R≥0 object operator (in source diagonal nonnegative). Assume ker H⊆ker Q, equivalently ran Q⊆ran H*. Let P=orthogonal projection onto ran H*, then QP=PQ=Q. Covariance observation Y=H R Q² R H* (known noise removed) determines C=H^+ Y (H^+)^* = P R Q² R P, where H^+ Moore–Penrose pseudoinverse. Put A=P R Q, B=Q R Q≥0. Then
 C=AA*, Q C Q=B², Q C=B A*.
Moreover ker B⊆ker A since ⟨f,Bf⟩=||R^(1/2)Qf||²=0 gives RQf=0. Consequently B=(Q C Q)^(1/2) and A*=B^+ Q C uniquely, with zero eigenspace handled by range condition, or via regularized limit (5). Thus full linear operator P R Q is determined, not merely the source's Q R Q (Property 3 discretization).

For periodic discrete convolution, Fourier basis diagonalizes H and Q; in the observed/speckle indices u∈D,s∈S with Q(s)>0 the matrix entry A(u,s) is the object Fourier coefficient at u−s times known Q(s) and DFT normalization. Therefore exact recovery of all these coefficients follows, with cyclic-group difference set and usual conjugacy. Outside their union with mean and conjugates, alter object by a real Fourier mode and choose sufficiently large positive constant background to produce identical covariance/mean. This provides an exact finite mathematical reconstruction, not a complexity or noisy-image claim. The finite result also applies to noncommuting H,Q satisfying the stated range nesting; the source special case retains convolution geometry.

## 6. Limited operator-stability estimate for deconvolved ideal covariance

The identity (5) is useful even without a uniform inverse. Here is a quantitative bound in a deliberately stronger observation norm, not a practical noisy-image guarantee. Assume ρ_1,ρ_2 are each bounded by L and have L¹ norm≤M. Use the measure-space operators above, and let δ=sup_(u,v∈D)|C_1(u,v)−C_2(u,v)|≤1 be the already deconvolved covariance kernel discrepancy. (No claim this norm is controlled uniformly by raw detector noise near zeros of H.) Then
 ||A_1−A_2||_op ≤ C_{L,M,D,μ} δ^(1/6).                (6)
If μ=0 trivial. To verify, F_j=B_j², G_j=B_j A_j* from (3), and HS bounds on discrepancy kernels imply ||F_1−F_2||_op≤μ(R^l)δ, ||G_1−G_2||_op≤sqrt(μ(R^l)|D|)δ. The standard operator square-root Hölder inequality on positive operators, ||√F−√F'||≤||F−F'||^(1/2), follows from order monotonicity of square root: F≤F'+εI gives √F≤√(F'+εI)≤√F'+√ε I, and vice versa. Hence ||B_1−B_2||≤√(μ δ).

By Parseval and (2), ||A_j f||²≤∫|ρ_j φ_f|²≤L∫ρ_j |φ_f|²=L⟨f,B_j f⟩, so A_j* A_j≤L B_j. This implies
 ||η(B_j+η I)^−1 A_j*||²≤L sup_{x≥0} η² x/(x+η)²=Lη/4.
Use V_j^η=(B_j+ηI)^−1G_j; V_j^η=(B_j+η I)^−1B_j A_j*, ||V_j^η||≤||A_j||≤M sqrt(|D| μ). The exact resolvent identity
 V_1^η−V_2^η=(B_1+ηI)^−1[(G_1−G_2)+(B_2−B_1)V_2^η]
gives norm≤C(δ+√δ)/η. Adding both regularization biases yields ||A_1*−A_2*||≤√(Lη)+C√δ/η. Set η=δ^(1/3) for δ>0; δ=0 follows exact theorem. This proves (6). No sharp exponent or pointwise Fourier stability, HS rate, statistical sampling rate, or experimental performance claim. Singular, compact and atomic covariance spectra all permitted in exact identification.

## 7. Scope and priority discipline

The source's equal-support full doubled resolution, positive square-root method, and known-illumination information bound are prior. This candidate's new step is the PSD cross-block completion using ker(Q R Q)⊆ker(P R Q), valid for continuous Hilbert–Schmidt and finite matrices. It exactly closes the source's nested-support intermediate annulus conjecture oppositely, and gives a rigorous global iff including arbitrary nonnegative finite spectral measures and conjugate/closure details. Full covariance is indispensable to the proof; diagonal-only RIM variance claims from 2024 are not contradicted. For spectra not nested in detector support, uncorrelated white-noise spectra with infinite measure, finite apertures/noisy samples, complex or sign-changing objects, or stability of raw optical inversion, no claim. This is a mathematical identifiability result, not validated microscopy hardware or a commercialization claim.
