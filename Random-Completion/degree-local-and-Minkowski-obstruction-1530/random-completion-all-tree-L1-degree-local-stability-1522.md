# All-tree L1 degree-local random-completion optimum and quadratic stability
Dec22. Strengthens uniform-degree local theorem 1518 (Boyer correction appended). For every m≥2 and p∈(0,1) there exist δ,κ>0 depending only on m,p such that every T with m edges and W with ∫|d_W−rho|≤δ satisfies
 Ψ_T,p(W)≤Lambda−κ∫(d_W−rho)^2.
Here rho,Lambda standard primary Zhao–Wang–Zhou Conj6.1. Thus arbitrary concentrated row errors allowed; only degree L1 proximity required. No global all-tree claim. Independent audit requested.

## 1. Exceptional-root scalar profile
Let W0 rho-regular. Write G(x)=p+q x, G0=G(rho). If exactly one vertex of T, degree D, assigned an exceptional host row of mean x into otherwise regular bulk, integrating all its disjoint rooted branches yields gain profile
 Φ_D(x)=G0^(m−D)G(x)^D−rho^(m−D)x^D.
At x=rho its value is Lambda=G0^m−rho^m. For D=1 this is constant Lambda because qG0^(m−1)=rho^(m−1). For D≥2, derivative has sign of
 q G0^(m−D)−rho^(m−D)(x/G(x))^(D−1),
zero uniquely at x=rho, positive below, negative above (ratio x/G increasing strictly). Second derivative at rho equals
 D(D−1)[q² G0^(m−2)−rho^(m−2)]<0,
since ratio q² G0^(m−2)/rho^(m−2)=c=q^(m/(m−1))<1. Thus by compactness and quadratic Taylor at rho there is c_D>0 such that Φ_D(x)≤Lambda−c_D(x−rho)^2 for every x∈[0,1]. Let c*=min_{2≤D≤m} c_D>0. Every m-edge tree m≥2 has at least one degree≥2. Hence Σ_v Φ_{deg(v)}(x)≤(m+1)Lambda−c*(x−rho)^2.

## 2. Rooted subtree approximation by L1 degrees
For any graphon X with Δ_1=∫|d_X−r_0| and any rooted tree R of k edges, its rooted hom function f_R(x) satisfies ||f_R−r_0^k||₁≤k Δ_1. Proof induction: root has child rooted subtree R_i of k_i edges, f_R=∏ A_X f_{R_i}. All factors in [0,1], product telescoping, each term L1 difference ≤||A_X(f_{R_i}−r_0^{k_i})||₁+r_0^{k_i}Δ_1≤(k_i+1)Δ_1 by A_X L1 contraction; sum k. Includes k=0. For exceptional row z with arbitrary W(z,·)∈[0,1] into bulk, each factor integrating a rooted branch is x_z r_0^{k_i} up to k_i Δ_1 uniformly in z (bounded row), where x_z=bulk row mean. Thus exactly one exceptional root gain differs from Φ_D(x_z) by O_m(Δ_1) uniformly, applying original bulk r_0=rho and filled bulk r_0=G0 whose degree deviation is qΔ_1.

## 3. Bulk/exceptional decomposition and absorption
Let η=∫|d_W−rho|. Choose small fixed τ>0 in terms of 1518 uniform-degree threshold (say τ<δ_uniform/2). Define S={|d_W−rho|>τ}, ε=|S|≤η/τ, B=S^c. Normalize bulk measure to probability and restrict W_B; for any vertex z define x_z=(1−ε)^(-1)∫_B W(z,y)dy. Then |x_z−d_W(z)|≤ε. On bulk sup |d_{W_B}−rho|≤τ+ε≤δ_uniform for small η, and η_B=E_B|d_{W_B}−rho|≤η/(1−ε)+ε→0. Let n=m+1.

The all-bulk contribution to Ψ is exactly (1−ε)^n Ψ(W_B), bounded by (1−ε)^n[Lambda−κ_0 E_B(d_{W_B}−rho)^2] by 1518. Sum exactly-one S contributions by which source vertex is mapped there; their common factor ε(1−ε)^{n−1}. By §§1–2 this sum is at most ε(1−ε)^{n−1}[n Lambda−c*E_S(x_z−rho)^2+C_m η_B]. All terms with ≥2 S vertices contribute at most O_m(ε²) (gain integrand in [0,1], union bound), and constant coefficient (1−ε)^n+nε(1−ε)^{n−1}≤1. Thus for ε small
 Ψ−Lambda ≤ −c_0∫_B(d_{W_B}−rho)^2 −c_1∫_S(x_z−rho)^2 +C(εη_B+ε²),
where c_0,c_1>0 uniform, B integral unnormalized. For S, |x_z−rho|≥|d_W(z)−rho|−ε≥|d_W(z)−rho|/2 if ε≤τ/2. Hence penalty controls ≥(1/4)∫_S(d_W−rho)^2≥τ²ε/4. For B, using (a+b)^2≥a²/2−b² and |d_{W_B}−d_W|≤ε, obtain ∫_B(d_{W_B}−rho)^2≥(1/2)∫_B(d_W−rho)^2−ε². Combining, absorb C(εη_B+ε²) and added O(ε²) into half exceptional penalty because τ fixed and η→0 implies η_B,ε→0. If ε=0 no exception terms and 1518 applies directly. Result Ψ≤Lambda−κ∫(d_W−rho)^2. Regular equality by leaf integration. This proves stated L1 degree-local theorem for every tree/p. All constants choose τ first then η small, no circular condition.

Scope and prior: primary arXiv:2612.25514v1 Conj6.1 (global still open); rooted subtree elementary continuity and exceptional-row decomposition analogous to Thin's Turán local proof, but here exceptional-root scalar simplification is exact for any regular bulk graphon. Uses corrected audited 1518. No external peer review.
