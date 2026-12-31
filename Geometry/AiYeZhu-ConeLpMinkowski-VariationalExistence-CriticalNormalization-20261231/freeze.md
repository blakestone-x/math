# Cone Lp Minkowski existence: variational admissibility below the dimension, every finite datum above, and the critical normalization

This companion uses the radial-Gauss n-th moment and full uniqueness phase in our accompanying proof, phase proof (mathematical content unchanged from freeze 18329B SHA411b44bad2ad95506781f185f54afd39738af53643d9d22ce8f3548c05279739, later attribution-only update). Source Ai–Ye–Zhu arXiv2609.23962v1, https://arxiv.org/pdf/2609.23962, Problem1.1 seeks existence and uniqueness for every p and nonzero measure on the open polar cap; their Thm3.1 solves finite nonzero measures for 0≤p≤1. Earlier Yang–Ye–Zhu arXiv2204.00860, https://arxiv.org/pdf/2204.00860, direct actual Theorem6.1 (printed p18) establishes for each p≠0 and nonzero finite measure compactly supported in open cap a C-full set with μ=c S_{p,K} where c>0; Theorem6.2 (printed p21) gives exact unnormalized μ=S_{p,K} for p≠0,n by scaling. These are essential existence inputs. The recent Shi–Jin2612.11868 Orlicz theory treats increasing concave functions and source p<1. Important antecedent Ai–Yang–Ye arXiv2404.09804, https://arxiv.org/pdf/2404.09804, Theorem1.2 and Corollary4.10, proves that every nonzero finite negative-p measure can be realized by a (C,p,n)-close set in the sense of their Definition3.3 (finite weighted curvature mass). This is weaker than the finite-covolume C-close condition used here; their own definition differentiates the classes. Our exact negative-p finite-covolume obstruction therefore does not contradict their existence theorem. Their Thm5.3 and Thm5.4 also provide dual polytope and smooth uniqueness antecedents to the primary phase. Zixuan He WRS-P009481-v1 Dec14 2026 direct https://worldresearchstate.com/research/papers/WRS-P009481/v/1/paper.pdf gives general finite-table solvability/uniqueness and convergence tests for every p, including locally finite data, plus uniqueness for p≤1. Those exact tests are prior; this companion instead gives simple geometric variational admissibility conditions, a universal finite-data existence theorem for all p>0,p≠n, explicit critical scalar condition, and an explicit negative-p obstruction. No claim first all-exponent implicit existence test. The 0≤p≤1 finite-data result is known, credited; new finite-data scope is every p>1 except the critical normalization, and simple sharp variational criterion in the full p<n range.

## 1. Setup and precise statements

Fix n≥2, full-dimensional pointed closed convex cone C⊂R^n, nonpositive polar C°, Ω=int C°∩S^{n−1}; γ(u)=min_{v∈C∩S^{n−1}}(−u·v)>0. Let μ be any nonzero nonnegative locally finite Borel measure on Ω. This is automatically Radon under the local compactness and countable basis (restrict to compact exhaustion); finite measures are included. C-close set K is nonempty closed convex K⊂C with 0<V_K=vol_n(C\K)<∞. Put a_K=−h_K>0 on Ω, b_K=dist(0,K)>0; S_{p,K}=a_K^{1−p}S_K on Ω, with S_K ordinary area measure. The preceding proof shows K+C⊂K, b γ(u)≤a_K(u)≤b, and
    ∫ a_K^p dS_{p,K} = ∫ a_K dS_K = n V_K.           (1)
Scaling λK multiplies S_{p,K} by λ^{n−p}; for p=n measure is scale invariant.

We use the preceding companion inequalities for any C-close K,L:
    (1/n)∫ a_L^p a_K^{1−p} dS_K
      ≤ V_K^{1−p/n}V_L^{p/n} if 0<p≤n,
      ≥ V_K^{1−p/n}V_L^{p/n} if p<0.                 (2)
Strict equality characterization for p<n is positive dilates. At p=n equality also implies homothety even without equal measures: equality in the n-th radial-moment inequality forces the same normals a.e. in radial coordinates, hence log r_L−log r_K constant on interior cone directions (see §3 in uniqueness companion); the argument there used only equality of that moment bound, with exact S_n equality as one way to achieve it. We explicitly use this stronger equality characterization here.

Theorems.

A (exact variational existence below dimension).
For p∈(0,n), define
    M_p(μ)=sup_{C-close L} [∫ a_L^p dμ/(n V_L^{p/n})] ∈(0,∞].
Then μ=S_{p,K} for a C-close K iff M_p(μ)<∞. In this case the solution is unique, V_K=M_p(μ)^{n/(n−p)}, and the supremum is attained exactly on its positive-dilate ray.
For p<0, define
    m_p(μ)=inf_{C-close L} [∫ a_L^p dμ/(n V_L^{p/n})] ∈[0,∞].
Then μ=S_{p,K} iff there exists at least one C-close test L with ∫ a_L^p dμ<∞ (equivalently m_p(μ)<∞). In this case m_p(μ)>0, the solution is unique, V_K=m_p(μ)^{n/(n−p)}, and the infimum is attained exactly on its positive-dilate ray.
Here the test sets L are arbitrary C-close geometry, not solutions of the prescribed curvature problem; no unknown S_{p,L} occurs in these tests. For p=0, existence iff μ is finite and nonzero (Schneider and Ai–Ye–Zhu prior); uniqueness known. In particular for ALL p∈(0,n), every nonzero finite μ solves, with unique K. For p<0, ∫γ(u)^p dμ<∞ is a simple sufficient condition; finite total μ is necessary but not sufficient, as shown in §6.

B (finite data above and at dimension).
For each p>n, EVERY nonzero finite Borel measure μ on Ω is realized by at least one C-close K with S_{p,K}=μ. No uniqueness, by our companion (nonhomothetic examples in all dimensions).
For p=n and every nonzero finite μ, there exist a unique scalar c>0 and a C-close K unique up to positive dilation for which μ=c S_{n,K}. Moreover
    c = sup_{C-close L} ∫ a_L^n dμ/(n V_L),          (3)
and the supremum is attained exactly on the dilate ray of K. Thus the exact unnormalized prescribed measure is realizable iff this finite positive scalar equals one, and in that case fixing V_K or b_K gives the unique representative. No full arbitrary-infinite-data statement at p≥n.

C (compactness/continuity).
At any fixed p>0, p≠n, finite nonzero measures μ_i converging vaguely on Ω to nonzero μ, with sup_i μ_i(Ω)<∞, admit relatively compact solution choices in the source truncation topology; every cluster point solves μ. If p<n, the entire sequence converges to the unique solution. If p>n, no uniqueness of limit or solution choice is asserted. At p=n, normalized b=1 representatives solving μ_i=c_i S_{n,K_i} have full convergence of c_i and of K_i to the unique normalized representative for μ. At p<0, analogous continuity of unique solutions holds when one fixed C-close trial L has sup_i ∫a_L^p dμ_i<∞. For p=0 source result already covers finite total-mass bound, no new claim. Nonzero limit needed; uniform total mass (or energy) excludes known rim-escape examples of He. These are fixed-exponent statements.

## 2. Geometry-based a priori radius and covolume estimates

The following estimates depend only on C,n and fixed p/subcap, not compact support of the measure. Let κ_C=vol(C∩B)>0.

For any C-close K, C∩{|x|<b_K} lies in its complement, so
    V_K ≥ κ_C b_K^n.                               (4)
For any compact subcap Ω_s={u∈Ω:γ(u)≥s}, s>0, every supporting point of K for u∈Ω_s satisfies |x|≤b_K/s, since −u·x≥s|x| and a_K(u)≤b_K. The compact convex body K∩B(0,2b_K/s) therefore agrees with K in all these supporting faces and relevant boundary pieces for these normals. It is full-dimensional: a nearest point belongs to K, and adding a small interior cone vector and then a small ball gives an interior ball in K within radius 2b_K/s (s≤1). By surface area monotonicity for compact convex bodies, from the Cauchy projection formula,
    S_K(Ω_s) ≤ n κ_n (2b_K/s)^{n−1}.
Since s b_K≤a_K≤b_K on Ω_s, for every real p we conclude
    S_{p,K}(Ω_s) ≤ A(C,n,p,s) b_K^{n−p}.            (5)
Indeed for 1−p≥0 bound a_K^{1−p} by b_K^{1−p}; for 1−p<0 by (s b_K)^{1−p}. In all cases supporting face normals in Ω_s are counted exactly by the indicated truncation; no new boundary normals there because support levels agree and minimizers stay strictly inside truncation.

If μ=S_{p,K} and p>0 with finite total mass M, then by (1) and a_K≤b_K,
    κ_C b_K^n ≤ V_K=(1/n)∫a_K^p dμ ≤ (M/n)b_K^p,
    b_K^{n−p} ≤ M/(nκ_C).                         (6)
If μ(Ω_s)≥η>0, (5) gives
    η≤A b_K^{n−p}.                                (7)
Crucially these two inequalities give uniform positive lower and finite upper bounds on b_K for every p>0 with p≠n: when p<n the order is direct, when p>n the exponent n−p<0 reverses the roles of (6) and (7). Their combination also gives uniform covolume upper bounds. This is the simple new finite-data estimate extending beyond the range 0≤p≤1 of Ai–Ye–Zhu.

For p<n (including negative p), if V_K is already bounded above then (4) gives b_K bounded above, and fixed positive subcap mass (7) gives b_K bounded below since n−p>0. For p<0, the sufficient integrability condition ∫γ^p dμ<∞ follows from a_L≥ b_L γ and the reversed power for any fixed C-close L. The condition ensures ∫a_L^p finite even when one cannot a priori estimate a solution.

## 3. Direct compatible compactness and local weighted measure convergence

We prove the needed compactness in the source truncation topology independently of the finite-table characterization. Consider C-close K_i with 0<b_-≤b_i≤b_+ and V_{K_i}≤V_+<∞. Fix a unit ξ strictly positive on C\{0}, possible because C is pointed; then c_ξ=min_{C∩S} ξ·v>0. Let C_T={x∈C:ξ·x≤T}, compact. Choose nearest points y_i∈K_i, |y_i|≤b_+. Fix v_0∈int C and take a sufficiently large common t so that a ball B(t v_0, r) with some fixed r>0 lies inside y_i+int C for every such y_i (bounded y_i and t v_0 far from boundary). Hence it lies inside every K_i by K_i+C⊂K_i. Choose T_1 large enough that this whole ball lies strictly inside C_{T_1} (except no cone boundary, by construction), and that |y_i|≤b_+ gives ξ·y_i<T_1. For a sequence T_k→∞ increasing from this point, K_i∩C_{T_k} are nonempty compact convex bodies containing the fixed ball. Blaschke selection and a diagonal subsequence give limits L_k in Hausdorff distance.

For k<l, inclusion L_k⊂L_l∩C_{T_k} follows from finite inclusions. Conversely, any x∈L_l∩C_{T_k} can be approximated by points of L_l with ξ-value strictly below T_k by interpolating with the fixed interior ball center. Those points in turn can be approximated by K_i∩C_{T_l} points lying strictly below T_k, hence belong to L_k. Closedness gives inclusion even at ξ-value T_k. Thus L_k=L_l∩C_{T_k}. Define K=∪_k L_k. This is closed (intersect with any bounded region, choose sufficiently large truncation), convex, K∩C_{T_k}=L_k, and contained in C. If x∈K and w∈C, approximate x by x_i∈K_i∩C_{T_k} and use x_i+w∈K_i inside some larger fixed truncation; take limits to prove K+C⊂K. Distances b≤b_+ and b≥b_- follow by convergence of nearest points in some common truncation and inclusion outside B(b_-) for all K_i. In fact b_i→b by distance convergence in a truncation containing all nearest points and one of K. Every fixed sufficiently high T has convergence of K_i∩C_T to K∩C_T by the same interpolation argument, using the common ball center strictly below T; thus convergence is exactly the source compatible truncation topology (Ai–Ye–Zhu Definition2.1). Volume continuity for compact convex truncations gives
    vol(C_{T_k}\L_k)=lim_i vol(C_{T_k}\(K_i∩C_{T_k}))≤V_+.
Exhaust C to get V_K≤V_+, and V_K≥κ_C b_-^n>0. So K is C-close. The same argument works if only liminf V_i bounded, by selecting an appropriate subsequence first. We do not claim convergence of total covolume under compatible convergence alone.

For each compact support of test function f∈C_c(Ω), choose s>0 with supp f⊂Ω_s. Pick a fixed high truncation T such that |x|≤b_+/s implies ξ·x<T. All supporting points for each K_i and K at normals in Ω_s lie strictly inside that truncation. Thus a_K_i and a_K are exactly the negative support functions of their compact truncations at these normals, so a_i→a uniformly on Ω_s by Hausdorff convergence. Moreover the ordinary area measures agree with those of the truncations restricted to Ω_s: the support face and its regular patch are within the truncation, and no new boundary pieces with these normals are added. This can also be checked by the support equality and the fact that any support point for a truncation at these normals is an original minimizer, hence lies strictly below T. Both directions hold for area measure at almost every regular point. The weights a_i^{1−p} are uniformly positive finite and converge uniformly on Ω_s, since a_i≥s b_->0. Therefore the classical weak continuity of ordinary area measure of compact convex bodies under Hausdorff convergence (e.g. Schneider, *Convex Bodies*, surface area measure continuity theorem) gives
    ∫ f dS_{p,K_i} → ∫ f dS_{p,K}.                (8)
For formal use on the entire sphere, extend f by zero outside Ω; on its compact support use uniform convergence of weights, optionally replace negative support depths of the truncation outside Ω_s by max(depth, s b_-/2), so the products define continuous functions and agree on support. Their errors are bounded by sup error times the uniformly bounded total ordinary surface areas of the bounded truncations. Equation (8) is precise local weighted vague continuity; no assertion of total mass convergence or hidden rim tightness. Note the proof even works for varying p_i→p (not needed below).

## 4. Existence and uniqueness below the dimension

Exhaust Ω by nonempty compact subcaps Ω_{s_i}, s_i↓0, and write μ_i=μ|_{Ω_{s_i}} starting far enough that μ_i is nonzero. By local finiteness these are finite measures concentrated on compact subsets of Ω. Yang–Ye–Zhu Theorem6.2 provides exact C-full solutions K_i for every p≠0,n. The source existence for p=0 finite nonzero μ is prior (Schneider 2018 cone-volume theorem and Ai–Ye–Zhu Thm3.1); infinite μ cannot solve because total cone-volume mass = n V_K finite.

For 0<p<n suppose M=M_p(μ)<∞. Since K_i is an admissible test set, μ_i≤μ and (1) yield
    V_{K_i}^{1−p/n} = ∫ a_{K_i}^p dμ_i/(n V_{K_i}^{p/n})
                      ≤ ∫ a_{K_i}^p dμ/(n V_{K_i}^{p/n}) ≤ M.
Hence uniform upper V, and therefore uniform upper b by (4), with uniform positive lower b from a fixed compact subcap mass μ(Ω_s)>0 by (7), since μ_i contains that mass for all sufficiently large i. Section 3 compactness and (8) give a C-close K with S_{p,K}=μ: the right measures μ_i converge vaguely to μ (every compact-support test is eventually unchanged). Local equality on C_c(Ω) determines Radon measures. This proves sufficiency. Conversely if K solves, apply (2) and (1):
    ∫a_L^p dμ/(n V_L^{p/n})≤V_K^{1−p/n}
for every L, with equality exactly on the dilates of K. Hence M equals that positive value (test L=K). Uniqueness follows the primary proof, and the formula for V_K follows. For finite μ, M finite directly from (6) geometric bound for any trial L: a_L≤b_L≤(V_L/κ_C)^{1/n}, so ∫a_L^p μ/(n V_L^{p/n})≤μ(Ω)/(n κ_C^{p/n}). Thus every finite μ solves for all 0<p<n, including the new interval 1<p<n.

For p<0 suppose some test L has finite ∫a_L^p dμ. The reversed inequality (2) with K_i solution gives
    V_{K_i}^{1−p/n} ≤ ∫ a_L^p dμ_i/(n V_L^{p/n})
                    ≤ ∫ a_L^p dμ/(n V_L^{p/n})<∞.
Again uniform V, upper b and positive lower b follow exactly as above. Compactness and (8) yield solution K. Conversely K itself has finite ∫a_K^p μ=n V_K, so the criterion is necessary. In the presence of K, the reversed inequality (2) for all L states the quotient is ≥V_K^{1−p/n}, attained precisely on the homothety ray (test K itself). This gives m_p formula and positivity. The primary uniqueness theorem gives uniqueness. No claim all finite data at p<0; see explicit counterexample §6.

## 5. Every finite datum above the dimension and critical normalization

For p>n take compactly supported μ_i as above and exact K_i by Theorem6.2 (p≠0,n, no restriction to p<1 for existence). With μ finite, (6) and (7) yield uniform bounds on b_i above/below because n−p<0 as explained. Then (6) identity gives uniform V_i bound. Section 3 gives a C-close solution with prescribed μ by (8). This proves exact existence for all finite data above dimension. Nonuniqueness is allowed, and actually occurs in each n by primary phase theorem. We make no claim for arbitrary infinite μ at p>n.

For p=n and finite μ, source Theorem6.1 gives C-full K_i and c_i>0 with μ_i=c_i S_{n,K_i}. Scale K_i so b_i=1: this leaves S_{n,K_i} unchanged, hence same c_i. On a fixed subcap with positive μ mass, (5) yields η ≤ c_i A b_i^{n−n}=c_i A, a positive lower bound. From (1) and a_i≤1,
    c_i n V_{K_i} = ∫ a_i^n dμ_i ≤ μ(Ω),
and V_{K_i}≥κ_C, giving uniform upper c_i and, using lower c_i, uniform bound on V_i. Extract c_i→c∈(0,∞) along a subsequence and K_i→K by §3. Equation (8) yields μ=c S_{n,K}. Also b_K=1 by distance convergence.

For any C-close L, apply (2) at p=n:
    ∫ a_L^n dμ/(n V_L)
       = c [ (1/n)∫ a_L^n a_K^{1−n} dS_K ] / V_L
       ≤ c.
Equality for L=K by (1). Thus c is given by (3), and if equality then the n-th radial inequality is equality, giving homothety via the normal-gradient argument in the primary proof (no equality-of-data assumption is needed for that step). Consequently all normalized representatives solving scalar-multiple data coincide, since any such pair has their scalar equal to (3) and attains the same supremum. Conversely every dilate of K satisfies μ=c S_{n,K}. The exact unnormalized μ is achievable iff c=1; fixing b=1 or V=1 yields unique solution if compatible. Formula (3) is an explicit variational scalar criterion, already finite for finite μ by a_L≤(V_L/κ_C)^{1/n}, without circular dependence on the output solution. It is invariant under scaling of test L and linear in scaling of prescribed μ (sup also homogeneous under positive factors). No assertion for infinite μ at p=n beyond any solution necessarily satisfying c=1 in the same formula.

## 6. Finite data can fail for negative p

Necessarily μ total finite if p≤0 and solution K exists: by cone-volume identity
    μ(Ω)=∫a_K^{-p} a_K dS_K ≤ b_K^{-p} n V_K<∞.
For p<0 finite total mass is not sufficient. In the positive orthant choose normals u_k=−(ε_k,1,...,1)/q_k where ε_k=2^{-k} and q_k=√(n−1+ε_k²). For any C-close L, its complement contains the open simplex in C defined by (−u_k)·x<a_L(u_k), whose volume equals a_L(u_k)^n/(n! ∏_i |u_{k,i}|). Therefore
    a_L(u_k)^n ≤ n! V_L ∏_i|u_{k,i}| ≤ n! V_L ε_k
(we may use q_k≥1 since n≥2). Raising to p/n<0 gives a_L(u_k)^p ≥ (n! V_L)^{p/n} ε_k^{p/n}. Define finite nonzero measure
    μ=∑_{k≥1} (ε_k^{−p/n}/k) δ_{u_k}.
Its mass converges by exponential decay, its atoms accumulate only at the polar rim, but
    ∫ a_L^p dμ ≥ (n! V_L)^{p/n} ∑_{k≥1} 1/k=∞
for every C-close L. Thus it violates the exact criterion of Theorem A and admits no solution. This example also clarifies why no unqualified negative-p extension of the all-finite-data theorem holds in the finite-COVOLUME class. It does not contradict Ai–Yang–Ye2404.09804 Cor4.10: that paper gives realization in the weaker (C,p,n)-close class of Def3.3, which is not required to have finite covolume when p<0. No claim first negative-p obstruction beyond prior table tests; current targeted gate needed.

## 7. Continuity and source attribution

If p>0, p≠n, μ_i finite, converge vaguely to nonzero μ, and μ_i(Ω) are uniformly bounded, choose a compact subcap Ω_s containing support of a nonnegative continuous function f of positive μ-integral. For all large i that subcap has mass bounded below because ∫ f dμ_i→positive ∫ f dμ; total mass bound also implies μ finite by exhaustion. Equations (6),(7) bound every associated solution's b above and below, whether unique or not, and V above, uniformly i. Then §3 yields relatively compact solution choices and all cluster points solve μ by (8) and vague convergence. If p<n primary uniqueness makes every cluster point the same and yields full compatible convergence (the truncation topology is metrizable by a countable exhaustion, or use subsequence argument for each fixed truncation). If p>n only cluster solution assertion needed. At p=n normalize b=1 and consider scalar c_i from Theorem B; same fixed positive subcap mass and total mass upper bound give c_i≥positive and c_i bounded above by (1) & (4). Extract compact limits as in §5; uniqueness of normalized solution and scalar gives convergence of full sequence. At p<0 assume a single C-close trial L satisfies sup_i∫a_L^p μ_i<∞, and solutions exist for every i (which follows from this trial condition if μ_i locally finite and nonzero by Theorem A). The reversed inequality (2) gives uniform V upper; fixed subcap gives lower b, and (4) upper b. Then any cluster solves μ, so μ solvable and uniqueness gives convergence. No need for separate energy continuity of the limit data. All are fixed-exponent results, not general varying-p claims. He already gives finite-table and sequential criteria, including a rim-escape example showing vague convergence alone insufficient; our direct a priori estimates and sharp energy/critical scalar conditions distinct. Ai–Ye–Zhu source finite measure continuity 0≤p≤1 is credited, not claimed new.

Exact primary sources: Yang–Ye–Zhu2204.00860 actual Thm6.1 normalized μ=c S_p for compactly supported data all p≠0 and Thm6.2 exact μ=S_p p≠0,n; the source compact-support C-full condition is fully satisfied by μ_i. Source2609.23962 Thm2.2 C-compatible selection and Lemmas2.2/2.4 continuity are antecedents of our direct truncation argument, Thm3.1 0≤p≤1 finite exact. WRS-P009481 He Thm1 all-exponent finite table tests, §4 p≤1 uniqueness and planar nonunique, explicitly credited. Our sufficient/necessary variational tests for p<n are not the first abstract existence criteria (He) and require testing convex geometry rather than finite budgets; they are simple exact formulas in terms of support/covolume functionals and lead to universal finite-data theorem for all positive p≠n, a critical scalar formula and explicit p<0 finite-energy obstruction. No arbitrary-infinite-data existence claim at or above dimension. Direct own IDs2204.00860,2609.23962,2612.11868 zero at initial gate; exact WRS hit He checked. Final higher-p targeted historical/current and independent cold needed. No upload/outreach.
