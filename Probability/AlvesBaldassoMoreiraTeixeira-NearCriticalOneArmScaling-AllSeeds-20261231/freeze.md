# Exact near-critical one-arm scaling on every hierarchical lattice in the Alves–Baldasso–Moreira–Teixeira class

Source: C. Alves, R. Baldasso, C. G. Moreira, A. Teixeira, *Percolation on hierarchical lattices*, arXiv:2606.11503v1 (2026), §12 Question 3, Eq. (12.1), PDF p43, explicitly asks existence of the positive finite scaled one-arm probability limit for the diamond and other seeds. We use the authors' exact crossing conjugacy (Theorem 9.1 and Appendix A) and their boundary-cluster vector recursion (7.4), (7.8), (7.9). Hambly–Kumagai, *Diffusion on the scaling limit of the critical percolation cluster in the diamond hierarchical lattice*, CMP 295 (2010), DOI 10.1007/s00220-009-0981-3, is an explicitly credited antecedent for critical cluster/branching scaling, as in source Remark 14. We prove the full finite-volume near-critical **annealed one-arm expectation** limit for all real window parameters and every source-admissible seed, and a positive vector/profile characterization. No claim about full cluster distribution or infinite-volume incipient cluster.

## 1. Exact statement

Let a finite connected seed G_1 with two terminals a,b satisfy source (H): terminal graph distance d>1, and two edge-disjoint terminal paths (percolation ignores orientation as in source). Put m=|E_1|. Let f:[0,1]→[0,1] be its crossing reliability, p_* its unique interior fixed point and ζ=f'(p_*)>1. Let G_k be the homogeneous depth-k hierarchical graph, p_k(λ)=p_*+λζ^(−k) for real λ (for sufficiently large k this is in (0,1)). Let E_k be a uniform random edge independent of bond percolation. Let X_k(p)=(x_k^a,x_k^b,x_k^{ab})^T be the expected counts of edges joined via at least one endpoint to only terminal a, only b, or both, respectively. Let M(t) be the source's 3×3 polynomial transfer matrix (7.8) and d_f its positive Perron eigenvalue at p_*. Let α_1=log(m/d_f)/log d (source). There exists a continuous componentwise strictly positive function V: R→R^3 such that, locally uniformly for λ∈R,

  d_f^(−k) X_k(p_k(λ)) → V(λ).

Consequently,
  
  d^(α_1 k) P^k_{p_*+λζ^(−k)}(E_k↔{a_k,b_k}) → η(λ)=1^T V(λ) in (0,∞).

This proves Eq. (12.1) for every seed satisfying (H), not only the diamond, and extends λ>0 to the whole real line including λ=0.

The profile is uniquely characterized by the following recursion and its value at zero. Write ψ=h^(-1), where h:(0,1)→R is the source's increasing smooth conjugacy normalized by h(p_*)=0, h'(p_*)=1 and h(f(p))=ζ h(p). Put A(t)=M(t)/d_f, A_*=A(p_*), and choose positive right and left eigenvectors r,ℓ of A_* with ℓ^T r=1. With e_3=(0,0,1)^T,

  V(0)=r(ℓ^T e_3);
  V(ζ λ)=A(ψ(λ)) V(λ);
  V(λ)=(ℓ^T e_3) lim_{L→∞} A(ψ(ζ^(−1)λ)) ... A(ψ(ζ^(−L)λ)) r.  (1)

The displayed infinite ordered product on r converges locally uniformly. The scalar η is nondecreasing because boundary-connection events are increasing in p. The vector components individually need not be monotone.

## 2. Source recurrence and primitivity

For an oriented seed edge e with tail e_- and head e_+, let P_t^{1,e} denote independent seed bond percolation with e removed. Define three possible external connection patterns for a nonempty subset S of these two endpoints: only a, only b, both. "S joins terminal" means at least one endpoint in S joins the terminal in the retained seed edges. Each event probability is a polynomial in t (finite independent bonds). In column 1 of the e contribution to M(t), use S={e_-}; in column 2, S={e_+}; in column 3, S={e_-,e_+}.

Exactly as source (7.8)–(7.9), a microscopic edge in the hierarchical copy replacing e has, within its copy, a terminal-reachability pattern a-only, b-only, both or none. Other copies are independent of this pattern and each conducts with probability f^{(k)}(p). Conditional on the first three patterns, its global terminal-reachability status is obtained by joining the indicated subset S through the external seed with e removed. This is valid also for a-only or b-only because the internal terminals then cannot be connected; for both, they may or may not be connected internally, but identifying their reachable union gives exactly the same set of global terminals as reachability from S with e removed (any extra traverse through e simply starts again at another already-reachable endpoint). If no terminal reachable internally, no external path can get out of the copy. Summing over internal edges and copies gives

  X_{k+1}(p)=M(f^{(k)}(p)) X_k(p), X_0=e_3.

The initial single edge at depth zero is adjacent to both terminals under the source's endpoint definition, even if that edge itself is closed; this agrees with the source explicit X_0. Thus the exact product
  d_f^(−k) X_k(p)= A(f^{(k−1)}(p)) ... A(f(p)) A(p)e_3.    (2)

For completeness, strengthen the source irreducibility assertion to primitivity. Fix any t∈(0,1). For an edge e incident to a, take all other seed edges closed. The endpoint set of e contains a but not b since d>1, so M_{1,3}(t)>0. Similarly M_{2,3}(t)>0. Pick e on one of the two edge-disjoint simple terminal paths. Open every edge of the other path and every edge of the first path except e. Both endpoints of e then reach both a and b by following the surviving portions of the first path to the terminals and the other full path joining them. This configuration has strictly positive probability t^{#open}(1−t)^{#closed} even with parallel edges or unused edges. Thus M_{3,1},M_{3,2},M_{3,3}>0, independent of orientation. It follows that the directed support graph (column-to-row edges) is strongly connected and contains a loop at 3, and indeed M(t)^2 is strictly positive (all i, j via state 3). Perron–Frobenius gives positive r,ℓ and

  A_*^n → rℓ^T,

exponentially in operator norm. The support of every M(t) for interior t is constant: an event probability polynomial is positive iff at least one admissible finite configuration realizes it; every configuration has positive weight at every interior t. In particular every row and column is nonzero everywhere in (0,1).

## 3. Ordered-product lemma with proof

Use weighted l1 vector norm ||z||_ℓ=Σ_i ℓ_i |z_i| and induced matrix norm. Since ℓ^T A_*=ℓ^T and A_*≥0, ||A_*||_ℓ=1: triangle inequality gives at most 1, and r yields equality. For real η, j≥1 define

  B_j(η)=A(ψ(η ζ^(−j))), P_L(η)=B_1(η)...B_L(η).

For every finite R there is C_R with
  ||B_j(η)−A_*||_ℓ≤C_R ζ^(−j) for |η|≤R, j≥1.

Indeed ψ differentiable around 0 and A polynomial ensure this at large j. Remaining finitely many j satisfy a uniform bound by continuity on compact η intervals (enlarge C_R). Therefore ||B_j||≤1+C_R ζ^(−j) and all products of consecutive B_j have norm ≤K_R=exp(C_R/(ζ−1)), uniform including empty products. Since A_*r=r,
  P_{L+1}r−P_L r = P_L (B_{L+1}−A_*)r.
The norm of this difference is bounded by K_R C_R ζ^(−L−1)||r||_ℓ, a summable geometric series, uniformly on |η|≤R. Hence U(η)=lim_L P_L(η)r exists and is continuous locally uniformly, with uniform tail estimate O_R(ζ^(−L)).

For componentwise positivity fix R. Every positive entry of A_* is bounded below by some a_0>0; zeros in A_* are zeros in all B_j for real η as above. There exists C'_R such that entrywise B_j≥(1−C'_R ζ^(−j)) A_* for |η|≤R and all j. Choose L_0 large enough that all factors for j>L_0 are ≥1/2. The product of scalar factors ∏_{j>L_0}(1−C'_R ζ^(−j)) is strictly positive (absolute convergence of log series). Applying nonnegative matrices tail to r gives, for L≥L_0,
  P_L r ≥ (∏_{j=L_0+1}^L(1−C'_R ζ^(−j))) P_{L_0}r.
Finite P_{L_0}r has strictly positive components because each matrix has no zero row. Passing to limit proves U(η)>0, also uniformly bounded away from zero componentwise on compact η sets by continuity of finite product.

For arbitrary initial e_3, decompose for k≥L:
  P_k(η)e_3 = P_L(η) B_{L+1}(η)...B_k(η)e_3.
By telescoping the tail against A_*^{k−L}, with all intervening partial products uniformly bounded as above and ||A_*||=1, the difference is at most C''_R Σ_{j>L}ζ^(−j)=O_R(ζ^(−L)). Thus
  ||P_k(η)e_3−P_L(η) A_*^{k−L}e_3||_ℓ =O_R(ζ^(−L)).
First let k→∞ for fixed L, using exponential PF convergence independent of η, then L→∞ using P_Lr→U. This proves locally uniform convergence P_k(η)e_3→(ℓ^T e_3)U(η). More strongly choose L=floor(k/2): both errors bounded by a geometric decay O_R(max(ζ^(-1/2),γ^(1/2))^k) for any PF contraction constant γ<1 greater than the moduli of the nonprincipal eigenvalues, up to a harmless prefactor for floors.

## 4. Apply to actual finite-size window

Source Theorem 9.1 and Appendix A give a global smooth conjugacy h with h'(p_*)=1. In particular ψ=h^(-1), f^{(j)}(p)=ψ(ζ^j h(p)). Let η_k(λ)=ζ^k h(p_*+λζ^(−k)). Taylor expansion gives η_k(λ)→λ locally uniformly (indeed O_R(ζ^(−k)) since h is C² locally). Thus exactly
  f^{(k−j)}(p_k(λ)) = ψ(ζ^(−j)η_k(λ)), 1≤j≤k.
Equation (2) becomes d_f^(−k)X_k(p_k(λ))=P_k(η_k(λ))e_3. The product convergence of §3 is uniform on compact η and its limiting profile continuous, so the claimed local uniform convergence follows. The profile V=(ℓ^T e_3)U is strictly positive since ℓ_3>0.

The scalar probability equals 1^T X_k(p)/m^k because E_k is uniform on m^k edges independently of percolation. By α_1 definition, d^(α_1 k)=(m/d_f)^k, so the scaled probability is exactly d_f^(−k)1^T X_k(p) as required.

For (1), V(0)=r(ℓ^T e_3) since every matrix B_j(0)=A_*. Multiplying all ordered factors at ζλ gives
  P_{L+1}(ζλ)r=A(ψ(λ))P_L(λ)r,
and taking the limit establishes functional equation. Conversely any function W continuous at 0 satisfying this equation and W(0)=r(ℓ^Te_3) satisfies W(λ)=P_L(λ) W(ζ^(−L)λ). Uniform norm bounds for fixed λ and continuity at 0 give W(λ)=lim_L P_L(λ)r(ℓ^T e_3)=V(λ), proving uniqueness.

Quantitative optional strengthening: ψ is C¹ on compact real intervals; derivatives of B_j are O_R(ζ^(−j)). Product telescoping then gives P_k(η)e_3 uniformly Lipschitz in η on compact sets, constants independent of k. Therefore η_k−λ=O_R(ζ^(−k)) changes the product by O_R(ζ^(−k)); together with §3 this gives exponential-in-k convergence locally uniformly. No global multiplicative error claim as |λ|→∞.

## 5. Scope, prior, reproduction

Direct source PDF /tmp/diamond.txt lines1417–1560 verifies expected edge counts, source Eq7.8/7.9 and exact one-arm exponent; lines2444–2450 verify open Q3. Source Thm9.1 supplies normalized crossing profile, not the one-arm scaling profile. The proof above retains their recurrence, α_1 and conjugacy without claiming these antecedents. Prior Hambly–Kumagai 2010 describes the critical cluster as graph-directed random recursive fractal (actual author PDF https://people.maths.ox.ac.uk/hambly/PDF/Papers/diamper6.pdf), not the λ-window profile; associated 2026 Berezinskii-Kosterlitz-Thouless site percolation is different. Searches 2026-12-31: source identifiers+one-arm scaling, author's four names+one-arm proof, last 90 days, WRS, Trure, AIRR, IsItSolved, Transoperability and direct historical Hambly–Kumagai yielded no matching result, only source and different critical/site results. Own GitHub code searches for 2606.11503 and exact names+one-arm yielded zero; generic one-arm scaling/hierarchical percolation only unrelated packets. Raw WRS/AIRR 14045/5021 indices regex scans by source number, title, author combination and one-arm scaling zero. Independent prior gate still needed. No external contact or publication by this worker.
