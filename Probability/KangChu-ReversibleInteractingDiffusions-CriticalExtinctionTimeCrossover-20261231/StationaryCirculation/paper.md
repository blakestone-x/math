# Stationary circulation leaves the leading critical extinction-time law unchanged

Companion to the reversible boundary-layer theorem in this packet. Primary sources: Kang–Chu arXiv:2612.47701v1 Eq. (1), (5), (8), SM (S20)–(S22); Capitán–Megías–Sardón arXiv:2611.15632v1, whose title explicitly distinguishes interactions invisible at stationarity and visible in time; and the repository's December 29 exact stationary classification of the radial demographic Lotka–Volterra Gibbs family. Here the stationary current can be nonzero, yet the leading asymptotic rate of first rare threshold loss depends only on the common stationary density and the diagonal demographic diffusion coefficients. This is a new dynamical statement within the specified family, not a claim of a new Gibbs construction.

## 1. Scope and statement

Use the notation π_a, c_i, J, ε_i, I_i, κ_i(a), r_k, τ_k of the companion *Exact critical extinction-time crossover for interacting reversible immigration diffusions*. In either of the following two situations replace the reversible generator by

  L_a^nr=L_a+b_a·∇.

(a) On the reflected box with the same hypotheses as the reversible theorem, b_a is continuously differentiable on the closed box, div(π_a b_a)=0 in the interior, b_{a,i}=0 on x_i=1, and |b_{a,i}(x)|≤C x_i with C uniform in k. (The vector fields may depend on k.) Interpret the generator as the reflecting weighted diffusion realization, with the same killing at target thresholds as the baseline. Every a_i*>0 is allowed for non-targets; every a_i*≥1 for targets, including approaches from below.

(b) On the orthant assume all a_i(k)>1 and all a_i*≥1. The potential is V(x)=βS+q S²/2, S=Σw_i x_i, β,w_i>0 fixed, q≥0 fixed, and the noises c_i>0 fixed. Let b_{a,i}(x)=x_i[u_i+(Bx)_i], with matrices and vectors uniformly bounded in k, satisfying the exact stationary-classification constraints

  D B+B^T D=0, D=diag(w_i),
  q>0: u=0, a^T B=0;
  q=0: u=−Bm, m_i=a_i/(β w_i).

The December 29 manuscript establishes the corresponding conservative interior diffusion and its exact invariant law for each k (α_i=a_i(k)>1). For q>0 the potential meets the reversible orthant theorem, with Q=q w w^T strictly positive entries; q=0 gives independent gamma weights and a uniform product Poincaré estimate, gap at least min_i c_i β w_i by the classical gamma/Laguerre inequality.

Then for stationary initial law, also conditioned to start above thresholds if desired,

  r_k τ_k ⇒ Exp(1),     E[(r_k τ_k)^m] → m!   (m=1,2,...).

In particular the leading lifetime remains independent of stationary circulation b_a, including the actual nonsymmetric competitive LV subclass of the December 29 theorem. No assertion of exact finite-threshold equality of survival laws is made. No claim that all nonreversible diffusion drifts preserve the same leading rate is made.

## 2. Quantitative cutoff and small advection

Write E=E_a, π=π_a and U=U_k. Let λ be the reversible killed spectral bottom, λ∼r_k by the companion theorem. Let f_k be the product cutoff used in its upper bound, normalized in L²(π), with δ=δ_k↓0 slowly enough that E(f_k)∼r_k and f_k→1 in L²(π). The diagonal choice is justified by the fixed-δ estimates: select δ from a sequence δ_l↓0 and increase l by one only once all estimates in sections 4–5 of the companion hold to tolerance 1/l and all ε_i<δ_l. We use r=r_k and f=f_k below.

For fixed δ, the derivative of an unnormalized cutoff factor is I_i(δ)^(-1)x_i^(−a_i) on (ε_i,δ), zero otherwise. All other factors lie in [0,1], and normalization tends to one. On the box the bound |b_i|≤C x_i yields

  ||b_i ∂_i f||²_π ≤ C' I_i(δ)^(-2) ∫_{ε_i}^δ x_i^(1−a_i) dx_i.

Indeed the coefficient of the marginal x_i^(a_i−1) is uniformly bounded. The same inequality holds for the orthant case since |b_i|≤C x_i(1+Σ x_j), and the marginal integral of (1+Σx_j)^2 exp(−V(x))∏_{j≠i}x_j^(a_j−1) is uniformly bounded on 0≤x_i≤1 by the exponential radial tail and bounded positive a_j. For each fixed δ the ratio of ∫_{ε_i}^δ x^(1−a_i) dx to I_i(δ) tends to zero: for 0<h<δ the piece below h is at most h I_i(δ) and the piece on [h,δ] is uniformly bounded while I_i(δ)→∞. First k→∞ then h↓0 proves the ratio assertion. Thus each ||b_i∂_i f||²=o(1/I_i), and summing a fixed finite number gives

  ||b_a·∇ f||_π=o(√r).

The diagonal choice of δ_k can enforce this estimate simultaneously with the energy and normalization estimates.

Let u be the normalized reversible principal eigenfunction with positive mean, so u→1 in L²(π) and λ∼r. Since f→1 in L², 〈f,u〉→1, and the eigenfunction identity gives

  E(f−u)=E(f)+λ−2λ〈f,u〉=o(r).

The following estimate follows for every form-domain z perpendicular to f in L²(π). Write z mean as 〈z,1−f〉, hence |mean(z)|≤||1−f|| ||z|| and the uniform baseline Poincaré inequality gives E(z)≥(G/2)||z||² for large k. Consequently

  |E(f,z)| ≤ √E(f−u)√E(z)+λ|〈u−f,z〉| = o(√r)√E(z).

Moreover |〈b_a·∇ f,z〉|≤o(√r)||z||≤o(√r)√E(z). Both error coefficients are deterministic functions of k, tending to zero after division by √r, and are independent of z.

## 3. Compact-box semigroup and skew cancellation

On the box the form perturbation S(g,h)=∫(b_a·∇g)h dπ is bounded in the gradient-plus-L² form norm by C_a √E(g)||h||, since |b_i|²/(c_i x_i) is bounded. In fact the bound is uniform in k. It is skew on the reflecting smooth core: integrate div(π b_a)=0 over the box truncated away from lower faces; the flux at x_i=1 is zero, and at x_i=δ the flux is O(δ^a_i) times integrable weights in the remaining coordinates. Taking δ↓0 makes these terms vanish. Extension by continuity proves S(g,h)=−S(h,g) throughout the form domain, including the killed subdomain with zero traces.

The closed coercive sector form E(g,h)−S(g,h) gives the reflecting diffusion semigroup and its killed version on U. Equivalently this is the usual nonsymmetric local Dirichlet form construction; the constant is conservative, invariant by skewness, and the strongly local form gives the continuous reflecting process with the indicated interior generator. On the killed subdomain write v(t)=P_t^U 1_U, extended by zero outside U. The weak evolution has the standard energy identity

  ||v(t)||² + 2∫_0^t E(v(s)) ds = ||1_U||²≤1,

because S(v,v)=0. Also ||v(t)||≤exp(−λ t)||1_U|| by E≥λ||·||². These identities follow first for regular initial data from weak differentiation and then by contraction/approximation for the indicator. The survival probability is 〈1_U,v(t)〉. No self-adjointness of this semigroup is asserted.

## 4. Orthant: justify the same weak estimates without an unbounded sector assumption

For case (b), use the conservative interior realization already established in the December 29 theorem. For fixed k exhaust U by bounded rectangles U_R with all coordinates less than R, all non-target coordinates greater than 1/R, and targeted coordinates greater than ε_i; take R sufficiently large. On each rectangle coefficients are smooth and uniformly elliptic, and b bounded. Kill on its entire boundary. Integration by parts has no boundary terms for zero-trace test functions, so the same sector form, skew cancellation, contraction and energy identities as in section 3 hold for v_R(t)=P_t^{U_R}1_{U_R}. Every form-domain function is extended by zero to U. The reversible baseline Rayleigh lower bound λ applies to these extensions; the contraction estimate follows with the same λ.

For the weak test f, which need not vanish at the artificial faces, use f_R=f times smooth cutoffs at x_i near 1/R for non-target coordinates and at all upper faces, normalized afterward in L²(π). Choose each lower multiplier zero on [0,2/R], one above 3/R, derivative O(R); upper multiplier one below R/2 and zero above 3R/4, derivative O(1/R). These can be chosen with gradient support inside U_R. For fixed k, f_R→f in L² and gradient energy as R→∞. At a non-target low face the extra energy is O(R²∫_{2/R}^{3/R} x_i^a_i dx_i)=O(R^(1−a_i)), which vanishes since a_i>1; all remaining variables have uniformly integrable radial tails. At upper faces exponential tails dominate every polynomial; the target cutoff is already zero on the killed face ε_i, where ordinary Sobolev zero trace suffices. The added advection derivative terms tend to zero in L²: at a non-target low face |b_i ∂_i multiplier|²≤C_k (1+Σ x_j)^2 on that layer, with its π mass vanishing, and the upper terms are again controlled by radial tails. By dominated convergence on fixed k for the original f-derivative, this gives ||b·∇(f_R−f)||₂→0. Thus all estimates of section 2 with f_R instead of f can be used in the limit R→∞ at each fixed k, with arbitrarily small additional error. More explicitly, for z⊥f_R, E(z)≥(G/2)||z||² once k and then R are large; combining E(f_R−u)→E(f−u) and ||b·∇f_R||→||b·∇f|| gives the same error bounds with coefficients converging to those for f. This argument avoids any claim that polynomial circulation defines a globally bounded sector form in the unbounded domain.

As R→∞ for fixed k and t, the killed survival from π on U_R increases to the killed survival on U. Indeed almost every path starting from π in the interior is continuous, nonexplosive and avoids zero for all finite times; before time t on the event τ_k>t it has finite coordinate maximum and positive non-target minima (and positive margin at the target thresholds), and hence remains in U_R for all sufficiently large R. Thus testing estimates on U_R and taking R→∞ is sufficient. The uniform contraction bound also passes to survival in this limit.

## 5. Projecting onto the cutoff: exact scaled survival limit

We prove the estimate on the box directly with f, or on a bounded orthant exhaustion with f_R, denoting the normalized test by F, its energy by e, and the killed evolution by v. In the orthant all limits in R are taken first at fixed k. Put

  a(t)=〈v(t),F〉,    z(t)=v(t)−a(t)F.

Then z⊥F, |a(t)|≤1, and testing the weak evolution against F gives in the sense of locally integrable time derivatives

  a'(t)=−e a(t) + d(t),
  |d(t)|≤η_k √r √E(z(t)),

where η_k→0 on the box, and on the orthant the error coefficient can be taken to have limsup as R→∞ no larger than such an η_k. The identity uses S(F,F)=0 and the skew relation S(z,F)=−〈b·∇F,z〉; the estimates of sections 2 and 4 bound the gradient and skew terms. Since ||v||≤1 and energy is quadratic,

  ∫_0^T E(z(s)) ds ≤ 2∫_0^T E(v(s))ds + 2e∫_0^T |a(s)|²ds ≤ 1+2eT.

Variation of constants and Cauchy–Schwarz therefore give

  |a(T)−e^(−eT)a(0)| ≤ η_k √(rT) √(1+2eT).

For the orthant use the corresponding exhausted coefficient and take R→∞ in this inequality, with the limiting e=E(f). Choose T=t/r for fixed t≥0. Then e/r→1, and a(0)=〈1_U,F〉→1 (or after exhausting, the same). The right-hand side tends to zero. The survival differs from a(T) by at most ||1_U−F||₂ ||v(T)||₂, which tends to zero since f→1 in L² and π(U)→1; the exhausted case additionally uses ||1_{U_R}−1_U||₂→0 and f_R→f. We obtain P(τ_k>t/r)→exp(−t).

For all t>0 the contraction estimates show P(τ_k>t/r)≤π(U) exp(−λ t/r)≤exp(−t/2) for large k, and λ/r→1 is the reversible theorem. Integration of the survival bound gives all fixed integer moments, exactly as in the reversible case. Conditioning on initial survival divides by π(U)→1. This proves both claims.

## 6. Explicit genuinely nonsymmetric examples and attribution

Take n=3, w_i=1, c_i=c_0, equal a_i(k)>1 with a_i(k)→1, and q>0. Let

  B=b [[0,1,−1], [−1,0,1], [1,−1,0]],    b≠0.

This belongs to the prior stationary classification and yields nonzero circulation. The interaction matrix entries are −c_0q+B_ij, hence all competition is strict if |b|<c_0 q. The leading extinction rate for arbitrary differing target ε_i nevertheless equals that for b=0, using the same κ_i. A skew parameter can change finite-time behavior without changing this particular leading critical first-loss statistic. No assertion is made about later extinctions after changing the model or fixed-threshold survival equality.

A genuinely nonsymmetric box example for n=2 can be constructed by a smooth stream function ψ(x)=x_1^a_1 x_2^a_2(1−x_1)^2(1−x_2)^2 multiplied by exp(−V(x)). Define π b=(∂_2ψ,−∂_1ψ); although ψ's derivatives can be singular at zero for a<1, the resulting b after cancellation of π is smooth for smooth V and obeys |b_i|≤C x_i and upper tangency. Such currents therefore work on either side of the critical point. This is merely the classical divergence-free-current construction.

Primary stationary antecedent: the repository's [Capitán–Megías–Sardón exact nonsymmetric demographic Gibbs classification](https://github.com/blakestone-x/math/tree/5262ca9269904f0508d755bcb541b4c500c52fc8/Mathematical-Physics/Capitan-Megias-Sardon-Demographic-Lotka-Volterra-Nonsymmetric-Gibbs-Exact-Stationary-Classification-20261229), citing their arXiv:2611.15632v1 Remark 5.5. Nonsymmetric local sector form and skew cancellation are standard, as are the reversible rare-event principles credited in the companion. The distinct scope is the asymptotic invisibility of bounded demographic circulation at shrinking critical absorbing coordinate faces, with the explicit coupled rate and all-moment law from the companion.
