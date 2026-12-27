# Reflecting confinement never removes both occupation-time endpoint singularities at a finite time

Internally audited correction of literal source shape assertion, not a denial of central equilibration. 

## 1. Source, exact scope, prior

Sascha Kaldasch and Andreas Engel, *Stiffness of random walks with reflecting boundary conditions*, Phys. Rev. E105 (2022) 034132, DOI10.1103/PhysRevE.105.034132, https://arxiv.org/abs/2109.14374 (latest v3), full text https://arxiv.org/pdf/2109.14374. Source studies standard variance-one reflected Brownian motion on [−1,1] starting 0, positive occupation fraction S_T. Its §VII p5 indexed lines537–539 describes a bimodal-to-unimodal transition between T=2.5 and4; §VIII conclusion lines555–561 expressly says sufficiently large T has unimodal distribution with maximum at S=1/2. Final published abstract https://pubmed.ncbi.nlm.nih.gov/35428115/ also states unimodal shape before long-time delta. This statement is literally false at every finite T for exact continuum law, even as central Gaussian approximation is correct. Source §VII lines520–525 uses 128 Fourier modes and Gaussian smoothing width0.01, in addition to two leading tilted eigenvalues; finite resolution naturally misses a very small boundary singularity. We do not criticize the stated numerical agreement or weak delta limit.

General occupation double-resolvent methods classical Kac 1949, Feller, and Paavo Salminen–David Stenlund, *On occupation times of one-dimensional diffusions*, JTP34 (2021), 975–1011, arXiv1911.10839 https://arxiv.org/abs/1911.10839, DOI10.1007/s10959-020-00993-3 (Green-kernel general transform and prior fundamental-solution derivative identities). Related Salminen–Stenlund diffusion-spider occupation moments arXiv2411.09976 (2025) likewise prior framework. We do not claim novelty of Feynman–Kac resolvent ODE or general occupation transform. Explicit new candidate is the all-finite-time endpoint CDF coefficient and resulting impossibility of literal unimodality, with asymmetric reflecting intervals and simultaneous acknowledgement of correct central Gaussian regime. Current direct author and title searches, endpoint occupation asymptotic terms, indexed WRS/AI Proof Watch/Left to Solve/certXiv/Hexagon, and live math repo source ID returned no matching exact result. This is provisional priority only.

## 2. The theorem, including unequal wall distances

Let X standard Brownian motion reflected at −a and b, a,b>0, starting at0, generator (1/2)d²/dx² with Neumann endpoints. Put A_T=∫_0^T 1_{X_t>0}dt, S_T=A_T/T. For every fixed T>0,

    P(A_T≤u) ~ [2√2/(a√π)] Σ_{k=0}^∞ exp[−π²(k+1/2)² T/(2a²)] ·√u,
    P(T−A_T≤u) ~ [2√2/(b√π)] Σ_{k=0}^∞ exp[−π²(k+1/2)² T/(2b²)] ·√u, (1)

as u↓0. Multiplying constants by √T gives corresponding fraction endpoint coefficient as S_T↓0 or 1−S_T↓0. Both positive finite. These are cumulative laws, not an assertion of pointwise density asymptotic by differentiating a CDF.

For a symmetric interval a=b=1, define c_T=(2√(2T)/√π)Σ_{k≥0}exp[−π²(k+1/2)²T/2]. Then

    P(S_T≤v)~c_T√v,  P(S_T≥1−v)~c_T√v,                         (2)

and c_T~(2√(2T)/√π)e^(−π²T/8) as T→∞, while c_T→2/π as T↓0 (matching arcsine endpoint). Therefore the endpoint average probability per unit length diverges on both sides at EVERY finite T. It rules out a unimodal distribution in the ordinary density/CDF sense, regardless of where its mode is alleged. If a mode lies at an interior point, unimodality forces locally nondecreasing density before it and nonincreasing after, giving bounded left endpoint average and bounded right endpoint average. If mode lies at an endpoint, the opposite endpoint average is bounded. Formal CDF argument in §5 makes no need to assert density regularity.

At the same time central convergence holds exactly:

    √T (S_T−b/(a+b)) ⇒ N(0, 4a²b²/[3(a+b)²]).                 (3)

For a=b=1, central fluctuation variance constant1/3. Thus no clash with long-time weak delta limit or a dominant central bump at experimentally accessible resolution. Limits v↓0 and T→∞ are not interchangeable; (2) is fixed T followed by v↓0, then coefficient asymptotic. No all-joint-scales claim.

## 3. Exact resolvent formula

For s>0, λ≥0 let

    R(s,λ)=∫_0^∞ e^-sT E_0 exp(−λ A_T)dT.

Set m_l(z)=√(2z) tanh(l√(2z)) for l>0,z>0. Feynman–Kac applied to bounded step killing λ1_{x>0} gives U(x)=∫ e^-sT E_x e^-λ A_T dT as the resolvent solution

    (s+λ1_{x>0})U(x)−(1/2)U''(x)=1,
    U'(-a)=U'(b)=0,

continuous with continuous first derivative at0. This follows also directly by Itô formula for a bounded C¹ piecewise C² solution (no derivative jump local-time term), then integration with exponential discount. On left and right,

    U(x)=1/s+[U(0)−1/s] cosh(√(2s)(x+a))/cosh(a√(2s)), x≤0;
    U(x)=1/(s+λ)+[U(0)−1/(s+λ)]
            cosh(√(2(s+λ))(b−x))/cosh(b√(2(s+λ))), x≥0.

Matching derivatives at0 yields exactly

    R(s,λ) =
      [m_a(s)/s + m_b(s+λ)/(s+λ)] /
      [m_a(s) + m_b(s+λ)].                                     (4)

At λ=0 equals1/s as required, and as both wall distances→∞ recovers 1/√(s(s+λ)) (ordinary Brownian occupation double transform). Equation4 is a direct special-case derivation of prior general resolvent methodology, not claimed as a new identity class.

For every fixed s>0, since m_b(s+λ)~√(2λ), multiply by √λ and take λ→∞:

    √λ R(s,λ) → m_a(s)/(√2 s).                                 (5)

Notably the leading left-occupation-small constant depends only on the negative-side interval, not b (the penalized positive-side width). Both wall distances strictly positive fixed.

## 4. Pointwise-in-time Laplace asymptotic, then Tauberian endpoint

We identify inverse time transform of (5) via Brownian survival on [0,a] absorbing at0, reflecting at a. Let H(T,x)=P_x(τ_0>T) in this killed-reflected process. Its eigenbasis sin(k_j x), k_j=(j+1/2)π/a, with generator eigenvalue −k_j²/2, gives

    H(T,x) = (2/a) Σ_{j≥0} [sin(k_j x)/k_j] e^(−k_j²T/2),
    ∂_x H(T,0+) = (2/a) Σ_{j≥0} e^(−k_j²T/2).                 (6)

Both series and derivative converge uniformly in x for fixed T>0, locally uniformly in T bounded away from0; initial function1 expansion in L², heat semigroup establishes formula. Direct Laplace first passage formula E_x[e^-sτ_0]=cosh(√(2s)(a−x))/cosh(a√(2s)) follows by solving the homogeneous ODE with value1 at0 and Neumann at a. Therefore ∫_0^∞ e^-sT H(T,x)dT=[1−E_x e^-sτ_0]/s. The derivative at0 has transform m_a(s)/s, justified either by dominated series termwise (∫ e^−(s+k²/2)T finite sum) and |sin(kx)|/x≤k, or direct dominated convergence. Hence (5) is the Laplace transform in T of

    g_a(T)=(1/√2)∂_x H(T,0+)=(√2/a)Σ_{j≥0} e^(−k_j²T/2).

This function is positive, continuous and decreasing on (0,∞), O(T^-1/2) near0, integrable against every e^-sT. We must not simply invert a limit pointwise: prove it using monotonicity. Define f_λ(T)=√λ E_0 e^-λ A_T, nonnegative decreasing in T because A_T is nondecreasing pathwise. Its Laplace transforms converge for every s>0 by (5). Fix s_0>0. Finite measures e^-s_0 T f_λ(T)dT on [0,∞) have total masses converging to those of e^-s_0T g_a(T)dT and all Laplace transforms at nonnegative arguments converge to that measure. Standard continuity theorem for Laplace transforms of finite positive measures gives weak convergence (can normalize total mass). Thus integrals of f_λ over every compact interval inside (0,∞) converge to integrals of g_a by reweighting e^s_0T, since no limiting atoms at interval endpoints. For fixed T>0 and 0<d<T, decreasing f_λ satisfies

    (1/d)∫_T^(T+d) f_λ(u)du ≤ f_λ(T) ≤ (1/d)∫_(T−d)^T f_λ(u)du.

Take limits and d↓0 using continuity of g_a. This establishes

    E_0 e^-λ A_T ~ g_a(T) λ^-1/2, λ→∞, every fixed T>0.       (7)

No positivity of eigenmode expansion of the original complex-tilted generator was assumed. By Karamata's Laplace–Stieltjes Tauberian theorem (monotone cumulative measure near0), for nonnegative A_T, (7) is equivalent to

    P(A_T≤u) ~ g_a(T) u^(1/2)/Γ(3/2)
             = (2√2/(a√π)) Σ e^(−k_j²T/2) √u.

For clarity, the theorem follows here directly by rescaling measures: μ_u(B)=u^-1/2 P(A_T/u∈B) on [0,∞), whose Laplace transforms converge to g_a(T) s^-1/2. Tilt by e^-x to finite measures as before; limit has density g_a(T) x^-1/2/√π and no atoms. Removing tilt on [0,1] gives exact cumulative coefficient 2g_a(T)/√π. This is also a self-contained derivation of needed Tauberian step using standard Laplace continuity. In particular no atom at0. Reflection x↦−x exchanges a,b and A_T↔T−A_T (occupation of point0 is zero almost surely by occupation time formula); gives other endpoint and no atom at T. This proves (1).

For a=b=1, fraction coefficient c_T as stated. Large T leading term j=0 since ratio first correction exp(−π²T) and all higher terms exponentially smaller, while T→0 midpoint Riemann sum √T Σ exp[−π²((j+1/2)√T)²/2]→∫_0^∞exp(−π²y²/2)dy=1/√(2π). Thus c_T→2/π, as expected from unrestricted arcsine.

## 5. Rigorous impossibility of finite-time unimodality

A unimodal probability on [0,1] in usual continuous distribution sense has a distribution function F convex up to some mode m and concave after m (allowing an atom at mode). If m>0, then for a fixed r∈(0,m), convexity and F(0)=0 imply F(v)≤v F(r)/r for 0<v≤r. This contradicts (1) giving F(v)/v→∞. If m=0, F is concave on (0,1), and no atom at1; concavity on a terminal interval implies [1−F(1−v)]≤C v for 0<v≤r with fixed r∈(0,1) (slope over terminal interval ≤ preceding secant slope, or use reflected convex CDF). Contradicts the other endpoint. Similarly m=1 covered by first endpoint. Thus the exact law is not unimodal at any positive finite T, even without asserting existence or continuity of a pointwise density. In the symmetric source the asserted central mode is impossible as a globally unimodal distribution. We do not claim how many interior modes it has, nor infer a pointwise divergent density from the CDF alone.

## 6. Correct central Gaussian regime

Let p=b/(a+b) and q=1−p. Uniform stationary density 1/(a+b). Set f(x)=1_{x>0}−p. Solve the Poisson equation −(1/2)U''=f with Neumann endpoints, U(0)=0; derivative is

    U'(x)=2p(x+a) for x≤0,
    U'(x)=2q(b−x) for x≥0.

Matched at0 because pa=qb, U bounded C¹ piecewise C². Itô formula with reflection, whose boundary terms vanish due to Neumann, gives

    A_T−pT = U(0)−U(X_T)+∫_0^T U'(X_t)dB_t.

The first term bounded. Quadratic variation divided by T converges almost surely to ∫ U'^2 dπ, by ergodicity of irreducible compact reflected Brownian motion (for example Neumann heat semigroup has positive kernel and spectral gap). Exact variance

    (1/(a+b)) [4p² a³/3 +4q² b³/3]
       = 4a²b²/[3(a+b)²].

Continuous martingale CLT (time change or martingale CLT with bounded integrand) gives (3) from deterministic start0. In fact S_T→p almost surely by same ergodic theorem. For symmetric a=b=1, this agrees with source leading Fourier expansion's Gaussian central scaling. Endpoint probability coefficient, however, remains strictly positive for each finite T and decays exponentially with duration. Consequently finite-resolution plots can look unimodal while literal global unimodality fails. This distinction is the corrected statement, not a claim that source central asymptotics or observations are false. No finite cutoff time of interior modality or joint shrinking-window asymptotic asserted.
