# Individual finite-energy thermostat limits and strong scattering for nonlinear oscillator networks: a Wiener inverse criterion

Independent internal mathematical and source audits passed; external priority provisional. Mathematical Hamiltonian continuum-bath model, not an experiment or engineered thermal device.

## 1. Exact source question and scope

Andrey V. Dymov, Asymptotic behaviour of a network of oscillators coupled to thermostats of finite energy, arXiv:1711.00778v2 (17 March 2018), direct https://arxiv.org/pdf/1711.00778, pp.7–8 following Corollary 2.6 explicitly asks whether each individual thermostat energy converges as t→±∞, and whether the two limiting energies of a homogeneous chain are equal. The paper answers only one oscillator/two thermostats via a change of variables, proves convergence of the total bath energy and derivatives of each energy for general networks, and conjectures analogous individual convergence and generic nonequality for longer chains with stronger regularity of couplings and initial data. We retain the exact continuum real-valued bath degrees of freedom indexed by ν∈R in (2.1)–(2.4). We prove the individual limits and stronger strong energy-space outgoing/incoming scattering for every finite-energy initial state under a nondegenerate observed limiting-Hessian criterion, with all printed A2 spectral functions, not just rational examples, arbitrary chain length and network zero-forcing configurations. This is a substantial sufficient class, not a solution when the limiting critical Hessian is degenerate or has unobserved eigenvectors. No need for stronger initial decay within our class. In the literal signed-frequency source model, exact independent dark bath channels additionally give a strong slice non-equality classification and harmonic open dense nonequality for two baths.

Source direct latest abstract and PDF confirmed. Conventional exact title, author, later work, finite-energy bath convergence, Wiener inverse terms yielded source and earlier Dymov linear weak bath asymptotics: Dissipative effects in a linear Lagrangian system with infinitely many degrees of freedom, direct https://www.mathnet.ru/links/4ec4418a2d26c4c16a607d4336d6adc8/im7796_eng.pdf, §6 weak limiting thermostat harmonic modes; this is prior, not a claim of first relaxation. Dymov source Thm2.4/2.5 convergence and energy conservation cited as essential prior. Wiener inverse theorem for the unitized convolution algebra L1(R) is classical, as are Fourier Plancherel and Riemann–Lebesgue. Current live repository exact source-ID 1711.00778 search zero before work; targeted current searches no matching general nonlinear individual energy scattering theorem identified. Specialty archive coverage not certified. No first-priority or external acceptance claim.

## 2. Model and theorem

Let G finite undirected, Λ the set of thermostat-attached sites, one bath per site as in source. Let U_j, V_ij be source smooth onsite and edge potentials with the source symmetry of directed descriptions. Define W(q) as the source total oscillator potential; write source equations

 q'' = −∇W(q)+Σ_{m∈Λ} e_m ∫ κ_m(ν) ξ_m(ν,t) dν,
 ξ_m''(ν,t)=−ν² ξ_m(ν,t)+κ_m(ν) q_m(t).

All variables q, ξ real; ν is signed real, not restricted positive. Let k_m=∫ κ_m²/ν² and V_eff=W−(1/2)Σ k_m q_m² as in Eq2.7–2.8. Individual energies E_m=(1/2)∫ (|ξ'_m|²+ν²|ξ_m|²). Initial finite energy and source A1–A6 are assumed, including A2: κ_m real C², no zeros except 0, κ_m,κ_m''∈L1∩L² and additional ν-weighted regularity from source (not needed here except for source convergence theorem); A5 is the graph zero-forcing condition; A6 isolated critical points. Thus by source Thm2.4,2.5 and subsequent (2.14), global solution is bounded in q,p and q(t)→q_c^±, p(t)=q'(t)→0 as t→±∞.

At an actual limiting point q_c suppose H=∇²V_eff(q_c) is invertible, and no nonzero eigenvector of H vanishes at every site in Λ. Then on that corresponding time half-line,

 (q−q_c,q')∈L²(dt),

and for every bath, writing z_m(t,ν)=ξ'_m(ν,t)+iν ξ_m(ν,t), z_{m,c}=i κ_m(ν)q_{c,m}/ν, there exists w_m^±∈L²(dν) such that

 || z_m(t)−z_{m,c}−e^{iνt}w_m^± ||_{L²(dν)} →0 as t→±∞.

Consequently

 E_m(t) → E_m^±=(1/2)||w_m^±||²+(k_m/2)q_{c,m}².

The exact outgoing/incoming data is the L² Fourier integral

 w_m^± = z_m(0)−z_{m,c} + κ_m(ν) ∫_0^{±∞} e^{−iνs}(q_m(s)−q_{c,m}) ds,

with the negative-time integral oriented as written and understood as L² Fourier limit. These conclusions are independent for each time direction. In particular, if all critical points satisfy invertibility and observability, the result holds for all finite-energy initial data globally in both directions.

A convenient structural sufficient condition for observability is the source A5 plus V_ij''(q_{c,i}−q_{c,j})≠0 on every edge at the limiting point. Indeed an eigenvector zero on Λ must vanish across each zero-forcing step by its eigen-equation at the already-zero site; sole unknown neighbor has nonzero coefficient. Iterate to all of G. This includes all chains with strictly convex edge potentials at equilibrium and nondegenerate effective critical points, and many anharmonic networks. In particular uniformly strongly convex V_eff and everywhere nonzero edge Hessian entries give the theorem for all finite-energy initial data. For a stable positive-definite harmonic H with source A5 and all nonzero edge coupling, it gives all finite chain lengths and all source A2 spectra. No lower spectral gap at zero frequency for bath density is required.

## 3. Exact Volterra reduction and integrability of memory

It suffices to prove t≥0, time reversal of all velocities gives t≤0. Set p=q'. From variation of constants in the bath scalar oscillator and integration by parts in time, for ν≠0,

 ξ_m(t)= κ_m q_m(t)/ν² +(ξ_m(0)−κ_m q_m(0)/ν²) cos(νt)
        + ξ'_m(0) sin(νt)/ν
        − (κ_m/ν²) ∫_0^t cos(ν(t−s)) p_m(s) ds.

All identities can first be taken on compact ν regions avoiding zero, then integrated using finite energy κ/ν∈L² and finite-time p bounded. Define a_m(ν)=(κ_m(ν)/ν)², extend at 0 by κ_m'(0)². Let K_m(t)=∫_R a_m(ν) cos(νt)dν, K_{m,+}=1_{t≥0}K_m(t). Let D_K be the diagonal matrix of these causal kernels on attached sites, zero elsewhere.

We check K∈L¹ under printed A2. First κ∈H² by Fourier Plancherel from κ,κ''∈L² (classical weak derivative), hence κ'∈L² and κ bounded. Set v=κ/ν; near zero κ(0)=0 and C² imply v bounded and v' bounded there, using (νκ'−κ)/ν² = ν^-2 ∫_0^ν s κ''(s) ds. Away from zero v and v'=(κ'/ν−κ/ν²) belong to L². Thus v∈H¹∩L∞; a=v²∈L¹∩H¹ (a'=2vv'). Its Fourier transform belongs to L¹ by Cauchy–Schwarz with weight (1+t²)^-1 and Plancherel. K is its real even Fourier cosine part, thus K∈L¹∩L∞. The one-sided Fourier transform, convention hat f(ω)=∫e^{-iωt}f(t)dt, has

 Re hat K_{m,+}(ω) = (π/2)[a_m(ω)+a_m(−ω)].

Indeed for real even K∈L¹, twice the real part is full Fourier transform of K, which equals π(a(ω)+a(−ω)) by inversion of a∈L¹ continuous with Fourier transform in L¹. In particular strictly positive for every real ω≠0 by A2. At zero it may vanish, and this is allowed.

The oscillator equations become exactly

 q''(t)+∇V_eff(q(t))+(D_K*p_0)(t)=f(t),

where p_0=p for t≥0 and zero before, f supported on attached sites with

 f_m(t)=∫ κ_m(ξ_m(0)−κ_m q_m(0)/ν²) cos(νt) dν
              + ∫ (κ_m/ν) ξ'_m(0) sin(νt) dν.

Both coefficient functions in frequency belong to L¹∩L²: ν ξ_m(0), ξ'_m(0) lie in L²; multiply by κ_m/ν∈L²∩L∞; the remaining term κ²q_m(0)/ν² lies in L¹∩L². Therefore f∈L²(R)∩L∞(R) by Plancherel and trivial integral bounds. In particular no smoothness or decay assumed on initial bath states besides source finite energy.

## 4. A full-line Wiener inverse, permitting saddle limits

With u=q−q_c, z=(u,p), let A be the 2|G|×2|G| matrix [[0,I],[-H,0]]. Let matrix convolution operator J*z=(0,D_K*p), where each J entry is L¹. The linearized differential-convolution operator is Lz=z'−Az+J*z. Its Fourier symbol M(ω)=iωI−A+hat J(ω) is invertible for every real ω. To see this, a null vector (u,p) satisfies p=iωu and

 (H−ω²I+iω hat D_K(ω))u=0.

For ω=0 this gives H u=0, excluded. For real ω≠0 take complex inner product with u and imaginary part, divide by ω; because H real symmetric this yields Σ Re hat K_{m,+}(ω)|u_m|²=0. Positivity forces all attached entries zero. Hence Hu=ω²u, excluded by observability (real and imaginary parts each eigenvectors if needed). Thus no real-frequency zeros even if H indefinite; we do NOT assume a stable causal inverse.

Precondition with R(t)=1_{t≥0} e^−t I, the L¹ inverse of derivative plus identity on full line. Then for bounded distributions or L² functions,

 R*L z = (Iδ + F*)z,      F=−R(A+I)+R*J ∈ L¹(matrix),

because R*z'=z−R*z distributionally. The symbol of Iδ+F is (1+iω)^−1 M(ω), everywhere invertible and tending to I at infinity. Classical Wiener inverse theorem in the unitized algebra Cδ+L¹(R) gives inverse Iδ+G with G∈L¹(matrix): apply scalar theorem to determinant, nonzero at all real ω and at infinity, and use adjugate. This is the ordinary convolution algebra, not an inverse in the algebra of arbitrary measures. Consequently Lz=g implies

 z=T*g,     T=(Iδ+G)*R∈L¹(matrix).

This identity valid distributionally for every bounded z with bounded g follows directly by convolution preconditioning (or distributions plus L¹ kernels on bounded functions), uniqueness of inverse, and R*z'=z−R*z, which holds for bounded functions via integration by parts in distributions. On full line the homogeneous solution bounded is zero; no unstable-tail initial value constraint is discarded, as inverse generally noncausal. T bounded on both L∞ and L² by its L¹ norm. The same formula for general L² follows by standard density. This is the key distinction from demanding exponential damping or pointwise convergence rates.

## 5. Nonlinear tail cutoff and L²

Write remainder r(u)=−(∇V_eff(q_c+u)−H u), r(0)=0 and Dr(0)=0 by smoothness. For any small δ>0, multiply r by smooth cutoff equal1 on |u|≤δ and zero on |u|≥2δ. Result r_δ globally Lipschitz with constant L_δ→0: near 2δ use sup||Dr||=o(1) and sup|r|=o(δ), cutoff derivative O(δ^-1). Thus choose δ so ||T||_1 L_δ<1/2. Source convergence gives T0 so |u(t)|≤δ for t≥T0. Choose smooth χ=0 for t≤T0, χ=1 for t≥T0+1. Extend z by zero for t<0, and set w=χ z on full line. This is bounded, vanishes before T0, and satisfies

 L w = g + (0,r_δ(w_u)),

with g∈L²∩L∞. To verify all terms: χ f has the stated property; χ' z compactly supported and bounded; nonlinear difference χ r(u)−r_δ(χu) zero after T0+1 and before T0, compactly supported. Memory commutator J*(χz)−χ(J*z) has integrand J(t−s)(χ(s)−χ(t)) z(s) for s≥0, causal. For t<T0 zero; for t∈[T0,T0+1] bounded by ||J||_1||z||∞. For t>T0+1 it equals convolution of J with (χ−1)z on [0,T0+1], bounded compact-support function in L¹∩L²∩L∞, so belongs L²∩L∞ by Young. No unknown infinite past term. Possible derivative delta from zero extension at t=0 is killed by χ. Therefore g as asserted.

Applying Wiener inverse to this actual bounded solution gives fixed point w=T*(g+(0,r_δ(w_u))). This map is strictly contractive on L∞ and also L², with same constant ≤||T||_1 L_δ<1. Starting at zero in intersection, Picard iterates in both and converge in both to the same a.e. function (e.g. local convergence in measure). The actual bounded w must equal the unique L∞ fixed point, hence w∈L². Since χ=1 for t≥T0+1 and q,p bounded on earlier finite interval, obtain q−q_c,p∈L²([0,∞)). No unproved decay rate, attraction basin regularity or nondegenerate-minimum assumption needed; this works along any trajectory attaining the observed nondegenerate critical point, including a saddle.

## 6. Bath scattering and energy limits

For ν≠0, define z_m=ξ'_m+iν ξ_m, z_c=iκ_m q_{c,m}/ν. Then z_m'−iν z_m=κ_m q_m, and z_c constant satisfies −iν z_c=κ_m q_{c,m}. Hence

 e^−iνt(z_m(t)−z_c) = z_m(0)−z_c + κ_m(ν)∫_0^t e^−iνs u_m(s) ds.

By L² half-line conclusion and Plancherel, Fourier transforms of u_m 1_[0,t] converge in L²(R,dν) to Fourier transform of u_m 1_[0,∞). κ_m bounded, so multiplication preserves L² convergence. Thus the exact outgoing/incoming formula and norm scattering. Finite energy ensures all z_m in L². Expand ||z_c+e^{iνt}w||²; cross inner product tends zero by Riemann–Lebesgue because z_c conjugate times w is L¹ by Cauchy–Schwarz. Therefore E_m(t) has actual limit stated. Time reversal handles past with oriented integral. Source total energy formula recovers the sum of limiting energies; we prove more, every individual channel and strong scattering.

## 7. Generic unequal energies in the literal source signed-frequency model

For any bath m and ν>0, regard the two coordinates at ν and −ν as real two-vector, with coupling vector k(ν)=(κ_m(ν),κ_m(−ν)). Since ||k||>0 for ν>0, split pointwise orthogonally into bright projection along k and dark projection perpendicular. Velocity splits similarly. The equations preserve this decomposition: unforced frequency-squared matrix ν²I commutes with projections and coupling forcing lies in bright. Dark dynamics is free harmonic in each frequency pair, exactly independent of oscillator network and other baths, has no contribution to ∫ κ ξ, and its own finite energy constant. Both quadratic energy terms split orthogonally exactly.

Fix any base initial data, all bright projections, all chain variables and other baths. Vary dark initial state in left thermostat m only, within its infinite-dimensional real Hilbert energy space (norm²=∫(|vel|²+ν²|position|²)). Dynamics q and every bright part unchanged, so all hypotheses and actual limiting critical points unchanged. Under theorem, for any different bath n, E_m^±−E_n^± equals a fixed constant (bright/other components) plus one half squared norm of this independently varied dark initial state. Equality set on this fiber therefore empty, singleton zero, or one Hilbert sphere, in each case empty interior and complement dense, with arbitrarily small perturbations. Both time directions simultaneously excluded by avoiding at most two radii. In every finite-dimensional affine dark line varying along a nonzero direction, equality occurs at at most two parameter values per time direction (nonconstant strictly positive leading quadratic coefficient). This proves generic nonequality in the explicit fiber sense and density globally, even if nonlinear basin changes elsewhere prevent global continuity of limiting energies. It includes homogeneous longer chains with equal κ and identical onsite/edge potentials, not just one oscillator. Varying a dark mode changes total initial energy, so no fixed-total-energy level-set generic claim. If physics instead constrains ν and −ν by an extra Fourier reality relation, dark channel may be absent; do not extrapolate to that different model without analysis.

For a stable harmonic model with H positive definite, effective minimum shift q_c fixed (translate to0 if affine), scattering amplitude map is affine linear and continuous in initial energy norm. To justify continuity: for differences of solutions the centered Hamiltonian quadratic conserved energy (Eq2.9) is equivalent to natural q,p,bath energy norm since H positive definite and κ/ν∈L²; hence energy of individual difference baths uniformly bounded by C||difference initial state||². Strong scattering of differences yields same bound for outgoing/incoming amplitude norm. Thus all E_m^± continuous and equality subsets closed. Combined with empty interior by dark perturbation, unequal final energies is open dense in the full finite-energy phase space, for past and future simultaneously. No assertion of exact codimension-one smooth manifold at exceptional zero derivative states. No claim of thermodynamic nonequilibration for infinite-temperature/infinite-energy baths or practical device performance.

## 8. Scope

Under source A1–A6 and additional nonsingular and observed limiting Hessian, individual bath convergence and strong scattering are established for the entire printed A2 spectral class and every finite-energy initial condition. Nonzero equilibrium edge curvature plus source zero-forcing is a simple sufficient subclass; all strongly convex and many anharmonic models covered. Remaining cases with degenerate H or dark internal Hessian eigenvectors are not solved. The nonlinear fiber unequal-energy conclusion is exact for source real signed-frequency independent degrees of freedom. Priority provisional; independent audits required. 
**Scope update:** [The full printed A1–A6 theorem](Full-Individual-Energy-Limits.md) removes the Hessian assumptions for individual energy convergence and strong scattering. This companion retains the stronger unweighted L² trajectory conclusion under its own nondegenerate observed limiting-Hessian assumptions.
