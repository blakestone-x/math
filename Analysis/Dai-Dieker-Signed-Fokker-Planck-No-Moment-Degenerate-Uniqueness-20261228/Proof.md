# Finite signed basic-adjoint and Fokker–Planck measures for degenerate diffusions, without moment assumptions

Independent proof candidate with mandatory prior. Dai–Dieker, *Nonnegativity of solutions to the basic adjoint relationship for some diffusion processes*, Queueing Systems 68 (2011), 295–303, DOI10.1007/s11134-011-9236-z, https://people.orie.cornell.edu/jdai/publications/DaiDieker2011.pdf , §3 Eq3.1–3.2 printed pp.298–299, Open Problem2 printed p.299 asks whether any extra drift assumptions are needed for a finite signed BAR solution of the piecewise OU process to be a linear combination of stationary distributions. Source resolves bounded drift using existing theory in remainder of §3. We give a direct globally Lipschitz proof and extend to degenerate and spatially variable diffusions and all finite signed weak evolution measures. **No first elliptic OP2 claim:** Bogachev–Röckner–Shaposhnikov, *On uniqueness problems related to elliptic equations for measures*, J. Math. Sci. 176(6), 2011 (translated from Russian June 2010), https://sfb701.math.uni-bielefeld.de/preprints/sfb11075.pdf , Theorem3 PDF p.7 lines434–439, already proves proportionality of signed finite stationary measures to an existing probability solution under local ellipticity/suitable local regularity and a Lyapunov function V→∞, LV≥−C and |√A∇V|≤C. For constant positive covariance and globally Lipschitz b, V=log(1+|x|²) meets these conditions, so the standard nondegenerate original OP2 follows directly from their prior theorem. Lu–Zhu arXiv2607.03639 solves the different reflected SRBM Open Problem1 in nonsingular M-matrix class and gives obstruction outside it; no reflected problem claim here. Figalli JFA254(2008) bounded-coefficient smooth finite-measure duality and nonsmooth density-class degenerate work, and classical SDE differentiable flow, martingale duality and FPK cutoff methods credited. Forcillo–Porretta Math Ann 2026 DOI10.1007/s00208-026-03478-6 Thm2.3, Remark2.4 uses first moment assumption for finite signed kinetic FPK solutions; our stated regular-coefficient scope needs none. Direct exact WRS DOI s11134-011-9236-z returned zero; author Dieker returned one unrelated work; broad indexed signed FPK searches found above prior, not exact unbounded rank-deficient finite-TV no-moment evolution theorem below. Internal repo search no direct record. Comprehensive priority remains provisional.

## 1. Theorems

Let b:R^d→R^d be globally Lipschitz. Let σ:R^d→R^{d×m} be globally Lipschitz C¹ with uniformly continuous derivative Dσ. Constant σ of arbitrary rank, including zero, is allowed; so are linearly growing nonconstant matrices with rank changes. Define
L f = b·∇f + (1/2)(σσ^T):D²f,
and let P_t be the probability semigroup of the well-posed global SDE dX=b(X)dt+σ(X)dB. No invariant distribution, ellipticity, bounded coefficients, moment or sign condition on initial finite measures is required.

(A) Let μ_t, t∈[0,T], be finite signed Borel measures, continuous against compactly supported continuous tests (vague/weak-* continuity), with sup_t||μ_t||_TV<∞. Suppose they solve the weak Fokker–Planck evolution ∂_t μ_t=L^*μ_t in distributions for compact smooth space-time tests, with initial μ_0. Then for every t, μ_t=μ_0 P_t. Conversely this semigroup evolution is a solution in the stated class. This is uniqueness without any global spatial moment of the signed measure. Constant σ gives direct all globally Lipschitz drift result, including every original piecewise OU process.

(B) For a finite signed μ, it suffices to satisfy the BAR on C_c^∞:
∫ Lf dμ=0 for f∈C_c^∞(R^d).
Then μ P_t=μ for all t, and its positive and negative Jordan parts μ^+,μ^- are separately invariant finite positive measures. Consequently every nonzero signed stationary solution is a linear combination (at most two terms) of stationary probability measures; if no stationary probability exists there is no nonzero finite signed BAR solution. Conversely finite signed invariant measures satisfy this compact BAR. If the diffusion has a unique stationary probability π, the entire finite signed BAR kernel is Rπ. No claim that every invariant measure integrates Lf for arbitrary f∈C_b² without moments (the original test class is stronger, and our result assumes only compact tests).

In particular, no extra drift conditions are needed in Dai–Dieker §3 Open Problem2 beyond the globally Lipschitz condition. The strictly elliptic portion is already a consequence of the cited BRS Theorem3; the direct degenerate extension and stronger evolution statement are the scope of this candidate, not an assertion that this prior was absent. No assumption of invariant law needed for our characterization.

## 2. Smoothing with two different scales

Let ρ be a compactly supported smooth nonnegative convolution probability density. Write b_ε=b*ρ_ε and σ_η=σ*ρ_η, with generator L_{ε,η}. All approximating coefficient values at zero bounded uniformly, globally Lipschitz constants bounded by original ones. The sup errors satisfy ||b_ε−b||∞≤Cε and ||σ_η−σ||∞≤Cη. The smooth coefficients have derivatives of all orders bounded for each positive parameter except their values, which grow at most linearly. Second derivatives obey
||D²b_ε||∞≤C/ε,  ||D²σ_η||∞≤C ω(η)/η,
where ω(r)=sup_{|x−y|≤Cr}||Dσ(x)−Dσ(y)||→0. The first follows by differentiating convolution of the essentially bounded first weak derivative; the second uses ∫Dρ_η=0 to subtract the value of Dσ at the center. In particular fix η=ε². The unbounded diffusion matrix difference obeys
|σ_ησ_η^T−σσ^T|(x)≤ Cη(1+|x|)
because σ grows at most linearly and approximation error is uniform.

Let P_s^{ε,η} be the approximating semigroup. For f∈C_c^∞ let u(s,x)=P_s^{ε,η} f(x). We establish below, for every fixed T and every q>0, constants C_{f,T,q} independent of ε,η≤1:
|u(s,x)|+|∇u(s,x)|≤C_{f,T,q}(1+|x|)^(−q),
|D²u(s,x)|≤C_{f,T,q} [1+ε^−1+ω(η)/η](1+|x|)^(−q),
uniformly 0≤s≤T.                                (1)
In particular
sup_{s≤T,x}|(L−L_{ε,η})u(s,x)|
≤ C [ε+η+η/ε+ω(η)]→0  for η=ε².                (2)
All dependence on the second derivative of b_ε is neutralized by bringing η to zero faster; a single smoothing scale would not give this bound. The decay in (1) is needed to avoid imposing a first moment on the signed measure when a grows quadratically.

## 3. Uniform derivative decay for compact terminal functions

Write X_s^x for the smooth approximate solution started at x, and couple X_s^0 with the same Brownian motion. Standard global Lipschitz SDE estimates and bounded values of coefficients at zero give sup_{ε,η,s≤T} E|X_s^0|^p≤C_{T,p} for every p≥2. Also Z_s=X_s^x−X_s^0 satisfies difference drift and diffusion coefficients bounded in norm by C|Z_s|. For any p>0 let F_δ(z)=(|z|²+δ)^(−p/2), δ>0. Direct differentiation gives
|∇F_δ(z)| |z|≤C_p F_δ(z),
||D²F_δ(z)|| |z|²≤C_p F_δ(z).
Itô's formula, localization and Gronwall therefore give
E F_δ(Z_s)≤ exp(C_p T) F_δ(x).
This can also be obtained using stopped exponential supermartingale e^(−C_p s)F_δ(Z_s), nonnegative and with drift≤0; Fatou removes stopping. Monotone limit δ↓0 gives
E|Z_s|^(−p)≤C_{T,p}|x|^(−p) for x≠0.          (3)
The estimate is uniform in parameters and s. It also shows noncoalescence at each fixed time, but we need only the moment bound.

If |x| is sufficiently large and X_s^x lies in a fixed compact set D supporting f and its first two derivatives, then either |X_s^0|>√|x| or |Z_s|≤C_D√|x|. The first has probability O(|x|^(−p/2)) by positive moments, the second O(|x|^(−p/2)) by (3) and Markov. Hence for arbitrary exponent q,
sup_{s≤T,ε,η} P(X_s^x∈D)≤C_{q,T,D}(1+|x|)^(−q).    (4)

The smooth stochastic flow's first variation J_s=D_x X_s^x solves a linear matrix SDE with coefficients Db_ε(X),Dσ_η(X), bounded uniformly. Thus sup_{x,s≤T} E||J_s||^p≤C_{T,p}, uniformly in parameters. Its second variation H_s=D²_x X_s^x solves the corresponding linear inhomogeneous SDE: homogeneous coefficients those same bounded derivatives, drift forcing D²b_ε(X)[J,J], diffusion forcing D²σ_η(X)[J,J]. Standard Itô/BDG and Gronwall (or variation-of-constants estimate) bounds
sup_{x,s≤T} (E||H_s||^p)^(1/p) ≤ C_{T,p}(||D²b_ε||∞+||D²σ_η||∞).
For clarity the coefficient dependence here is linear: apply BDG and Hölder to the forcing integrals, use bounded moments of J at exponent 2p, then Gronwall the p-th moment of H using only uniform first derivative coefficients. Initial J=I, H=0. The differentiable stochastic flow identities can equally be justified by difference quotients and these uniform moment estimates for fixed parameters, since the coefficients are smooth with all derivatives bounded at fixed parameters and linear growth.

Differentiate the semigroup expectations:
∇u=E[Df(X_s^x)J_s],
D²u=E[D²f(X_s^x)[J_s,J_s]+Df(X_s^x)H_s].
Dominated difference quotients are justified by the moment bounds at fixed parameters and smooth compact f. Applying Cauchy–Schwarz to the indicator X_s^x∈D, (4) with sufficiently large exponent, and the first/second variation estimates proves (1), including the bound for u itself. Joint continuity of u and its spatial first/second derivatives in (s,x) follows from continuous dependence of these SDEs and moments on initial data, with fixed smooth parameters. The same intuition is valid at s=0 because u(0)=f and all formulas have the specified initial derivatives.

Finally obtain (2) by combining (1) and the coefficient difference bound. The rapid spatial decay of derivatives compensates (1+|x|) in the diffusion error. No moments of μ appear.

## 4. Classical backward equation at fixed smoothing parameters

For f compact smooth, L_{ε,η} f is bounded continuous with compact support. Itô and the Markov property give
u(s,x)=f(x)+∫_0^s P_v^{ε,η} L_{ε,η}f(x)dv,
hence ∂_s u=P_s^{ε,η} L_{ε,η}f, bounded jointly continuous. Also L_{ε,η}u is bounded continuous by (1) and coefficient growth. For fixed s, Itô applied to the C² bounded function u(s,·) yields
(P_h^{ε,η}u(s,·)(x)−u(s,x))/h→L_{ε,η}u(s,x)
as h↓0 by path continuity and bounded drift-in-generator of this test function; stochastic integral mean zero via localization and its bounded quadratic variation integrand σ_η^T∇u from (1). By semigroup property the left side equals the right time derivative of u, hence
∂_s u=L_{ε,η}u.                              (5)
This direct argument does not require ellipticity or a PDE regularity theorem.

## 5. Cutoff duality for arbitrary finite signed evolution

Fix terminal time T>0 and compact smooth f. Choose χ_R∈C_c^∞, equals one on |x|≤R, zero |x|≥2R, bounds derivatives O(1/R), O(1/R²). Use the compact-space time-dependent test
φ_R(t,x)=χ_R(x)u(T−t,x),  0≤t≤T.
The weak evolution identity at endpoints is applicable: start with smooth compact space-time tests, approximate any compact-space C^{1,2} test and its derivatives by mollification on a compact neighborhood (extend in t at endpoints or use one-sided approximation), then use time continuity against compact tests and integration by parts/time cutoffs. On each compact, L's coefficients are bounded; sup ||μ_t|| ensures convergence. Thus
∫φ_R(T)dμ_T−∫φ_R(0)dμ_0 =∫_0^T ∫(∂_t+L)φ_R dμ_t dt.

By (5) the integrand consists of χ_R (L−L_{ε,η})u plus
u Lχ_R + (σσ^T∇χ_R)·∇u,
all u evaluated at T−t. These last terms are supported on the annulus R≤|x|≤2R. Since b=O(1+R), σσ^T=O((1+R)²), Lχ_R=O(1) there. The cross coefficient σσ^T∇χ_R=O(R), and ∇u decays by (1), so the entire cutoff error is uniformly bounded with constants independent of R and t, even of ε,η from the uniform first-variation bound. For each time μ_t has finite total variation, its mass on this annulus tends to zero; dominated convergence in t is permitted by the uniform TV bound. Pass R→∞ also on the endpoints by finite total variation. Then
|∫f dμ_T−∫P_T^{ε,η}f dμ_0|
≤ T sup_t||μ_t||_TV sup_{s,x}|(L−L_{ε,η})u(s,x)|.      (6)
No tail-moment or time-uniform tightness assumption is used.

Couple approximating and original SDEs from the same x with same Brownian motion. The global Lipschitz constants are uniform, and the coefficient approximation errors bounded uniformly. Standard BDG and Gronwall applied to their difference gives sup_x E sup_{s≤T}|X_s^{x,ε,η}−X_s^x|²≤C_T(ε²+η²): coefficient differences split into Lipschitz difference at the two states plus uniform approximation error, initial difference zero. Thus for Lipschitz f the semigroup convergence is uniform in x and s≤T. Let ε→0, η=ε² in (6) using (2); conclude ∫ f dμ_T=∫P_T f dμ_0. All compact smooth f separate finite signed Borel measures, and T arbitrary. This proves uniqueness in (A).

Existence follows by defining μ_t=μ_0P_t. For finite positive parts separately, Itô on compact smooth f gives the weak equation since Lf bounded with compact support, integrate against finite initial measure and use dominated convergence. Subtract the two laws. Continuity against compact continuous f follows path continuity and dominated convergence; total variation bounded by ||μ_0|| since P_t Markov. Hence the semigroup solution lies in the exact stated class.

## 6. BAR and Jordan invariance

A finite signed solution of compact BAR gives the constant-in-time weak evolution family μ_t=μ, admissible for (A); hence μP_t=μ. For any signed finite μ and Markov kernel P_t we have pointwise domination of positive measures |μ P_t|≤|μ|P_t (from triangle inequality against tests, or Jordan decomposition). Here |μ P_t|=|μ| by invariance. The two sides have identical total masses, since P_t is a probability kernel: ||μ||_TV. Their positive difference measure therefore has zero mass and vanishes. Thus |μ| P_t=|μ|. Now μ^±=(|μ|±μ)/2 are separately invariant; nonzero parts normalized by their finite masses are invariant probabilities. This is the precise linear combination conclusion; if none exists μ must vanish. Conversely for finite signed invariant μ, integrate semigroup Itô for compact f, ∫(P_t f−f)dμ=∫_0^t ∫P_s Lf dμ ds=t∫Lf dμ, since Lf bounded compact; the left vanishes. This proves (B). The source's positive-definite case with known unique invariant law is therefore prior-derived uniqueness, with a different direct proof and broader degenerate extension.

## 7. Scope

No reflected domain/corner regularity or boundary BAR measure is addressed. No claim for arbitrary locally Lipschitz coefficients lacking global Lipschitz growth, no claim for merely Lipschitz multiplicative σ with discontinuous derivative (the two-scale error needs uniform continuity of Dσ), no claim for signed solutions with unbounded total variation on finite time horizons. The theorem includes standard degenerate kinetic models with globally Lipschitz phase-space drift and constant velocity noise, without first moments of signed finite initial measures or solutions. The source prior theorem for nondegenerate elliptic stationary equations and classical smooth-coefficient duality must be prominently credited; further priority gate for the exact no-moment degenerate class remains necessary before publication.
