# A reflecting sphere can speed Brownian escape from the center of a ball: all-dimensional sharp leading sign and explicit finite counterexample

Two independent mathematical audits passed; direct specialty priority screening found no matching center-start acceleration theorem. D.S. Grebenkov & J.-F. Rupprecht, *The escape problem for mortal walkers*, J Chem Phys146 (2017)084106 DOI10.1063/1.4976522, arXiv1611.08901v1 https://arxiv.org/pdf/1611.08901, p4 Eqs(21),(22) and p11 Appendix B explicitly propose a survival/Laplace lower bound comparing arbitrary mixed-boundary domain starting point to centered absorbing ball of radius distance-to-escape-region. The appendix explicitly says proof conjectural (PDF lines2046–47). Denis S. Grebenkov, *Diffusion toward non-overlapping partially reactive spherical traps: fresh insights onto classic problems*, J Chem Phys152 (2020)244108 DOI10.1063/5.0012719 arXiv2005.13279v1 https://arxiv.org/pdf/2005.13279, p6–7 subsection Presence of reflecting obstacles, repeats conjecture in three-dimensional multi-spherical geometry and supplies numerical examples. Both latest unversioned arXiv abstract pages checked, only v1 each. The counterexample below uses only one smooth fully interior reflecting spherical obstacle, so fits the narrower 2020 setting as well as 2017 general claim. It is not a refutation of the source's particular numerical configurations, bounds not using Eq21, or actual laboratory data.

Prior context: insulating-hole perturbation, multipoles and Dirichlet Green functions are classical in topological sensitivity. I.I. Argatov, *Asymptotic Models for the Topological Sensitivity Versus the Topological Derivative*, The Open Applied Mathematics Journal 2 (2008)20–25 https://benthamopen.com/contents/pdf/TOAMJ/TOAMJ-2-20.pdf, pp21–22 explicitly treats same planar Poisson Dirichlet exterior and Neumann cavity, cites earlier solution asymptotics and develops energy sensitivity. General small-cavity leading expansion is not claimed new; we give a direct elementary comparison proof specialized to centered Brownian escape, exact sign threshold and finite rational negative certificate. Conventional searched exact source IDs/titles, reflecting obstacles cannot speed exit, small insulating hole MFPT, source author names, counterexample, WRS/Diderot/Hexagon/Luminary/AIProofWatch indexed queries found the source and general topological sensitivity priors, not this counterexample; live repo exact source IDs each zero results. Direct specialized registry and broader topological derivative references must be checked independently before claiming novelty.

## 1. Theorem

Let d≥2, D>0, R>0, B_R centered at0. Fix c with r=|c|∈(0,R), and a>0 such that a<min(r,R−r). Let τ_a be first hitting time of outer sphere by Brownian motion with generator DΔ, normal reflection on inner sphere ∂B_a(c), started0 in Ω_a=B_R\overline{B_a(c)}. Let τ_0 be free ball exit and M_a=E_0 τ_a. Then as a↓0 at fixed c,
 for d≥3,
 M_a−M_0 = [a^d/(dD(d−2))] [R^{2−d}−r^{2−d}/(d−1)] + O(a^{2d−1}),
 and for d=2,
 M_a−M_0 = a²/(2D) [1−log(R/r)] + O(a³).
M_0=R²/(2dD). Thus every fixed r<R(d−1)^−1/(d−2) in d≥3, and r<R/e in d2, produces strict acceleration for all sufficiently small a. For r above corresponding threshold the first nonzero order is strict delay. Equality at the leading-order critical radius not classified. This disproves the literal 2017 survival bound (21), its Laplace counterpart (22), and the analogous universal reflecting-sphere interpretation in 2020. At least one t>0 has P(τ_a>t)<P(τ_0>t), and for all sufficiently small positive mortality parameter μ, the Laplace-transformed survival is strictly smaller, equivalently immortal FPT transform E exp(−μτ_a) strictly larger. No claim of ordinary stochastic dominance at every t or ordering for all μ, or arbitrary-shaped holes.

Explicit three-dimensional certificate: R=D=1, c=(1/4,0,0), a=1/16. Then
 M_a≤ 1/6 − a³/3 + 3a⁵ <1/6 .
No numerical solve needed.

## 2. Mixed Poisson problem and elementary barrier

Expected exit time u_a is unique smooth solution −DΔu_a=1 in Ω_a, u_a=0 on outer sphere and ∂νu_a=0 on inner sphere, where ν is outward from Ω_a (toward obstacle center). Both boundaries separated smooth, Dirichlet part nonempty. Standard coercive mixed weak formulation and elliptic regularity yield bounded smooth nonnegative solution; stopped reflected Brownian Itô (normal inward local-time term zero) gives u_a(x)=E_x(t∧τ_a)+E_x[u_a(X_t)1_{τ_a>t}]. Nonnegative implies E_x τ_a≤u_a(x)<∞, hence t→∞ yields equality by boundedness and P(τ_a>t)→0. Free u_0=(R²−|x|²)/(2dD). Difference w=u_a−u_0 harmonic on Ω_a, outer zero. On inner sphere x=c+a e, |e|=1, set ∂_s=e·∇ (radial OUTWARD from hole, inward to domain). Then
 ∂_s u_0=−(c·e+a)/(dD),
 ∂_s w=(c·e+a)/(dD).                              (2.1)
Equivalently ∂ν=−∂_s on inner sphere. This sign is crucial for both monopole and dipole.

We use the following comparison: if h harmonic, zero outer and |∂ν h|≤B a^d on inner sphere, where g_c is positive Dirichlet Green with (unnormalized) singularity |x−c|^{2−d} (or −log|x−c| in d2), and ∂νg_c≥b a^{1−d} for a small (d2 a^−1), then
 |h(x)|≤(B/b)a^{2d−1}g_c(x).                       (2.2)
Indeed ±h−C a^{2d−1}g_c harmonic with zero outer and nonpositive outward Neumann derivative on inner. Multiply weak Green identity by its positive part (zero Dirichlet trace); ∫|∇positive part|²≤0, hence positive part zero by connectedness and Dirichlet condition. No sign theorem from geometry assumed. g_c>0 in Ω_a by harmonic maximum principle away from positive singularity, and is smooth there. Note a^{2d−1}=a³ for d2.

## 3. Kelvin Green function, exact singular derivative, all d≥3

Define c*=R² c/r² (outside B_R), and
 g_c(x)=|x−c|^{2−d}−(R/r)^{d−2}|x−c*|^{2−d}.
This is unnormalized Green: outer |x|=R gives |x−c*|=(R/r)|x−c|, hence boundary value0. For fixed c≠0 strictly inside, image H_c(x)=(R/r)^{d−2}|x−c*|^{2−d} is smooth harmonic in x on a neighborhood of closed ball, and all c derivatives at given c also smooth harmonic. Thus c·∇_c g_c is harmonic in x away from c and identically zero on outer boundary (differentiate identically vanishing Dirichlet data at fixed x). At x=0,
 g_c(0)=r^{2−d}−R^{2−d},
 c·∇_c g_c(0)=−(d−2)r^{2−d}.                    (3.1)
Also on inner x=c+a e,
 ∂_s g_c=(2−d)a^{1−d}+O(1),
 ∂ν g_c=(d−2)a^{1−d}+O(1)≥(d−2)a^{1−d}/2 for a small enough. All image bounds uniform for x in a fixed small neighborhood of c; parameters c,d,R fixed.

Take approximate correction
 w_app(x)= −a^d/[d(d−2)D] g_c(x)
           −a^d/[d(d−1)(d−2)D] c·∇_c g_c(x).      (3.2)
Derivative wrt c of fundamental singularity:
 ∇_c |x−c|^{2−d}=(d−2)(x−c)|x−c|^−d.
For x=c+s e, the leading singular part of (3.2) is
 −a^d/[d(d−2)D] s^{2−d}
 −a^d/[d(d−1)D] (c·e) s^{1−d}.
Differentiate in s at s=a: first is a/(dD), second is (c·e)/(dD), exactly (2.1). There is NO approximation to background gradient at this stage; free quadratic has exactly these two harmonics on spherical hole. Only residual from the smooth image H_c and c·∇_c H_c, derivatives bounded independent of a, is O(a^d). Thus h=w−w_app outer zero, harmonic, |∂ν h|=O(a^d). Comparison (2.2) gives at observation0 where g_c(0) fixed finite:
 w(0)=w_app(0)+O(a^{2d−1}).
Evaluating (3.1),(3.2) gives exact leading coefficient in theorem. Remainder little-o a^d since d≥2. Monopole reflects removed Poisson source volume; dipole compensates pre-existing gradient; neglect of either produces wrong sign.

## 4. Planar case

For d2 use unnormalized Green
 g_c(x)=log[(r/R)|x−c*|/|x−c|].
Again outer zero, harmonic away from c, positive inside, regular part log[(r/R)|x−c*|] smooth in x and c locally. At x=0 g_c(0)=log(R/r), c·∇_c g_c(0)=−1. Inner ∂ν g_c=1/a+O(1). The approximate correction
 w_app(x)=−(a²/(2D))[g_c(x)+c·∇_c g_c(x)]         (4.1)
has singular terms a²/(2D) log s −a²/(2D) (c·e)/s on x=c+s e. Radial derivative at s=a is a/(2D)+(c·e)/(2D) exactly matching (2.1). Image derivative residual O(a²), comparison gives error O(a³) at0, and (4.1) evaluated there yields claimed threshold r=R/e. No logarithmic error because observation separated from obstacle and barrier Green value fixed.

## 5. Finite rational certificate

Take d=3,R=D=1,c=(1/4,0,0), c*=4e_1, a≤1/8. The smooth image H_c(x)=4/|x−4e_1|, with |x−c|≤a implying |x|≤3/8 and distance to image pole ≥29/8. Therefore ∥∇_x H_c∥≤4/(29/8)²<1. For scaled radial source derivative c·∇_c H_c, derivative in x bounded by
 ∥∇_x(c·∇_c H_c)∥ ≤ 4/(29/8)² + 32/(29/8)³ <2.
Justification: radial variation r→r e^t scales prefactor 1/r by e^−t and image center c*=4e_1 by e^−t, and Hessian of |x−p|^−1 has spectral norm 2/|x−p|³. Hence the inner derivative residual of (3.2) is ≤a³(1/3+2/6)=2a³/3. Inner ∂νg_c≥a^−2−1. For a≤1/8, a^5∂νg_c≥(1−a²)a³>2a³/3. Apply same comparison with C=1, obtain |h(0)|≤a^5g_c(0)=3a^5. Main correction w_app(0)=a³/3(1−4/2)=−a³/3. Thus M_a−M_0≤−a³/3+3a^5<0 whenever a≤1/8; in particular a=1/16. Domain smooth, obstacle strictly interior, start0 outside: c radius1/4>a, outer extent≤3/8<1. This finite algebraic certificate bypasses any unspecified smallness constant. Scaling by R²/D yields corresponding explicit dimensionless ratios in any physical units.

## 6. Source inequalities and consequences

Survival S_a(t)=P_0(τ_a>t) and free S_0(t). Since Eτ=∫_0∞ S(t)dt finite, strict M_a<M_0 contradicts the pointwise survival lower bound S_a≥S_0 for all t. Moreover Laplace-transformed survival S̃_a(μ)=∫_0∞ e^−μt S_a(t)dt tends M_a as μ↓0 by dominated convergence. Thus strict S̃_a(μ)<S̃_0(μ) for all sufficiently small μ≥0 (for the same finite obstacle), violating Eq22 and its 2020 restatement. Equivalent exit-before-death probability for independent Exp(μ) lifetime is 1−μ S̃_a(μ)=E exp(−μτ_a), strictly larger for μ>0 small. If a priori source's formula21 used distance |x_0−Γ|, here Γ is entire outer sphere and x_0=0, exactly R; there is no ambiguity about starting-point distance to reflective obstacle not being relevant to that claimed stronger inequality. The universally valid comparison to nearest ANY boundary (source Eq20) is not challenged.

Bounds in source that rely on Eq21 cannot be assumed from that premise universally; we make no assertion about other independent arguments or other conclusions. All mathematical results here ideal Brownian reflection. No physical transport claim, experimental demonstration, engineering prescription or external submission. The exact topological sensitivity mechanism is classical and credited; source-specific sign threshold and rigorous finite certificate are the contributions subject to independent priority screening.
