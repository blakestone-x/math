# Exact logarithmic diffusion exponent in a natural-scale quenched radius model: all renewal-patch parameters

Two independent internal mathematical and source audits passed; priority provisional. This is a rigorously specified natural-scale Itô realization of the source's spatial patch disorder, not an assertion about every alternative diffusion-interface convention or their particular numerical integrator.

## 1. Source, statement and scope

P. Massignan, C. Manzo, J. A. Torreno-Pina, M. F. García-Parajo, M. Lewenstein, G. J. Lapeyre Jr., *Nonergodic Subdiffusion from Brownian Motion in an Inhomogeneous Medium*, Phys. Rev. Lett. 112 (2014) 150603, DOI10.1103/PhysRevLett.112.150603, arXiv:1401.6110v4 https://arxiv.org/pdf/1401.6110v4 (22 Sep 2014). Direct source Table I PDF index1 lists the one-dimensional quenched radius model (QRM) regime II, γ>σ+1, as unknown, and PDF index3 Outlook also explicitly asks for transition lines γ=σ and γ=σ+1. The source introduces iid patch pairs (D,r), near-zero density proportional to D^{σ−1}, σ>0 (Eq3), conditional radius mean D^{(1−γ)/2}, and discusses deterministic r=D^{(1−γ)/2} on p2. Patch environments fixed along a trajectory, repeated visits recover same patch values. It explicitly notes simulation step-length dependence of interface behavior in the annealed-vs-quenched discussion. The accessible version does not prescribe an Itô/Stratonovich/Fick transmission boundary condition at patch interfaces. The source's gamma-density simulations are not exactly the bounded-D subclass treated below; bounded D is compatible with their near-zero density and rapid upper decay assumptions. Neither a literal disproof of an unspecified simulation nor a universal interface law is claimed.

We take the following precise deterministic-radius QRM: let (D_j)_{j∈Z} be iid in (0,1] with P(D_j≤u)∼C u^σ as u↓0 (C,σ>0). Fix real γ and let patch length L_j=D_j^{(1−γ)/2}. Multiplying all lengths by a positive constant, e.g. choosing diameter rather than radius, makes no difference to the exponent proved below. Lay the patches consecutively in R, with origin at the center of patch 0 and independent patches on both sides. Let D(x)=D_j on each open interval; values at boundaries don't matter. Define X to be the continuous natural-scale diffusion with local generator D(x) ∂², equivalently the weak Itô solution dX=√(2D(X)) dW with natural-scale gluing. Define its ensemble MSD M(t)=E_{environment,Brownian}[X_t²]. Then the limit
  β=lim_{t→∞} log M(t)/log t
exists, and is exactly 2/z, with
  z=max(2, 1+(γ+1)/(2σ))                 when γ−1 < 2σ,
  z=2γ/(γ−1)                              when γ−1 ≥ 2σ.
The two branches agree where γ−1=2σ (which requires γ>1). Thus
  β=min(1, 4σ/(2σ+γ+1)) in the finite-mean patch-length regime when γ+1>0;
  β=1 in that regime if γ+1≤0;
  β=(γ−1)/γ in the infinite-mean patch-length regime.
The formula β=2/z avoids meaningless negative denominators outside subdiffusion. In particular this supplies the previously unknown region-II exponent for this explicitly specified deterministic-radius Itô model, and also its transition lines, including possible normal diffusion despite the source's annealed-based region designations. It is a logarithmic exponent theorem, not an exact asymptotic coefficient or slowly varying correction. It neither proves nor refutes the unspecified interface convention of the source's reported numerical formula in its regime I. No higher-dimensional patch geometry or time-averaged fluctuation law asserted.

Important prior: Fontes–Isopi–Newman, *Random walks with strongly inhomogeneous rates and singular diffusions: convergence, localization and aging in one dimension*, arXiv:math/0009098, https://arxiv.org/abs/math/0009098 , Ann. Probab. 30 (2002) 579–604, already proves scaling of lattice trap random walks by stable random speed measures, with the familiar exponent 2α/(1+α). We use the classical natural-scale random-speed-measure/Brownian representation and do not claim that mechanism or trap exponent is novel. For γ=1 the patch lengths are constant and the exponent matches that established trap scaling. The new candidate identifies the correlated physical patch length and diffusivity speed-mass exponent and establishes an *annealed MSD* theorem in both finite and infinite mean length regimes, with direct continuous patch crossing bounds. Akimoto–Yamamoto arXiv:1605.01174 §6 printed p11 discusses the QRM connection and repeats 1D trap exponent for finite second patch moment in their context, and conjectures higher-dimensional correspondence; our precise Itô interface model and inverse-clock treatment do not automatically coincide with their convention either. Searches exact source ID, author/title, QRM regime II, random speed measures and correlated radius, as well as indexed certXiv/aiXiv/WRS/LeftToSolve/Hexagon queries, did not identify exact theorem; not exhaustive. Live GitHub exact arXiv1401.6110 query returned no matches before investment. Priority provisional; no first claim.

## 2. Construction, tail parameters, and exit Green function

Take independent Brownian B with generator ∂² (variance2 per unit time). Almost surely all patches locally finite since sums of iid positive lengths diverge in both directions (no need finite mean). On compact intervals the speed density w(x)=1/D(x) is bounded and at least1. Set A_s=∫_0^s w(B_u)du, continuous strictly increasing to∞, and let a(t) be its inverse. Then X_t=B_{a(t)}, a(t)≤t. Conditional on environment, a(t) is a bounded Brownian stopping time, so X is a continuous martingale with quadratic variation 2a(t), and E X_t^4≤Ct² by Brownian maximal moments or martingale inequalities. Standard inverse-clock calculus gives a'(t)=D(X_t) a.e.; hence the specified local Itô model. Its mean-square growth is exactly ensemble unconditional as in the source. Neither an impenetrable nor a sticky interface added; time change preserves Brownian spatial paths.

For R>0 let τ_R be first X exit from (−R,R). Conditional on environment, τ_R=A_{ρ_R} where ρ_R is Brownian exit time. Brownian killed Green function on (−R,R) for generator ∂² is nonnegative and ≤C R, so
  E_B τ_R ≤ C R ∫_{−R}^R w(x)dx.                     (1)
For Brownian started x<b and stopped on first hitting b, the Green occupation density on (−∞,b) is
  G_b(x,y)=b−max(x,y),  y<b.                          (2)
This follows by solving −G''=δ_x with zero at b, bounded toward −∞, or limit from finite intervals. Used below only on finite interior subsets, where the occupation expectation finite. For occupation J=∫_0^{ρ_b}1_I(B_u)du of bounded interval I⊂(−∞,b), the Markov property and Tonelli give E_x J=∫_I G_b(x,y)dy and E_x J²=2∫_I G_b(x,y)∫_I G_b(y,z)dzdy (standard Kac second moment, direct time-order integral).

Write W_j=L_j/D_j=D_j^{−(γ+1)/2} for total speed mass in a patch. When γ>−1, P(W>x)∼C x^{−α}, α=2σ/(γ+1); otherwise W≤1. If γ>1, P(L>x)∼C x^{−a}, a=2σ/(γ−1), and L≥1. If γ≤1, L≤1 and E L>0 finite. Hence E L<∞ precisely when γ−1<2σ, except γ−1≤0 automatically so. At a=1 infinite mean by the positive tail constant. In the finite mean case put z=max(2,1+1/α), taking 1/α=0 if γ≤−1. In the infinite mean case write p=2/(γ−1)>0, so D=L^{-p}, W=L^{p+1}, α=a/(p+1)<1, and z=p+2. All constants below depend on the fixed distribution and parameters, never t.

## 3. Lower MSD exponent via typical speed mass and martingale stopping

We first show for any fixed η>0, as R→∞,
  P_env( ∫_{−R}^R w(x)dx ≤ R^{z−1+η})→1              (3)
(up to harmless constants absorbed in η).

If E L finite, by ordinary strong law at most C_0 R patches on each side intersect (−R,R) with probability→1, taking C_0 sufficiently large (initial half patch only decreases needed count). Their total mass is bounded by W_0 and the sum of first ceil(C_0 R) W_j on each side. For iid W with tail exponent α>0, for every κ>0 sums of N samples are O_P(N^{max(1,1/α)+κ}) in the stronger high-probability power sense. For α>1 use finite mean and Markov; for α≤1 choose q<α∧1 with q arbitrarily close to α, then (Σ W)^q≤Σ W^q and E W^q finite, Markov shows Σ W≤N^{1/q+κ'} with probability→1; q→α gives asserted exponent. The bounded-W case trivial. This gives (3).

If E L infinite, a≤1. For any κ>0, among first N_R=ceil(R^{a+κ}) patches on a given side, the probability there is no length>2R is at most exp[−c N_R R^{-a}]→0. Such long patch guarantees their successive covered length exceeds R, so number of intervals intersecting (−R,R) is at most N_R+1 per side with probability→1. Bound full masses, including terminal partial intervals, by sum first N_R W_j and W_0. Their α=a/(p+1)<1, hence the same power bound yields mass ≤R^{(a+κ)(1/α+κ')} with probability→1. Choose κ,κ' small relative to η to get exponent p+1+η=z−1+η. No stationarity of the size-biased environment at origin used; initial patch ordinary iid. This proves (3) also at the a=1 transition.

Fix ε>0 with 1/z−ε>0 and take R=t^{1/z−ε}. Choose η sufficiently small that R^{z+η}=o(t). On environmental event (3), (1) and conditional Markov give P_B(τ_R>t)≤C R^{z+η}/t→0. Thus P(τ_R≤t)→1 annealed. Optional sampling of nonnegative submartingale X_s² at τ_R∧t (bounded stopping time, square integrable) gives
 M(t)≥E X_{τ_R∧t}²≥R² P(τ_R≤t)=t^{2/z−2ε}(1−o(1)).
It is not necessary that X remains far from origin after exiting; the martingale inequality is exactly what transfers exit lower bound to MSD at time t. Lim inf log M/log t≥2/z.

## 4. Fast crossing of a single long patch is exponentially unlikely

This lemma is needed to control annealed tails when patch lengths have divergent variance, not merely typical exit time. For Brownian starting at 0 and stopped at first hitting h>0, let J=∫_0^{ρ_h}1_{(0,h)}(B_s)ds. Then
 E exp(−λJ)=1/cosh(h√λ).
Indeed piecewise bounded C¹ solution of u''=λ1_(0,h)u on (−∞,h), u(h)=1, bounded at −∞, is constant left of0 and cosh(√λ x)/cosh(√λ h) on [0,h]. The matching derivative at0 is zero; optional stopped exponential Feynman–Kac (or elementary piecewise Itô without local-time term) gives identity since Brownian ρ_h finite a.s. Consequently for s>0, Markov and cosh≥e^{h√λ}/2 give
 P(J≤s)≤2 exp(−h²/(4s))
by optimizing √λ=h/(2s).

For γ>1, if a patch has length L≥h and D=L^{-p}≤h^{-p}, traversing distance h into it after first reaching its left endpoint requires accumulating at least J/D units of physical clock, with J occupation of its first h stretch; extra excursions outside patch only add nonnegative time. Hence conditional on environment, by Brownian strong Markov at this endpoint,
 P(traverse first h stretch within total available time t)≤2 exp(−h^{p+2}/(4t)).       (4)
Same bound for leftward paths, and from center of the initial patch for a partial length h if that half-patch ≥h (then whole length≥h). For bounded-length γ≤1 none of this truncation is needed. The bound applies to first passage even with arbitrary recrossings, not independent step approximation.

## 5. Independent patch blocks enforce large crossing clocks

For upper MSD if z=2, bounded D gives M(t)=2E a(t)≤2t immediately. Assume henceforth z>2.

### 5.1 Finite mean length, α<1

For fixed t large take q=ceil(C_1 t^{1/z}) with C_1 large fixed; divide successive fresh patches on right of initial patch into disjoint groups of q. We give a uniform positive chance that crossing one entire group from its left to right endpoint costs >t, based only on that group's environment and independent Brownian segment. In first floor(q/2) patches look for W∈[q^{1/α},2q^{1/α}]. Tail asymptotic gives probability each ∼C(1−2^{-α})/q; chance at least one bounded away from0. Choose the earliest such patch I, length l. If γ≤1, l≤1; if γ>1 finite mean then l=W^{(γ−1)/(γ+1)}=O(q^{(γ−1)/(2σ)})=o(q) because γ−1<2σ. Thus l≤Cq in either case. Independently last ceil(q/2) patches have summed length ≥c_0 q with probability→1 by LLN and positive finite mean. Consequently with probability≥p_0>0 (uniform large q) the selected trap is followed by room of length c_0 q inside same group. Define b=right endpoint of I plus c_0 q/2, within this group, and x=midpoint of I.

Starting Brownian at x until first hitting b, its occupation J of I has E J≥c q l by (2), since b−max(x,y)≥c_0 q/2 for y∈I. Also G_b(y,z)≤c_0 q/2+l≤Cq for y,z∈I, so E J²≤C q² l² by Kac formula. Paley–Zygmund gives P(J≥c' q l)≥p_1>0 uniformly such environment. Any Brownian path crossing group must first hit x before b. By strong Markov at x and ignoring all other nonnegative clock portions, physical group-crossing time exceeds c' q l/D=c' q W≥c' q^{1+1/α}=c' q^z≥t with probability≥p_1, choosing fixed C_1 large. This argument uses actual occupation in a possibly very short trap and can include excursions well to the left; it does not force the particle to stay in that trap.

### 5.2 Infinite mean length, a≤1

Take q=ceil(C_1 t^{a/z}), z=p+2. In one group of q independent patches the probability at least one L≥C_2 t^{1/z} is bounded below p_0>0, since tail ∼C L^-a. To cross this entire patch requires traversing at least h=C_2 t^{1/z}; (4) bounds probability of that partial crossing within t by 2 exp(−C_2^{p+2}/4). Choose C_2 large for this to be <1/2. Thus conditional good group environment, crossing time>t with probability≥p_1=1/2. No need to control group physical width or finite mean lengths.

### 5.3 Many groups cannot be crossed by physical time t

Fix environment. Brownian segments between first hitting successive group endpoints (in operational time) are independent conditional on environment, by strong Markov at these deterministic-given-environment spatial levels, despite the segments' excursions back into earlier groups. In each segment meeting good environment, the time portion studied in §5.1 or §5.2 is contained within it, with conditional probability≥p_1 of being >t. Therefore probability of hitting end of K groups by total physical time t is at most product over groups of (1−p_1 1_good). Each good criterion is measurable in that group's own iid patches only and independent of the others. Integrate over environment to obtain bound (1−p_0 p_1)^K. Ignoring initial half-patch clock only enlarges this probability. Left direction identical. With K=ceil(t^ε) the chance of reaching the Kth group endpoint on either side by t is superpolynomially small. This step does not assume actual successive crossing times independent annealed, which could fail due recrossings; it uses only independent sufficient environment events and conditional Brownian segment independence with uniform delay bounds.

## 6. Spatial upper tail and annealed moment transfer

Let J=K q=polynomial in t count of fresh patches on each side before that endpoint. Assume first γ>1. Put h=t^{1/(p+2)+ε}. For each of the first J patches that has length≥h, by (4) the annealed probability of crossing even its first h stretch after entering it from origin side by physical time t is at most 2 exp(−t^{(p+2)ε}/4), uniformly in its environment and random first-entry time (time available≤t). Union over polynomial J and the initial half-patch gives superpolynomial error. On complement of this and the many-group event, reaching position R>0 by t implies it lies before Jth patch endpoint, and every completed patch length and the traveled part of final patch are bounded by h (initial traveled portion also ≤h). Thus maximal rightward distance ≤2h+∑_{j=1}^J min(L_j,h), with harmless extra h for endpoint indexing. Similarly left. This reduction handles heavy-tail patch lengths directly; using untruncated spatial lengths would fail when E L² diverges.

For independent bounded variables Y_j=min(L_j,h), convexity of exp on [0,1] gives E exp(Y_j/h)≤1+(e−1)E Y_j/h. Hence
 P(∑_{j≤J}Y_j>u)≤exp[−u/h+(e−1)J E Y_1/h].         (5)
If finite mean length, E Y_1≤C, J=O(t^{1/z+ε}); since z<p+2 for subdiffusive finite-mean a>1, take R=t^{1/z+3ε}. (Indeed z=1+(p+1)/a<p+2.) Then R≫h, R≫J E Y_1, and (5) for u=R−2h decays exponentially in a positive power of t, hence superpolynomially.
If infinite mean a<1, E Y_1≤C h^{1−a}; if a=1, ≤C(1+log h) by integrating tail. Here J=O(t^{a/z+ε}) and z=p+2, h=t^{1/z+ε}. Thus J E Y≤O(t^{1/z+(2−a)ε}) for a<1, or O(t^{1/z+ε}log t) for a=1. Again R=t^{1/z+3ε} much larger than both and h, giving superpolynomial tail from (5). At a=1 no log precision claimed but exponent correct.

If γ≤1, L≤1, so after fewer than J patch crossings spatial range ≤J+1 deterministically. The many-group bound alone yields superpolynomial probability of reaching R=t^{1/z+3ε}. This handles even arbitrarily small local patch lengths (local finiteness already established).

Combining:
  P(sup_{s≤t}|X_s|>t^{1/z+3ε})=o(t^{-A}) for every fixed A>0
for each fixed ε>0 in subdiffusive z>2 regimes. Constants may depend on ε and distribution; this is not an exact stretched-exponential limiting tail. For MSD integrate crudely but rigorously using fourth moment:
  M(t)≤R² + (E X_t^4)^{1/2} P(|X_t|>R)^{1/2}
      ≤ t^{2/z+6ε}+Ct·o(t^{-A/2}).
Take A large and ε↓0. This gives lim sup log M/log t≤2/z; coupled with §3 completes theorem. (For any fixed q≥1 the same proof and optional sampling of |X|^q, convex submartingale, also yields logarithmic exponent q/z, using Brownian 2q moment, though the main source-relevant statement is EMSD.)

## 7. Interpretation and limits

The decisive effective trap variable when mean patch length is finite is the *speed mass* L/D, not the per-patch center-exit time L²/D. A slow short or long patch can be revisited before moving a macroscopic distance; Brownian accumulated local time over spatial range gives clock scale R times speed mass. When mean length is infinite, long patches occupy spatial macroscopic spans and their own crossing law sets scale R^{p+2}. This yields the stated explicit logarithmic phase diagram for the natural-scale model, including the transition γ−1=2σ. The source's reported Table I regimes were defined by moments of independent duration and radius in annealed models; they need not be the phase boundaries of this mathematically specified quenched interpretation. No statement about source simulation implementation or interface choice is inferred. Bounded diffusivity, deterministic radius given D, origin in ordinary (not spatially size-biased stationary) patch, and full annealed environment expectation are essential explicit assumptions of this work. No arbitrary joint radius law, actual measured biological diffusion, device inference, exact constants, logarithmic correction factors, or broader source conjecture is claimed. Independent cold audit requested.