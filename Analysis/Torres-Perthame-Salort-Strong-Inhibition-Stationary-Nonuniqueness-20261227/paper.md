# Strong inhibition does not force a unique stationary state in the actual two-elapsed-time renewal equation: smooth strictly inhibitory examples with an interval of equilibria

Candidate complete negative answer for independent review, 2026-12-27. No settled priority or external validation.

## 1. Actual source, precise model and scope

Nicolás Torres, Benoît Perthame and Delphine Salort, *A multiple time renewal equation for neural assemblies with elapsed time model*, Nonlinearity 35 (2022), 5051–5075, DOI 10.1088/1361-6544/ac8714. Direct author preprint https://arxiv.org/pdf/2108.10577, v2 15 Sep 2021. Printed pp2–3 Eq(1), Assumption(2) and definition of inhibition, printed pp14–15 Eq(33)–(34), Thm4; §7 printed p20 raises strongly inhibitory stationary uniqueness explicitly, reducing it to the integral activity fixed point. This question does not impose monotonicity in either elapsed-time variable, a special threshold firing law, or an external transmission delay. The firing rate is a general bounded W^{1,∞}(D×R) function, with a positive lower bound for a>s≥σ, and inhibition means decreasing in activity X. Weak interconnection means small ||∂_X p||∞, for which source Thm4 proves uniqueness. Our counterexample satisfies substantially stronger positivity and smoothness, with ∂_X p strictly negative everywhere, but not the small-coupling hypothesis. No special refractory zero region is required by Assumption(2).

The source domain is D={(s,a):0≤s≤a}; s,a are respectively elapsed times since the last and penultimate discharge. The stationary equations are
(∂_s+∂_a)n+p(s,a,X)n=0,
n(0,a)=N(a)=∫_{u≥a} p(a,u,X)n(a,u)du,
X=∫_0^∞ N(a)da, ∫_D n=1.
Our use of u≥a simply implements the source convention that n vanishes outside D in its integral from 0. We keep precisely these equations and the source's instantaneous self-consistency. At a fixed X the linear problem has a unique equilibrium, as already established in the source; varying X is the essential issue.

**Theorem.** There exists a C∞ firing rate on D×R (restriction of a C∞ function near D), globally W^{1,∞}, with constants 0<m≤p≤M<∞ and ∂_X p<0 at every finite (s,a,X), for which the actual stationary equation admits a nonempty open interval of distinct positive activities X and hence uncountably many distinct probability equilibria. The rate genuinely uses the difference a−s. Moreover, there exists a strictly inhibitory C∞ rate satisfying the same positivity/boundedness with at least three distinct stationary activities certified by strict sign changes, so this finite multiplicity survives sufficiently small uniform perturbations of the firing rate within a common positive lower and upper bound.

## 2. Stationary firing map via successive interval chain

Use r=a−s≥0 for the previous completed interspike interval. For a frozen hazard h(s,r)>0 with m≤h≤M define
S_h(t|r)=exp(−∫_0^t h(v,r)dv),
k_h(t|r)=h(t,r)S_h(t|r), t≥0.
Then k_h is a Markov transition density for the next completed interval given previous interval r. It integrates to 1 since S_h(0|r)=1 and S_h(∞|r)=0. This is precisely the source integral operator T_X (Eq31 in preprint) in interval coordinates after mass normalization. We give an elementary proof of all properties needed rather than rely on unstated perturbation theory.

For any such hazard,
m exp(−Mt)≤k_h(t|r)≤M exp(−mt).
Thus the Markov operator K on signed L¹ densities, (Kf)(t)=∫ k_h(t|r)f(r)dr, has uniform minorization ε=m/M>0 against probability density M exp(−Mt). For m=M the operator is constant rank one; otherwise K=ε J+(1−ε)Q where Jf= (∫ f) M exp(−Mt), Q Markov. On zero-integral densities its norm is ≤1−ε. Iterating any probability density gives Cauchy convergence in L¹ by the contraction (or use Banach on the complete probability simplex), to the unique invariant density π_h. From the upper kernel bound π_h(t)≤M exp(−mt).

Define μ_h=∫ π_h(r)∫_0^∞ S_h(t|r)dt dr, and Φ(h)=1/μ_h, with 1/M≤μ_h≤1/m. Put X_h=Φ(h), N_h(r)=X_hπ_h(r), and
n_h(s,a)=X_hπ_h(a−s)S_h(s|a−s).
The transport equation follows because ∂_s+∂_a differentiates along r fixed. The boundary traces at s=0 are N_h. At discharge age t, the reset integral equals
∫_0^∞ h(t,r)X_hπ_h(r)S_h(t|r)dr=X_hπ_h(t).
The total population is X_h μ_h=1. Thus this is a stationary probability density for frozen h; if h(s,r)=p(s,r+s,X_h), it solves the nonlinear equations exactly. Conversely any nonnegative probability stationary solution satisfies along transport the same survival representation, boundary N is nonzero (otherwise n=0), and π=N/∫N is invariant under K. Hence the nonlinear activity equation is exactly X=Φ(h_X). For smooth h with bounded derivatives, stationary π is continuous and smooth in t by dominated differentiation in the kernel, and n is smooth in the interior; in any event the weak L¹ stationary solution is enough for source scope. Distinct activities give distinct equilibrium pairs (n,N) and indeed distinct n: for fixed n, map X↦∫_D p(s,a,X)n(s,a)da ds is strictly decreasing, so X equals this value at most once.

## 3. Explicit paradoxical activity reversal

Set δ=1/100. Consider first the simple bounded piecewise hazards indexed by b∈[δ,10]:
h_b(s,r)=δ when 0≤r<1 (short previous interval); for r≥1 the rate equals b while 0≤s<1, and equals 1 for s≥1. All are between δ and 10 and pointwise nondecreasing in b. The two-state chain of short/long successive completed intervals is exact for these discontinuous hazards. Its probabilities of a short next interval given short/long previous are q_A=1−exp(−δ), q_B=1−exp(−b). Invariance for short mass w gives w=w q_A+(1−w)q_B, so
w_b=q_B/(exp(−δ)+q_B).
The mean next interval given short predecessor is 1/δ=100, while given long predecessor it is
u_b=∫_0^1 exp(−bs)ds+exp(−b)∫_1^∞ exp(−(s−1))ds
=(1−exp(−b))/b+exp(−b).
Therefore the exact mean is μ_b=100w_b+(1−w_b)u_b.

At b=δ, q_B≤δ and exp(−δ)>1/2, hence w_b<2δ and μ_b<2+2=4; so Φ(h_δ)>1/4. At b=10, q_B>1/2 and exp(−δ)<1, hence w_b>1/3, μ_b>100/3 and Φ(h_10)<3/100. (The inequalities are deliberately coarse and strict.) Increasing hazard in the long-predecessor early window makes the typical next interval short, thus triggering a very long slow-firing interval afterward. Pointwise rate order is reversed at the stationary population level.

## 4. Smooth hazards preserving reversal, with rigorous approximation and parameter derivatives

Choose a C∞ nondecreasing transition function χ:R→[0,1], zero on (−∞,−1] and one on [1,∞), with all derivatives bounded, e.g. the normalized integral of a nonnegative smooth bump on (−1,1). For η∈(0,1/2), set B_η(r)=χ((r−1)/η), C_η(s)=χ((s−1)/η). Define
h_{η,b}(s,r)=δ(1−B_η(r))+B_η(r)[b(1−C_η(s))+C_η(s)].
This is smooth, δ≤h≤10, ∂_b h=B_η(r)(1−C_η(s))≥0, and equals h_b except in either transition strip |r−1|<η or |s−1|<η. The parameter b may also range in a small open neighborhood of any interior b∈(δ,10), retaining the same bounds. The hazard genuinely depends on r (e.g. for s≥1+η).

We prove Φ(h_{η,b})→Φ(h_b) as η↓0 for b=δ and b=10 (uniform in b also follows). Let K_η and K be their Markov operators, with common minorization ε=δ/10 and invariant densities π_η and π. On zero-mass densities,
π_η−π = K_η(π_η−π)+(K_η−K)π,
so ||π_η−π||₁ ≤ ε^{-1}||(K_η−K)π||₁.
For every r≠1, h_{η,b}(t,r)→h_b(t,r) for almost all t; rates uniformly bounded imply the cumulative hazards at each t converge by dominated convergence. Transition densities converge for almost every t with bound 10 exp(−δ t), and hence in L¹(t). The input π has a density, so dominated convergence in r (norm difference ≤2) gives the RHS→0. Similarly the mean holding functions u_η(r)=∫S_η(t|r)dt→u(r) for r≠1 by bound exp(−δt), and uniformly |u_η|≤100. Thus μ_η→μ by
|∫π_ηu_η−∫πu|≤100||π_η−π||₁+∫π|u_η−u|.
This proves strict reversal persists for one fixed sufficiently small η:
F(δ,1)>1/4, F(10,1)<3/100, where F(b,c)=Φ(c h_{η,b}).
In these inequalities choose η by strict margin from the original inequalities (no numerical approximations required).

For fixed such η, F is C∞ in parameters (b,c) in a neighborhood of [δ,10]×{1}. To see this, slightly enlarge parameter rectangle while preserving positive lower bound m>0, upper bound M finite, and uniform bounded derivatives of hazard in b,c of every order. The kernel k is C∞ in these parameters with all finite-order derivatives bounded in absolute value by a constant times (1+t^j)exp(−mt), uniformly r and parameter on a compact subrectangle. Differentiation of survival/transition functions uses the cumulative hazard, whose parameter derivatives are O(t). The resulting operator differentiability in L¹ norm follows by dominated uniform Taylor bounds. All derivatives of the kernel's column integral vanish because it is 1. The normalized invariant vector is C∞ by the identity
π_{b,c}−π_ref=(I−K_{b,c})^{-1}_{L¹_0}(K_{b,c}−K_ref)π_ref,
where π_ref is a fixed reference invariant density; inverse on zero-integral subspace is Neumann sum with norm ≤M/m from minorization. Inversion of a norm-smooth invertible bounded operator is smooth, e.g. resolvent identity and repeated differentiation. The holding function r↦∫S_{b,c}(t|r)dt is C∞ in L∞ norm by the same dominated bounds, so μ and its positive reciprocal F are C∞. This smoothness proof concerns only frozen parameters, not nonlinear dynamical stability.

By the mean value theorem there is b_*∈(δ,10) with F_b(b_*,1)<0. Set x_*=F(b_*,1)>0. This rigorous existence of a negative susceptibility point is sufficient; no claim that F_b<0 everywhere is needed.

## 5. Strictly inhibitory hazard with an interval of exact activities

Choose ε_c∈(0,1/2) sufficiently small and let c(X)=1−ε_c tanh(X−x_*), for every real X. Then 1−ε_c<c<1+ε_c, c(x_*)=1, c'<0 everywhere, and |c'|≤ε_c. The implicit function theorem for
F(b(X),c(X))=X
at (x_*,b_*) gives a smooth local branch b_loc with values in (δ,10), since F_b<0 there. On shrinking an open interval J about x_* inside (0,∞), continuity ensures F_b<0 throughout the branch and F_c is bounded. Choose ε_c initially so that |F_c(b_*,1)c'(x_*)|<1/2 (possible since F_c finite and c'(x_*)=−ε_c), then shrink J to keep |F_c c'|<1. Differentiation gives
b_loc'(X)=(1−F_c c')/F_b<0 on J.
To extend globally, choose a smooth cutoff 0≤ψ≤1 supported in J, equal to 1 on a smaller interval J₀ containing x_*. Define
b(X)=b_*+∫_{x_*}^X ψ(v)b_loc'(v)dv,
where integrand is extended by zero outside J. The result is C∞ on R, nonincreasing with bounded derivatives, and equals b_loc on J₀ by the fundamental theorem of calculus. Shrink J if necessary so ∫_J|b_loc'|<min(b_*−δ,10−b_*), ensuring δ<b(X)<10 globally. This extension neither asserts nor needs absence of equilibria outside J₀.

Define the single global nonlinear firing law
p(s,a,X)=c(X) h_{η,b(X)}(s,a−s).
It is C∞ on D×R, W^{1,∞}: spatial and elapsed-time derivatives bounded from fixed η and χ, ∂_X controlled by bounded b',c', and p bounded by δ/2 and 15. Its activity derivative is
p_X=c' h + c b' ∂_b h <0,
since c'<0 and h>0, while c>0, b'≤0, ∂_b h≥0. Thus strictly inhibitory everywhere (not merely weakly monotone). In particular source assumption p0 1_{a>s≥σ}≤p≤p∞ holds for any positive σ with p0=δ/2, p∞=15. No zero-rate refractory interval is needed or claimed.

For every X in J₀ the self-consistency F(b(X),c(X))=X holds exactly, not asymptotically. Applying the equilibrium formula of §2 yields a normalized stationary density. The distinct activity interval gives genuinely distinct equilibria. The construction is within source Eq(34) without transmission delay or ancillary dynamical variables. It shows no universal upper bound on multiplicity in the stated strongly inhibitory class.

## 6. Robust finite sign-change variant

Using the same fixed smooth family, first set c=1, let b(X) be a smooth nonincreasing function with b=10 for X≤1/10 and b=δ for X≥1/5 (e.g. χ rescaled). Then the continuous difference F(b(X),1)−X has strict signs +,−,+,− at X=0, 1/10, 1/5, 20 respectively: positivity at 0; reversal upper <.03 at .1; reversal lower >.25 at .2; upper rate ≤10 at 20. Add c(X)=1−ε_c tanh X with sufficiently small positive ε_c, preserving strict signs by continuity at the four points. The same derivative calculation gives strict inhibition. IVT yields at least three roots in the three disjoint open intervals.

These signs are stable under sufficiently small uniform perturbations of the hazard (with a common positive lower and finite upper bound). Indeed for two hazards q,h with sup|q−h|≤d, |S_q−S_h|≤dt exp(−mt) by the exponential mean-value bound, and |k_q−k_h|≤d(1+Mt)exp(−mt), uniformly r. Hence ||K_q−K_h||_{L¹→L¹}=O(d), ||π_q−π_h||₁=O(d) by the same inverse bound, and |μ_q−μ_h|=O(d). For nearby firing laws in the stated bound class, frozen activity maps differ uniformly O(d), preserving strict signs at those four X values. No stability of any individual dynamical equilibrium or periodic orbit is asserted: the continuum branch is deliberately tuned, while this separate variant gives robust multiplicity.

## 7. Direct priority and boundaries

The exact source is arXiv2108.10577v2 §7, with the direct author journal metadata as above. The source itself proved existence and uniqueness under small activity derivative, and fixed-activity Markov operator properties; those are prior. Our construction is a counterexample to the broader pending strongly inhibitory uniqueness, not to the source theorem. The central distinct mechanism is order reversal of frozen stationary rate through dependence on previous interval; the source fixed-point framework then makes multiplicity exact. The model is mathematical, not a claim about neuronal experiments.

Recent related primary:
- Cáceres–Perthame–Salort–Torres, *An elapsed time model for strongly coupled inhibitory and excitatory neural networks*, arXiv2103.10737, Physica D (2021), DOI/article 132977, treats one elapsed time with delay-equation reduction.
- Perthame–Rieutord–Salort, arXiv2503.09157, J Math Biol91:65 (2025), DOI10.1007/s00285-025-02294-x, proves convergence to unique steady state for inhibitory **one-age** no-delay model under its assumptions, not two-age. Author's 2025 Aussois slides print explicit p(x,N) one-age scalar age PDE. 
- Dou–Perthame–Qi–Salort–Zhou, arXiv2304.01605 *An infinite-times renewal equation*, linear finite/infinite hierarchy. Direct PDF p31 discussion leaves choice and dynamics of nonlinearity open; no inhibitory results in direct full-text search. This is not a contradictory nonlinear uniqueness theorem.
- Torres's direct publication list https://sites.google.com/view/ntorres-escorza/publications lists latest one-age delay local stability 2026 JDE466:114254, comparison principles 2025 Acta Appl Math199(1), and 2023 one-age strong coupling numerical wellposedness; no obvious two-age inhibitory uniqueness sequel. Perthame's 2026 lecture notes https://www.ljll.fr/perthame/StructEq.pdf printed p105 §9.1 describe two-age weakly nonlinear known results only, while p95 nonlinear renewal section separate.
Focused current exact-title/author, strongly inhibitory two elapsed times, stationary uniqueness and counterexample searches, indexed specialty aiXiv and related prior returned no exact counterexample or resolution. A direct GitHub issue query against an unconfirmed Left-to-Solve repository name failed 422 (not a negative result); no bypass. Live project searches before work and before freeze for 2108.10577, Torres Perthame Salort and multiple time renewal inhibitory returned zero. These gates do not certify first priority.

This result does not prove general strong inhibitory time-dependent convergence, a source periodic-orbit question, or a general model with a mandatory absolute refractory interval. It answers the source's actual broad stationary uniqueness negatively, with strict global inhibition and higher than requested hazard regularity. Future independent audits should test smooth parameter dependence, boundary normalization and off-D convention, the two-state mean, and strict monotonicity of the final X-extension.
