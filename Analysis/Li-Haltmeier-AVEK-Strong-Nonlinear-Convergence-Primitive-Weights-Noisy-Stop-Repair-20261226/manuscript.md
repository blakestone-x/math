# Strong convergence of averaged Kaczmarz iterations, exact weight criterion, and correction of the noisy stopping rule

Internally audited mathematical manuscript, 26 December 2026. Primary source Housen Li and Markus Haltmeier, The Averaged Kaczmarz Iteration for Solving Inverse Problems, SIAM Journal on Imaging Sciences 11(1) (2018), DOI10.1137/17M1146178, arXiv:1709.00742v2, https://arxiv.org/pdf/1709.00742v2, §4 conclusion (PDF p21, printed p21). The authors ask for strong exact-data convergence under their general nonlinear assumptions, conjecture strong noisy-data convergence without assuming strong exact convergence, and invite study of general averaging weights. We prove the exact-data conjecture and characterize admissible fixed weights for universal strong convergence. We identify a separate defect in their literal noisy stopping rule (2.8) by an elementary exact counterexample with equal initialization, and prove a corrected discrepancy-plus-memory stopping rule gives unconditional strong regularization.

## 1. Model and statements

Let X,Y_i be real Hilbert spaces (complex case use real parts throughout), i=1,...,n. Use the source assumption of continuously Fréchet differentiable F_i:D(F_i)⊆X→Y_i, and its Assumption2.1: common ball B=B_ρ(x0) in domains; bounded derivative norms on B; tangential cone bound
 ||F_i(x)−F_i(z)−F_i′(x)(x−z)||≤η_i ||F_i(x)−F_i(z)|| for x,z∈B, 0≤η_i<1/2;
there exists a solution x† of all F_i(x)=y_i in B_{ρ/3}(x0). User-chosen x_1,...,x_n∈B_{ρ/3}(x0), cyclic i(k)=1+((k−1) mod n). Steps s_k with inf s_k>0 and s_k ||F_i′(x)||²≤1 for all i,k,x∈B exactly source (2.2). These imply a uniform upper bound on s_k unless every F_i′ vanishes everywhere on B; in that degenerate case all F_i are constant and all updates vanish, handled below. Let fixed nonnegative weights w_0,...,w_{n−1}, sum1, denote source ω_{j+1} at lag j.

Define g_k=s_k F_{i(k)}′(x_k)^*(F_{i(k)}(x_k)−y_{i(k)}), ξ_k=x_k−g_k, and
 x_{k+1}=Σ_{j=0}^{n−1} w_j ξ_{k−j}, k≥n.                    (1)
Let D={j+1:w_j>0} and d=gcd D.

**Theorem A.** The iteration (1), for every system satisfying the preceding hypotheses and every allowed initialization, converges strongly to a solution in B if and only if d=1. In particular the exact original equally weighted AVEK algorithm converges strongly in arbitrary Hilbert spaces and for arbitrary nonlinear maps under the very hypotheses of source Theorem2.7, proving its first stated strong convergence conjecture. For equal initialization and the source null-space assumption (2.7), the strongly limiting solution is its x0-minimal norm solution. The weight criterion is a universal statement over allowed problems, not a claim that every nonprimitive-weight instance fails. No compactness, injectivity, source smoothness beyond the original conditions, or positive lower bound on all weights required.

For perturbed data y_i^δ with ||y_i^δ−y_i||≤δ_i, each δ_i>0, and thresholds τ_i>2(1+η_i)/(1−2η_i), source (1.4)–(1.6) uses α_k=1 if ||F_i(x_k^δ)−y_i^δ||≥τ_iδ_i, otherwise0. Replace g_k by α_k s_k F_i′(x_k^δ)^*(F_i(x_k^δ)−y_i^δ), keep same weights and memory. Assume the starting window converges in norm to the corresponding exact initial window as δ_max→0, in particular fixed initial values, and same step sequence s_k.

**Theorem B.** Literal source stopping rule (2.8) can stop at a nonsolution even as noise is zero and positive bounds δ_i tend to0. This disproves the original noisy-data convergence conclusion as written, even in R with equal weights, equal initialization, and strongly convergent exact iteration. A corrected finite stopping index is the first k≥n (or first such k that is a multiple of n) satisfying BOTH
 max_{0≤j<n} ||x_k^δ−x_{k−j}^δ||≤δ_max,
 ||F_i(x_k^δ)−y_i^δ||≤(τ_i+1)δ_i for every i.             (2)
Then for primitive weights d=1, the index is finite for each positive δ, and the output x_{k_stop}^δ converges in norm to the exact iteration's limiting solution as δ_max→0. The corrected rule involves a simultaneous residual check, which can be performed at cycle endpoints; no claim that equality of n iterates alone is safe. This is a rigorous mathematical regularization statement, not a quantitative rate or empirical performance comparison.

## 2. Exact weighted energy including the discarded variance

Fix a solution x† in B_{ρ/3}(x0). Let b_k=||x_k−x†||², r_k=||F_{i(k)}(x_k)−y_{i(k)}||. The single-step cone estimate and step-size assumption give
 ||ξ_k−x†||²≤b_k−c r_k²,    c=(inf s_k)(1−2 max η_i)>0.      (3)
Indeed write r vector R, F_i′(x_k)(x_k−x†)=R+error, error norm≤η_i||R||, expand squared norm, use s_k²||F_i′||²≤s_k. This is the source Proposition2.2 single auxiliary estimate. Consequently all x_k stay in B: if preceding iterates lie within 2ρ/3 of x†, all auxiliary steps do too and so does their convex average; initial window satisfies this by triangle inequality.

Do not discard the exact Hilbert Jensen variance. For convex weights and a mean x_{k+1}=Σ w_j ξ_{k−j}, the identity
 ||x_{k+1}−x†||²=Σ w_j||ξ_{k−j}−x†||²−Σ w_j||ξ_{k−j}−x_{k+1}||²
yields
 b_{k+1}≤Σ w_j b_{k−j}−c Σ w_j r_{k−j}²−Σ w_j||ξ_{k−j}−x_{k+1}||².    (4)
Define cumulative weights c_j=Σ_{i=j}^{n−1}w_i (c_0=1), C=Σ_{j=0}^{n−1}c_j>0, energy E_k=Σ c_j b_{k−j}, k≥n. Telescoping by c_{j+1}−c_j=−w_j, c_{n−1}=w_{n−1}, gives
 E_{k+1}−E_k=b_{k+1}−Σ w_j b_{k−j}.
Thus E_k nonnegative decreasing and convergent. Summing (4) proves
 Σ_k r_k²<∞,   Σ_{k≥n} Σ w_j||ξ_{k−j}−x_{k+1}||²<∞.       (5)
First assertion because each sufficiently late r_i² appears in windows k≥n with total weight1, and finitely many earlier terms finite. If at least one derivative norm nonzero in B, s_k uniformly bounded by inverse square of that fixed norm, hence Σ||g_k||² finite by ||g_k||²≤s_k r_k². If all derivatives zero, g_k=0 regardless of steps. For every lag offset l=j+1∈D, (5) implies
 Σ_{k≥n} ||x_{k+1}−x_{k+1−l}||²<∞                        (6)
via x_{k−j}=ξ_{k−j}+g_{k−j}, triangle squared bound and w_j>0.

If d=1, choose finitely many signed elements of D whose sum equals1 by Bézout (negative terms mean backward steps). For sufficiently large k the fixed finite chain of indices from k to k+1 remains at valid positive indices, and telescoping along it bounds ||x_{k+1}−x_k||² by a fixed constant times the sum of squared lag differences along chain. Summing in k and shifting index finitely shows
 Σ_k ||x_{k+1}−x_k||²<∞.                                  (7)
For source equal weights this follows directly from l=1. For primitive weights with missing recent terms the fixed Bézout chain supplies the same result. In particular differences over any bounded window tend to0, and with b_k uniformly bounded, E_k/C−b_k→0. Therefore ||x_k−x†||² has a limit. No source Appendix A asymptotic regularity argument needed.

Bounded derivatives imply each F_i is Lipschitz on convex B (integrate derivative along segment, boundary by continuity). For every k and each i choose ℓ∈[k,k+n−1] with i(ℓ)=i. Then ||F_i(x_k)−y_i||≤r_ℓ+M Σ_{t=k}^{ℓ−1}||x_{t+1}−x_t|| where M=max derivative sup. Squaring (Cauchy–Schwarz finite window) and summing k shows
 Σ_{k≥1} R_k²<∞,    R_k²:=Σ_{i=1}^n ||F_i(x_k)−y_i||².    (8)
Every sampled r_ℓ² and consecutive difference square appears at most a fixed finite number of times. This all-equation summability is stronger than the previously used sampled residual summability.

## 3. Strong Cauchy argument

Define weighted barycenter z_k=C^−1 Σ c_j x_{k−j}. From (7), ||z_k−x_k||→0; it is in B and bounded. Its norm-distance to x† has a limit since that of x_k does. The key exact identity is
 z_{k+1}−z_k=C^−1(x_{k+1}−Σ w_j x_{k−j})
            =−C^−1 Σ w_j g_{k−j}.                        (9)
The tangential cone assumption controls every gradient's inner product against one common anchor x_m−x†:
 |⟨g_i,x_m−x†⟩|≤s_i ||F_{i(i)}(x_i)−y_{i(i)}||
  ·||F_{i(i)}′(x_i)(x_m−x†)||
 ≤C_1 R_i (R_m+2R_i).                                    (10)
For clarity rename the summation variable i to l and operator index to i(l). Split x_m−x†=(x_m−x_l)+(x_l−x†). Cone bound at x_l for each target gives derivative norm ≤(1+η_{i(l)})(||F_{i(l)}(x_m)−F_{i(l)}(x_l)||+||F_{i(l)}(x_l)−y||), hence ≤(1+η)(R_m+2R_l). Multiply by s_l r_l. Uniform upper s_l gives C_1 independent of l,m, unless all F_i′ zero, in which case (10) trivial with C_1=0. This inequality requires no relationship of x_m and x_l in time; both in B.

Fix n≤k≤l, and choose m∈[k,l] minimizing R_m. Let H=l−k+1, and T_k=Σ_{i≥k−n+1} R_i²→0. Then H R_m²≤Σ_{i=k}^l R_i²≤T_k. Any sum in (9) telescoped between k and m, or m and l, is a weighted sum of g_i with i∈[k−n+1,l], each index appearing with total weight at most1 because the weights sum to1. Thus (10) gives for both pairs (m,k) and (l,m)
 |⟨z_m−z_k,x_m−x†⟩|, |⟨z_l−z_m,x_m−x†⟩|
 ≤C_2 [R_m Σ_{i=k−n+1}^l R_i+2Σ_{i=k−n+1}^l R_i²]
 ≤C_2 [sqrt((H+n−1)/H)+2]T_k
 ≤C_3 T_k.                                               (11)
The middle inequality Cauchy–Schwarz and min anchor; uniform in every l≥k. Replace x_m by z_m in inner product at cost ≤||z_m−x_m|| times a uniformly bounded distance, hence o(1) uniformly m≥k. Then from polarization
 ||z_m−z_k||²=||z_k−x†||²−||z_m−x†||²+2Re⟨z_m−z_k,z_m−x†⟩,
 ||z_l−z_m||²=||z_l−x†||²−||z_m−x†||²−2Re⟨z_l−z_m,z_m−x†⟩.
Each RHS tends to0 uniformly over l≥m≥k as k→∞, since norm sequence convergent and (11). Triangle gives z_k Cauchy; x_k−z_k→0 implies x_k strongly convergent in complete Hilbert X, limit x*∈closed B. From (8) each F_i(x_k)→y_i and continuity F_i gives F_i(x*)=y_i. This proves Theorem A sufficiency without weak compactness. For equal source weights and its additional hypothesis (2.7), original Theorem2.7(b) identifies the weak limit with minimal solution x+, so our strong limit is that x+. For positive weighted generalization with equal initialization, the same source orthogonality argument extends: all g belong to N(F′(x+))^⊥ by inclusion (2.7) and adjoint range, convex averaging keeps x_k−x0 there; any solution x* differs from x+ by an element of N(F′(x+)) by cone condition, and minimality implies x+−x0 orthogonal to kernel directions locally (x+ is strictly interior since in B_ρ/3). Indeed small kernel shifts remain solutions by cone inequality η<1 and derivative annihilation. Thus x*−x+=0. 

If d>1, choose all F_i≡0, target0, X=R and distinct initial constants depending on k mod d (e.g. 0 for residue0, 1 otherwise), x0=0, ρ sufficiently large. Every derivative zero, all assumptions hold, g=0. Since each lag l∈D is divisible by d, recurrence gives same residue value forever inductively. Nonconstant periodic sequence fails strong convergence. Thus primitive gcd criterion is necessary for universal convergence under allowed arbitrary initial windows. This answers the general-weight question at the level of convergence, not finite-time rates or optimal weight tuning.

## 4. Literal noisy stopping counterexample

Source Eq(2.8) k*(δ)=min{ℓn∈N: x_{ℓn}^δ=⋯=x_{ℓn+n−1}^δ}. Lemma2.8 claims such first equal cycle has all small residuals, which is false even in a scalar linear problem. Use n=2, X=Y_1=Y_2=R, both F_i(x)=x, y_i=y_i^δ=1, x0=0, ρ=3, x1=x2=0. Choose s1=1/10,s2=9/10,s3=1/5,s4=3/5, s_l=1/2 afterwards. These satisfy all source assumptions including inf s=.1, step upper1, derivative1, η_i=0, solution1∈B_ρ/3. Take τ1=τ2=3 and 0<δ1=δ2<1/12, positive error bounds with actual data exact. All first four updates active because their residuals at least1/4>3δ. With equal weights,
 ξ1=1/10, ξ2=9/10, x3=1/2;
 ξ3=3/5, x4=(9/10+3/5)/2=3/4;
 ξ4=9/10, x5=(3/5+9/10)/2=3/4.
The first eligible even k with x_k=x_{k+1} is k=4 (k=2 fails). Thus literal rule always outputs3/4, not solution1, residual1/4>3δ_i. This remains so as δ↓0, even though exact sequence converges strongly to1 by Theorem A (or elementary scalar contraction). Source Lemma2.8 and Thm2.10(a,b) fail as written. This does not invalidate the exact iteration's strong/weak theorem; it identifies why merely consecutive identical values cannot serve as a discrepancy certificate. No claim about authors' actual software implementation or alternative stopping practices.

### Separate nontermination witness for the same literal rule

A second independent scalar example shows the claimed finiteness itself fails even with equal starts. Take n=2, both maps F_i(x)=x, exact and observed y_i=0, x1=x2=1, x0=0, ρ=3, δ_i=1/4, τ_i=3, s1=1/4, s2=1/2, thereafter s=1/4. The first two updates are active, giving ξ1=3/4, ξ2=1/2, x3=5/8. From x3 onward all residuals are below 3/4: x4=(1/2+5/8)/2=9/16, and all subsequent iterates are convex averages in [9/16,5/8]. Thus all later auxiliary values equal their iterates. The recurrence x_{k+1}=(x_k+x_{k-1})/2 holds for k≥4 and the nonzero consecutive difference x4−x3=−1/16 is multiplied by −1/2 at each step. No subsequent consecutive pair is exactly equal. At the first eligible pair x2=1 and x3=5/8, equality also fails. Therefore the literal source k* is infinite, despite all later discrepancies already meeting the original threshold. This exact example is independent of premature stopping and directly shows why the corrected rule uses a quantitative tolerance.

## 5. Corrected noisy convergence proof

Use primitive weights, corrected rule (2). For fixed positive δ, put b_k^δ=||x_k^δ−x†||² and let r_k^δ=||F_{i(k)}(x_k^δ)−y_{i(k)}^δ||. Same cone expansion as (3) yields for each active k
 ||ξ_k^δ−x†||²≤ b_k^δ − s_k r_k^δ [(1−2η_{i(k)})r_k^δ−2(1+η_{i(k)})δ_{i(k)}].
For inactive k equality with b_k^δ. Since τ_i strictly above threshold, when active the decrement is ≥c_δ>0 for fixed δ: use r≥τ_iδ_i, inf s>0 and finite i with all δ_i positive. This inequality gives ball invariance as above and weighted E_k telescopes with nonnegative decrements and exact Jensen variance. Every sufficiently late active k contributes its decrement with total weight1 to sum over windows, so finitely many active indices in the full infinite iteration. Also summable variance terms; gradients are zero after last active index and finite earlier, so same lag estimates and Bézout yield consecutive differences ℓ². Weighted barycenter identity (9) holds with noisy g, eventually constant because the last n corrections vanish. Hence x_k^δ converges strongly to some terminal limit x_∞^δ (the recurrence need not ever become exactly constant). Since after last active, for each i infinitely many sampling times have r_k^δ<τ_iδ_i and x_k^δ→x_∞^δ, continuity gives ||F_i(x_∞^δ)−y_i^δ||≤τ_iδ_i. Thus all residual conditions in (2) hold for sufficiently large k by positive slack δ_i, and diameter condition holds because δ_max>0 and window converges. The corrected rule finite, including restricting to multiples of n if desired.

Fixed-step norm convergence x_k^δ→x_k as δ_max→0 follows induction from convergent initial windows. At each fixed k, if active, noisy gradient tends to exact by continuous Fréchet derivative and data convergence. If inactive, noisy residual<τ_iδ_i→0. In that event exact residual at x_k tends to zero by induction/continuity; discarded exact gradient tends to zero, with bounded derivative. Thus in either case α-weighted gradient tends to exact one, and recurrence passes limit. This also follows source Lemma2.9 but here rederived. 
Let any sequence δ→0 and stopping indices K_δ. If bounded along a subsequence, pass to a further subsequence with fixed K. Finite-step convergence, (2) and exact data show x_K=...=x_{K−n+1}, all equal to some exact solution u. All n auxiliary exact gradients there vanish, so exact recurrence remains forever u, hence u=x* its strongly limiting solution. Consequently x_K^δ→x*. If K_δ→∞ along a subsequence, fix m so all exact x_{m−j} within ε/2 of x* using Theorem A; for small noise all noisy x_{m−j} within ε by finite-step continuity. The same noisy cone estimate relative to any exact solution x*∈B and positive weights implies ||x_{k+1}^δ−x*||²≤Σ w_j ||x_{k−j}^δ−x*||². Hence by induction all k≥m remain within ε. For K_δ large, output within ε. Every sequence admits a subsequence in one of these cases; sequential contradiction yields universal strong convergence under corrected rule. This supplies a valid replacement for the original noisy conjecture without assuming extra strong initial convergence beyond the fixed starting windows. 

Minimal-norm conclusion under source condition follows exact limiting identification in §3. No claim of rates, uniformly positive noisy stopping index, source-discrepancy bound without added slack, or suitability of nonprimitive weights.

## 6. Source and prior

Direct source arXiv1709.00742v2 §1.2 equations(1.4)–(1.6) general weights and activity condition, §2 Assumption2.1 and (2.2), exact formula (2.4), Prop2.2, Lemmas2.4–2.5, Thm2.7 weak convergence, Eq(2.8) literal stopping and Lemma2.8 and Thm2.10, §4 explicit strong nonlinear exact and noisy convergence conjectures and weighted extension. Published journal DOI10.1137/17M1146178. Source prior quasi-monotonicity and tangent-cone decrement are fully credited. The retained Hilbert variance identity and weighted cumulative energy are elemental, as is minimum-residual-anchor strong Cauchy technique in classical nonlinear Landweber–Kaczmarz literature (e.g. source [20] Haltmeier–Leitão–Schuster, Kaczmarz methods for regularizing nonlinear ill-posed equations I: convergence analysis, DOI10.3934/ipi.2007.1.289). No novelty asserted for these ingredients separately; particular moving-average combination proves actual AVEK strong convergence.

Conventional 26 Dec 2026 searches exact source-ID, author/algorithm plus strong convergence, later A Fast Averaged Kaczmarz Iteration with Convex Penalty (Xia–Wang–Han 2022), and indexed archive topics found original gap and adjacent modified algorithms, not a matching proof in returned literature. Follow-on source search and direct current GitHub START-HERE/ID1709.00742/author gave no matching internal result. Prior special full-text archive access earlier blocked and not bypassed; priority remains provisional. No first-priority, empirical imaging performance, external verification, or accepted erratum claim. Candidate requires separate cold mathematical and prior review.
