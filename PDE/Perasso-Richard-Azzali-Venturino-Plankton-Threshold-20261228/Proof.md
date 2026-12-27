# Exact extinction–persistence threshold, critical algebraic profile, and predator-free equilibrium existence for the Perasso–Richard–Azzali–Venturino water-column model

Mathematical candidate 2026-12-28. No public edits. Source Perasso, Richard, Azzali, Venturino, Well-posedness, positivity, and time asymptotics properties for a reaction–diffusion model of plankton communities, involving a rational nonlinearity with singularity, Studies in Applied Mathematics 146 (2021), 211–232, DOI 10.1111/sapm.12345; arXiv:1902.00752v2 (11 Sep 2020), direct https://arxiv.org/pdf/1902.00752 and source record https://iris.unito.it/handle/2318/1765011. Their Eq(1)–(3) and Assumption1 specify the exact original model; Corollary9 proves extinction under crude mp>r/χ only, §4 p19 explicitly leaves the complementary region and existence of nontrivial equilibria open. Here the sharp prey extinction/persistence criterion is the invasion eigenvalue, including exact critical 1/t profile, and all positive-invasion regimes admit predator-free positive nutrient/prey equilibrium. We also prove global absorbing bounds omitted from their theorem beyond the crude threshold. No assertion of a predator coexistence equilibrium, uniqueness or stability of prey equilibrium, or predator persistence. No empirical ecological conclusions.

Prior: principal-eigenvalue population extinction/persistence thresholds and steady-state existence for water-column systems have substantial literature. Mei–Hsu–Wang, Growth of single phytoplankton species with internal storage in a water column, DCDS-B21 (2016) 607–620, DOI 10.3934/dcdsb.2016.21.607, https://www.math.nthu.edu.tw/~sbhsu/DCDSBMeiWangHsupdfs.pdf, internal quota/sinking model already has eigenvalue threshold. Du–Hsu, Concentration phenomena in a nonlocal quasilinear problem modelling phytoplankton I: existence, SIAM JMA40 (2008) 1419–1440, direct https://www.math.nthu.edu.tw/~sbhsu/SIAMDh2008.pdf Eq1.1 has distinct nonlinear taxis, minimum resource-light law and Robin nutrient inflow, proving positive steady states. DCDS-B DOI10.3934/dcdsb.2020359 gives threshold and persistence for two competing phytoplankton species with recycling; related 2026 mycoloop and river predator-prey literature different PDE/ODE structures and boundary conditions. We do not claim novelty of invasion eigenvalues or persistence mechanisms generally. Specific new scope is original mixed Dirichlet/Neumann nutrient and Neumann prey coupled to spatially uniform predator ODE, both source light attenuation laws, source entire nonlocal functional response class, exact critical profile. Current repo exact source ID and names search returned no hits, targeted source/citing and indexed specialty searches surfaced original and these related results, no matching exact theorem. Priority provisional. Independent audit required.

## 1. Exact model and statement

On h∈[0,H], let n,p≥0, z≥0 solve original source Eq(1):
 n_t=D n_{hh}−a(n,p,h)p,
 p_t=D p_{hh}+a(n,p,h)p−z g(p)(h)−mp p,
 z'=(k/H)z∫_0^H g(p)(h)dh−m z.
Boundary n_h(t,0)=0,n(t,H)=nH, p_h(t,0)=p_h(t,H)=0. D,H,r,χ,k,m,mp>0, nH≥0, attenuation constants γ,ν≥0. Let f(n)=n/(1+χn) and a(n,p,h)=A(p,h)f(n), with either
 A=r exp(−γh) (prescribed depth decay), or A=r exp(−ν∫_0^h p(x)dx) (self-shading).
Source Assumption1: g maps nonnegative L∞ to nonnegative L∞, locally Lipschitz in L∞, and 0≤g(p)(h)≤L_g p(h) a.e. for fixed L_g>0, all p≥0. This includes source Holling/Ivlev examples and genuinely nonlocal g. Define A0(h)=A(0,h), a0=A0 f(nH). Let λ be the largest eigenvalue of selfadjoint L=D∂_{hh}+a0−mp on [0,H] with Neumann boundary, φ>0 its eigenfunction normalized ∫φ²=1. This λ may be negative. In self-shading case λ=r f(nH)−mp and φ=H^{-1/2}; prescribed light gives standard Neumann Sturm–Liouville variational root.

For arbitrary nonnegative bounded initial n0,p0,z0, use the nonnegative global mild solution, with positive-time regularization; no assertion of L∞ norm continuity at t=0 for arbitrary discontinuous initial data or incompatible boundary trace (heat semigroup only strongly continuous on suitable continuous functions). The source's finite-time well-posedness/positivity mechanism is prior; a self-contained mild argument below addresses this scope.

The theorem:

A. All solutions have uniform ultimate bounds on ||n||∞,||p||∞,z depending only on parameters, not initial state. If nH>0, n ultimately uniformly bounded below by positive parameter constant.

B. If λ≤0 then p,z→0 and n→nH uniformly (z scalar), for all initial data. If λ<0 and p0 not identically zero, more precisely there is a data-dependent c>0 with e^{-λt}p(t)→c φ uniformly, and n−nH,z decay exponentially. If p0=0, p stays0, n follows mixed heat and z=e^{-mt}z0.

C. If λ>0 and p0 not identically zero then liminf_{t→∞} min_{h∈[0,H]}p(t,h)≥c*>0, with c* depending only on parameters. In particular λ≤0 is the exact universal prey-extinction criterion, not just sufficient. Predator persistence not asserted.

D. Critical λ=0 and p0 nonzero: necessarily nH>0, define positive mixed-boundary response
 w1=(−D∂_{hh})_{ND}^{−1}(a0 φ),  w1'(0)=0,w1(H)=0.
Set B(h)=A0(h) f'(nH) w1(h) for prescribed attenuation, or
 B(h)=r f'(nH) w1(h)+r ν f(nH)∫_0^h φ(x)dx
 for self-shading. Let C=∫φ(h)^2 B(h)dh>0. Then
      t p(t,·)→φ/C,    t(nH−n(t,·))→w1/C
 uniformly; z decays exponentially. No smoothness of g beyond Assumption1. This is exact leading coefficient and profile, not just order.

E. A nonnegative nontrivial equilibrium exists iff λ>0 (nontrivial means not (nH,0,0)); for λ>0 there exists one (n*,p*,0) with n*,p*>0 everywhere and n*≤nH. This is a predator-free equilibrium, not claimed to have z*>0. All λ≤0 equilibria are trivial by B. No uniqueness/attraction claim.

## 2. Mild solution and elementary comparisons

Use positive heat semigroups S_N(t) (two Neumann) and S_M(t) (Neumann at0, Dirichlet0 atH). Let w=n−nH. Mild system with homogeneous w boundary is given by these semigroups and bounded-on-balls locally Lipschitz nonlinearities away from n=−1/χ. One can first extend f below zero by f(n_+) on all R and evaluate g on p_+; truncate remaining nonlinearities outside large balls, then contraction on bounded functions continuous in L∞ for positive times, with sup norm on (0,T] and prescribed bounded initial data. Heat initial term continuous there, and bounded strongly measurable forcing yields well-defined mild integrals in L∞ (alternatively solve on L² by same kernels with L∞ sup bound). For clarity bounded continuous initial data satisfying nutrient trace give ordinary C-time fixed point even at0; arbitrary bounded measurable initial data give same contraction on (0,T] since S(t)u0 norm-continuous for t>0, while heat semigroup approaches u0 in L² as t↓0. Nonlinear terms strongly measurable there. Shifted positive cone preservation by source Assumption1 (g(p)≤L_g p); equivalently n satisfies heat with sink coefficient ≥0 and nonnegative boundary, p satisfies linear equation with bounded coefficient a−mp−z g(p)/p where quotient defined0 at p=0, and z scalar exponential law. For a direct invariance construction, choose large L on bounded ball: on positive n,p,z, source terms +L times variable nonnegative because n-consumption ≤C n, predation ≤L_g z p; n shifted homogeneous boundary handled by unshifted inhomogeneous heat equation with nonnegative boundary, preserving positivity. Picard in positive cone with e^{-Lt} damped semigroups; uniqueness. Thus extension agrees original nonlinearity and denominator never singular.

n≤nH+S_M(t)(n0−nH)_+ ≤ nH+C(n0)e^{-σ_M t} for t≥1, since n sinks only and mixed heat stable. Also n≤max(nH,||n0||∞). a≤r/χ. p_t≤D p_{hh}+(r/χ)p, hence p bounded on finite time. z'≤z(k L_g/H)∫p, giving finite-time bound; global continuation. These comparisons valid weakly/mildly by positivity. For positive t, heat convolution maps bounded forcing into spatially continuous functions, so n,p continuous with traces; local time L∞ norm continuity and boundedness valid after any positive time. Tested evolution identities used below follow by dual semigroup with smooth test functions in generator domains, avoiding unjustified classical pointwise derivatives for arbitrary L∞ g. 

If p0 nonzero then p(t,h)>0 at positive times, from lower comparison on each bounded finite time interval to e^{-C(t−s)} S_N(t−s)p(s). q(t)=∫φ p>0. By φ positive min/max on compact interval, q comparable to P(t)=∫p. On any interval where z bounded, comparison gives for t≥s
 e^{-C(t−s)} S_N(t−s)p(s)≤p(t)≤e^{G(t−s)} S_N(t−s)p(s)
with G=r/χ and C=mp+L_g sup z. Neumann kernel at fixed time1 bounded above and strictly positive below on compact square. Thus for all t≥1
 ||p(t)||∞≤K P(t−1) (upper independent of z).
With uniform bound on z at late times, also min_h p(t,h)≥c P(t−1), and q(t)≥e^{-C'} q(t−1), either from lower comparison or weighted equation, where C' parameter bound. Consequently ||p(t)||∞≤C'' q(t) at late times.

## 3. Absorbing estimates despite open nutrient boundary

Let V=P+Hz/k. Exact cancellation of predation gives
 V'=∫ a p−mp P−m Hz/k ≤∫a p−m0 V,   m0=min(mp,m)>0.
A plain all-species mass estimate fails due open nutrient boundary. Introduce ψ∈C²[0,H], 0≤ψ≤1, ψ'(0)=0, ψ(H)=0, ψ=1 on [0,H−δ] with δ small. Let W=V+∫ψ n≥V. Test nutrient equation against ψ in mixed generator domain (using n−nH):
 (∫ψ n)'=D∫ψ''(n−nH)−∫ψ a p.
So
 W'≤−m0 V+D∫ψ''(n−nH)+∫(1−ψ) a p.
For sufficiently late t (depending on initial data), n≤nH+1 by comparison. Replace V by W−∫ψ n and bound second term by parameter constant C_ψ. Last term ≤(r/χ)δ||p(t)||∞≤C δ P(t−1)≤Cδ W(t−1) from preceding fixed-time heat upper. Constant C independent δ. Choose δ∈(0,H) so ε=Cδ<m0/2. Then after initial data dependent time t0≥1,
 W'(t)≤−m0 W(t)+C_ψ'+ε W(t−1).
For self-contained delay estimate take L=C_ψ'/(m0−ε) and small η>0 with η<m0−ε e^η. Exponential barrier L+B exp(−η(t−t0)) is strict supersolution to scalar delay inequality (B>0), choose B covering initial history [t0−1,t0]. First crossing comparison, equivalently compare successive unit intervals via integrating factor, yields W≤barrier. Thus limsup W≤L parameter-only, p∞ follows heat upper and z from V. This proves uniform ultimate bound. If nH>0, once p≤Pmax pointwise, nutrient has lower equation n_t≥D n''−r Pmax n, same mixed boundary. Its positive stationary solution nbar(h)=nH cosh(√(rPmax/D)h)/cosh(√(rPmax/D)H); compare starting zero at sufficiently late time, n≥nbar−exp(t(D∂²_M−rPmax))nbar. Uniform positive lower after another finite time by mixed heat stability, independent initial. This uses f(n)≤n and A≤r. 

## 4. Extinction and exact subcritical asymptotic

Because n−nH positive part ≤C(n0)e^{−σt}, and A(p)≤A0, 
 a(n,p,h)≤a0(h)+C(n0)e^{−σt}.
Weighted prey equation against φ in Neumann domain:
 q'=λ q+∫ φ(a−a0)p−z∫φ g(p) ≤(λ+C(n0)e^{−σt})q.
For λ<0 this gives q(t)≤C e^{λt}, then uniform p decay by heat at time1. Predator z'≤(k L_g P/H−m)z implies exponential decay eventually (indeed z=O(e^{-mt}) since P integrable). Mixed nutrient w=nH−n solves w_t=D w''+a p with homogeneous mixed boundary; Duhamel, stable semigroup and exponential source imply w decays exponentially with some parameter rate (at coincident exponent allow t factor, still exponential at slightly smaller rate).

Suppose λ=0. Multiplying q by exp(−∫_0^t C e^{−σs}ds) gives nonnegative nonincreasing function; hence q has finite limit. If limit positive then P comparable q bounded below; after absorbing bound, fixed-time heat lower yields p≥c>0 pointwise eventually. Also n≥c'>0 since λ=0 implies nH>0 (mp>0), and A≥positive constant (first light r e^{-γH}, second r e^{-ν Pmax}). So uptake a p≥c''>0 eventually. Duhamel for w=nH−n gives eventually w≥positive constant on interior interval [0,H/2], since last unit forcing uniform positive and mixed heat positive there, initial contribution negative part decays uniformly. Globally n−nH excess decays. Therefore on [0,H/2], f(n) below f(nH) by a fixed positive gap, A≤A0 and A0≥positive, yielding a−a0≤−c''' there. Since p and φ positive lower, q'≤C e^{-σ t}q−c4 eventually, contradiction nonnegative q. Thus q→0; p∞→0 by heat, predator decays exponentially by scalar bound, nutrient converges uniformly via stable mixed heat with forcing ap→0. Identically zero prey case immediate. 

For λ<0 and p nonzero, now |q'/q−λ|≤||a−a0||∞+L_g z is integrable (a−a0 Lipschitz in n and p on bounded sets, including self-shading). Thus e^{-λt}q→c∈(0,∞). Let Π be L² projection onto φ. Complement operator S_L(t)(I−Π) has uniform C→C exponential bound C e^{(λ−σ_gap)t} by spectral theorem in L² and fixed positive-time L²→L∞ regularization of bounded-potential Neumann semigroup, and bounded small-time operators. Then v=(I−Π)p obeys Duhamel with forcing (I−Π)[(a−a0)p−zg(p)], whose sup norm divided by exp(λt) tends0 by uniform p≤Cq and decay of coefficient errors. Multiply convolution by exp(−λt) and use stable kernel + vanishing forcing; e^{-λt}v→0. Hence exact subcritical profile.

## 5. Uniform positive prey persistence if λ>0

After absorbing time, q'/q≥−C0 from weighted equation and g≤L_g p, p,n,z uniformly bounded. Let δ>0 be small. On any interval [a,b] after absorbing time on which q(t)≤δ, P(t)≤C δ throughout, hence z'≤−(m/2)z for δ sufficiently small. For t≥a+1 in interval, heat upper gives ||p(t)||∞≤Cδ, so |a p|≤Cδ. Mixed nutrient Duhamel from a+1 and stable heat yields ||n(t)−nH||∞≤ C exp(−σ_M(t−a−1))+Cδ for t≥a+1, with parameter constants by absorbing bounds. In self-shading |A(p)−A0|≤C P≤Cδ; prescribed A constant. Choose δ small enough and then τ≥1 large enough, depending only parameters, so that for all t∈[a+τ,b], ||a−a0||∞+L_g z(t)≤λ/2. Weighted equation then gives q'≥(λ/2)q. These are uniform low-prey interval estimates, not a mere instability linearization.

Any nonzero trajectory must reach δ sometime after absorbing time: otherwise it remains below δ and eventually grows at rate≥λ/2 forever, impossible. Thereafter each connected excursion with q<δ starts at levelδ. First τ time units q cannot drop below δ e^{-C0 τ} by global lower bound; after τ, q increasing as long as low excursion persists. This proves liminf q≥δ e^{-C0τ} uniformly. Fixed-time heat lower gives liminf min_h p≥c*>0. It applies irrespective of z0≥0 and no prey loss mechanism besides source g; no persistence of predator inferred.

## 6. Exact critical nonlinear relaxation

Take λ=0 and p0 nonzero. Section4 gives uniform p→0,n→nH,z exponential. Thus |q'/q|≤||a−a0||∞+L_g z→0. In particular q is asymptotically slowly varying under fixed additive translations: q(t−s)/q(t)→1 for each fixed s, and for any η>0, for large a and t≥s≥a,
 e^{−η(t−s)}≤q(s)/q(t)≤e^{η(t−s)}.
Also q(t)≥Cη e^{−η t}, so exponential decays are negligible relative q. As before ||p||∞≤Cq. 

Use Duhamel on spectral complement v under L (largest eigenvalue0, complement strictly negative gap); forcing sup=o(q). Divide by q(t). Initial contribution from any fixed sufficiently late a vanishes by q subexponential, and convolution bound ∫_a^t C e^{-σ(t−s)} o(q(s))/q(t) ds→0: choose η<σ, split bounded lag and large lag or bound sup of forcing ratio over late times; earlier finite part decays. Therefore p/q→φ uniformly. 

Mixed nutrient deficit w=nH−n obeys w_t=D w''+a p; forcing/q→a0 φ uniformly because p/q→φ and a→a0. Divide mild equation by q(t), initial term vanishes, for each fixed lag u, q(t−u)/q(t)→1, use above exponential domination with η<σ_M. DCT yields w/q→∫_0^∞ S_M(u)(a0φ)du=w1 uniformly in C[0,H]. This vector is continuous positive on [0,H), zero at H, by mixed ODE or positive heat. Also z/q→0 as z exponential and q subexponential. 

Since w=O(q) and p=O(q), expand f(nH−w)=f(nH)−f'(nH)w+O(w²) uniformly. Prescribed attenuation gives (a−a0)/q→−A0 f'(nH) w1. For self-shading expand exp(−ν∫_0^h p)=1−ν∫_0^h p+O(q²), uniformly, giving additional term −rν f(nH)∫_0^h φ. Thus (a−a0)/q→−B as defined. Weighted equation at λ=0 now gives
 q'/q²=∫φ[(a−a0)/q][p/q]−(z/q)(∫φ g(p)/q)→−∫φ² B=−C,
since g≤L_g p and z/q→0. C>0 from f'(nH)>0, A0>0, w1 positive interior and φ>0. Therefore derivative of 1/q→C, integration gives tq→1/C, exact profiles follow. This is an actual dominant nonlinear correction coefficient at the borderline; no differentiability of g needed due predator exponentially negligible. The coefficient simplifies if self-shading absent; formulas are exact source model.

## 7. Existence of prey-positive predator-free stationary state

Assume λ>0. For each p∈C([0,H]), p≥0, define n_p to be unique solution of D n''=A(p,h)p(h) f(n), n'(0)=0,n(H)=nH, with 0≤n≤nH. Construct by minimizing over H¹ with fixed trace at H the strictly convex energy ∫[D|n'|²/2+A(p,h)p(h) F(n)] where F is primitive of monotone extension f(n_+) and F(0)=0. Coercive by fixed trace; weak lower semicontinuity and compact H¹→C in 1D. Truncation to [0,nH] reduces energy, unique by gradient strict convexity on affine trace space. Euler-Lagrange gives required ODE and natural boundary n'(0)=0; C² regularity for continuous p. If nH>0, nonzero boundary and ODE imply n_p>0 by uniqueness/no interior zero (also at Neumann1 end). For p in bounded C set, n'' bounded, derivatives bounded by n'(0)=0 and fixed trace, so compactness plus uniqueness give continuity of map p↦n_p uniformly (and indeed C¹).

Let a_p=A(p,h) f(n_p); choose M≥mp and large enough M+min a0−mp−λ>0. Consider compact positive map
 F0(p)=(-D∂²_N+M)^{-1}[(M−mp+a_p)p].
Positive resolvent has bounded continuous Green kernel on compact square (in 1D explicit cosh solutions); maps bounded sets compactly into C. Extend F0 to all C via p_+. For ε∈(0,1], solve
                   p=F0(p_+)+ε φ.
We prove existence by Leray–Schauder/Schaefer a priori bound on p=t(F0(p_+)+εφ), t∈[0,1]. All such p nonnegative since map positive, hence no positive-part issue. Applying elliptic inverse yields
 D p''+[t(a_p−mp)−(1−t)M]p=−tε(-D∂²_N+M)φ,
 Neumann boundary. From original fixed point and bounded resolvent kernel coefficients, ||p||∞≤C P+C uniformly t,ε, P=∫p. Integrate equation:
 [(1−t)M+t mp] P = t∫a_p p +t ε∫(-D∂²+M)φ ≤∫a_p p +C.
For nutrient stationary equation, test ψ mixed as in section3:
 ∫ψ a_p p =D∫ψ''(n_p−nH)≤C_ψ.
Remaining strip contribution ≤(r/χ)δ ||p||∞≤C δ(P+1). Choose δ small independent t,ε so absorb into left coefficient min(M,mp)>0. Thus P and sup norm uniformly bounded, closing Leray–Schauder homotopy. Existence of perturbed pε follows for every ε∈(0,1]. 

Cannot have pε→0 along ε↓0: a_p→a0 uniformly as p→0,n_p→nH (continuity). Test t=1 perturbed PDE against φ:
 λ∫φ p +∫φ(a_p−a0)p =−ε∫φ(-D∂²_N+M)φ<0.
For sufficiently small p, left≥(λ/2)∫φp≥0, contradiction. Thus ||pε||∞ bounded away from0. Compactness of F0 gives subsequence pε→p*>0 nontrivial in C, n_pε→n*. Passing fixed point yields predator-free stationary system. Positive p* everywhere by linear elliptic ODE with Neumann and nonnegative nonzero p*, positive n* by nH>0 and nutrient ODE, n*≤nH. This establishes one equilibrium distinct from trivial, not ecological coexistence. For λ≤0 source model extinction implies every equilibrium trivial, since predator equation with p≡0 requires z=0, nutrient mixed Laplace steady=nH. 

No claims about uniqueness of nontrivial equilibrium, predator invasion if positive mean food, or full attractor classification beyond exact prey threshold and above profiles. All D and original unshifted n conventions verified. Independent cold audits and broader priority review requested.