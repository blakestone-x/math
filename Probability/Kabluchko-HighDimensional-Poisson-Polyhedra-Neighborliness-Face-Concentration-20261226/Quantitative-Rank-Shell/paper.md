# Uniform sharp rank-body shell for high-dimensional Poisson polyhedra: quantitative concentration and expectation without saddle point

Mathematical manuscript, 26 December 2026. Internal cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 612f2741fb7a07fdc149176c2fe28b617bafacca1bff836e659c3e8426347935.

26 December 2026. Companion to exact frozen parent Kabluchko-HighDimensional-Poisson-Polyhedra-OpenQuestion1-8-Conjecture1-9-AllFixedFaces-Exact-RadialRank-Body-LLN-AllMoments-Conic-Statistical-Dimension-Review-20261226.md 18660B SHAff366abe7e6491ae3e634dbce14423b2fd0957956c59d598c220e06f3fd6d257. Two independent cold mathematical audits passed. Same program. Primary Kabluchko arXiv2110.08201 §1.3–1.4 Thm1.5, Open question1.8, Conj1.9. Source expectation formula credited; this is an independent derivation using both directions of sharp conic kinematic theorem.

## 1. Statement
Retain fixed α>0, k≥1, D_d=d^{1+α/2}, Gaussian-marked points X_i=S_i^{-1/α}G_i, b_α=α/(α+2) M_α^{-2/α}, M_α=E(G_+)^α; faces F_d and deterministic rank body K_d as parent. Put e_d=√(log d/d). For every fixed B>0 there is C_B<∞ such that with probability at least 1−C_B d^{-B}, for all sufficiently large d and simultaneously every unordered k-tuple I of positive integer ranks,
 Σ_{i∈I}(i/D_d)^{2/α} ≤ b_α− C_B e_d  implies I∈F_d,
 Σ_{i∈I}(i/D_d)^{2/α} ≥ b_α+ C_B e_d  implies I∉F_d.             (S)
Rank is pre-Gaussian radial-coefficient order as parent; no shrinking-rate transfer to actual norm ranks here (parent fixed-tolerance transfer stands).
For every p>0, with c_{α,k} parent volume constant,
 E(|F_d Δ K_d|/D_d^k)^p=O_{α,k,p}(e_d^p),
 E|f_{k−1}/D_d^k−c_{α,k}|^p=O_{α,k,p}(e_d^p).                    (Q)
Consequently normalized mean converges with error O(e_d); relative variance = O(log d/d), upper only not exact leading asymptotics. Independent proof of prior leading expected coefficient without invoking Thm1.5, fully credited. No growing k or LDP claim.

## 2. Common finite cutoff and arrival good event
Parent §2 establishes exact Gaussian-mark PPP representation, and cutoff at R=1: choose N=ceil(K D_d) with sufficiently large fixed K so all vertices among first N and 0 interior, failure O(e^{-cd}), all later points strictly interior first-N hull. Increase K to contain body with fixed margin. All-moment tail parent §2 for arbitrary R≥1 is dependency: sup_d E(V_d/D_d)^q<∞ any q>0. On good cutoff every strict face among first N with support s>0 is full face, full k-face has tuple among first N and strict support s>0. General position conditional on S ensures no extra process point lies in k-face (affine dependence of k+1 distinct points forbidden k≤d). Standard every polytope face exposed; no additional points in exposed face. All these finite generic events simultaneous.

Fix desired B>0. Exponential-sum Chernoff: P(|S_i−i|≥C(√(i t)+t))≤2e^{-t}, t≥1, i≥1, from E exp(θ(S_i−i))=[e^{-θ}/(1−θ)]^i≤exp(Ci θ²) for |θ|≤1/2 and optimizing θ=min(u/(Ci),1/2) both signs. N≤C d^{1+α/2}; take t sufficiently large fixed multiple of log d and union over i≤N. Event A probability≥1−O(d^{-B-2}) has
 |S_i−i|≤C_B[√(i log d)+log d] all i≤N.                            (A)
Then S_i/i∈[1/2,2] for i≥C'_B log d, S_i≤C''_B log d for smaller i. All future conditional deterministic estimates uniform on A.

Put a_i=(S_i/d)^{1/α}, x_i=i/D_d, U_I=Σ_{i∈I}(S_i/D_d)^{2/α}. Uniformly all I⊂[N] of size k,
 |U_I−Σ x_i^{2/α}|≤C_B e_d, 0≤U_I≤C_{α,k,K}.                    (A1)
For p=2/α and i≥C'_B log d, MVT using comparability bounds each error by C(i/D_d)^p√(log d/i). If p≥1/2 the maximum at i=N=O(D_d) bounded C√(log d/D_d)≤Ce_d. If p<1/2 maximum at i~log d bounded C(log d/D_d)^p. Smaller i both powers O((log d/D_d)^p). This is O(e_d) since p(1+α/2)=1+2/α>1. k fixed.

## 3. Deterministic external hinge sum
Let h(v)=E(G−v)_+², v≥0, h'(v)=−2E(G−v)_+. Both Gaussian decay |h(v)|+|h'(v)|≤Ce^{-cv²}, from E[(1+G²)e^{G²/4}]<∞ and 1_{G>v}≤exp((G²−v²)/4) on G>v. Parent A_α=∫_0∞h(x^{1/α})dx=2M_α/(α+2), exactly by Tonelli and Gaussian recurrence. On any fixed compact [a,b]⊂(0,∞), uniformly on A,
 |d^{-1}Σ_{i=1}^N h(u a_i)−A_αu^{-α}|≤C_{a,b,B}e_d.              (H)
Indeed first O(log d) indices trivial error O(log d/d). For remaining i comparability/MVT yield
 |h(u a_i)−h(u(i/d)^{1/α})|≤C(i/d)^{1/α}exp(−c(i/d)^{2/α})√(log d/i).
Sum/d ≤Ce_d times uniformly bounded Riemann sum d^-1 Σ(i/d)^{1/α−1/2}exp(−c(i/d)^{2/α}): near zero exponent>−1, tail eventually decreasing integrable. Riemann sum of deterministic monotone h against integral differs by ≤h(0)/d; omitted tail i>N exponentially small uniformly u≥a since N/d≥c d^{α/2}. Substitute x^{2/α} in tail integral to absorb polynomial into exponential. This proves H.

## 4. Auxiliary common random hinge objective
Conditional on A, computing statistical dimension uses independent g=(g_1,...,g_N) iid N(0,1), NOT actual column vectors G_i. For fixed compact [a,b], conditional probability≥1−O(d^{-B-2}) uniformly on A gives
 sup_{u∈[a,b]} |d^-1 Σ(g_i−u a_i)_+²−A_αu^{-α}|≤C_B e_d,
 max_{i≤N}|g_i|≤C_B√log d.                                       (G)
Proof: each Y_i=(g_i−u a_i)_+², centered log MGF≤Cθ² exp(−c a² a_i²) for |θ|≤1/16. Use e^t−1−t≤t² e^{|t|}/2, |Y−EY|≤Y+EY with EY≤1/2. Then E[(Y−EY)²e^{|θ||Y−EY|}]≤C(E[Y²e^{Y/16}]+(EY)² E e^{Y/16})≤C exp(−c a² a_i²), since Y≤g_i² and active event g_i>u a_i≥a a_i, Gaussian weighted moment tail exponential. Independence and A imply total centered log MGF≤Cθ²Σ exp(−c a² a_i²)≤Cθ² d; first O(log d) trivial and rest decaying Riemann sum. Chernoff both signs yields P(|Σ(Y−EY)|>x)≤2 exp(−c min(x²/d,x)). x=K_B√(d log d) gives arbitrarily small polynomial failure. Grid spacing≤1/d on [a,b], O(d) grid points and union, extend by monotonicity of random sum in u and Lipschitz A_αu^{-α} on compact, using H. Gaussian tail union over N gives max bound. Auxiliary probabilities do not concern actual directional matrix.

Parent cone C_I for selected equalities r_i z_i=s≥0 and external inequalities r_i z_i≤s, r_i=S_i^-1/α. With scalar s=u d^-1/α, distance objective divided by d is
 J_I(u,g)= d^-1Σ_{i∈I}(g_i−u√d(S_i/D_d)^{1/α})²
          +d^-1Σ_{i∉I}(g_i−u a_i)_+².
Thus δ(C_I^∘)/d= E inf_{u≥0} J_I(u,g), exactly. Upper trial from parent at u_*=M_α^{1/α} gives uniformly
 δ/d≤1+u_*²(U_I−b_α)+C_B e_d                                    (U)
by H, k/d, u_*² b_α+A_αu_*^-α=1. On G for every selected tuple simultaneously,
 sup_{u∈[a,b]} |J_I(u,g)−(u² U_I+A_αu^{-α})|≤C_B e_d.            (J)
Selected cross term absolute ≤2b√U_I(Σ_selected g_i²/d)^1/2≤Ce_d by A1/G. Their squares O(log d/d), omitted selected hinges≤Σ_selected g_i²/d. k fixed. Thus no exchange of min and expectation for lower bound.

## 5. Lower statistical dimension for all outside tuples
Need only U_I≥b_α/2. Fix a small positive with A_α a^-α≥4 and b large with (b²/2)(b_α/2)≥4. On G for this compact, u≤a external sum≥its value at a by monotonicity, subtract omitted selected O(log d/d), giving J≥3 eventually. u≥b selected sum using (v−w)²≥w²/2−v² gives J≥u² U_I/2−k max g_i²/d≥3. Thus on G every such I satisfies
 inf_{u≥0} J_I(u,g) ≥ min{3,F(U_I)−C_B e_d},
 F(v)=inf_{u>0}(v u²+A_αu^-α)=(v/b_α)^{α/(α+2)}, v>0.
Derivative 2vu=αA_αu^-α−1 gives homogeneity and F(b_α)=1. Since objective nonnegative on G^c, expected lower bound
 δ(C_I^∘)/d ≥ min{3,F(U_I)}−C'_B e_d.                           (L)
Use P(G^c|S)=O(d^-B-2) and min≤3. Also δ/d≤C uniformly all I from U and A1, independent of shell width.

Set E=C_0 e_d with C_0 large depending α,k,K,B. A1/U imply rank sum≤b_α−E gives δ≤d(1−c C_0 e_d). A1/L imply sum≥b_α+E and i≤N gives δ≥d(1+c C_0 e_d). Here fixed c>0 because u_*²>0 and F differentiable strictly increasing with derivative positive lower bound on bounded U_I∈[b_α/2,C_{α,k,K}]; cap3 doesn't spoil lower excess tending zero. Choose C_0 to dominate all fixed error constants, then c sufficiently small fixed fraction of slopes. For large d gap λ=c C_0√(d log d). Apply both directions of ALMT Thm7.1 (7.1), exact arXiv1303.6672 pp24–25 Theorem6.1/7.1. For deterministic B=C_I^∘ conditional on S and Gaussian Haar kernel ker A of codimension d:
 d≥δ(B)+λ ⇒ P(B∩ker A≠{0})≤p_B(λ);
 d≤δ(B)−λ ⇒ P(B∩ker A≠{0})≥1−p_B(λ);
 p_B(λ)=4 exp(−λ²/[8(min(δ(B),N−δ(B))+λ)]).
Intrinsic transition width, not √N, essential. Denominator≤C'd using δ upper independent C_0, so failure≤4d^{-c' C_0²} for either side. Choose C_0 with exponent>B+3+k(1+α/2) and union all N^k. 

Inside shell polar nonintersection ⇒ strict supporting witness by parent's cone alternative (closed projected polyhedral cone, polar zero gives surjective projection; add feasible point to relative interior point to enter L=rowspace).
Outside shell polar intersection implies no strict witness: conditional S, C_I^⊥ has dimension k−1 (orthogonal complement of selected equality span); A restricted there injective almost surely since Gaussian and fixed subspace, d≥k−1. If z∈L∩ri C_I and nonzero v∈C_I^∘∩ker A, then v·z=0. The relative neighborhood of z in span C_I is in C_I, and v has nonpositive scalar product throughout; zero at center forces v orthogonal to span C_I by testing ± directions. Hence v∈C_I^⊥∩ker A={0}, contradiction. Strict face corresponds to ri C_I by support s>0 and all external inequalities strict, as §2. Generic these events for all finite tuples simultaneously. Thus every outside tuple excluded, including rank>N (strict interior tail). Every inside tuple has ranks≤N by chosen K. Combine common arrival and cutoff failure to get S. No reliance on prior expectation identity.

## 6. Quantitative count and moments
For deterministic body K(b) with b near b_α>0, volume ∝b^{αk/2}, varies O(E) over b_α±E. Lattice count normalized differs volume/k! by O(1/D_d) uniformly: coordinatewise downward-closed K; cube Π[(i_j−1)/D_d,i_j/D_d] inside K when i/D_d∈K, upper bound. Conversely every point of K with coordinates≥1/D_d belongs to cube anchored at i/D_d with i_j=floor(D_d x_j)≥1 and i/D_d∈K, so lower loss only strips near axes of volume O(1/D_d) in fixed bounding box. Repeated indices O(D_d^{k−1}); divide distinct ordered counts by k!. Thus shell count O(D_d^k E+D_d^{k−1}). On S normalized symmetric difference and difference of count from volume constant c_{α,k} both ≤Ce_d. On bad event use parent all moment bound of normalized f≤(V_d/D_d)^k, and deterministic body count bounded; Hölder E[Y^p 1_bad]≤(E Y^{2p})^{1/2}P(bad)^{1/2}≤C d^-B/2. Choose B>p to prove Q. Variance bound since expectation minimizes squared loss and c_{α,k}>0. Neighborliness quotient as parent. Independent proof of prior coefficient, no claim exact variance order or actual ordinal rank at this shrinking scale.

## 7. Prior
Direct Kabluchko arXiv2110.08201 Thm1.5 expectation and Eq1.10/Conj1.9; direct ALMT arXiv1303.6672 Theorem6.1/7.1 both directions, finite Haar subspace. Gaussian PPP recoupling, radial weighted constraint body and quantitative threshold are candidate contributions. Elementary Chernoff/net geometry, convex cone alternative and statistical dimension prior. Direct indexed title/ID/neighborliness/current author queries, aiXiv/WRS/AIProofWatch/EvidencePress exact source queries no matching newer result. Exact live repo sourceID 2110.08201 zero on recent checks; priority provisional. Parent lower-bound saturation proof independent of stronger converse, this companion completes uniform threshold and independent asymptotic expectation without saddle point (prior). No accepted erratum or external review.