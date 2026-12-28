# Exact critical growth phase diagram for nonlocal spatial-memory diffusion

Internally audited mathematical manuscript, December 28, 2026; independent mathematical/source review and director check passed. External priority provisional. This answers all three qualitative assertions of a new source's Section 7 conjecture for its literal one-dimensional cosine model, and for the explicit separable d-dimensional cosine extension. The global existence and boundedness results apply to much broader multi-species smooth-kernel systems. No empirical or biological validation claim.

## 1. Primary source and priority scope

Y. Salmaniw and J. R. Potts, *Multi-species nonlocal advection-diffusion systems coupled via spatial memory: regularity, boundedness, and positivity*, arXiv:2612.39293v1, submitted December 23, 2026, unversioned https://arxiv.org/abs/2612.39293 reads only v1, exact https://arxiv.org/html/2612.39293v1 . Theorem 3.3 presently gives global classical solutions for quotient-growth exponent δ<2/d (equality with decay restriction), uniform time bound only in stated quotient δ=0 class. Section 7 Eq(7.1) lines1700–1709 is literally u_t=D u_xx+χ ∂x(u ∂x(W*k)), k_t=(α/δ)u^δ−μk, W=−cos x on (−π,π), total mass L=2π, strictly positive initial density. All D,χ,α,μ>0. Source concludes existence to δ≤2 in d=1, numerically tests δ>2; lines1795–1798 explicitly conjecture in natural d-dimensional extension δ_c=1+2/d: uniform boundedness below, global at equality but infinite-time unboundedness possible, finite-time blowup possible above. Table1 labels these conjectural; their stationary Proposition7.1/LemmaA.1 already proves d1 nonconstant stationary state phase for linearly unstable homogeneous state, not duplicated here. Our natural higher-dimensional extension is explicitly W(x)=−Σ_{j=1}^d cos x_j on (R/2πZ)^d, not a claim for every possible radial kernel extension. In particular constant or repulsive kernels do not have universal blowup above threshold.

Exact live repository code search 2612.39293 returned zero. Indexed current searches of exact source ID/name/title/general problem on WRS, Diderot, LTS, AIProofWatch, Hexagon and certXiv returned the primary source and unrelated material, no competing exact result observed. Direct WRS library current December27 13,537 papers visible, direct Diderot current 326 submissions page no Salmaniw match; direct query URLs for WRS/LTS inaccessible in web tool, no claim exhaustive current archive query. Conventional search turns up prior global nonlocal interacting population paper *Positivity and global existence for nonlocal advection-diffusion models of interacting populations* DOI10.3934/math.2025949, and classical aggregation blowup/second moment methods; these have different no-memory/local-singular or nonlinear diffusion mechanisms. Nash smoothing and cooperative ODE comparison are classical tools, not novel in isolation. New candidate is combining divergence-only smoothing with memory total feedback, and product-separable cosine moment reduction with exact growth threshold. Current gate provisional.

## 2. Theorems

Let the torus have finite volume, and consider source System(1.1) with finitely many species u_i,k_i≥0, D_i>0, W_ij∈W^{2,∞}, locally smooth polynomial-growth uptake and decay as source Theorems3.1/3.2, smooth nonnegative data as there. Suppose in addition an absolute uptake bound and positive decay lower bound
g_i(z)≤C(1+|z|_1^δ), h_i(z)≥μ_0>0.
Then for 0≤δ<1+2/d, all classical solutions are global and u_i,k_i uniformly bounded in L∞ for all t≥0. For δ=1+2/d, all classical solutions are global, and the memory L1 size grows at most exponentially. For this critical global assertion, indeed for all δ≤δ_c global existence, only h_i≥0 is necessary if no uniform time bound is claimed (subcritical absolute memory mass then grows at most a power in t). This differs from source Theorem3.3 quotient condition g≤M h(1+|z|^δ): not an unconditional improvement for every arbitrary h that can itself grow. It is a broader exponent under constant or uniformly positive decay and absolute uptake hypothesis. Scalar power uptake α u^δ/δ with positive initial u is included for every δ>0 even noninteger, via source regularization/positivity, and all smooth kernels. Scalar constant decay is literal source model.

For scalar model on T^d with W=−Σ cos x_j and mass M=(2π)^d (or any fixed M>0), all D,χ,α,μ>0 fixed:
(a) δ<δ_c: uniform time bound.
(b) δ=δ_c: global, and there exist parameters and smooth strictly positive initial population and smooth nonnegative memory such that u(t) concentrates weakly to Mδ_origin as t→∞ and sup norms diverge, indeed population maximum grows at least exponentially. Sufficiently large χα/μ relative to D and fixed M works, no claim the threshold in parameters is sharp.
(c) δ>δ_c: for EVERY positive choice D,χ,α,μ and every M>0, sufficiently concentrated smooth positive product initial population with compatible sufficiently large positive memory leads to finite maximal classical lifespan. Initial memory may even be chosen at its uptake/decay equilibrium k0=αu0^δ/(δμ) for (c). In particular positive data allowed in source. No claim about perturbations of homogeneous state for all such parameters; source numerical small perturbations require linear instability. A global solution with constant or repulsive W outside cosine class not excluded.

## 3. Divergence-only smoothing

Let a nonautonomous drift b(t,x) be smooth enough for the classical evolution
∂_t f=DΔ f+div(b f)
on the torus. On an interval of length τ≤1 suppose ∥div b∥∞≤Λ and (1+Λ)τ≤C_*. Claim its forward evolution operator P(t,s) obeys
∥P(t,s)∥_{1→∞}≤C τ^{-d/2},
with C depending only on C_*,D,torus,d, not on ∥b∥∞. Classical W^{1,∞} drift suffices by approximation. This standard Nash argument given self-contained.

Positivity and mass conservation give L1 contraction forward; time-reversed adjoint solves ∂_r g=DΔg−b⋅∇g and for nonnegative g its mass derivative ≤Λ∥g∥1, so its L1 norm grows by at most e^{Λτ}. Signed data dominated by positive evolution of absolute data. Both evolutions satisfy
d/dt∥f∥₂²≤−2D∥∇f∥₂²+Λ∥f∥₂²
by integration by parts (adjoint divergence has same sign in energy, bound sufficient). The torus Nash inequality
∥f∥₂^{2+4/d}≤C (∥∇f∥₂²+∥f∥₂²)∥f∥₁^{4/d}
follows from Fourier low/high frequency decomposition: for R≥1, ∥f∥₂²≤C R^d∥f∥₁²+R^-2∥∇f∥₂², optimize R or take R=1. Hence X=∥f∥₂² obeys
X'≤C(1+Λ) X−c X^{1+2/d}/∥f_start∥₁^{4/d}
on the interval, constants uniform because adjoint mass ≤e^{C_*} initial. Put Y=e^{-C(1+Λ)(t−s)}X; Y'≤−cY^{1+2/d}/∥f_start∥₁^{4/d}. Integrate inverse power to get ∥P(t,s)∥_{1→2}≤Cτ^-d/4, also for reversed adjoint. At midpoint compose forward 1→2 and second half 2→∞ by adjoint duality. Start bounded data and extend by density. This establishes divergence energy smoothing. No uncontrolled drift derivatives or amplitude in constant.

## 4. Memory mass feedback and global theorem

Let M_i=∫u_i fixed (spatial mass conservation) and K(t)=Σ_i∫k_i(t,x)dx≥0. Write K_*(t)=sup_{0≤s≤t}K(s), including K(0). In population equation b_i=Σ_j ∇W_ij*k_j (χ included in W or scalar), so ∥div b_i∥∞≤C_W K_* on every earlier interval. For fixed t take τ=(1+C_W K_*(t))^-1≤1, with C_W possibly increased to at least one. If t≥τ, restart at t−τ and use preceding smoothing with mass M_i; if t<τ, use maximum principle ∥u_i(t)∥∞≤∥u_i0∥∞ exp(C_W t K_*)≤e∥u_i0∥∞. In either case
max_i∥u_i(t)∥∞≤C(1+K_*(t))^{d/2}.
This is the key sharp drift divergence exponent d/2; use of drift amplitude in heat Duhamel would give weaker exponent d. At δ≥1,
∫|u(t)|_1^δ≤(Σ M_i)(Σ∥u_i∥∞)^{δ−1}≤C(1+K_*)^{s}, s=d(δ−1)/2.
For 0≤δ<1, Jensen gives constant, take s=0. Integrate memory equations:
K'(t)≤C(1+K_*)^s−μ_0 K(t)
(with last term omitted if h_i merely nonnegative). K_* nondecreasing locally absolutely continuous; at almost every time K<K_* it has zero derivative, and at contact its derivative if positive equals K'. This is elementary for running maximum of C¹ function (or use first barrier crossing). If s<1 and μ_0>0 choose R>K(0) so C(1+R)^s<μ_0 R. No new record crosses R, hence K_*≤R at all t. With nonnegative h_i only, running max inequality K_*'≤C(1+K_*)^s gives finite polynomial bound for s<1 and exponential bound for s=1. At critical s=1 with any h_i≥0 this also follows directly by Gronwall. Thus memory L1 and u∞ remain finite on every finite interval. Since absolute g_i≤C(1+|u|^δ), pointwise Duhamel k_i(t,x)≤k_i0(x)+C∫(1+∥u∥∞^δ)ds gives finite L∞ time horizon bounds. With μ_0>0 and uniform u bound, decay gives uniform k∞. Here h_i variable only its lower bound used.

For smooth data and g,h in source assumptions, Theorem3.1 Eq(3.1) continuation criterion is blowup of L^p(u)+L^σ(k) at finite maximal time; source Theorem3.2 upgrades to classical on exactly that same maximal interval. Hence finite L∞ bounds exclude finite blowup. For scalar noninteger δ, follow source §7: use smooth cutoff g_ε≤g, equal above ε, all uniform absolute bounds. Source positivity inequality Eq(3.8) or minimum principle yields min u(t)≥min u0 exp(−C_W∫0^t K(s)ds), uniform on each finite time horizon. Thus for ε small cutoff never active there, giving original unique classical solution. No need uniform lower bound as t→∞. This proves subcritical and critical assertions for literal Eq(7.1), and general multi-species proposition with stated uptake/decay assumptions.

## 5. Exact product invariance for attractive cosine

Fix M>0, T^d=(R/2πZ)^d and scalar system Eq(7.1) with W=−Σ cos. Take u0(x)=M Π_{j=1}^d ρ0(x_j) where ρ0 positive smooth even probability density nonincreasing on [0,π]. Choose k0 smooth nonnegative, even in each coordinate and permutation invariant, with positive equal cosine harmonics A0=χ∫k0 cos x_j. Example k0=K0(1+(Σ cos x_j)/d)≥0 has A0=χK0(2π)^d/(2d), arbitrary positive by scaling. Uniqueness preserves these symmetries. Hence χ∇(W*k)=(A(t) sin x_j)_j with A(t)=χ∫k(t,x) cos x_1. For the actual time function A(t), linear population PDE is separable. Its solution with product data is exactly u(t,x)=M Πρ(t,x_j) by uniqueness of linear Fokker–Planck, where ρ solves
ρ_t=D ρ_xx+A(t) ∂x(ρ sin x), ∫ρ=1.
Conversely reduced system for ρ,A reconstructs k pointwise by linear ODE Duhamel and satisfies full PDE. Differentiate first harmonic:
A'=(χα/δ) M^δ [∫ρ^δ cos x][∫ρ^δ]^{d−1}−μ A.
All integrals over one full circle, no hidden volume normalization. This is literal original d1 with M=2π. Initial k0 at stationary uptake/decay equilibrium is also permutation/even for product ρ0.

As long A≥0, ρ remains even, nonincreasing on [0,π]. Indeed derivative w=ρ_x on (0,π) vanishes at endpoints by even periodicity, solves
w_t=D w_xx+A sin x w_x+2A cos x w−A sin x ρ.
For A≥0 forcing nonpositive; max principle w≤0. Nonnegativity/strict positivity and mass conservation of ρ hold by linear parabolic equation. No need monotonicity in time or exact instantaneous von Mises form.

## 6. Moment inequalities

Define y(t)=∫(1−cos x)ρ dx>0, and X(t)=1/y(t), always finite in classical positive state. Direct moment identity
y'=D(1−y)−A ∫sin²x ρ dx.
For any even decreasing density, ∫sin²ρ ≥(1/2)y exactly: on [0,a] for every a≤π,
∫_0^a [sin²x−(1/2)(1−cos x)]dx=(1/2)sin a (1−cos a)≥0,
and layer-cake or integration by parts against nonincreasing density yields inequality on full circle. Consequently when A≥0, y'≤D−Ay/2 and
X'≥(1/2) A X−D X².

If y small, for δ>1 there are constants c_δ,y0>0 depending only on δ and circle such that
∫ρ^δ≥c y^{-(δ−1)/2},  ∫ρ^δ cos x≥c y^{-(δ−1)/2}.
Proof: 1−cos x≥(2/π²)x² on [−π,π]. Choose r=C√y≤π/3 for y≤y0 sufficiently small, with fixed C such that outside mass ≤1/2 by Markov. Thus mass≥1/2 in |x|≤r, Jensen ∫_central ρ^δ≥(1/2)^δ(2r)^{1−δ}. There cos x≥1/2. On negative-cos region |x|≥π/2, monotonicity ρ(x)≤ρ(π/2)≤C' y because interval [π/4,π/2] mass≤y/(1−cos(π/4)) and decreasing density. Thus negative integral at most C''y^δ, negligible relative to central lower bound as y→0. Positive remaining region only helps. This proves both. Set s=d(δ−1)/2, c_2=(χα/δ) M^δ c^d>0 (choose single smaller c). Whenever A≥0 and X≥X0=1/y0, deduce
A'≥c_2 X^s−μ A.
Together with X inequality this is cooperative ODE lower system (off-diagonal derivatives X/2 and c_2 s X^{s−1} nonnegative for X>0). Comparison with any positive subsolution staying X≥X0,A>0 holds up to maximal classical lifetime: restrict to compact preterminal intervals of actual/subsolution variables, local Lipschitz and standard first-negative-component argument with small exponential perturbation. Also at first possible exit from region actual remains above subsolution, hence A positive and X≥X0; monotonicity proof used only before exit is sufficient. No circular assumption A≥0 forever. For δ≤1 no blowup proof needed; s≥1 here implies δ>1.

## 7. Supercritical finite-time blowup all parameters

If s>1 define r=max(1,1/(s−1)), time T=1 (any T≤1 works), and subsolution
x(t)=a(1−t)^−r, z(t)=b(1−t)^−r, 0≤t<1.
Choose a≥X0 sufficiently large, b=2(D a+r+1). Then .5b−Da=r+1. Writing σ=1−t, x'=ra σ^{-r−1}≤a(.5b−Da)σ^{-2r}=.5zx−Dx² since r≥1, σ≤1. For second,
z'+μz = b[r σ^{-r−1}+μ σ^-r]≤(r+μ)b σ^{-rs}
because r(s−1)≥1. Since s>1 and b=O(a), choose a further large so c_2 a^s≥(r+μ)b. Hence z'≤c_2 x^s−μz exactly. Choose ρ0 increasingly concentrated von Mises densities ρ0=e^{q cos x}/∫e^{q cos} with q large; strictly positive smooth, even and decreasing, y0(actual)→0 by concentration; select X(0)≥a. Independently choose k0 with A0≥b as above. Thus solution if classical until t close to1 has both X,A≥divergent lower envelopes, impossible to continue past 1.

Moreover k0=αu0^δ/(δμ) is permissible if desired: same moment lower bound gives A0≥(c_2/μ) X(0)^s. As s>1 and X(0) can be arbitrarily large, this satisfies A0≥b (even linear b tied to desired a). Therefore no artificial need for externally large harmonic memory independent from population. Conclusion maximal classical T_max≤1 finite for suitable initial data at every positive D,χ,α,μ, M and δ>δ_c. If u∞ bounded on maximal interval, memory k∞ bounded by ODE, positivity uniform lower on finite horizon, continuation possible, contradiction. If memory L1 bounded, divergence Nash smoothing bounds u∞, same contradiction. Thus limsup u∞ and memory L1 (hence k∞) blow up at finite lifespan; no assertion about blowup profile or specified time exactly1.

## 8. Critical infinite-time concentration possible

At s=1, select a positive ratio R with R/2>D, for example R=2(D+1). Fix c_2>μR by choosing χα sufficiently large for fixed other parameters; c_2 grows linearly in χα as defined above. Choose λ>0 with R(λ+μ)≤c_2. Set x(t)=a e^{λt}, z(t)=R x(t), a≥max(X0,λ/(R/2−D)). Then
x'=λx≤(R/2−D)x²=.5zx−Dx²,
z'+μz=R(λ+μ)x≤c_2 x.
This is a global positive subsolution. Choose concentrated positive ρ0 and k0 as before to dominate initial values. In view of §4 global critical existence, comparison gives X(t)≥a e^{λt}, A(t)≥Ra e^{λt} all t. Hence y(t)→0 exponentially, probability density ρ(t) tends weakly to δ_0 by moment Markov; product u tends weakly to M δ_origin. Markov gives half the mass in intervals of radius C√y; their product contains ≥2^-d M, so u∞≥c M y^{-d/2} grows at least c e^{dλt/2}; and k∞≥A/(χ volume) diverges. This is explicit critical infinite-time concentration for admissible parameters, not necessity for every linearly unstable parameter. Uniform bounds below and finite-time blowup above now fully establish source qualitative phase assertions for d1 and stated higher-d separable model.

Potential broader extensions not claimed: sharp critical coupling threshold or all linearly unstable initial states, exact blowup rates or convergence profile at finite singular time, generic W supercritical, spatially singular kernels, quotient growth alone with arbitrarily large decay rates, nonlinear memory diffusion. No unvalidated physical claims. Audit requested on divergence-only dual smoothing, running maximum, product reduction/symmetries and positivity comparison, exact source and latest priority.