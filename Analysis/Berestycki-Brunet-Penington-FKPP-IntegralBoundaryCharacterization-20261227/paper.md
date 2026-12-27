# Candidate: the Brunet–Derrida integral relation determines the Fisher–KPP free boundary

Research candidate, 2026-12-27, for independent mathematical and priority review. AI-assisted; no publication, priority, experimental or hardware claim.

## 1. Primary question, scope and prior

J. Berestycki, É. Brunet and S. Penington, Global existence for a free boundary problem of Fisher-KPP type, Nonlinearity 32 (2019) 3912–3939, DOI 10.1088/1361-6544/ab25af, arXiv:1805.03702v2, https://arxiv.org/pdf/1805.03702, printed p.5, §2 Eq.(2.2) (published Eq.(2.3), p.3917) asks whether the integral relation for the step initial datum determines the boundary. Their Brownian normalization is diffusivity sqrt(2), hence heat generator Δ. The equation is
  ∫₀∞ exp[−ε²s+(1−ε)(μ(s)−2s)] ds = 1   (ε>0).
Equivalently, r=1−ε ranges over r<1 and
  ∫₀∞ exp[r μ(s)−(1+r²)s] ds = 1.                         (BD)
The source Theorem 1.1 proves existence and uniqueness of the *PDE* free boundary, not the sufficiency of the scalar identity. Source PDE:
  U_t=U_xx+U in x>μ(t), U(x,t)=1 in x≤μ(t), U_x(μ(t),t)=0,
  U(.,0)=v, v nonincreasing from 1 to 0. Classical solution means finite continuous μ on t>0, U∈[0,1], C^{2,1} inside and continuous globally for t>0, local L¹ convergence at t=0; theorem additionally proves μ(t)→initial edge when finite, global continuous U_x, and comparison in initial data.

Current same-author work Berestycki–Penington–Tough arXiv:2511.23457, https://arxiv.org/html/2511.23457, Theorem 1.9 and §3, rigorously proves the more general forward identity (diffusion coefficient 1/2 rather than 1) and obtains sharp front convergence/asymptotics. Their Theorem 1.11 also recovers the initial law from a shared actual free boundary, the reverse direction of this question. Both results are mandatory credit; the present theorem concerns inverse sufficiency, not first proof of the magical relation or first solution of the PDE. On direct examination its Theorem 1.9 assumes the actual PDE solution, and the nearby text/proof does not assert inverse characterization from the identity alone. Prior inverse first-passage existence and uniqueness: Ekström–Janson, The inverse first-passage problem and optimal stopping, Ann. Appl. Probab. 26 (2016) 3154–3177, https://www2.math.uu.se/~svantejs/papers/sj303-published-AAP1172.pdf, §9 Eq.(42) establishes uniqueness for a nonlinear Volterra equation of the boundary; this is not the scalar exponential identity. Christensen–Fischer–Hallmann, arXiv:2303.05450, DOI 10.1016/j.spl.2023.109912, https://arxiv.org/html/2303.05450, Theorem 1 addresses a *known* boundary and recovery of the unknown first-passage density from its Fredholm identity, with different regularity hypotheses (finite slope at 0). Neither is claimed as an original existence or PDE uniqueness mechanism here. The positive theorem below uses heat resolvent inversion in a fixed exterior halfline.

Exact repo search 1805.03702 on current main returned citations only in general rank BBM (Groisman–Soprano-Loto) manuscripts, not this question. Primary author page https://www.phys.ens.fr/~ebrunet/ identifies source and earlier Brunet–Derrida work. Ordinary indexed searches combining these authors, exact equation, Fredholm, characterization and inverse first passage yielded above prior, not exact inverse theorem. Specialized registries not yet directly cleared: priority provisional. No claim that every conceivable continuous solution of (BD) is unique without a lower growth condition.

## 2. Main theorem (including general initial law)

Let ν be any probability measure on R with finite lower support edge x₀=inf supp ν, and let b:[0,∞)→R be continuous with b(0)=x₀. Assume a one-sided affine lower bound, b(t)≥−C−At for all t≥0, with C,A finite. Suppose for every sufficiently large c>0,
  ∫₀∞ exp[−(1+c²)t−cb(t)]dt = ∫ exp(−cy)ν(dy).             (I)
Then b is exactly the unique classical free boundary of the BBP PDE with initial survival function v(x)=ν((x,∞)) (an arbitrary convention at atoms is immaterial for local L¹ convergence). In particular, for ν=δ₀, the source relation (BD) determines the actual free boundary in this natural class; only sufficiently large negative r are needed, not the full range r<1.

Conversely, the BBP solution for this initial law satisfies (I), is continuous at zero with value x₀ and has an affine lower bound; hence the characterization is an if-and-only-if in the stated class. This includes all candidates with usual finite-speed or sublinear negative growth; no a priori upper growth, monotonicity, Lipschitz, differentiability, or front asymptotic assumption is imposed. In particular the step-initial actual boundary need not be monotone, as source notes.

## 3. Heat potential and exact inverse identity

Write p_t(x)=(4πt)^(−1/2) exp(−x²/(4t)), t>0. For any continuous candidate b as in the theorem, define
  z(t,x)=∫ p_t(x−y)ν(dy) − ∫₀ᵗ e^(−s)p_{t−s}(x−b(s))ds.   (1)
The first term is a density from the initial law and the second is a continuous single-layer heat potential. For every t>0,
  ∥z(t,.)∥₁≤2,
  ∫ z(t,x)dx=e^(−t),
  z(t,x)≥−√(t/π).
The last estimate follows since the Gaussian maximum is 1/√(4π(t−s)) and e^(−s)≤1. The potential is jointly continuous for t>0: on t in a compact interval away from zero, discard the last time window of width η with uniform O(√η) bound; for the remainder use ordinary dominated convergence. The first term is continuous and spatially smooth. In distributions on R×(0,∞),
  z_t−z_xx = −e^(−t)δ_{b(t)},                              (2)
by Duhamel, with initial ν in weak measure sense. On each open side of the continuous graph the solution is smooth and solves the homogeneous heat equation.

Choose a≥max(A,0), so B(t)=b(t)+at is bounded below. Shift coordinates X=x+at and define Z(t,X)=z(t,X−at). Its kernel is p_t(X−y−at); the shifted source path is B(s). Thus
  Z(t,X)=∫p_t(X−y−at)ν(dy)
         −∫₀ᵗ e^(−s)p_{t−s}(X−B(s)−a(t−s))ds.
The generator is ∂²_X−a∂_X. Fix X<min(x₀, inf_{s≥0}B(s)); this halfline is nonempty. For λ>0 its resolvent kernel is
  R_λ(w)=∫₀∞e^(−λt)p_t(w−at)dt
        = [1/(2√(λ+a²/4))] exp(aw/2−√(λ+a²/4)|w|).
One may derive it by expanding (w−at)²/(4t), evaluating the elementary Gaussian resolvent ∫₀∞e^(−κt)p_t(w)dt=(2√κ)^(−1)e^(−√κ|w|), or solving the decaying ODE resolvent and derivative jump.
For w<0 put c=a/2+√(λ+a²/4), so c>a and λ=c²−ac. Then R_λ(w)=e^(cw)/(2c−a).

Both heat-potential terms have finite time-Laplace transforms at each X: each nonnegative term is bounded by t^(−1/2)/√(4π) and √(t/π) respectively. Tonelli and the above pointwise kernel yield
  ∫₀∞e^(−λt) Z(t,X)dt
   = e^(cX)/(2c−a) [ ∫e^(−cy)ν(dy) − ∫₀∞e^(−(λ+1)s−cB(s))ds ]
   = e^(cX)/(2c−a) [ ∫e^(−cy)ν(dy) − ∫₀∞e^(−(1+c²)s−cb(s))ds ]
   = 0.
Here λ→∞ iff c→∞; the assumed identity on a whole real tail suffices. The classical uniqueness theorem for Laplace transforms implies Z(t,X)=0 for all t>0 (pointwise by continuity): for example exponentially tilt by λ₀ large enough to form a finite signed measure, use vanishing moments against e^(−nt) and density of polynomials on [0,1] under x=e^(−t). Therefore for each t>0, z(t,x)=0 on a nonempty left halfline contained in (−∞,b(t)).

## 4. Extension of zero through the moving left region

For any fixed t>0, the map x→z(t,x) is real analytic on each open interval to the left or right of b(t). Here this local analyticity can be verified directly, without a general moving-boundary analyticity theorem. For a point x₁≠b(t), choose a complex disc of radius less than |x₁−b(t)|/8. By path continuity, for s in [t−η,t] the real parts of complex points in the disc remain a uniformly positive distance from b(s), greater than twice the imaginary parts. Thus the absolute value of the analytically continued Gaussian p_{t−s}(ζ−b(s)) is bounded by C(t−s)^(−1/2) exp(−κ/(t−s)), uniformly in the disc. For s≤t−η, the Gaussian has a uniform integrable bound on this compact disc; for the initial law term the same statement follows directly from t fixed and ν finite since its modulus is at most e^(Im ζ)²/(4t)/√(4πt). The two parameter integrals are holomorphic on the disc by uniform convergence or Morera. Consequently the real-analytic identity theorem on the connected interval (−∞,b(t)) extends the zero from the fixed shifted halfline all the way to this interval. By continuity z(t,b(t))=0.

This step is essential: direct inversion at moving spatial arguments would not be a valid single Laplace transform. The affine lower bound is used exactly to create a single fixed exterior halfline in the shifted coordinates.

## 5. Positivity and PDE reconstruction

On the right open spacetime region D={(t,x): t>0,x>b(t)}, z solves z_t=z_xx and is continuous at its lateral boundary, equal to zero there. Its negative part at times t↓0 is uniformly at most √(t/π) by (1). Fix 0<ε<T. Apply the parabolic minimum principle on D intersect {ε<t≤T, x<R}, with R>max_{[ε,T]}b. On the left moving graph the values vanish, on initial slice z≥−√(ε/π). On the right at R the negative potential tends to zero uniformly in t∈[ε,T] as R→∞: b is bounded on [0,T], and sup_{0<u≤T}p_u(R−b(s))→0. For example, for R−max b≥√(2T), p_u(R−b) is increasing in u≤T, giving a Gaussian uniform bound. Thus z≥−√(ε/π) upon R→∞. The ordinary minimum principle does not require differentiability of the graph: a negative minimum of z+η(t−ε) strictly below all parabolic boundary values would be an interior spatial minimum at a time after ε, contradiction to (∂t−∂xx)(z+η(t−ε))=η>0 (one-sided derivative at t=T sufficient). Let ε↓0. Hence z≥0 in D and by §4 everywhere.

Set
  U(t,x)=e^t ∫_x∞ z(t,y)dy.
It belongs to [0,1] since z is nonnegative and has mass e^(−t). It equals 1 left of b(t), and U_x=−e^t z is jointly continuous and zero at b(t). The PDE on the right can be seen without differentiating an improper integral at infinity: define W(t,x)=∫_{−∞}^x z(t,y)dy directly from (1). Integrating the two Gaussian terms gives Gaussian CDF kernels, and distributionally
  W_t−W_xx=−e^(−t)1_{x>b(t)}.
For completeness this follows directly by Duhamel for the Gaussian CDF step source, which is bounded; convolution of the step functions with p_{t−s} is precisely the Gaussian CDF centered at b(s). Hence U=1−e^t W solves in distributions
  U_t−U_xx=U−1+1_{x>b(t)},
and on the open right side this becomes U_t=U_xx+U. Interior parabolic regularity (or local heat-potential differentiation away from the graph) makes U classical there. U is jointly continuous at positive times by bounded-source CDF representation, and its initial condition is the survival function v in local L¹, since the source CDF integral has magnitude ≤t and the initial heat CDF converges at all continuity points. Thus (U,b) is a classical BBP solution in exactly their Theorem 1.1 sense. Uniqueness in that theorem forces b to be the true boundary. In particular no independent regularity or monotonicity assumption on b beyond continuity has entered positivity or reconstruction.

## 6. Necessity and growth of the actual boundary

Let (U,μ) be the actual BBP solution with initial survival v as above. The source Theorem 1.1 and Proposition 1.3 yield μ continuous at zero with μ(0)=x₀ and monotone comparison in the initial profile. The same solution restarted at any time s is the unique evolution from U(s,.), hence defines an order-preserving, translation-equivariant semigroup. Let m(t) be the boundary for the initial step at zero. Then the initial law v dominates the step at x₀ (pointwise except at atoms immaterial). Since U_step(s,x)=1 for x≤m(s) and nonnegative elsewhere, its restart dominates the step at m(s). It follows that m(s+t)≥m(s)+m(t) for s,t≥0. In particular m(n+r)≥n m(1)+min_{0≤r≤1}m(r) for integer n≥0, establishing an affine lower bound since m is continuous and finite on [0,1]. Comparison gives μ(t)≥x₀+m(t), so μ indeed belongs to the theorem's growth class.

Necessity of (I) follows from the source Lemma 2.3 Eq.(2.1), or in the general initial-law case directly from Berestycki–Penington–Tough 2511.23457 Theorem 1.9 with their spatial scaling x_source=x/√2. Their integral formula for the initial survival, after multiplying by r and integrating by parts in the Stieltjes sense, gives ∫e^{r y}ν(dy) on the right. For r=−c<0 all terms finite as lower edge is finite. Their r must be scaled consistently (r_new=√2 r), giving 1+r² in exponent here. The initial atom at x₀ is automatically included in the Stieltjes Laplace transform; explicitly ∫e^(−cy)ν(dy)=e^(−cx₀)−c∫_{x₀}∞v(x)e^(−cx)dx. Thus (I) holds for all c>0, stronger than needed.

## 7. Scope and implications

The actual source Eq.(2.2) is a nonlinear Fredholm identity for an unknown moving boundary. The result establishes its sufficiency, with a constructive analytic inverse argument, in a class containing the true solution and all standard finite-speed front candidates. General bounded-below initial laws also work, and an arbitrary upper front behavior is allowed. It is not a stable numerical inversion theorem. It does not exclude exotic continuous paths with superlinearly negative excursions (no linear lower envelope); the identity is still meaningful for some such functions if depths have very short durations. Therefore the source's unqualified wording must not be inflated into uniqueness among all measurable functions or all continuous growth-free paths. In fact changes on a null set are invisible to the scalar identity, which is why continuity is natural. Novelty claims remain conditional on current direct prior and independent audit. No external contact or publication.

