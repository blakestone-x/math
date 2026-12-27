# Arbitrary compact jump laws: exact nonradial directional Laplace radius and original critical extreme-atom dichotomy

Independently internally audited companion to the Brändle–Chasseigne–Ferreira critical blowup conjecture manuscript `Brandle-Chasseigne-Ferreira-NonlocalHeat-CriticalCompactSupport-BlowupConjecture-Disproof-AllContinuousKernels-Exact-EndpointLaplace-Radius-LogLog-Phase-Review-20261228.md` (12872 bytes). This removes radiality of the jump law from the exact radius, not just from source-critical global existence. Same priority gate and prior on leading RlogR scale as parent. The source itself has continuous symmetric densities; singular probability measures are a model extension, not source assumptions.

## Statement

Let Y be any probability law on the closed Euclidean unit ball of R^d with essential support radius 1, and Y_i iid. There is no symmetry or density requirement. Let S_n=sum Y_i. Define

L_*(s)=max_{e∈S^(d−1)} E exp[−s(1−e·Y)].

If h:[0,∞)→R is increasing, convex, C^1, h'(r)~log r, and h'(n)−h'(n/2)=O(1), and f(x)=exp[h(|x|)], then

(E f(x+S_n))^(1/n) = exp[h(n)/n] L_*(h'(n))(1+o(1))

uniformly for x in compact sets, and likewise x−S_n. Multiplicative perturbations with log ratio=o(|x|) uniformly in direction preserve the radius derived from this formula. In physical radius ρ use normalized Y=X/ρ and f(x)=exp h(|x|/ρ). Thus the maximal open time interval of finite nonnegative convolution solution under the compound Poisson generator is determined by

Tc = [limsup_n exp(1+h(n)/n)L_*(h'(n))/n]^(-1).

For a general nonradial J this depends on the maximally favorable directions, not solely the distribution of |Y|.

## Exact maximal directional tilt

Continuity in e (bounded convergence) gives a maximizer at each s, and L_*(s)>0. The essential support radius 1 means the topological support contains some unit vector e0. Every neighborhood of e0 has positive probability. Hence for any δ>0 one direction has L_e0(s)≥P(1−e0·Y<δ)e^(−δs), and log L_*(s)=o(s). For any direction maximizing L_e(s), define tilted probability dQ_{s,e}=exp[−s(1−e·Y)]dP/L_e(s). Uniformly over these maximizing directions Q_{s,e}(1−e·Y≥δ)≤exp[−sδ+o(s)]→0.

We claim L_*(s+c)/L_*(s)→1 uniformly for |c|≤C. Indeed choose e_s at s and e_{s+c} at s+c. The first gives a lower bound L_*(s+c)/L_*(s)≥L_{e_s}(s+c)/L_{e_s}(s)=E_{Q_{s,e_s}}exp[−c(1−e_s·Y)]→1 uniformly bounded c by the preceding concentration. The second gives L_*(s)/L_*(s+c)≥L_{e_{s+c}}(s)/L_{e_{s+c}}(s+c)=E_{Q_{s+c,e_{s+c}}}exp[c(1−e_{s+c}·Y)]→1 uniformly. This proves the tilt lemma without any uniform directional endpoint assumption.

Now repeat the parent proof (A): choose maximizing direction at h'(n) for the convex tangent lower bound; since x lies in a compact set, its projected shift contributes at most exp[O(log n)] even with varying e. For upper bound use polynomial-cardinality spherical net, each expected term at tilt h'(n/2) at most L_*^n, and small-|S_n| term suppressed by exp[−cn log n] relative to exp h(n). Bounded tilt-difference lemma gives identical nth-root lower and upper quantities. For x−S_n reflect the law; L_* is invariant under reflection. The root test, locally uniform convergence, differentiation and positive minimality from parent apply unchanged (finite-support law may be singular but continuity of f suffices). For f comparison log perturbation=o(r) use h±εr for large r and let ε↓0 after taking nth roots.

## At the original source critical scale, only an extreme atom can obstruct global existence

Set m=max_{|e|=1}P(Y=e), with m=0 if no boundary atoms. Maximum exists if there are positive masses because a probability has at most finitely many atoms above any fixed positive threshold. Then

lim_{s→∞}L_*(s)=m.

Lower bound follows by using direction of any boundary atom. For upper choose maximizing e_s, along any sequence s→∞ take a convergent subsequence e_s→e by compactness. For each y in the unit ball except y=e, 1−e·y>0; by convergence of e_s the integrand tends to zero for fixed y≠e and is always bounded by 1. Reverse Fatou gives limsup L_*(s)≤P(Y=e)≤m. Thus no assumption on distribution of boundary mass along the sphere is needed.

At h(r)=r log r+b r, the exact radius formula now gives Tc=e^(−1−b)/m. If m=0, all finite times are allowed: in particular this strengthens parent elementary deficit proof, covering even uniform surface measures and arbitrary atomless probability laws on the sphere. If m>0, maximal open horizon is this finite positive number; no nonnegative global solution. Boundary t=Tc itself is not claimed for general arbitrary measures (with exact positive data, however, the deterministic event all jumps equal a maximal atom gives divergence at x=0: nth summand at Tc is asymptotic to (2πn)^−1/2 by Stirling, so the series diverges). For general initial data with log f=r log r + O(r), m=0 still gives global existence, but m>0 supplies finite blowup bracket in terms of upper/lower linear coefficients, not unique Tc unless linear coefficient converges. The exact f with a uniform o(r) perturbation has the same radius but boundary sum may differ.

More generally when L_*(s)~K s^(−ν), the same loglog phase and critical time from parent hold for any directional geometry. If additionally that equivalence has relative O(1/s), ν>0 and exact log f=r log r+νr loglog r+br+O(log r), then finite at boundary Tc as in parent, since the upper bound uses the same h'(n/2). These claims are about the mathematical compound-Poisson model, not empirical heat transport.

## Source and prior

Source arXiv:1001.2541v2 (25 February 2010) after Thm1.2 and Remark5.5(iii), CPAA2011 DOI10.3934/cpaa.2011.10.1663. Authors' HAL listed version hal-00447374v2 (Jan25 2010), direct /document endpoint returned access-denied; do not bypass. Author-uploaded ResearchGate text also prints original conjecture and radial scale. Earlier Brändle–Chasseigne arXiv:0909.1467 §4 directional support leading coefficient and bounded-data truncation prior; this result concerns exact convolution series radius for unbounded data, maximized directional endpoint law and extreme atom switch. Priority still provisional.

Two independent cold mathematical/source reviews passed on exact max-tilt uniformity and all-measure support, endpoint atom and boundary divergence at x=0. Neither manuscript asserts uniqueness among all unrestricted unbounded signed solutions.
