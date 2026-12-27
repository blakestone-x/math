# Individual thermostat energies converge for all printed Dymov assumptions A1–A6: strong scattering by a moving Fourier cutoff commutator

Independent internal mathematical and source audits passed; external priority provisional. This supersedes the restricted-Hessian result for individual energy convergence only; the [Wiener inverse companion](Wiener-L2-Companion.md) retains its separate stronger unweighted (q−q_c,q')∈L² conclusion under observed nonsingular Hessian. No such condition or unweighted integrability is needed here. Mathematical Hamiltonian continuum model only.

## 1. Actual source question and scope

Andrey V. Dymov, Asymptotic behaviour of a network of oscillators coupled to thermostats of finite energy, arXiv:1711.00778v2 (17 March 2018), direct https://arxiv.org/pdf/1711.00778, §2.3 printed pp.7–8 following Corollary 2.6, explicitly asks whether every individual bath energy E_m(t) converges as t→±∞ and whether the two limiting energies of a homogeneous chain are equal. The source proves convergence of their sum and each energy derivative under A1–A6, proves individual convergence and generic nonequality only for one oscillator/two baths in §5, conjectures the same for longer chains with stronger coupling/initial decay hypotheses. We prove individual convergence and full energy-space bath scattering for every network covered by the printed A1–A6, all finite-energy initial data, and answer the equality question with generic nonequality for each pair of distinct baths in the source's literal independent signed-frequency model. The mechanism is simpler than deriving rates for q→q_c, which source p.8 identifies as the missing ingredient. No rate assumption and no nondegenerate limiting equilibrium restriction.

Printed A2 requires κ_m∈C²(R), with only zero at ν=0, κ_m,κ_m''∈L¹∩L² and additional weighted conditions. Remark2.3 permits weaker Fourier-algebra assumptions (2.11) than printed A2; we do not automatically claim that weaker version. Our separate explicit kernel criterion is weaker than printed A2 in many directions, but requires the half-order commutator moment below. Source A1–A6 with this printed A2 exactly suffices. If q convergence is otherwise known, the graph assumptions are not needed for the analytic scattering step.

Source current primary direct checked. Earlier Dymov linear analysis, Dissipative effects in a linear Lagrangian system with infinitely many degrees of freedom, https://www.mathnet.ru/links/4ec4418a2d26c4c16a607d4336d6adc8/im7796_eng.pdf §6 establishes weak final thermostat harmonic-mode asymptotics; explicit prior, not a first relaxation claim. Dymov 1711.00778 Thm2.4 global energy conservation and Thm2.5 with A6 convergence to limiting point are essential prior and used directly. Fourier convolution, Plancherel, Fatou, Minkowski and Riemann–Lebesgue are classical. Current targeted exact source title/ID, author, individual energy and scattering mechanism searches yielded original source and earlier weak linear results, no exact all-A1–A6 theorem found. Current live math repo exact 1711.00778 search zero before our two notes. Full specialty prior coverage not certified, no first novelty or accepted claim.

## 2. General moving-cutoff lemma

Let u∈L∞(R) satisfy u(s)→0 as s→+∞ and vanish on (−∞,0). Let h∈L¹(R), complex allowed, with

 ∫ |h(r)| sqrt(|r|) dr <∞.

Write χ_t(s)=1_{s≤t}, t≥0. Suppose sup_{t≥0} ||h*(χ_t u)||_2 <∞. Then g=h*u belongs to L²(R) and

 ||h*(χ_t u)−g||_2 →0.

Proof: pointwise by dominated convergence h*(χ_t u)(s)→h*u(s) for each s (choose bounded representative u, exceptional null sets do not matter in convolution). Fatou shows g∈L² and ||g||₂≤sup||h*(χ_t u)||₂. The cutoff commutator is

 C_t(s)=h*(χ_tu)(s)−χ_t(s)(h*u)(s)
       = ∫ h(r)[χ_t(s−r)−χ_t(s)]u(s−r) dr.

For fixed r, the bracket differs from zero only on an interval in s between t and t+r, length |r|. Thus
 ||[χ_t(·−r)−χ_t(·)]u(·−r)||₂ ≤ ||u||∞ sqrt|r|,
and for fixed r this L² norm tends zero as t→∞, since the entire finite interval in its u argument travels to +∞. By integral Minkowski and dominated convergence with the given moment, ||C_t||₂→0. Also χ_t g→g strongly by g∈L². Combine. Quantitative version valid directly:

 ||h*(χ_t u)−g||₂ ≤ ||1_{s>t}g||₂
    + ∫ |h(r)| sqrt|r| sup_{s≥t−|r|}|u(s)| dr.

In particular this lemma supplies strong convergence from bounded truncated Fourier-weighted energy without ever claiming u itself is L². No temporal rate needed.

## 3. Application to all source networks

Use source's real oscillator coordinates q_j and baths ξ_m(ν,t), ν∈R, attached sites m∈Λ. Exact bath equation (2.4) is ξ_m''=−ν² ξ_m+κ_m(ν) q_m. Bath energy E_m(t)=(1/2)∫ (|ξ_m'|²+ν²|ξ_m|²)dν. Let k_m=∫ κ_m²/ν² as in Eq2.7. Source theorem gives all E_m uniformly bounded (Thm2.4) and q(t)→q_c^± (Thm2.5+A6, Eq2.14) in either direction. We prove forward limit; backwards follows by time reversal of all velocities. In fact only these bounded energy and q_m(t)→c hypotheses are needed for each bath.

Let z(t,ν)=ξ_m'(ν,t)+iν ξ_m(ν,t), c=q_{c,m}, z_c(ν)=iκ_m(ν)c/ν. The former belongs to L²(dν) with ||z(t)||²=2E_m(t), uniformly bounded, the latter has ||z_c||²=k_m c² finite. The complex bath equation is exactly

 z'−iν z=κ_m q_m,      −iν z_c=κ_m c.

Subtracting gives for t≥0, ν≠0,

 e^−iνt(z(t)−z_c)=z(0)−z_c+κ_m(ν)∫_0^t e^−iνs (q_m(s)−c) ds.

This is a finite-time variation-of-constants identity (a.e. ν), valid in L² since each state and z_c are L²; alternatively κ_m bounded and finite-time bounded u has L² Fourier transform. Set u(s)=q_m(s)−c for s≥0 and zero before. It is bounded and tends0. Let h=F^-1κ_m, with convention Ff(ν)=∫ e^−iνs f(s) ds and inverse 1/(2π). Printed A2 κ_m∈L¹ and κ_m''∈L¹ imply for all s, |h(s)|≤||κ_m||₁/(2π) and for s≠0 |h(s)|≤||κ_m''||₁/(2π s²), by Fourier differentiation in distributions (κ_m'' as weak derivative is the given smooth derivative). Thus h∈L¹ and ∫sqrt|s| |h(s)| ds<∞. In particular Fh=κ_m as ordinary continuous functions (distribution equality and both continuous). These are precisely the conditions of lemma.

From amplitude identity and uniform state bounds,

 sup_{t≥0} ||κ_m F(χ_t u)||₂ ≤ sup_t||z(t)−z_c||₂+||z(0)−z_c||₂ <∞.

By Plancherel, equivalent boundedness of ||h*(χ_tu)||₂ (since χ_t u∈L² and h∈L¹). Apply lemma: g=h*u∈L² and h*(χ_tu)→g strongly. Therefore κ_m F(χ_tu)→Fg strongly in L²(dν). Define

 w_m^+ = z(0)−z_c+F(h*u).

Then

 || z(t)−z_c−e^{iνt} w_m^+ ||₂→0.

This is full strong energy-space scattering around static equilibrium displacement, valid regardless of Hessian singularity, observability at limiting equilibrium, or speed at which q(t)→q_c. The weighted integrals converge; no assertion that the unweighted half-line Fourier integral exists in L² or pointwise. The formula via h*u is actual L² function, even when u∉L². Backward assertion follows by time reversal, or same cutoff lemma on negative half-line with appropriately oriented integral, giving w_m^-.

Since z_c and w are L², their product is L¹. Expanding squared norms, oscillating cross term tends zero by Riemann–Lebesgue. Uniform boundedness and vanishing L² remainder justify norm-squared limit, so exact individual limits

 E_m(t)→E_m^±=(1/2)||w_m^±||²+(k_m/2)(q_{c,m}^±)².

This answers actual first source question under printed A1–A6, and strengthens it to strong scattering. No stronger initial bath regularity required. The proof even works under a general bath criterion: finite k_m, bounded energy, q_m(t) converging, and inverse transform of κ_m in L¹ weighted by sqrt|time|. It does not assert source Remark2.3 alone implies that extra Fourier moment.

## 4. Generic nonequality for two distinct baths, all source networks

The source's bath coordinates ξ_m(ν,t) real at each signed ν and independent degrees of freedom for ν∈R; Eq2.1 explicitly integrates both signs and has no constraint relating them. For each ν>0 pair (ν,−ν), treat their real coordinates and separately velocities as two-vectors. Coupling vector b(ν)=(κ_m(ν),κ_m(−ν)) is nonzero. Split orthogonally pointwise into its bright and perpendicular dark directions. Free frequency matrix ν²I commutes with these projections. The forced term is along b and thus has no dark part. Dark components are free oscillators, contribute zero to coupling integral ∫κ_m ξ_m, and have constant energy. Bath energies exactly split into bright and dark because ν² weights both coordinate components equally. These are measurable orthogonal projections in bath real energy space (position weighted by |ν|, velocity unweighted); dark Hilbert space is nontrivial and infinite-dimensional.

Fix all initial chain variables, bright components of all baths, and dark states of other baths. Vary only dark initial state d in bath m. This does not change network dynamics, any bright component, or any other bath. Strong scattering and individual limits already proved for every finite-energy state of this source, hence along this fiber and for another bath n≠m,

 E_m^±−E_n^± = c_± + (1/2)||d||²,

where c_± fixed by other data and ||d||² is squared energy norm (twice dark energy). Thus equality subset of each fiber is empty, singleton zero, or sphere. It has empty interior, and complement dense. Each finite-dimensional affine dark line with nonzero direction meets equality in at most two scalar values per time direction. Both directions unequal attained densely by avoiding at most four scalar values. In particular exact equal limiting bath energy is not generic for arbitrarily long homogeneous chains, including with identical κ across baths and identical potentials; no physical equilibrium forced. This is stronger than counterexample via intentionally nonidentical coupling. Perturbations need not preserve total initial energy, so no fixed-total-energy-manifold claim.

One can strengthen global density to residual (comeagre) nonequality as follows. Define real initial phase space E=R^(2|G|) × direct sum bath energy Hilbert spaces; represent each bath by pair (|ν|ξ, ξ'), real L²×L². It is separable Hilbert, and splitting one bath dark subspace gives product E_other×E_dark. Finite-time solution depends continuously on initial data in this norm: free bath propagators are isometries in energy variables, forcing vector (0,κ_m q_m) bounded from finite q since κ∈L², oscillator coupling bounded by ||κ_m/ν||₂ ||νξ||₂. Thus finite-time mild equations on product are semilinear with bounded linear coupling and locally Lipschitz ∇W in finite-dimensional coordinates. Standard integral Gronwall yields local continuous dependence; along any given solution on a compact time interval select a neighborhood via boundedness and finite-interval continuation. Source global wellposedness supplies every finite-time solution. Therefore finite-time energy differences are continuous functions of initial state. Taking integer t→±∞, actual limiting differences are Borel as pointwise limits. Their zero sets are Borel and have every dark fiber closed nowhere dense as above. Kuratowski–Ulam theorem for product of separable complete metric spaces implies these zero sets are meagre. Finite union over distinct bath pairs and directions is meagre, so a residual set of initial conditions has all distinct bath energy limits in each direction simultaneously. No claim equality set globally closed in general nonlinear systems, or exact codimension-one differentiable manifold. For stable harmonic networks with fixed equilibrium, continuity of scattering via uniform energy norm of difference solutions even gives open dense nonequality, as detailed in earlier note.

This uses literal source independent signed-frequency bath model, not a modified physical Fourier reality constraint linking ν and −ν. Such a different model may lack dark sector and is not claimed. No finite/infinite-energy thermodynamic identification or hardware inference.

## 5. Scope and dependencies

All printed source A1–A6 (including full C² A2) imply the network coordinate limits and uniform energies by prior source results; new Fourier cutoff lemma uses those and gives individual energy convergence and strong scattering for every bath without any local Hessian condition. Generic nonequality is exact residual property of literal full finite-energy phase space, not fixed-energy shells. Source's weaker Remark2.3 spectral assumptions alone, absent extra weighted Fourier condition, are not hereby proved sufficient. Earlier independent Wiener inverse theorem under observable nonsingular limiting Hessian retains a different stronger unweighted L² trajectory conclusion. Same program, no duplicate named count. Priority provisional; independent audits required. 