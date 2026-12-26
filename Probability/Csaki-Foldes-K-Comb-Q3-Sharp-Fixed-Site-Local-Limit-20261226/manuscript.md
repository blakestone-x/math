# Sharp return and fixed-site transition asymptotics for K-combs, including summable horizontal layers

Research manuscript, 26 December 2026. Independently internally audited; priority and external review remain unresolved.

## 1. Exact source and statement

Endre Csáki and Antónia Földes, *Some Open Questions About the Anisotropic Random Walks*, Entropy 26 (2024), 1082, DOI 10.3390/e26121082 (https://www.mdpi.com/1099-4300/26/12/1082). Question 3 in §4 asks for a probabilistic proof of their displayed ordinary-comb return asymptotic (23), and generalization to the K-comb. Their K-comb model is in Eqs (18)–(19): at row j, the walk moves each vertical direction with probability p_j∈(0,1/2], each horizontal direction with probability 1/2−p_j, p_j=1/2 outside a nonempty finite set B, and A_K=Σ_{j∈B}(1/(2p_j)−1). Their ordinary comb has p_0=1/4, p_j=1/2 for j≠0.

The paper's Eq (23) prints constant 1/(√2 Γ(1/4)) for P(C(2n)=0)~constant n^(-3/4). This is inconsistent with established exact generating functions, e.g. D. Bertacchi and F. Zucca, *Uniform asymptotic estimates of transition probabilities on combs*, J. Aust. Math. Soc. 75 (2003), 325–353, DOI 10.1017/S1446788700008144, arXiv:math/0008042, §3, https://arxiv.org/pdf/math/0008042. Their even-return generating function is sqrt(2)/sqrt(1-w+sqrt(1-w)), whose singular leading term is sqrt(2)(1-w)^(-1/4). Thus the ordinary comb's correct even-time coefficient is sqrt(2)/Γ(1/4), twice the printed value. This is a known prior formula, not our discovery; it is included to fix the question's normalization. Our approach derives the corrected value probabilistically using the vertical embedded chain, Fourier inversion and a one-dimensional killed-walk resolvent, and generalizes to all finite or summable layers.

Theorem. Let a_j=1/(2p_j)−1≥0 for all integer j, and assume
   0<A:=Σ_j a_j<∞.
Then for any fixed sites u=(x,i), v=(y,j), as m→∞ along the admissible parity m+d(u,v) even, where d(u,v) is the ℓ¹ lattice distance,
   P^m(u,v) ~ [1/(2p_j sqrt(2A) Γ(1/4))] · floor(m/2)^(-3/4).          (T)
On the opposite parity the transition probability is zero. In particular every finite K-comb has this exact return coefficient, independent of the positions of the horizontal rows except via p_j at the target and total A_K. The result includes infinitely many horizontal rows of summable positive weights. We do not claim a uniform moving-site estimate or non-summable-layer theorem.

## 2. Probabilistic path decomposition and exact resolvent

By horizontal translation and later vertical reindexing, first study the return probability at o=(0,0). Write Y_n for the embedded vertical walk (one step for each vertical move), a simple symmetric random walk on Z with Y_0=0. Independently of vertical direction choices, at each visit to row j take H horizontal steps before the next vertical jump, where H is geometric on {0,1,...} with
   P(H=h)=(2p_j)(1−2p_j)^h, E H=a_j.
All horizontal signs are independent fair and independent of H and the vertical embedded path. This constructs exactly the anisotropic Markov chain because at each step from row j one chooses vertical with total probability 2p_j; memorylessness gives the independent geometric runs.

Fix 0<z<1 and θ∈[-π,π]. The transform of the completed horizontal segment plus next vertical move is
   z E[(z cos θ)^H] = z / [1+a_j(1−z cos θ)].
For the possibly incomplete final segment at row j, sum over times h up to and including its H horizontal steps before the vertical jump:
   Σ_{h≥0} (z cos θ)^h P(H≥h) = (1+a_j)/[1+a_j(1−z cos θ)].
The vertical jump starts the next completed segment, so every time t corresponds uniquely to its number n of preceding vertical moves and h∈{0,...,H_n} after those moves. Fourier inversion extracts final horizontal coordinate zero; the return Green function G(z)=Σ_{t≥0}z^t P^t(o,o) is therefore
 G(z)=(1+a_0)/(2π) ∫_{−π}^{π} Σ_{n≥0} z^n E_0[1{Y_n=0}∏_{l=0}^n(1+a_{Y_l}δ)^(-1)] dθ, δ=1−z cos θ.     (1)
Justification of interchange: the original Fourier transform of each discounted time term is absolutely bounded by z^t, summable; for signed z cosθ the completed and terminal geometric summations are absolutely convergent, and the discounted full path series is dominated by Σ_t z^t. After evaluation of the geometric sums the product factors are positive and bounded by 1. 

Let P_0 be the self-adjoint SSRW transition operator on ℓ²(Z), D=diag(1+a_jδ). Since A<∞, D is bounded and at least I. The positive operator L=D−zP_0≥(1−z)I, hence K=L^{-1} exists. Its Neumann path expansion K=Σ_{n≥0}(zD^{-1}P_0)^n D^{-1} converges in norm since ||zD^{-1}P_0||≤z. By multiplying entries along paths, the sum in (1) is exactly K_{00}. Thus
   G(z)=(1+a_0)/(2π) ∫ K_{00}(z,θ)dθ.                    (2)
This identity has a direct random-run interpretation and holds equally for finitely or infinitely many summable layers.

Free Green operator R=(I−zP_0)^{-1} has
   R_{ij}=r^{|i−j|}/s, s=(1−z²)^(1/2), r=(1−s)/z=z/(1+s).
Indeed for i≠j the geometric profile satisfies the homogeneous second-order difference equation; at i=j, 1−zr=s fixes the normalization. Decay gives an ℓ² solution and invertibility gives uniqueness. All entries are positive; the killed walk path sum gives 0≤K_{ij}≤R_{ij}. Increasing any a_j decreases each K_{ij} by the same path representation.

## 3. Finite support scaling and summable extension

At θ=s^(1/2)u for a fixed real u and z↑1, we have δ/s→u²/2 since 1−z=s²/(1+z) and (1−cos(√s u))/s→u²/2. Also for any fixed i,j, s R_{ij}→1.

If a has finite support B, write U: R^B→ℓ²(Z) for coordinate embedding and D_a=diag(a_j:j∈B). The resolvent identity for the positive finite-rank potential gives
 K=R−δ R U D_a^(1/2) [I+δ D_a^(1/2) U^* R U D_a^(1/2)]^{-1} D_a^(1/2) U^* R.   (3)
This is checked by multiplication with R^{-1}+δ U D_a U^*. The bracket is positive definite, since R positive. Let b=(sqrt(a_j))_{j∈B}, ||b||²=A. Entrywise scaling and finite-dimensional matrix continuity yield
 s K_{00}→1−c b^T(I+c bb^T)^−1 b=1−c A/(1+cA)=1/(1+cA), c=u²/2.     (4)
This holds even if the origin is not in B, since R_{0j} has the same scaled limit. Empty support gives sK=1.

For general summable a let a^(M)=a 1{|j|≤M} and K_M its resolvent. The resolvent identity
 K_M−K=K_M (δ diag(a−a^(M))) K
and entrywise domination 0≤K_{ij}, (K_M)_{ij}≤R_{ij}≤1/s prove
   0≤s[(K_M)_{00}−K_{00}] ≤ (δ/s) Σ_{|j|>M} a_j.
The series converges since a summable and the entrywise kernel bound is uniform. At θ=√s u, limsup of this difference ≤ (u²/2) Σ_{|j|>M}a_j. Send M→∞ in the finite-support formula, proving (4) for all summable a. No convergence uniform in u is assumed here.

## 4. Global domination and exact singular Green coefficient

Choose some fixed b with a_b>0. By killed-path comparison, K_{00}≤K^{[b]}_{00}, the rank-one potential at b alone. From (3),
 K^{[b]}_{00} = (1/s)(1−δa_b r^(2|b|)/(s+δa_b))
 ≤ 1/(s+δ a_b)+(1−r^(2|b|))/s.
For z≥1/2 near one, 1−r=(1+s−z)/(1+s)≤s+s²≤2s, hence the last term is ≤4|b| by the geometric sum bound. Also for θ∈[-π,π], δ=1−z+z(1−cosθ)≥ θ²/π² using 1−cosθ≥2θ²/π². Therefore with c_b=a_b/π²>0,
   0≤sK_{00}(z,√s u)≤1/(1+c_b u²)+4|b|s       for |u|≤π/√s.   (5)
The additive constant integrates to O(√s) over the full scaled interval, hence vanishes. The rational term integrable on R; for any fixed L pointwise limit (4) and uniform bound yield convergence of integrals over |u|≤L by dominated convergence, while limsup tails beyond L are bounded by ∫_{|u|>L}(1+c_b u²)^−1 du. Sending L→∞ proves
   lim_{z↑1} s^(1/2) G(z)
   =(1+a_0)/(2π) ∫_R (1+A u²/2)^−1 du
   =(1+a_0)/sqrt(2A).                                      (6)
Nothing is derived by assuming a local limit or a diffusion approximation.

## 5. Tauberian coefficient and parity

Every step changes parity of x+y, so all odd return probabilities vanish. Write H(w)=G(√w)=Σ_{n≥0} c_n w^n with c_n=P^{2n}(o,o). Formula (6) implies
   H(w)~[(1+a_0)/sqrt(2A)] (1-w)^−1/4.
To obtain individual coefficients, not merely cumulative asymptotics, observe the measure m(x,j)=1+a_j=1/(2p_j) is reversible: vertical edge flow m(x,j)p_j=1/2 independent of row and horizontal edge flow m(x,j)(1/2−p_j)=a_j/2 same at both ends. The Markov operator P is a self-adjoint contraction on ℓ²(m) by reversibility and Jensen. For e_o=1_o/m(o),
   c_n/m(o)=⟨e_o,P^{2n}e_o⟩=||P^n e_o||²
is nonincreasing and nonnegative. The standard Karamata power-series Tauberian theorem gives Σ_{k≤n}c_k~ [(1+a_0)/sqrt(2A)] n^(1/4)/Γ(5/4); the monotone density conclusion gives c_n~[(1+a_0)/sqrt(2A)] n^(-3/4)/Γ(1/4). Explicitly monotonicity bounds c_n between differences of partial sums over n to (1+ε)n and (1−ε)n to n divided by their lengths (up to harmless one-index shifts); substitute partial-sum asymptotic and send ε↓0. This justifies all coefficient constants. Because 1+a_0=1/(2p_0), formula (T) now holds on the diagonal. Starting at any other site just shifts the row sequence and translates x; A unchanged.

For the ordinary comb a_0=1 and all other a_j=0, c_n~sqrt(2)n^(-3/4)/Γ(1/4), agreeing with prior Bertacchi–Zucca. More explicitly (2) and rank-one formula at b=0 give
 G(z)=(2/(2π))∫ dθ/[s+1−z cosθ]=2/sqrt((1+s)^2−z²)=sqrt(2)/sqrt(s+s²),
identical to their known exact Green function. The elementary integral follows from tan(θ/2) substitution. This check demonstrates the source Eq(23) factor of two directly; no claim of a new ordinary comb local limit.

## 6. Fixed unequal sites

For any fixed u,v of the same parity there is a finite path of positive P² transitions between them: choose a positive P path (the graph is connected because A>0 and vertical edges allow every row to reach a nonzero horizontal row); parity forces path length even, so group successive pairs of steps into P². For any g∈ℓ²(m), telescoping differences on this path and weighted Cauchy–Schwarz give
   |g(u)−g(v)|²≤C_{u,v} ⟨g,(I−P²)g⟩.
Indeed the latter form is half Σ_{a,b} m(a)P²(a,b)|g(a)−g(b)|² over ordered pairs; every undirected path edge contributes with positive weight, and finite resistance sum suffices (choose a simple path).

Writing e_u=1_u/m(u), duality and spectral theorem for P self-adjoint with spectrum in [-1,1] give
 ||P^n(e_u−e_v)||=sup_{||h||≤1}|(P^n h)(u)−(P^n h)(v)|
 ≤ sqrt(C_{u,v}) sup_{|λ|≤1} sqrt((1−λ²)λ^(2n)) = O(n^-1/2).
The supremum bound follows from maximizing (1−t)t^n on [0,1], t=λ². Also ||P^n e_u||=O(n^-3/8) from the diagonal asymptotic. Cauchy–Schwarz then shows
 |⟨e_u,P^(2n)e_v⟩−⟨e_u,P^(2n)e_u⟩|≤O(n^-7/8)=o(n^-3/4).
Since normalized kernel ⟨e_u,P^(2n)e_v⟩=P^(2n)(u,v)/m(v) and diagonal normalized constant independent of u, this proves (T) for same-parity even times. For opposite parity sites, use one-step decomposition
 P^(2n+1)(u,v)=Σ_{w neighbor u} P(u,w) P^(2n)(w,v).
There are at most four neighbors, all of the same parity as v, so the finite sum has the same leading target-dependent constant. This proves all fixed-site cases; opposite parity time zero. 

## 7. Prior search and boundaries

Conventional prior search dated 2026-12-26: original source DOI and Question 3 verified directly. Csáki–Földes *Random walks on the two-dimensional K-comb lattice*, arXiv:2206.14880 (Math. Pannonica 2023), supplies strong approximation using A_K and finite rows; not the asserted local return asymptotic. Bertacchi–Zucca 2003 provides exact Green function and strong moving-site estimates for the ordinary one-row unweighted comb; its ordinary result is fully credited. Earlier Gerl, Weiss–Havlin, Cassi–Regina credited in Bertacchi–Zucca; the present ordinary result is independent reconstruction with a probabilistic geometric-run argument. Searches for K-comb return probability, K-comb gamma asymptotics, finite horizontal lines local limit and summable layer comb found source and those antecedents, but no exact K/summable-layer local result. The repository's prior anisotropic recurrence paper addresses distinct Question 1 and already credits He WRS-P002513; no Q1 claim here. Specialist prior art has not been exhaustively checked; no first-priority claim.

Scope: answers Question 3 after correcting its printed constant, using probabilistic decomposition plus Fourier/resolvent and Tauberian analysis, not a purely combinatorial enumeration. No claims about Question 2 strong approximation for arbitrary recurrent layers, non-summable layer asymptotics, or arbitrary moving-site local limits. 
