# Exact ultrarelativistic spatial diffusion for Dunkel–Hänggi Itô momentum diffusion, all dimensions

Candidate for independent mathematical and priority review. Scope is a specified stochastic model in bath coordinate time, not a universal physical law.

## Source and substantive prior
J. Dunkel, P. Hänggi, *Theory of relativistic Brownian motion: the (1+3)-dimensional case*, Phys Rev E72 036106 (2005), DOI10.1103/PhysRevE.72.036106, arXiv:cond-mat/0505532, direct https://arxiv.org/pdf/cond-mat/0505532 ; author's journal PDF https://math.mit.edu/~dunkel/Papers/2005DuHa_PRE_RBM2.pdf . Source Eq22 gives diffusion tensor A^-1=(I+pp^T/(m²c²))/γ, Eq28 Langevin, Eq31–34 actual Itô convention, Eq36 χ=νm²c²/D=mc²/(kT), Eq57 empirical fit c²/[ν(χ+6)] from simulations at t=50/ν, then asks analytic spatial diffusion. The empirical formula is not a claimed exact theorem. We prove an incompatible asymptote ONLY for extrapolation to χ↓0; not an error in moderate-temperature fitting.

Critical prior: J. Angst and J. Franchi, *Central Limit Theorem for a Class of Relativistic Diffusions*, J Math Phys48 083101 (2007), DOI10.1063/1.2759441, latest arXiv:math/0702481v2, https://arxiv.org/pdf/math/0702481 . This already solves the fixed-temperature diffusion/CLT question in all d and arbitrary deterministic starts: Theorem1, Corollary2, Eq11, §4 exact DH ODE expression. In particular the original 2005 analytic representation question has a prior answer and is NOT claimed solved here. Their Proposition4 and §6 derive 1D low-temperature Euclidean and high-temperature inverse-log order. Our genuinely distinct result is exact high-temperature coefficient in every dimension d≥2, where angular diffusion makes the singular small-momentum boundary layer nontrivial. We also explicitly evaluate the prior 1D integral and find a factor discrepancy in its printed arXiv-v2 §6.2 normalization; see separate explicit calculation below, no accepted erratum or journal-version correction asserted. Their exact fixed-temperature Formula (11) and 1D formula preceding §6.1 retained and credited. Dunkel–Hänggi Physics Reports471(2009)1–73, arXiv:0812.1996v2 §4.2.2 Eq149 credits Lindner for 1D integral and Angst–Franchi for d-dimensional generalization; no novelty claimed for Kubo or variational expression. Related Angst spectral gap work 2011 credited. Source ID cond-mat/0505532 and names searched in current blakestone-x/math, no matching candidate found; conventional and specialist-indexed high-temperature DH diffusion queries located AF's direct prior, no matching d≥2 high-temp theorem found. Priority provisional. 

## Theorem
Use dimensionless momentum q=p/(mc), physical time τ converted to t=ντ, dimensionless position Y=ν X/c. Let χ>0, g(q)=q/sqrt(1+|q|²), γ=sqrt(1+|q|²). The actual pre-point (Itô) momentum generator in dimension d≥1 is
   L_χ f=−q·∇f+(1/χ)(I+qq^T)/γ : D²f,
with invariant density π_χ∝γ^−d exp(−χγ) (Lebesgue). Position Y(t)=∫_0^t g(q_s)ds. Define dimensionless one-coordinate diffusivity Dχ=lim_{t→∞}E|Y(t)−EY(t)|²/(2dt), where limit exists from fixed deterministic initial momentum or equilibrium by AF's classical result. Then
   lim_(χ↓0) log(1/χ) Dχ = π²/(6d).                                  (1)
Equivalently physical coordinate diffusivity D_phys(χ)∼c²π²/[6dν log(1/χ)]; in actual d=3 this coefficient is c²π²/(18ν), tending to zero rather than empirical extrapolated c²/(6ν). Time limit precedes temperature limit. No claim simultaneous limits, no general choice of stochastic interpretation, no actual hot plasma validation.

## 1. Variational reduction (classical transport, exact normalization)
Write B=(I+qq^T)/γ. Direct differentiation gives div B=d q/γ, B∇γ=q and B∇logγ=q/γ. Thus L_χ=(1/χ)π^-1 div(π B∇), probability reversible (stationary density normalizable for every χ>0). Its radial diffusion matrix eigenvalue is γ and tangential eigenvalues 1/γ. The Dirichlet form on L²(π) is (1/χ)∫∇f^TB∇f dπ. Core C_c^∞(R^d) is obtained by cutoff/mollification, or standard closed form of smooth locally elliptic reversible diffusion; no explosion since coefficients grow at most linearly and sphere symmetric confining drift.

For equilibrium, stationary spectral theorem yields diffusivity for one coordinate g_i as
   Dχ=<g_i,(-L_χ)^−1 g_i>_π
      = sup_F [2<g_i,F>_π−(1/χ)∫∇F^T B∇F dπ],
where inverse means quadratic spectral integral (possibly infinite before bounding). In fact Var∫_0^t g_i=2∫_0^t(t−s)<g_i,S(s)g_i>ds; divide by 2t and use monotone convergence of spectral integrands λ^-1(1−(1−e^-λt)/(λt)). This proves formula independent of any unproved Poisson regularity. AF's Theorem1/Cor2 identifies same limiting variance for deterministic start and equilibrium. The DH model matches their coefficients b=1, f=γ^-1, σ(r)²=2γ, η(r)=r, β=χ. Means for deterministic start cannot change normalized variance in their method (corrector/Martingale centered decomposition; initial means bounded by radial corrector growth and moment bounds). Alternatively restrict initial rest as in source, by symmetry mean exactly zero.

For d≥2 invariant and form rotation invariant, orthogonal projection to the first spherical harmonic component of g_i (functions F(q)=f(r)θ_i, r=|q|, θ_i=q_i/r) does not alter linear term and cannot increase quadratic energy. This follows by decomposing angular functions into spherical harmonics, radial derivative commutes with projection and angular Laplace eigenvalues diagonal. For d=1 choose odd functions F(q)=f(|q|)sign q. Uniform angular average θ_i²=1/d, |∇_S θ_i|² average (d−1)/d. Thus with radial unnormalized weight W^r=r^{d−1}γ^−d e^-χγ, Zχ=∫W^r dr, 
   d Zχ Dχ = sup_f { 2∫ (r/γ) f W^r dr
       −χ^-1∫ [γ f'(r)^2+(d−1)/(γ r²) f(r)^2] W^r dr }.              (2)
The supremum can be taken over radial smooth compactly supported test functions vanishing in a neighborhood of r=0 for d≥2, or smooth odd projection for d=1. For d≥2 density away from origin in first harmonic follows first from smooth compact core F; its f(r)=O(r) and f'(r)=O(1) near0. Multiplying by cutoff at radius ε costs O(ε^d) in gradient+angular energy, losing negligible linear term. For d=1 smooth odd f satisfies f(0)=0 and same cutoff cost O(ε). Hence in all d one can use C_c^∞(0,∞) radial tests. 
This is a convenient variational form of known fixed-χ diffusion, not a new analytical representation priority claim.

## 2. Singular rescaling
Set s=χr, Gχ=sqrt(s²+χ²). Then
   wχ(s)=s^{d−1}Gχ^−d e^-Gχ,
   Pχ(s)=Gχ wχ=e^-Gχ (s/Gχ)^{d−1},
   bχ(s)=(s/Gχ)wχ,
   Uχ(s)=(d−1)χ² wχ/(Gχ s²).
The normalized radial measure denominator Zχ=∫wχ ds, and (2) becomes
   d Zχ Dχ = sup_{f∈C_c^∞(0,∞)} [2ℓχ(f)−Eχ(f)],
   ℓχ(f)=∫ bχ f,  Eχ(f)=∫ [Pχ f'^2+Uχ f²] ds.                      (3)
Here f is new radial function of s; derivative conversion φ'(r)=χ f'(s). At d=1, Uχ=0. For fixed s>0, wχ→e^-s/s, bχ→e^-s/s, Pχ→e^-s, Uχ→0. Moreover
   Zχ=log(1/χ)+O_d(1).                                                (4)
Indeed on [χ,1], wχ=e^-Gχ(s/Gχ)^d /s; difference from 1/s has uniformly bounded integral from 1−e^-Gχ≤Gχ≤s+χ and 1−(s/Gχ)^d≤C_d (χ/s)². On (0,χ) substitute s=χr to get ∫_0^1 r^{d−1}(1+r²)^(-d/2)e^-χ√(1+r²)dr≤C; on (1,∞) wχ≤e^-s/s integrable. 
Define Tχ(s)=∫_s∞ bχ(u)du. Since bχ≤ e^-s/s, Tχ(s)≤T_0(s)=E1(s):=∫_s∞e^-u du/u. For all s≥χ, Pχ≥c_d e^-s (χ≤1, Gχ−s≤χ, s/Gχ≥1/√2). Therefore
   lim_(χ↓0) ∫_χ∞ Tχ(s)^2/Pχ(s) ds = A:=∫_0∞ e^s E1(s)^2 ds.          (5)
Dominated convergence by C_d e^s E1(s)^2, integrable (log² near zero, e^-s/s² at infinity). The lower endpoint matters: for d≥2 integral of the same expression all the way to zero diverges because Pχ vanishes. We must account for angular energy to control it rather than simply discard Uχ.

## 3. Boundary-layer upper bound (d≥2)
Assume d≥2. For 0<s<χ, bound the inner source by Cauchy–Schwarz:
   |∫_0^χ bχ f| ≤ (∫_0^χ bχ²/Uχ)^1/2 Eχ(f)^1/2 ≤ C_d√χ Eχ(f)^1/2.
Indeed bχ²/Uχ=s⁴ wχ/[(d−1)χ² Gχ], and substitute s=χr; integral ≤C_dχ. All terms measurable, finite, no division at s=0 needed.
Next scale r=s/χ on [1/2,1], F(r)=f(χr). On this interval both rescaled gradient and angular energy coefficients are uniformly bounded below times χ^-1:
   Eχ(f)≥ c_d/χ ∫_{1/2}^1 (|F'|²+|F|²)dr.
For derivative, Pχ(χr) is bounded below; for potential, Uχ(χr)=χ^-2 times a bounded below function; ds=χdr. Thus usual H¹ trace at r=1 yields
   |f(χ)|≤C_d√χ Eχ(f)^1/2.                                          (6)
No condition on arbitrary pointwise f(0) is assumed beyond test class; this is quantitatively enforced by the true l=1 angular energy.
For s≥χ integrate by parts:
   ∫_χ∞ bχ f = Tχ(χ)f(χ)+∫_χ∞ Tχ f'.
Boundary at infinity zero for compact tests. Since Tχ(χ)≤E1(χ)=O(1+log(1/χ)), combine Cauchy–Schwarz with (5),(6):
   |ℓχ(f)| ≤ [ (∫_χ∞ Tχ²/Pχ)^1/2 + C_d√χ(1+log(1/χ)) ] Eχ(f)^1/2.
Let the bracket Cχ→√A. Then maximizing 2 Cχ√E−E over E≥0 gives ≤Cχ². Hence limsup of (3) ≤A. This is the central uniform all-radii estimate and substitutes for an invalid interchange of supremum and degenerating form.

For d=1 the odd boundary f(0)=0 allows integration by parts on all s>0; Uχ=0, Pχ=e^-Gχ≥e^-1 e^-s for χ≤1. Same domination gives ∫_0∞Tχ²/Pχ→A directly. Thus same upper, no angular term.

## 4. Matching lower and explicit constant
For every fixed f∈C_c^∞(0,∞), pointwise coefficient convergence is locally uniform and yields 
   2ℓχ(f)−Eχ(f)→2∫(e^-s/s)f(s)ds−∫e^-s f'^2 ds
                =2∫T_0 f' ds−∫e^-s f'^2 ds.
The supremum of limiting functional equals A, by completing square and approximating f_0'(s)=e^s E1(s), f_0(s)=∫_0^s e^u E1(u)du. It is finite-energy, f_0(s)=O(s(1+|log s|)) at zero and O(1+log s) at infinity. Smooth cutoffs from δ to 2δ and R to 2R converge in gradient energy as δ↓0, R↑∞ (near zero cut derivative energy O(δ log²δ), infinity O(e^-R log²R/R)). Functional linear part continuous in gradient energy by Cauchy–Schwarz with A, so these compact smooth tests give limiting value arbitrarily near A. Thus liminf of (3)≥A. Combined with upper and (4):
    d Zχ Dχ→A,    d log(1/χ) Dχ→A.
Finally Tonelli and E1(s)=∫_1∞e^-st dt/t yield
    A=∫_1∞∫_1∞ dt du/[tu(t+u−1)]
     =∫_1∞ log t/[t(t−1)] dt = ∫_0^1 (−log x)/(1−x) dx
     = Σ_{n≥1}1/n²=π²/6.
This proves (1). The total dimensionless variance coefficient d×2Dχ is universal π²/(3 log(1/χ)), in contrast to dimension-dependent-coordinate empirical denominators if extrapolated.

## 5. Explicit prior 1D arXiv coefficient clarification
AF 2007 arXiv v2 Proposition4 §4 gives inverse-log order at d=1; §6.2 concludes Σβ²∼A_AF/log(1/β), where A_AF=∫_0∞e^x E1(x)^2 dx (physical p20, lines3273–3293). Their exact 1D formula just before §6.1 is Σβ²=Kβ/Jβ where Jβ is explicitly a HALF-LINE integral:
   Jβ=∫_0∞ e^{β(1−√(1+r²))}/√(1+r²) dr=e^β K_0(β).
Here K_0(β)=∫_0∞ exp(−β cosh u)du by r=sinh u. Direct (4) with d=1 shows Jβ∼log(1/β), also standard K0 asymptotic, NOT 2 log(1/β) as printed in their §6.2 physical p19 line3075. Their Kβ integral has displayed prefactor 2β and (5) or their own subsequent dominated limit gives Kβ→2A_AF. Thus evaluating their exact 1D formula yields Σβ²∼2A_AF/log(1/β)=π²/[3 log(1/β)], agreeing with (1) variance factor2. We emphasize this as a literal normalization discrepancy in inspected arXiv:math/0702481v2, not a claim on uninspected published revision or accepted erratum. The main prior result (fixed-temperature CLT and high-temp 1D order) stands, and all novelty of present work rests on d≥2 uniform boundary-layer argument. 

Scope: pre-point Itô (actual numerical convention of Eq57) only. Hänggi–Klimontovich and other stochastic conventions may change drift, invariant weight and high-temperature asymptotics, so not conflated. No hardware, transport experiment, universal physical temperature claim or external acceptance.
