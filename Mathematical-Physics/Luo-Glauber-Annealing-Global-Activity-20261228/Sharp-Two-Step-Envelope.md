# Sharp global activity envelope at exactly the second annealing update: 9/16
Internally independently audited companion; external priority provisional. This is a sharp two-update theorem, not an all-time activity envelope. It includes all finite-temperature Gibbs starts and uniform start; no claim for a later arbitrary history.

## 1. Source and theorem
Luo–Zhen–Liu–Ebler–Dahlsten, PRE108 054119, arXiv:2311.10424v1 https://arxiv.org/html/2311.10424 §IV.1, Eq30–32 and §IV.2 Eq33/39–40; companion PRE108 L052105 arXiv:2311.10422v1. The separate exact 8-vertex cubic disproof of Eq39 is Luo-Zhen-Liu-Ebler-Dahlsten-Glauber-Annealing-Global-Activity-Eq39-Exact-Cubic-TwoStep-Pointwise-and-Averaged-Conjecture-Disproof-PriorAware-Review-20261228.md. TrueTuring prior Eq41 local passivity and Eq50 energy-rate order counterexamples explicitly credited there; their direct Eq41 dossier states actual global Eq39 remains unaddressed: https://the-omega-institute.github.io/trureturing-mdbook/Problems/luo-zhen-liu-ebler-dahlsten-2023-neighbourhood-passivity-refutation.html. They do not establish this sharp envelope. Current live repository and conventional/ indexed specialty priority gates as in parent, with priority provisional; no additional named problem count or first priority assertion.

For every finite simple undirected d-regular graph, d≥1, and every finite real energy assignment E_i, let the initial law p0 be Gibbs at 0≤β0≤β1≤β2<∞. Use the source's Glauber proposal and acceptance rule at successive β1,β2. Let A1,A2 denote the actual jump probabilities of the first and second updates respectively (source A^D(0),A^D(1)). Then
 A1≤1/2,    A2<9/16,    (A1+A2)/2<17/32. (1)
Both latter constants are optimal universal suprema, even over connected 4-regular graphs, positive initial inverse temperature, strictly increasing inverse temperatures, integer energies and wholly rational Gibbs/transition probabilities. Strictness means the constants need not be attained. Sharpness is over all graph sizes; no claim for a fixed graph or later annealing steps. For β0=0, initial law is uniform and A1=1/2 identically.

## 2. Exact tilted-net-current identity
For each oriented edge i→j write Δ=E_i−E_j and
 z_ij=tanh(β0Δ/2),  x_ij=tanh(β1Δ/2),  y_ij=tanh(β2Δ/2).
The outgoing acceptance/d is (1+x_ij)/(2d) at first update and (1+y_ij)/(2d) at second. F2_i=d^−1 Σ_{j∼i} y_ij denotes twice the second outward jump probability at vertex i minus one. Likewise F1_i uses x. The initial exact Gibbs identity p0_j/p0_i=exp(β0Δ)=(1+z)/(1−z) holds since inverse temperatures finite, so the actual net outgoing first-update probability current is
 p0_i(1+x)/(2d)−p0_j(1−x)/(2d)
 =p0_i (x−z)/(d(1−z)).
Set φ_ij=(x_ij−z_ij)/(1−z_ij), and f_i=d^−1 Σ φ_ij. Mass balance gives exact p1_i=p0_i(1−f_i); no approximate rate comparison. For β0=0, φ=x and p1_i=(1−F1_i)/N.

Cooling and β0≥0 imply each z,x,y has same weak sign and |z|≤|x|≤|y|. In addition φ has same weak sign as x and |φ|≤|x|: if x≥z≥0 then x−φ=z(1−x)/(1−z)≥0; if x≤z≤0 then |φ|=(|x|−|z|)/(1+|z|)≤|x|. Thus φ and y have same weak sign, |φ|≤|y|<1. It follows in both signs, strictly for finite β and energies, that
 2φ−1<y<2φ+1.
Averaging over neighbors gives 2f_i−1<F2_i<2f_i+1. Multiply appropriate inequality according to sign of f_i (if zero the product vanishes) to obtain
 f_i F2_i≥2|f_i|²−|f_i|≥−1/8,
and in fact f_i F2_i>−1/8 for every i: if f_i≠0 the preceding multiplication strict, if zero product0. This scalar completed-square bound is independent of graph size and degree.

Initial Gibbs ordering gives Σ_i p0_i F2_i≤0: sum over undirected edges of y_ij(p0_i−p0_j)/d, each nonpositive because sign of y follows Δ and sign of p0_i−p0_j opposes it. Same with F1. Therefore
 2A1−1=Σ p0_i F1_i≤0,
 2A2−1=Σ p1_i F2_i
       =Σ p0_i F2_i−Σ p0_i f_i F2_i < 1/8,
since p0 probability and each product strictly greater than −1/8. This proves (1), including every finite positive Gibbs initial condition. The argument uses p0 Gibbs in the flux quotient; it cannot be iterated blindly to a later nonequilibrium p.

## 3. Explicit connected 4-regular slab graphs attaining both bounds asymptotically
For integer L≥3, take L slabs indexed k=0,...,L−1, each six vertices P_k^r and N_k^r, r=1,2,3. Within each slab add all nine edges P_k^r—N_k^s (K3,3). Add matching edges P_k^r—N_(k−1 mod L)^r for each k,r. Internal edges give degree3 and cross matching degree1, graph simple 4-regular and connected because slabs are connected and form a cycle. Choose M=L², energies E(P_k^r)=kM, E(N_k^r)=kM+1. Use rational temperature bases
 q0=1+L^(−4),  q1=1+L^(−1),  q2=L,
 βj=log qj.
All finite, positive and strictly ordered for L≥3. All rates and starting Gibbs probabilities rational at integer energies. Initial law asymptotically uniform in total variation: its max/min unnormalized weight ratio ≤q0^(LM)→1 since LM=L³, log q0≤L^-4. First and second jump probabilities therefore differ o(1) from those under uniform start (stochastic-matrix total variation contraction, activity function in [0,1]). Thus A1→1/2 and evaluate A2 from the exact uniform formula
 2A2−1=−(6L)^−1 Σ_i F1_i F2_i.
(This follows also from §2 with z=0 and sum_i F2_i=0.)

Every within-slab edge has energy difference ±1, so its first tanh tends0 (β1→0) and second tends ±1 (β2→∞). Every non-wrap cross edge P_k→N_(k−1) has positive energy drop M−1, and −M+1 in reversed orientation; first and second tanh tend ±1 since β1(M−1)→∞ and β2(M−1)→∞. All P_k with k≥1 and N_k with k≤L−2 are non-wrap subtypes. Thus uniformly on these 6(L−1) vertices,
 F1(P)→1/4, F2(P)→−1/2,  F1(N)→−1/4, F2(N)→1/2.
Products tend −1/8. The six wrap vertices have product uniformly bounded by1 and fraction1/L, so negligible. Consequently A2→1/2+1/16=9/16 and (A1+A2)/2→17/32 on strict finite-temperature Gibbs runs. This also supplies a conceptual family of global Eq39 failures, not just one cubic witness. No irregular proposal graph, non-Gibbs starting law, or nonmonotone temperature.

## 4. Scope
The result proves the actual two-step universal supremum across source regular-neighborhood landscapes (with 4-regular graphs achieving sharpness), not for arbitrary later time, no stronger claim on all-time averaged bound, and no particular Ising/SK hypercube counterexample. The paper's general thermodynamic speed limits independent of Eq39 are not addressed. Proof analytic (no numeric assumption), no hardware claim. Priority provisional.