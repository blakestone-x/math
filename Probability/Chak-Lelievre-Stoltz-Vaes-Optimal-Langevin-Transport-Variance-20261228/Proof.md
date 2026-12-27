# Exact globally optimal Langevin importance sampling in all dimensions: transport flux, all limiting densities, and nonconvex log-potentials

Two independent internal mathematical and source audits passed. No external peer verification, priority guarantee, experimental or algorithmic speed claim. Mathematical prior-derived transfer with exact source admissibility and source-specific consequences.

## 1. Primary source and prior

M. Chak, T. Lelièvre, G. Stoltz, U. Vaes, *Optimal importance sampling for overdamped Langevin dynamics*, Bernoulli 32(3) (2026), 1827–1852, DOI 10.3150/25-BEJ1934. Direct latest arXiv https://arxiv.org/abs/2307.11744 (v1, July 11 2023), full https://arxiv.org/html/2307.11744v1. Actual source §3.4 says no explicit multidimensional optimizer expression and develops descent; §4.2 lacks exact general weighted multiobservable formula, including circle; Appendix C p (text around lines 1106–1107) explicitly leaves convexity of the variance as a function of log-potential in multidimensional setting unresolved, proves real-line convexity and admits nonconvexity on the circle. Remark 42 (§5.2) asks rigorously whether partition of domain caused by singular optimal biases forces target-conditioned observable means to agree. §6 identifies discrete-time and collective-coordinate extensions. Direct published journal indexed PDF https://www.imstat.org/publications/bej/bej_32_3/bej_32_3.pdf#page=22 confirms publication and unchanged abstract 1D exact/multidimensional numerical; full journal and DOI supplement 10.3150/25-BEJ1934SUPP couldn't be retrieved directly by available public web reader. Author's publication list https://urbain.vaes.uk/publications/ identifies same journal plus supplementary material. Detailed equation/remark numbers here refer to full arXiv v1, not assumed identical to final typeset numbering; no assertion final appendix unchanged without access.

Live code search blakestone-x/math 2307.11744, Chak Lelièvre Stoltz Vaes, optimal importance sampling Langevin Wasserstein returned no paths. Conventional direct searches exact source/identifier, optimal importance Langevin Wasserstein1/Beckmann, convexity, current author publication lists and indexed WRS/LeftToSolve/Hexagon/certXiv/TrueTuring/AI Proof Watch located source and related sampling literature, not matching transfer. Explicitly credit substantial established mathematical priority: G. Bouchitté and G. Buttazzo, *Characterization of optimal shapes and masses through Monge-Kantorovich equation*, JEMS 3 (2001) 139–168, DOI 10.1007/s100970000027, direct https://ems.press/content/serial-article-files/31487?nt=1, Thm2.3 and §4 explicitly give mass-constrained compliance as squared optimal flux norm in the quadratic case, flux-magnitude optimal mass and scalar Wasserstein cost; Eq4.11 geodesic transport density. This is the core older variational mechanism, not a new general mass-optimization theorem. Classical Beckmann formulation, Kantorovich-Rubinstein duality, weighted elliptic flux representation, Poincaré stability and convex perspective are prior. Related Lelièvre–Pavliotis–Robin–Santet–Stoltz arXiv2404.12087, optimizing diffusion matrix with *fixed target* for spectral gap, is distinct. Novelty proposed only for exact reweighted estimator source transfer with admissible smooth densities on unbounded domains, all weak optimum limits, joint observable formula, and explicit negative answer to log-potential convexity. Additional transport-ray consequences separate below. Priority provisional.

## 2. Statements and exact source normalization

Let D equal R^d or flat (2pi-periodic) torus T^d, any d>=1. Target density m=e^{-V}/Z, smooth strictly positive. For finitely many real smooth observables f_j integrable against m, means I_j, source weights lambda_j>0, define vector source G=(g_j), g_j=sqrt(lambda_j)(f_j-I_j)m. At least one nonconstant.

Use precisely source Assumption 7: bias U smooth; p=e^{-V-U}/Z[U] a probability; p satisfies Poincaré; (f_j-I_j)e^U ∈ L²(p) for every j; biased SDE has unique global strong solution from every point. Assume at least one common admissible U0 exists, automatically true on T^d. This is no stronger than optimizing over a nonempty common admissible class. Denote baseline p0. In R^d 0 need not be admissible. Any compactly supported smooth change of U0 is admissible: density ratios uniformly bounded both ways imply Poincaré and right-side L², normalization finite; drift differs only on a compact set by smooth bounded field, and the nonexplosive baseline and local uniqueness imply nonexplosion of the changed SDE, e.g. by bounded-drift Girsanov on each finite horizon or stopping argument. Additive constants irrelevant.

Let J be a d by k matrix-valued finite Radon measure with divergence in each column and Frobenius total variation |J|. Define

B(G)=min { |J|(D) : -div J_j = g_j dx for every j }.  (A)

Then source weighted asymptotic variance infimum is exactly 2 B(G)^2, attained in the weak relaxation by probability measures

p_* = |J_*|/B(G)

for all optimal fluxes J_*. These are precisely all possible weak limits of admissible minimizing sampling densities, and every minimizing sequence is tight. For scalar case k=1, lambda=1, B(G)=W_1((f-I)_+ m dx,(I-f)_+ m dx), where W1 is transport cost of equal finite masses, *not* normalized conditional probabilities; cost is geodesic Euclidean/torus distance. This gives exact value and optimal sampling law through classical OT in every dimension, rather than nonlinear descent in U. For multiple observables, B is vector Beckmann with Euclidean joint norm and admits dual

B(G)=sup { ∑_j∫g_j u_j : u ∈ C_c^∞(D;R^k), sup_x |Du(x)|_F <=1 }. (B)

On torus use smooth periodic test functions. This is not the sum of separate W1 costs: all columns share one scalar sampling probability, leading to vector Frobenius norm. In 1D with D=T, if F_j'=g_j periodic primitive, formula reduces exactly to B=min_{a∈R^k}∫|F(x)-a|_2 dx, a geometric median of the primitive curve (on line flux fixed and no constant). Thus solves weighted circle problem mentioned §4.2. All quantities intrinsic to the given observables and target; no unknown optimizer U in the flux constraints.

## 3. Exact source reduction and dual

Source Lemma11 Eq20–21: phi_j solves -L_U phi_j=(f_j-I_j)e^U and variance_j=2(Z[U]/Z)^2∫p |∇phi_j|². Set psi_j=sqrt(lambda_j)(Z[U]/Z)phi_j. Then

-div(p ∇psi_j)=g_j,  S(p):=∑_j lambda_j σ_{f_j}²[U]=2∑_j∫p |∇psi_j|².

For every admissible p, weighted Thomson principle gives

S(p)/2=min_{-div J=G dx} ∫ |J(x)|_F² / p(x) dx.  (C)

Here nonabsolutely continuous J have infinite energy. Indeed J_p=(p ∇psi_j)_j realizes the constraint, and any finite-energy alternative differs by a divergence-free weighted L² flux; by source density C_c∞ dense in H¹(p), integration against gradients of psi_j is zero, giving Pythagoras. This is exactly actual normalized source estimator, not an unnormalized estimator or optimization of the diffusion tensor. In particular baseline J0 smooth by local elliptic regularity, finite energy and integrable by Cauchy–Schwarz. For each p, |J|(D)^2≤∫|J|²/p. Thus B finite, positive (nonzero G), and lower bound S(p)≥2B². Existence of a finite optimal Radon flux follows by bounded norm weak-* compactness in dual of C_0(D), distributional constraint closed, total variation lower semicontinuous. On R^d vague limits suffice; no mass loss can improve the attained minimum B. The vector flux dual (B) follows directly: functional on gradient subspace of C_0(D;R^{d k}) assigning Du→∫G·u is well defined (constant ambiguity on torus harmless by zero means), bounded via J0, and its operator norm is the displayed supremum. Hahn–Banach norm-preserving extension and finite-dimensional vector Riesz representation give optimal Radon flux with that norm. This avoids stronger unproved vector-Wasserstein dual claims.

For k=1 scalar W1 identification is classical Beckmann/Kantorovich-Rubinstein. On torus all first moments finite. On R^d baseline p0 Poincaré implies finite second spatial moment: apply Poincaré to min(|x|,R); variance bounded independently of R, while fixed positive mass in some ball forces means of these variables uniformly bounded because variance ≥mass_ball (mean−radius)_+². Then monotone convergence bounds second moment. As g_j/p0 ∈ L²(p0), Cauchy–Schwarz gives ∫|x| |g_j| finite. Thus KR applies also on R^d. Smooth compact dual gradients approximate Lipschitz potentials with bounded first moment, e.g. first truncate the potential amplitude to ±M, then spatial cutoff at radius R>>M, then mollify and rescale by gradient bound 1+CM/R. On torus mollify directly. On either space optimal scalar transport plan produces a flux by integrating oriented unit tangent along shortest geodesics; sign chosen so -div equals source. It has total variation ≤W1, completing equality with dual. Standard measurable geodesic choice on flat torus choose minimal displacement coordinatewise (ties fixed); Euclidean straight line. This explicitly credits Bouchitté–Buttazzo scalar result.

## 4. Smooth, strictly admissible recovery on both domains (key source-specific point)

It remains to justify inf over ordinary admissible biases, not merely singular conductivity measures. Let J be an optimal Radon flux, and Q=J−J0 dx a finite divergence-free matrix measure.

On T^d, let ρ_ε be smooth nonnegative periodic approximate identity. Q_ε=Q*ρ_ε divergence-free smooth, and J_ε=J0+Q_ε smooth with exact divergence. Norm ∫|J_ε|≤|J|(D)+||J0−J0*ρ_ε||_1→B. Thus J_ε dx→J weakly and norms→B.

On R^d, first compress only the divergence-free difference Q (not the prescribed source). For R>0 choose smooth radial T_R:R^d→B_{2R} with T_R(x)=x on B_R and ||DT_R||∞≤C independent R (use radius R f(|x|/R), f(s)=s for s≤1, smoothly saturating below 2). Its pushforward as one-current in every column is Q_R defined by pairing test vector a with ∫ (DT_R)^T a(T_R x)·dQ(x). It stays divergence-free: test ∇u on image gives ∫∇(u∘T_R)·dQ=0. Although u∘T_R need not be compactly supported, multiply by spatial cutoff at radius L; its derivative is uniformly bounded and cutoff derivative O(1/L), hence the extra integral tends to zero by finite total variation. Also ||Q_R−Q||_TV≤(C+1)|Q|(D\B_R), since pushforward identical on B_R and both tails bounded, and Q_R compactly supported. Mollify Q_R by ordinary nonnegative compact approximate identity ρ_ε, define smooth J_{R,ε}=J0+Q_R*ρ_ε. It equals J0 outside a compact set, satisfies exact prescribed source constraint, and

∫ |J_{R,ε}| ≤ |J|(D)+||Q_R−Q||_TV+||J0−J0*ρ_ε||_1.

Here compare J0+Q_R*ρ to J*ρ, use convolution contraction and translation continuity of integrable J0. Taking R→∞, ε→0 gives weak-* convergence and total norms→B. No uncontrolled L¹ Bogovskiĭ estimate needed.

For any such smooth J'=J0+Q' with Q' compactly supported (on torus no restriction), construct normalized positive smooth density p=a/∫a approximating pointwise optimal |J'|. Fix δ>0, cutoff χ identically 1 on a large ball containing Q' and 0 outside a slightly larger ball, 0≤χ≤1. Let

a=χ sqrt(|J'|_F²+η²)+δ p0, with η>0 small.

On T^d choose χ=1. Then a≥δp0, equals δp0 outside compact, and ∫a≤∫|J'|+δ+η∫χ. On χ=1, |J'|²/a≤|J'|. Outside χ=1 use |J'|²/a≤|J0|²/(δp0), since Q'=0 there. Enlarge ball until this tail integral less than δ (baseline finite energy), then take η sufficiently small that its mass contribution≤δ. Thus

∫ |J'|²/p = (∫a)∫|J'|²/a
≤ (∫|J'|+2δ)(∫|J'|+δ).

The density ratio p/p0 smooth bounded above and below and constant outside compact, so its corresponding bias is U0 plus a compact smooth change and constant, hence source admissible by section2. Take smooth J' approaching optimal J, δ→0; obtain S(p)≤2B²+o(1), proves exact equality. This proof includes common admissible baseline not necessarily U=0, no assumption compact support of the source.

Moreover p dx→|J|/B weakly: strict convergence of J' to J (weak-* plus convergence of total variation masses) implies weak convergence of their total variation measures. The small δ,η and small tail of J' where χ≠1 ensure a dx−|J'|dx tends to zero in total variation. For tail of |J'| use Cauchy–Schwarz and chosen tail energy, since p0 mass≤1. Thus every optimum flux yields a minimizing sequence of actual sampling densities.

## 5. Every minimizing sequence and exact shape of all weak limits

For any admissible sequence p_n with S(p_n)→2B², choose actual Poisson fluxes J_n=p_n∇psi_{j,n}. Let L_n=∫|J_n|. Then B≤L_n≤sqrt(S(p_n)/2)→B. Extract vague/weak-* flux subsequence with limit J*. Divergence fixed, norm≤B, hence equals B and J* optimal. Strict convergence implies |J_n| as positive measures converge narrowly to |J*|: local lower semicontinuity gives ∫φ d|J*|≤liminf ∫φ d|J_n| for any nonnegative continuous compact φ; equality of total masses gives tightness and matching upper bound by complement. In particular even R^d no escape of mass. Quantitative Cauchy–Schwarz deficit gives

∫ (|J_n|/sqrt(p_n) − L_n sqrt(p_n))² dx=S(p_n)/2−L_n²→0,
|| |J_n|−L_n p_n ||_1 ≤ sqrt(S(p_n)/2−L_n²).

Consequently p_n dx→|J*|/B along this subsequence. Every subsequence has a further such subsequence, proving tightness and exactly the asserted set of minimizing cluster laws. Together with recovery, this is full limiting optimizer characterization even if no smooth minimizer exists.

Also S(p) is convex in normalized positive density p: pointwise (J,p)↦|J|²/p jointly convex; use interpolated flux and fixed affine divergence constraint in (C), or variational supremum of affine functions p from weak PDE. For vector test functions on R^d, a smooth approximation of radial projection in target space preserves the Frobenius gradient bound up to arbitrarily small error, followed by large spatial cutoff and mollification. Mixtures of smooth positive densities have formal convex objective; on torus all admissible. On R^d do not assert arbitrary mixture Poincaré/nonexplosion; along densities comparable to a common baseline admissibility stable, and in particular all compactly modified baseline's mixtures (tail constant). By differentiating p=e^{-V-U}/Z[U], source criticality E_p|Dpsi|² constant pointwise is precisely fixed-mass density criticality, so any smooth critical bias is already global minimum even though log-potential variance nonconvex. Proof directly: if norm |Dpsi|_F=C constant, pair its test gradient with any other flux via smooth cutoff approximation/weak energy at baseline (on R^d psi may be chosen smooth Lipschitz because constant gradient norm); dual lower bound B≥∑∫G·psi/C=C. Its own flux norm C proves equality. On R^d scalar smooth critical iff psi affine: global C² solution |∇psi|=C>0 implies Hess psi times ∇psi=0. The bounded-gradient vector field ∇psi has complete smooth flow both ways and its integral curves are straight, so flow map x→x+t∇psi(x) is diffeomorphism for every real t; derivative I+t Hess psi invertible for every real t implies all Hess eigenvalues 0. Hence gradient b constant, and scalar admissible density p is critical iff -b·∇p=g. Conversely such p gives affine Poisson solution (subtract mean, p finite second moment by Poincaré), hence optimal. This extends the source 1D criticality characterization; torus scalar no smooth critical already source Cor27.

## 6. Explicit negative answer to multidimensional log-potential convexity (all d>=2)

On R^d take target p0=m standard product Gaussian, U=0, f(x)=2(x_1²−1), mean 0. The normalized Poisson solution is psi=x_1²−1, so Dpsi=2 x_1 e_1. Let a∈C_c∞(R) nonzero supported in (2,3), b∈C_c∞(R) nonzero even supported in (-1,1). For d>2 put h(z) a nonzero product of smooth bounded compact bumps in the remaining coordinates (d=2 h=1). Define v_k(x)=a(x_1)b(x_2) sin(k x_2) h(z) and U_ε=ε v_k. This is a smooth compact perturbation, all real ε admissible (Gaussian potential plus smooth bounded compact derivative). Its Gaussian mean is exactly zero by oddness in x_2. With normalized p_ε=p0 e^{-εv}/∫p0 e^{-εv}, p'_0=−v p0 and p''_0=(v²−E_0 v²)p0.

Use normalized weak forms with fixed right side g=f p0. On mean-zero H¹(p0) with gradient inner product, coefficients p_ε/p0 analytic in operator norm with uniform ellipticity near zero, so psi_ε differentiable twice there by inverse perturbation; it is the same distributional solution up to irrelevant constants. Denote derivative w=psi'_0, with ∫p0 ∇w·∇u=∫p0 v ∇psi·∇u. Differentiate S(p_ε)/2=∫ psi_ε g to obtain

(S/2)''(0)=2∫p0 |∇w|² −∫p0 (v²−E_0 v²)|∇psi|².

Derivation: derivative of inverse form gives first derivative −∫p'_ε|∇psi_ε|²; differentiating again and using w equation yields the stated formula (no second variation source convention issue).

For v=v_k, first weak right side equals ∫p0 2x_1 a(x_1)b(x_2)sin(kx_2)h(z)∂_1 u. Integrate by parts in x_1 to obtain ∫p0 A(x_1)b(x_2) sin(kx_2)h(z)u, where A=−(2a+2x_1 a'−2x_1² a), compact smooth. Then integrate by parts in x_2 using sin(kx_2)=−(cos(kx_2))'/k. Weighted Gaussian derivative gives bound by C/k (||u||_{L²(p0)}+||∂₂u||_{L²(p0)}), since b,b',x₂b bounded compact. Gaussian Poincaré for zero mean u reduces this to C'/k ||∇u||. Therefore ∫p0|∇w|²=O(k^-2). Meanwhile variance term factors:

∫ p0(v_k²−E v_k²) 4x_1²
=4 E[(X_1²−1)a(X_1)²] E[b(X_2)² sin²(kX_2)] E[h(Z)²].

The first factor is strictly positive since a supported x_1>2; the second tends to E b²/2>0 by Riemann-Lebesgue; third positive. Thus for sufficiently large finite integer k, (S/2)''(0)<0. This is a strict nonconvexity witness along a compact smooth line of allowed log-potentials, in each d>=2, even standard Gaussian target and one elementary polynomial observable. No numerical approximation needed. On T^d negative example already follows from source 1D circle counterexample (appendix C Remark56) lifted by product with uniform independent unused coordinates; solutions and normalization unchanged. Alternatively take uniform target, psi(x)=sin x_1, f=sin x_1, a supported where cos²x_1>1/2, v_k=a(x_1)sin(k x_2); Fourier integration by parts gives same O(1/k) bound and strict Hessian negativity. Thus real-line convexity source prior is dimension-special, while normalized density convexity holds globally as above.

## 7. Exact scope and prior

The transport optimization mechanism is explicitly prior-derived from compliance/mass optimization; no first claim there. Source-specific new argument is admissible biased-Langevin recovery of every singular optimal density on R^d and T^d and weighted-observable joint objective, plus sharp obstruction to multidimensional log-potential convexity. Does not claim explicit elementary formula for arbitrary continuum transport field (solving a convex flux problem is still necessary), optimal finite-step discretizations, arbitrary nonreversible/diffusion-matrix optimization, or actual numerical speedup. The known CLT is taken from source Lemma11, with its a.e. deterministic initialization; no new CLT claim.
