# Heat Gramian Weyl law for arbitrary measurable observations
Candidate mathematical research note, December 27, 2026. AI-assisted, not externally reviewed. No claim to first priority; no hardware or product inference.

## 1. Exact source and question
M. Lazar and E. Zuazua, *Eigenvalue bounds for the Gramian operator of the heat equation*, Automatica 164 (2024), 111653, DOI https://doi.org/10.1016/j.automatica.2024.111653. Author's direct 8 Dec 2023 manuscript https://dcn.nat.fau.eu/wp-content/uploads/2nd_version-gram-lyapunov-autom.pdf (15 pp), pp. 6–7, Theorem 1/Lemma 6 and Theorem 7 establish matching polynomial decay up to multiplicative constants for open observation domains. Their §6 conclusion p.13 explicitly raises arbitrary measurable positive-measure observation supports and asks whether exponential decay may occur; the bullet continuing on p.14 questions extension of optimal decay bounds to measurable sets. This is not a later interpretation of an engineering claim. The exact infinite Gramian and finite Gramian are their Eq (10), (25). Direct published landing page confirms author/title/DOI and theorem scope; the author's manuscript supplies full wording. Theorem 8, Remark 7 also concern particular finite-index rectangular-domain constants. The new theorem below does NOT assert the precise finite-index bound in Remark 7.

Conventional current targeted searches (Lazar Zuazua Gramian measurable sets, heat Gramian Weyl asymptotics eigenvalue exact coefficient 2025–26) located their exact source, conference slides and public summaries, but no exact later matching result. The linked repository broad code query Lazar Zuazua Gramian returned no matching file at the time of initial screening. Direct specialist catalog checks have not established a complete index search; negative search is provisional, not an assertion of novelty. Classical weighted elliptic Weyl laws and Birman–Solomyak spectral asymptotic methods are prior, not claimed new. The note gives an elementary direct route from these methods to this Gramian and the stated measurable-support question, including an exact leading coefficient; the proof avoids assuming smooth domains or observation boundaries and avoids invoking a nontrivial singular pseudodifferential calculus.

**Current related priority addendum (editorial only).** L. Grubišić and M. Lazar, *Pollution free eigenvalue bounds for the Gramian operator*, Systems & Control Letters 208 (2026), 106308, DOI https://doi.org/10.1016/j.sysconle.2025.106308, directly develops upper estimates and finite-dimensional spectral-pollution/localization criteria. Its February 2025 author manuscript https://www.researchgate.net/publication/388708082_Pollution_free_eigenvalue_bounds_for_the_Gramian_operator, p.9 Remark 2 repeats the earlier sharp finite-index tiled-rectangle conjecture; finite-section results are distinct from the arbitrary-measurable exact Weyl coefficient established here. L. Grubišić, M. Lazar and J.R. Muñoz, *Schatten norm estimates for Lyapunov gramians in operator scales*, Applied Mathematics Letters 179 (2026), 109968, DOI https://doi.org/10.1016/j.aml.2026.109968, provides upper eigenvalue/Schatten estimates, including distributed and singular controls. Direct publisher preview and the April 2026 author-uploaded manuscript https://www.researchgate.net/publication/403873296_Schatten_Norm_Estimates_for_Lyapunov_Gramians_in_Operator_Scales were checked by the independent reviewer; the stated results are upper estimates, not an exact positive-measure Weyl constant or matching lower bound. Full published final-edition comparison remains provisional wherever final text is access-restricted. This editorial credit does not change any proof or theorem. The separate finite-index/Galerkin companion addresses the other exact source question and is not an independent named-problem count.

## 2. Statement
Let Ω be any nonempty bounded open set of R^d, d≥1. Let A be its positive Friedrichs Dirichlet Laplacian on L²(Ω), form domain H_0^1(Ω). By zero extension into a surrounding box, Poincaré and Rellich give strictly positive compact resolvent. Let a be any nonnegative bounded measurable function on Ω, and let M_a denote multiplication. For 0<T≤∞ define the positive compact Gramian
  X_a(T)=∫_0^T exp(−tA) M_a exp(−tA) dt,
with integral in bounded operator norm (strong integral at zero, norm limit since ∥integrand∥ bounded).
Put C_d=v_d/(2π)^d, p=d/2 and N(s,Z)=# eigenvalues of a compact selfadjoint positive Z strictly exceeding s>0, including multiplicity. Then
  lim_{s↓0} s^p N(s,X_a(T)) = C_d 2^{-p} ∫_Ω a(x)^p dx.                 (W)
In particular, whenever a is nonzero on a positive-measure set, its decreasing positive eigenvalues satisfy
  μ_k(X_a(T)) ~ (1/2) [C_d ∫_Ω a^p dx]^{2/d} k^{-2/d}.
For a=1_ω, with arbitrary Lebesgue measurable ω⊂Ω of positive measure (even empty interior and highly irregular), the coefficient is (1/2)(C_d |ω|)^{2/d}, independent of Ω and of fixed T>0. No exponential eigenvalue decay is possible in this case. This is exactly the source's measurable-support question and strengthens the earlier open-set polynomial order to exact coefficient. For empty support the operator vanishes a.e.

The proof covers arbitrary bounded domains, including disconnected and rough ones, but does not assert injectivity in disconnected cases. Infinite zero eigenspaces, if present, do not affect positive-eigenvalue counting or the stated asymptotic. No boundary control, point observation, singular measure weight, or nonselfadjoint equation is included.

## 3. Elementary spectral-function bound and approximation estimate
Write S_t=e^{-tA}; λ_j,φ_j its Dirichlet spectral data, using real eigenfunctions if desired. For all bounded real g≥0,
  0≤X_g(∞)≤∥g∥∞/(2A)                                                (1)
in quadratic forms, by direct integration of ∥S_t u∥². This also proves compactness of X_g by positive domination (e.g., finite-rank projections and the Cauchy–Schwarz inequality for its form). Extend X_g linearly to real signed g by difference.

For R>0 put E_R(x)=Σ_{λ_j≤R}|φ_j(x)|². There is a dimension constant K_d such that
  E_R(x)≤K_d R^p a.e., and rank 1_{A≤R}≤K_d |Ω| R^p.                 (2)
Indeed the Dirichlet heat semigroup is dominated by the free heat semigroup on zero extensions. This follows from the maximum principle by inner smooth exhaustion, or the standard domination of the killed heat kernel by the free Gaussian. It holds for arbitrary bounded open sets. In particular the diagonal spectral heat sum Σ e^{-tλ_j}|φ_j(x)|²≤ (4πt)^{-p} a.e. (equivalently use the L²→L∞ representative of S_{t/2}, domination and Parseval). Since e^{-λ_j/R}≥e^{-1} on λ_j≤R, take K_d=e(4π)^{-p}. Integration gives the rank bound. No local spectral asymptotic is needed.

Fix a bound M>0 and any g∈L∞ with 0≤g≤M. For each 0<ε<min(1,4M), define orthogonal spectral projections P_0,P_1,P_2 corresponding to λ≤ε/s, ε/s<λ≤4M/s, λ>4M/s. The minmax principle bounds N(s,X_g) by rank P_0 plus the count of the compression onto P_0^⊥. The positive form inequality
  ⟨X_g(u+v),u+v⟩≤2⟨X_g u,u⟩+2⟨X_g v,v⟩
holds for all u,v. Apply it with u=P_1w, v=P_2w. By (1) the second term is ≤s∥v∥²/4. Thus the count on P_0^⊥ is at most N(s/2,P_1 X_g P_1). Since this latter compression is finite-dimensional positive, its count is at most 2s^{-1} times its trace. Exact diagonal integration gives
  tr(P_1 X_g P_1)=Σ_{ε/s<λ_j≤4M/s}(2λ_j)^{-1}∫g |φ_j|²
   ≤ (s/(2ε)) ∥g∥_1 K_d(4M/s)^p.
Combining,
  s^p N(s,X_g(∞))≤K_d |Ω| ε^p + K_d (4M)^p ε^{-1}∥g∥_1.           (3)
Consequently, for any uniformly bounded nonnegative sequence g_m with ∥g_m∥_1→0,
  lim_m limsup_{s↓0} s^p N(s,X_{g_m}(∞))=0.                            (4)
Choose ε first small, then m large. This is valid in all dimensions, including d=1,2 where a naive trace bound on the entire low spectral block would fail or lose a logarithm.

For compact selfadjoint signed operators let n(s,R) count singular values >s. If |h|≤g then −X_g≤X_h≤X_g, and minmax separately for positive and negative eigenvalues gives
  n(s,X_h)≤2N(s,X_g).                                                  (5)
Thus (4) also bounds signed observation differences. The same estimates hold with finite T since the positive Gramian is then smaller.

## 4. Smooth mask: Lyapunov residual is compact and asymptotically negligible
First take a=b², b∈C_c^∞(Ω) real. Set Z=(1/2) M_b A^{-1} M_b. Multiplication by b maps D(A) into D(A), since the zero boundary condition is preserved and the distributional product Laplacian is L²; ∇u∈L². On D(A),
  [A,M_b]u=−2∇b·∇u−(Δb)u .
The operator C=[A,M_b] A^{-1} is bounded compact on L²: A^{-1} itself is compact, while ∇A^{-1}= (∇A^{-1/2}) A^{-1/2} with ∇A^{-1/2} an isometry into vector L² and A^{-1/2} compact. The bounded selfadjoint residual of the Lyapunov equation is
  R=AZ+ZA−M_{b²}
   = (1/2)([A,M_b] A^{-1} M_b−M_b A^{-1}[A,M_b])
   = (1/2)(C M_b+M_b C*) .                                           (6)
In particular R is compact. The domain identities follow from the product rule and the adjoint; both AZ and ZA on D(A) extend bounded operators. For any u,v in D(A), differentiate ⟨Z S_t u,S_t v⟩ and integrate from zero to infinity (S_t decays exponentially). Density then gives exact operator equality
  Z=X_{b²}(∞)+Y_R,   Y_R:=∫_0^∞ S_t R S_t dt.                        (7)
This is the useful compact-residual mechanism.

To see Y_R is negligible at Weyl scale, for any η>0 choose finite spectral projection P of A with ∥R−PRP∥≤η. Compactness ensures this as P→I strongly; R is selfadjoint. Since P commutes with S_t, Y_{PRP} has finite rank. For the remaining part E=R−PRP we have
  −η/(2A)≤Y_E≤η/(2A).
Consequently n(s,Y_E)≤2 rank 1_{A<η/(2s)}≤2K_d|Ω|(η/(2s))^p, by (2). The singular-value counting inequality for a finite-rank perturbation implies
  limsup_{s↓0} s^p n(s,Y_R)≤2K_d|Ω|(η/2)^p.
Let η↓0. The limit is zero. More explicitly, for any t>0 and rank r perturbation F, n(t,Y+F)≤n(t,Y)+r, via the singular-value variational characterization.

## 5. Weyl law for the smooth weighted inverse, elementary bracketing
Z and (1/2)A^{-1/2}M_{b²} A^{-1/2} have identical strictly positive eigenvalues, including multiplicities (the products LL* and L*L for L=2^{-1/2} M_b A^{-1/2}). The latter count N(s) equals the maximum dimension of a subspace of H_0^1(Ω) on which
  ∫ b² |u|² > 2s∫|∇u|²
for every nonzero u. This follows by using the unitary identification H_0^1 with L² through A^{1/2} with the energy inner product.

Here is a proof of the needed leading weighted Weyl law for this compactly supported smooth b; no rough weight Weyl theorem is assumed. Enclose Ω in a large cube; extend b by zero, which remains smooth since it is compactly supported in Ω. Divide the containing cube into regular small cubes Q of side δ, with disjoint interiors. Write m_Q=inf_Q b², M_Q=sup_Q b². For a lower bound, choose the direct sum of Dirichlet eigenfunctions of those Q with closure contained in Ω whose Dirichlet eigenvalues obey λ_j(Q)<m_Q/(2s), extended by zero. This subspace satisfies the comparison strictly, so its dimensions sum to a lower bound. For an upper bound, extend all u∈H_0^1(Ω) by zero into the enclosing cube, restrict to the grid cubes and relax to the direct sum of H¹(Q) with Neumann form, replacing b² by M_Q. The positivity index of the resulting direct-sum form Σ(M_Q∥u_Q∥²−2s∥∇u_Q∥²) is the sum of Neumann counts λ_j^N(Q)<M_Q/(2s) over M_Q>0. Cubes with M_Q=0 contribute no positive index (their constant zero-energy directions do not create positive directions). The positivity index can be seen by intersecting with the orthogonal complement to the finite positive eigenspaces; any vector in that complement has nonpositive form. This proves the upper bound even though Neumann constants are present.

At fixed mesh, each classical Dirichlet and Neumann cube count has Weyl constant C_d|Q| times the cutoff to power p, by elementary lattice point volume. Hence
  C_d 2^{-p} Σ_{Q⊂⊂Ω}|Q|m_Q^p ≤ liminf s^p N(s,Z)
       ≤ limsup s^p N(s,Z) ≤ C_d 2^{-p} Σ_Q |Q|M_Q^p .
For sufficiently small grid size every cube intersecting supp b is contained compactly in Ω because this support has positive distance to Ω^c. Uniform continuity gives convergence of both Riemann sums to ∫ b^{2p} as δ→0. Thus Z has the desired constant. This argument is unaffected by a rough boundary or multiple components of Ω.

The usual count perturbation inequality for compact selfadjoint operators is N_+(r+t,U+V)≤N_+(r,U)+n(t,V), where N_+ counts positive eigenvalues above threshold. It follows by intersecting the spectral complements for both forms. Apply this both to X=Z−Y_R and Z=X+Y_R with thresholds (1−θ)s and θs for arbitrary θ∈(0,1), using lim s^p n(s,Y_R)=0. Sending θ↓0 shows lim s^p N(s,X_{b²}(∞)) equals the Weyl constant for Z.

## 6. Arbitrary bounded measurable observations
For 0≤a≤M, approximate √a in L² by smooth compactly supported b_m with 0≤b_m≤√M. Such an approximation can be produced by first truncating to a compact subset of Ω with negligible discarded L² norm, then convolving its zero extension by a nonnegative smooth approximate identity with radius less than distance to Ω^c. The Cauchy–Schwarz inequality gives ∥b_m²−a∥_1→0, and the weights remain uniformly bounded. Since p>0, their p-th powers converge in L¹ by uniform continuity of x↦x^p on [0,M] and convergence in measure (or by taking a subsequence and dominated convergence). Put X_m=X_{b_m²}(∞), X=X_a(∞), D_m=X−X_m. From (3)–(5),
  lim_m limsup_{s↓0} s^p n(s,D_m)=0.
For arbitrary θ∈(0,1), the count inequality gives
   N(s,X) ≤ N((1−θ)s,X_m)+n(θs,D_m),
   N(s,X_m) ≤ N((1−θ)s,X)+n(θs,D_m).
Take limsup/liminf in s, then m→∞; the first yields upper constant at most (1−θ)^−p times C_d2^−p∫a^p and the second yields lower constant at least (1−θ)^p times that constant. Send θ↓0. This proves (W) for every bounded measurable observation weight at infinite horizon.

## 7. Finite horizon and interpretation
For T>0, exactly
   X_a(∞)−X_a(T) = S_T X_a(∞) S_T.
This positive difference is bounded by M S_{2T}/(2A). Its counting function is O((1+|log s|)^p), using (2) to count λ_j with M e^(-2Tλ_j)/(2λ_j)>s and λ_j≥λ_1>0. Thus this tail is negligible at Weyl scale and the same count perturbation inequality yields (W) for every fixed T>0. No uniform-in-T limiting claim is made.

Inverting the monotone count asymptotic for a positive coefficient gives the displayed indexed eigenvalue result by sandwiching s=(1±δ)(K/k)^{1/p}. In the zero weight case the operator is identically zero. In the indicator case, relative to whole-domain heat Gramian asymptotic, the coefficient ratio is (|ω|/|Ω|)^{2/d} by the classical Dirichlet Weyl law on bounded open Ω (or apply (W) also at a=1). The exact response to the source is that even arbitrary positive-measure bulk observation sets have polynomial, never exponential, positive Gramian eigenvalue decay. Thin/fractal subsets of zero Lebesgue measure do not enter this result; singular or boundary controls require different operators. It does not by itself establish finite-index observability constants, eigenvector transitions, or experimental control performance.

## 8. Independent review checklist
Check source paper Eq10 and Eq25 versus normalization, and the explicit §6 question (not Remark7 exact finite-index lower bound). Verify all compact residual identities on D(A), arbitrary Ω heat domination, rank low cutoff and trace intermediate cutoff, signed count perturbation in both directions, smooth bracketing positivity index including Neumann zero modes, finite-time exponentially smoothing tail, and exact constant v_d/(2π)^d times 2^{-d/2}. Check exact current prior independent before any public novelty claim.
