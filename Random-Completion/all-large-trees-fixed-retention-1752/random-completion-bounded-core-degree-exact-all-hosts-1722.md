# Exact large-tree completion for bounded DEGREE of nonleaf core (arbitrary core size / pendant degree), q bounded below
Dec22. **Theorem:** Fix J≥1 and q0>0. There exists M(J,q0) such that every m-edge tree T with m≥M, whose induced nonleaf core has maximum degree ≤J (NO bound on core vertex count or original source degrees), and every graphon W (no mean/row restriction), and every q=1−p≥q0, satisfy EXACT ZWW gain Ψ≤Λ_m(p), equality iff W optimal rho_m-regular. In particular all sufficiently large caterpillars (core path, J=2), arbitrarily long cores and arbitrarily huge pendant bunches, exact all hosts even p→0. This is distinct from bounded-core-size theorem 1656 and small-max-source-degree theorem 1708; allows both original Δ→Θ(m) and growing k. q→0 remains (except families 1719/1712, and universal high-fill ≤1/(2m)). Primary ZWW Conj6.1. Proof uses new quantitative Jensen spread inequality removing fixed k from 1656 scalar translation, plus bounded core branching residual norm. Independent audit requested.

## 1. Near-optimal hypothetical counterexamples give degree-power concentration, uniform moments bounded below
Assume sequence m→∞, core max deg≤J, q≥q0, W nonoptimal with Ψ≥Λ. Uniform relative theorem 1624 gives near-optimality; audited count stability 1625 implies original t1=P(M=0) bounded below c(q0)>0 since Pois λ*(q) with λ* bounded. For k=#nonleaves, if k bounded then audited 1656 already rules out. Pass k→∞. Matching ν≥k/4 proof in 1614: endpoints of maximal matching cover all edges, outside-cover nonleaves each have ≥2 incident edges to cover, so count≤2ν, hence k≤4ν. As t1≤(1−δ)^ν≤exp(−δ k/4), we obtain δ k≤C(q0), δ=∫U→0.

Core vertex pendant count l_i, original degree b_i=l_i+deg_C(i)≥2, a_i=b_i−1≥1, max core degree≤J. Let l_max=max_i l_i. If l_max bounded, d→1 in probability and all degree powers with exponent≤l_max+J bounded converge uniformly to1. If l_max→∞, use the exact diagonal construction in audited stability proof 1625 §2: choose slow heavy threshold L=L_m→∞, additionally L_m≤sqrt(l_max)/J (can impose this on each plateau for sufficiently late indices). The vertex of l_max leaves is heavy, criterion l_v>L max(1,d_C). The surrogate conditional compound-Poisson positive intensity μ_m=Λ+residual intensity is concentrated at λ*(q), with Λ=sum_{heavy} l_v u(x_v) for independent uniform heavy labels and residual intensity independent. This is directly the construction in 1625, not an assumption about unlabeled limiting distribution. Its chosen term X=l_max u is nonnegative, bounded by μ so tight. As X independent of sum of other terms, conditioning on others shows concentration function sup_a P(|X−a|≤τ)→1 for each τ>0 (since μ lies within τ of λ* w.h.p.). A median c_m bounded by tightness then satisfies X−c_m→0 in probability (any high-probability interval length2τ contains median), so l_max u concentrates around bounded c_m.

For any exponent a∈[1,l_max+J] and s∈[q0,1], degree power D_s^a=(1−s u)^a approaches deterministic exp(−s a c_m/l_max) in probability uniformly a,s, in l_max→∞ case. Indeed a/l_max≤1+o, l_max u bounded in probability; log expansion error O(a u²)=o_p(1), uniform. Deterministic values bounded below positive. For l_max bounded same uniform concentration at one. Size-biased translations y=d+t, e=E y, t∈[0,p/q] bounded, have ν density y/e→1 in L1 uniformly because δ→0. Consequently for all a≤l_max+J, Y_a=y^a/E_ν y^a bounded uniformly and tends to1 in ν-probability uniformly a,t (divide normalized powers D_s^a by expectation). Varν(Y_a)→0 uniformly.

Also important fixed lower bound on empty moment product P_s (s∈[q,1]): let A_i=E d^{l_i}. Dropping core edges t1≤∏ A_i, hence every A_i≥t1≥c. Chebyshev association of increasing powers gives Z_i(s)=E D_s^{b_i}≥ E D_s^{l_i} · E D_s^{deg_C(i)}≥ A_i e_s^{deg_C(i)}≥c e_s^J. P_s=e_s^{-(k−1)}∏ Z_i≥e_s^{k−1}∏ A_i≥c' since δk≤C. Thus all Z_i and P_s uniformly bounded below despite arbitrary leaf degree and mean δ possibly≫1/m. Also P_s≤e_s≤1.

## 2. Scalar translation derivative: new Jensen spread inequality removes fixed core-size assumption
Use definitions/exact derivative from 1656:
 y=d+t, e=E y, ν tilted y/e, M_i=(Eν y^{a_i})^(1/a_i), Z=(e∏ M_i^{a_i})^(1/m) = P(raw W+t)^(1/m).
 z_i=1−e/M_i∈[0,δ], R_i=Eν Y_i^(1−1/a_i)≤1, with a_i=1 interpreted R_i=1. Weights a_i/m and extra 1/m at value0, AM=1−Σ a_i z_i/m, GM=e/Z.
 Exact identity:
 1−Z'=Z/(m e)[Σ z_i−m(AM−GM)+Σ (a_i+1)(1−R_i)(1−z_i)].
Need m(AM−GM)=o(Σ z_i+Σ Varν(Y_i)) uniformly without k restriction. Let b=max_i a_i, Y=Y_b, σ²=VarνY→0. For any θ∈(0,1], define Jθ=1−Eν Y^θ. For bounded y∈[0,C], pointwise
 0≤1−θ+θy−y^θ ≤C'|y−1| |y^θ−1|
uniform θ. For 0≤y≤1, inequality with C'=1 equivalent y(1−y^θ)≤θ(1−y), true by integration of derivative θ u^(θ−1)≤θ y^(θ−1) on [y,1] (y=0 direct). For y≥1, Taylor Jensen gap ≤θ(y−1)^2/2 since second derivative magnitude≤θ on [1,C], while y^θ−1≥θ C^-1(y−1), giving C'=C/2. Cauchy yields Jθ²≤C'^2 σ² E(Y^θ−1)^2=C'^2 σ²(Var(Y^θ)+Jθ²). Since σ²→0, absorb Jθ² to get
 Jθ²≤C'' σ² Varν(Y^θ).
Also Jθ≤C E|Y−1|→0 uniformly θ by the same pointwise bound and bounded Y. For θ=a_i/b, EνY^θ=(M_i/M_b)^{a_i}, where M_b is maximal root by Lyapunov. Hence
 a_i(log M_b−log M_i)^2 =[-log(1−Jθ)]²/a_i
 ≤C σ² Varν(Y^θ)/a_i ≤C σ² Varν(Y_i),
because Y_i=Y^θ/EνY^θ and mean factor≤1.
Let z_max=1−e/M_b. Then z_max−z_i≤log M_b−log M_i (derivative of 1−e/M in log M≤1). Taylor log on [1−δ,1] gives m(AM−GM)≤C m weighted Var(z). Bound variance around z_max:
 m weighted Var(z)≤z_max²+Σ a_i(z_max−z_i)^2≤z_max²+Cσ² Σ Varν(Y_i)
 =o(Σ z_i+Σ Varν(Y_i))
uniform t, since z_max≤δ→0 and σ²→0. This is the key new improvement: no factor k times entropy. Holds because max moment powers bounded and concentrated.

For a_i≥2, λ_i=1−1/a_i∈[1/2,1), bounded Y_i, strong concavity gives (a_i+1)(1−R_i)≥c Varν(Y_i); a_i=1 uses M_i=e+Var_uniform(d)/e and Varν Y_i≤C z_i, as 1656. Thus derivative deficit
 1−Z'≥c/m [Σ z_i+Σ Varν(Y_i)]≥c/m Σ V_i(s),  s=1/(1+t), V_i(s)=Var_uniform(D_s^{a_i}).
Last inequality from 1656: D_s^{a_i}=scalar≤1 times Y_i, on y≥e/2 uniform measure≤2ν, low-y tail ≤C Var(d)/e²≤C z_i by Chebyshev and M_i≥M_1, Y_i bounded, giving uniform variance control. Integrate t∈[0,p/q], true nonlinear scalar Minkowski and P_q≥c' from §1:
 P_q−P_1≤Λ_m(p)−c'∫_q^1 Σ V_i(s) ds.
Regular scalar maximum uses P_1≤1 as before.

## 3. Core residual polymer with bounded branching J, no original degree bound
Use exact expansion 1708 §2 with X_s=1−sU, D_s=d_{X_s}, e_s=E D_s, residual R_s=X_s−D_s⊗D_s/e_s zero rows, derivative same; sup bounded, HS≤C√δ. Core polymer activities
 w_P=e_s^h/∏_{v∈P}Z_v ∫∏ R_s ∏ D_s^{b_v−deg_P(v)},
 h edges; Z_v≥c from §1, normalization and derivative derivatives bounded by C^h (each moment derivative ≤1/q0 as b u (1−s u)^{b−1}≤1/s, denominator≥c; product rule adds O(h) factor absorbed).
Select two leaves i,j, center terminal weights D_s^{a_i}, D_s^{a_j}; L2 norms √Vi,Vj. Their derivatives centered L²≤C√Vi uniform as 1656 because means E D_s^{a_i}≥c and derivative φ_a(Y)=−(a/s)(Y^{1−1/a}−Y) bounded, Lipschitz relative to mean. Nonterminal weights/derivatives sup bounded.
For offpath branches choose S/L norm recursion as 1708 §6: S terminal message ≤C (bounded centered L1, no Δδ requirement), L terminal ≤C√δ (V≤1). Internal S message uses chosen child L and others S with coefficient C; internal L same with √δ. Each offpath branch of H edges, ℓ leaves, has H−ℓ L states (one chosen child per internal vertex), hence cost ≤C^H δ^((H−ℓ)/2). Main path length L≥1 contributes C^L δ^(L/2) √ViVj by HS per edge. Let I_off total internal offpath vertices, ℓ_off terminal offpath count. Then combined exponent (L+I_off)/2. Every offpath terminal's parent on path or offpath internal, each ≤J children, so ℓ_off≤J(L+1+I_off), hence h=L+I_off+ℓ_off≤(J+1)(L+I_off)+J≤(2J+1)(L+I_off) since L≥1. Thus
 |w_P|+|w'_P|≤C_J^h δ^(h/[2(2J+1)]) √(V_i V_j).
Derivative preserves exactly these norm factors (R' rowzero, HS same, terminal centered derivative L2 bound, internal sup). Counting connected core subtrees anchored at each vertex ≤(4J)^h. Charge √ViVj≤(Vi+Vj)/2 to selected terminals for total and ≤1 for local. Thus relative global weighted activity+derivative mass ≤η_m ΣVi, local ≤η_m, η_m→0 (δ→0, J fixed). Standard deletion ratios as 1708 yield |log Xi|+|(log Xi)'|≤η'_m ΣVi with Xi=t/P_s. Since P_s≥c' from §1, actual Xi≤1/c'. Also P_s' bounded: log derivative ≤(k−1)δ/e_s +Σ b_i E[u D_s^{b_i−1}]/Z_i. The naive sum ≤mδ may unbounded, so need sharper bound using t1 leaf product: Σ_i (1−A_i) ≤−log∏A_i≤−log t1=O(1), and for s≥q0,
 b_i u D_s^{b_i−1} ≤ (1/s)(1−D_s^{b_i}) ≤q0^-1 (1−d^{b_i})
because b z (1−z)^{b−1}≤1−(1−z)^b (last equals zΣ_{j=0}^{b−1}(1−z)^j). Also 1−E d^{b_i}≤(1−A_i)+deg_C(i) δ, by 1−d^{l+d_C}≤(1−d^l)+(1−d^d_C). Sum O(1)+2(k−1)δ=O(1). Hence |P_s'|=O(1) uniformly. With Xi bounded above and log bound, actual error derivative |(t−P_s)'|≤o(1) ΣVi. Integrate and combine scalar margin §2 to obtain strict Ψ<Λ if degree nonconstant; regular nonoptimal scalar strict too. Contradiction completes theorem.

## 4. Scope
Exact bounded core DEGREE not just size, thus arbitrary mixed spiders with bounded core branching, long caterpillars with huge variable pendant bunches, etc. q≥q0 only; q→0 may need sharpened loss-scale concentration across growing many pendant hubs and core approximation with small moments. All arbitrary trees of bounded SOURCE degree already covered elsewhere all p, but core bound permits original max degree Θ(m) and k arbitrarily growing. Independent cold audit requested of new Jensen spread inequality and diagonal l_max concentration. No general exact growing core max degree unrestricted claim.
