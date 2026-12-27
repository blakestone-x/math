# Full Gaussian Hodge profile for Hilbert schemes twisted by an ample surface line bundle

Internally audited broader theorem. No claim that Choi–Kiem explicitly asked for twisted Hodge numbers or that the underlying twisted product is new. No separate named problem count. Two independent internal mathematical and source audits passed.

## 1. Source, statement and contrast
Lie Fu, *Twisted Hodge groups and deformation theory of Hilbert schemes of points on surfaces via Hodge modules*, arXiv2412.09975v1 (latest direct abstract checked), https://arxiv.org/html/2412.09975v1 Theorem1.1–1.2 Eq(1.20), proves the amended Boissière conjecture, giving the exact positive twisted Hodge product for L_n the line bundle induced by L on the Hilbert scheme from the symmetric quotient (source Eq1.13), and Theorem1.4 Eq1.23 gives the nested version. This is the input, fully credited. We do NOT claim L_n itself ample (it is a pullback); only L ample on underlying S. Choi–Kiem arXiv2601.08369v2 §5.2 Remark5.3 concerns ordinary Hodge/Betti counts, not twisted. Ordinary all-even total-degree logistic profile already Bringmann–Dousse; our earlier all-surface joint global and local Hodge theorem gives the untwisted logistic/Gaussian two-scale law. This companion gives a different Gaussian regime for ample twists.

Let S be smooth connected complex projective surface, K canonical divisor, L ample line bundle, and a=L²/2>0, d=K·L (intersection integers except a may half-integer). Define
 A=(45/2)a ζ(4),   β=β_n=(A/n)^(1/4),
 c_P=d ζ(2) β^-2,  c_Q=−7a ζ(3) β^-3,
 V_P=4a ζ(2), V_Q=a[6ζ(2)−(49/10) ζ(3)^2/ζ(4)]>0.        (1)
For random (P_n,Q_n) with probability h^{p,r}(Hilb^n S,L_n)/sum_{p,r}h^{p,r}(Hilb^n S,L_n), well-defined for all sufficiently large n, we prove:
 (β^(3/2)(P_n−n−c_P), β^(3/2)(Q_n−n−c_Q))
                       ⇒ independent N(0,V_P), N(0,V_Q),    (2)
in every mixed polynomial moment. Furthermore uniform local joint profile on ALL integer pairs:
 sup_{p,r∈Z} | β^-3 P(P_n=p,Q_n=r)
     −φ_{V_P}(β^(3/2)(p−n−c_P)) φ_{V_Q}(β^(3/2)(r−n−c_Q)) |→0. (3)
Here φ_v centered normal density of variance v. Counts unsupported outside natural finite Hodge diamond are zero. Thus no extra lattice covolume factor, and charge center on the q-coordinate drops by exact order n^(3/4), p shift order sqrt(n) unless d=0, and both fluctuate on n^(3/8) scale. Variances asymptotic V_P β^-3 and V_Q β^-3, covariance o(β^-3). Means equal n+c_P+o(β^-3/2) and n+c_Q+o(β^-3/2). These are twisted sheaf cohomology counts, NOT ordinary Betti numbers or Poincaré-dual distributions for same twist. Antiample L case follows by Serre duality for inverse ample twist, reflecting (p,r)↦(2n−p,2n−r), hence both centers' shifts change signs and variances unchanged. Also same theorem for nested Hilb^{n,n+1}(S) twisted by φ^*L_n⊗ρ^*L', any FIXED line bundle L' on S, with same centering n and constants (§7).

## 2. Exact colored model and multiplicities
Fu Theorem1.2 Eq1.20:
 Σ_{n,p,r} h^{p,r}(Hilb^n S,L_n) x^p y^r z^n
 = ∏_{m≥1}∏_{i,j=0}^2 (1−(−1)^{i+j} x^{m−1+i}y^{m−1+j}z^m)^{−(−1)^{i+j}h^{i,j}(S,L^m)}.
Here h^{i,j}=dim H^j(S,Ω^i_S⊗L^m), not signed Euler characteristics. Let b_{ij}(m) be these nonnegative integer multiplicities. For each even i+j color independently sample geometric G with P(G=k)=(1−e^−βm)e^−βmk, k≥0; odd color Bernoulli U with p=1/(e^{βm}+1). Define energy N and charges U,V by sums of (m,i−1,j−1) times occupation. Each allowed array has equal probability conditional on N=n; hence (P_n−n,Q_n−n) = law of (U,V)|N=n exactly. Finitely many nonzero occupations a.s. for fixed β since total color multiplicities O(m²) below, weighted by exp(−βm).

For m≥m0 fixed, Serre vanishing of higher sheaf cohomology for each coherent Ω^i means b_{ij}=0 for j>0. Hirzebruch–Riemann–Roch on surface applied to Ω^i⊗L^m gives exactly
 b_{00}(m)=a m²−(d/2)m+c0,
 b_{20}(m)=a m²+(d/2)m+c0,
 b_{10}(m)=2a m²+c1,                                    (4)
where c0=χ(O_S)=χ(K_S) (Serre duality) and c1=χ(Ω¹_S). Indeed coefficient of m is L·(c1(Ω^i)−rank(Ω^i)K/2); Ω^0,Ω^1,Ω^2 ranks1,2,1, first Chern0,K,K. Leading rank times L²/2. All high m counts positive. Low finitely many m may contain all types, do not vanish by assertion. In particular high m bosonic total =2a m²+2c0, fermionic total=2a m²+c1; high charges are (m,−1,−1),(m,0,−1),(m,+1,−1), middle fermionic. This exact cancellation of the linear terms matters for centering. Existence of two consecutive sufficiently large m bosonic occupations makes energy lattice span1 and ensures every sufficiently large n possible, e.g integer combinations of consecutive sizes. Joint Fourier proof also implies positive mass.

## 3. Mean and covariance with sufficient centering precision
Define g(x)=(e^x−1)^−1, f(x)=(e^x+1)^−1, v_b(x)=e^x/(e^x−1)^2, v_f(x)=e^x/(e^x+1)^2. Elementary integrals for r≥1 where finite:
 ∫ x^r g(x)dx=Γ(r+1)ζ(r+1), ∫x^r f(x)dx=(1−2^−r)Γ(r+1)ζ(r+1),
 ∫ x^r v_b(x)dx=Γ(r+1)ζ(r), ∫ x^r v_f(x)dx=(1−2^(1−r))Γ(r+1)ζ(r) (r>1).
Integrals over (0,∞), by geometric expansion or derivative and integration by parts. Riemann sums converge for bounded near-zero functions with exponential decay, and if needed use trapezoid error βΣ_{m≥1}F(βm)=∫F−βF(0)/2+O(β²∫|F''|) for F C² integrable derivatives (sum errors of linear interpolation on intervals). Functions x²g,x²f,x³g,x³f extend smoothly at0, vanish there and have integrable F''. For xg, xf, ordinary O(β) Riemann error by finite variation suffices. Also Σ g(βm)=O(β^-1 log(1/β)) using g(x)≤1/x small and exponential tail, Σ f=O(β^-1). Low finite m occupations means O(β^-1), variances O(β^-2).

From (4),
 EN=2a Σ_{m≥1} m³(g+f)(βm)+O(β^-2)
   =A β^-4+O(β^-2).
Low m adjustments O(β^-1), constant color counts energy O(β^-2), trapezoid error O(β^-2). In particular β^(5/2)(n−EN)→0 for specified β (no exact saddle solving needed). Similarly
 EU=d Σ_{m≥1} m g(βm)+O(β^-1)
   =dζ(2)β^-2+O(β^-1)=c_P+o(β^-3/2),
 EV=−2a Σ_{m≥1} m²(g+f)(βm)+O(β^-1 log(1/β))
   =−7aζ(3)β^-3+O(β^-1 log(1/β))=c_Q+o(β^-3/2).
All errors are smaller than target fluctuations; mere leading mean equivalence would not suffice.

Compute asymptotic covariance of centered scaled (β^(5/2) N, β^(3/2)U, β^(3/2)V). Leading contributions from high multiplicity ~a m². Energy variance limit =2a ∫x⁴(v_b+v_f)=90aζ4. P-coordinate variance =2a∫x²v_b=4aζ2; Q-coordinate variance=2a∫x²(v_b+v_f)=6aζ2. Energy-Q covariance =−2a∫x³(v_b+v_f)=−21aζ3. Other covariance limits zero: U sign difference multiplies d m instead of a m², so Cov(U,V)=O(β^-2 log(1/β)), Cov(N,U)=O(β^-3), and their scaled forms vanish. Low finite m contributions similarly vanish; for constant multiplicity error σ_b sum O(β^-2) follows v_b(x)≤x^-2, energy weighted errors O(β^-3) and so on. Thus limit matrix, in order N,U,V,
 Σ = a [[90ζ4,0,−21ζ3],[0,4ζ2,0],[−21ζ3,0,6ζ2]].          (5)
It is positive definite: energy/Q block arises from positive weighted integral of rank-one (x,−1)(x,−1)^T with weight 2a x²(v_b+v_f), noncollinear over x∈(0,∞); P variance positive. Schur complement of energy variance for Q is exactly V_Q in (1).

## 4. Joint CLT, then Fourier envelope
Each independent color is one summand; for βm≤1 geometric centered third absolute occupation moment is O((βm)^−3), for βm>1 it is O(e^−βm). Bernoulli is bounded by these same estimates. There are O(m²) colors including low ones by increasing constant. Thus summed third moments for charges (bounded coefficient |i−1|,|j−1|≤1) are O(β^-3 log(1/β)+β^-3), and for energy weighted m³ sum O(β^-6). Multiplying by respective β^(9/2), β^(15/2) yields o(1). Any fixed linear combination also by |a+b+c|³≤9Σ|a|³; Lyapunov CLT plus covariance limit (5) gives pointwise characteristic convergence to N(0,Σ). Countable sums can be truncated far beyond βm≫1 with negligible scaled variance. 

Prove actual 3-variable lattice LLT; this is necessary to condition energy. For raw char of (N,U,V) let frequencies (t,s,u) on torus [-π,π]^3. In the band m∈[β^-1,2β^-1], each of the three types (m,r,−1), r=−1,0,1, has at least c β^-2 independent colors by (4). Their geometric/Bernoulli modulus each ≤exp(−c' sin²((mt+r s−u)/2)) since βm in [1,2]. All other factors≤1. Therefore char modulus bounded by
 exp(−c β^-2 Σ_{m band} Σ_{r=-1,0,1} sin²((mt+r s−u)/2)).   (6)
For |t|≥Cβ, take r=0 alone and use sum =half count−half Re(e^−iu Σ e^{imt}); geometric sum modulus≤π/|t|, choose C large to make total ≥c/β uniformly s,u. For |t|≤Cβ set τ=t/β in fixed compact. β times sum converges uniformly in τ,s,u to
 I(τ,s,u)=∫_1^2 Σ_{r=-1,0,1} sin²((τ x+r s−u)/2)dx.
This continuous nonnegative function is zero iff τ=0 and s=u=0 on their respective tori: each term must vanish for all x, forcing τ=0, and r=0,1 fix u and s mod2π. Thus outside any fixed small box |τ|,|s|,|u|≤ε, exponent is ≤−c_ε β^-3. Inside box choose ε small enough phases |τ βm+rs−u|≤4ε, then sin² ≥c phase². Sum over r exactly 3(τ βm−u)²+2s². The normalized Gram of (βm,−1) for consecutive m in band converges positive definite (integral x∈[1,2]), hence sum≥c β^-1(τ²+s²+u²). Consequently central modulus envelope
 exp(−c[β^-5 t²+β^-3(s²+u²)]),                              (7)
and all remaining torus integral exponentially negligible. This establishes single dual lattice peak and no parity or hidden period. It is robust to finitely many exceptional low modes, which were dropped.

## 5. Local inversion and conditioning
Scale t=β^(5/2)w, s=β^(3/2)x, u=β^(3/2)y. Centering phases preserve modulus. By CLT pointwise convergence and envelope (7), rescaled centered char converges in L¹ on growing box to N(0,Σ) char; omitted integral exp(−cβ^-3) negligible on all powers. Fourier inversion thus gives uniformly over all integer triples
 β^-11/2 P(N=k,U=p,V=r)
   = φ_Σ(β^(5/2)(k−EN), β^(3/2)(p−EU), β^(3/2)(r−EV))+o(1)
where φ_Σ is multivariate normal density. Uniformity from modulus-one target phase in L¹ inversion. Energy-only inversion follows same band estimates with s=u=0:
 β^-5/2 P(N=k) = φ_{90aζ4}(β^(5/2)(k−EN))+o(1)
uniform k, so P(N=n)∼β^(5/2)φ_{90aζ4}(0)>0. Divide joint LLT at k=n by this probability. Since normalized energy offset→0 and normal densities uniformly continuous (including when other arguments vary), result is uniform profile of the conditional normal at energy0, covariance exactly Schur complement diag(V_P,V_Q). Replace EU,EV by deterministic c_P,c_Q using §3 uniform continuity. This proves (3); Riemann sums on compact sets imply weak convergence since limiting density integrates to1 and exact conditional probability total1.

## 6. All mixed moments and exact antiample duality
For any fixed bounded θ=(θ1,θ2) consider exponential tilt by exp[β^(3/2)(θ1 U+θ2 V)]. Each color tilt shifts its geometric or Bernoulli natural parameter by amount ≤C_θ β^(3/2), which is smaller than βm/2 for all m≥1 and small β, so new geometric params <1. Throughout the line of tilt, occupation variance ≤C times un-tilted variance: for βm≤1 denominator comparable βm, exponential numerator bounded; βm>1 denominator bounded away from zero, numerator changes by exp(O(β^(3/2))). Thus centered joint mgf bounded by exp(O_θ(1)) via second-derivative sum and β³ total unweighted color variance O(1). Let P_θ be tilted product law. Exact
 E[e^{β^(3/2)(θ1(U−EU)+θ2(V−EV))}|N=n]
 = E[e^{same}] P_θ(N=n)/P(N=n).
For tilted law energy-only characteristic band argument remains uniform: for m~β^-1 the tilt o(1) preserves geometric/fermion modulus constants, multiplicities same; sup_k P_θ(N=k)≤C_θ β^(5/2) by integrating energy t envelope. Original denominator asymptotic positive constant times β^(5/2). Hence conditional mgf of centered scaled pair uniformly bounded for any fixed θ in compact, and both signs/Hölder ensure uniform absolute exponential moments near origin. Shift from EU,EV negligible by §3. All mixed polynomial moments converge by uniform integrability. This proves (2) fully.

For antiample L, take L^−1 ample; induced bundle respects dualization by descent of external tensor product. On smooth Hilb^n dimension2n, (Ω^p)^*⊗K ≅Ω^(2n−p), so Serre duality gives h^{p,r}(L_n)=h^{2n−p,2n−r}((L^−1)_n). Exact reflection of probabilities, no geometric positivity of L_n required. 

## 7. Nested Hilbert schemes
Fu Theorem1.4 Eq1.23 exact generating function for h^{p,r}(Hilb^{n,n+1}S,φ^*L_n⊗ρ^*L') equals ordinary twisted product times Σ_{j≥0} Σ_{i,l=0}² h^{i,l}(S,L^j⊗L') x^{i+j} y^{l+j} z^j. This factor has nonnegative counts; fixed L' arbitrary. Thus Boltzmann model adds independent triple (J,I,H) with law proportional to h^{i,l}(S,L^j⊗L')exp(−βj); energy J, centered charges I,H (bounded ≤2). By Serre vanishing and RR as above, sum over i,l asymptotic 4a j², so denominator ∼8a β^-3 and EJ^r=O_r(β^-r) for every r≥0. Hence β^(5/2)J→0 even L², and scaled charges vanish. Same pointwise centered joint char limit with exact centering n for final charges, independent model; adding factor cannot increase modulus, so exact LLT and conditioning arguments above hold unchanged. Conditional all moments using tilt also: added bounded charge tilt has bounded centered mgf, while core energy Fourier damping unchanged because independent factors modulus≤1. Same Gaussian profile, centers, normalizing support, and all moments for nested counts, regardless fixed L'. This is for nested length parameter n as source, not n+1; changing by 1 would anyway be negligible on scales, but exact model uses n.

## 8. Prior and scope
Primary Fu arXiv2412.09975v1 directly verified Eq1.20 and Eq1.23, no later arXiv revisions. Earlier Belmans–Fu–Krug amended conjecture and Göttsche refined χ_y formulas credited by Fu; no claim to resolve them anew. The twist-product theorem is not new. Classical Serre vanishing, surface Riemann–Roch, lattice characteristic inversion, normal conditioning, and general independent weighted partition methodology are prior, not first methods. The contribution here is the exact joint Hodge Gaussian regime (ordinary Hilbert Hodge unlike ample surface twist), full local law, all moments, explicit geometric centers and covariance, and nested transfer. Direct exact searches twisted Hodge Hilbert asymptotic Gaussian/ample/limit, Fu twisted Hodge asymptotics, broader Hodge profile found Fu product, computational Hodge diamonds, ordinary K3 χ_y profiles, and prior unweighted Hodge results, not this theorem. Priority provisional after independent source searches. No claim for arbitrary nonample, varying L_n on surface with n, nonprojective S, or relative local tail errors. 
