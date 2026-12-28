# Multisphere persistent cycle construction in every low homological degree; simultaneous weighted divergence

Same-program broader companion to the all-d≥6 H1 Adams Conj4.3 counterexample and EKK shrinking-gap construction lower bound, 28 Dec 2026. Two independent mathematical/source audits passed; external priority and peer review remain open. The director independently reconstructed repeated-group weighted-variance argument. No additional named-source solve count.

## Statements and scope

Fix d≥4 and any g with 2≤g≤floor(d/2); homological degree h=g−1 and k=floor(d/g)≥2. For every q≥2 there are gq sites of bounded diameter in R^d for whose ambient Čech filtration over any field the hth persistent rank between radius
   R_g=sqrt((g−1)/(2g))
and radius R_g+c_(g,k) q^(−2/(k−1)) is at least (q−1)^g. In particular Θ(n^g) persistent bars for n=gq, with gap Ω(n^−2/(k−1)); by adding fixed distant unused sites one may obtain all large n (or restrict to multiples for asymptotic construction). This achieves the order Θ(n^(h+1)) of the ambient Čech maximal Betti theorem in the range h+1=g≤floor(d/2), and improves the older even-dimensional n^-2 lifetime when k≥3. No optimality claim for gap.

Moreover for each fixed d≥4 there is a SINGLE compactly supported absolutely continuous law μ on R^d and SINGLE deterministic sample subsequence n_j along which, almost surely, simultaneously for every degree h=g−1 in the indicated range and every fixed positive power a satisfying
  a < a_* (d,g)=(g−1)/(2/(k−1)−1/d),
the normalized total a-lifetime persistence
  n_j^(a/d−1) Σ_{(b,e)∈D_h(X_1,…,X_(n_j))} (e−b)^a
diverges to +∞. In particular for d≥6, a=1 qualifies all g≥2 in that range (g=2 then k≥3; g≥3 then g−1≥2 >2/(k−1)−1/d). This refutes Adams–Aminian et al. Conj4.3 in every homological degree 1≤h≤floor(d/2)−1 for all d≥6, simultaneously under identical law and sample sizes. The earlier H1 counterexample is contained; no higher degrees beyond this, no d3–5 a=1 result, no Rips or bounded-density claim. Weighted power result also at d4–5 for small powers. The positive all-measure vague theorem and planar total result remain compatible because the present bars become short/escape compact birth-death regions.

## 1. Orthogonal groups and exact radius gap

Choose g mutually orthogonal k-dimensional linear spaces E_1,...,E_g in R^d (since gk≤d). In each place q points on its radius 1/sqrt(2) sphere with pairwise distance at least s=c_k q^(-1/(k−1)), with c_k≤1 fixed by elementary sphere cap packing as in H1 parent. Cross-group every pair has length1. A transversal set with one site from each of g groups is a regular (g−1)-simplex of edge1. Its centroid is (1/g)Σ x_i of squared norm 1/(2g); every site distance squared from it is (g−1)/(2g), and weighted-variance lower bound (uniform weights) shows this is smallest enclosing radius squared. So every transversal h-simplex enters at precisely R_g; all transversal subfaces are present too.

Any (h+1)=g-dimensional simplex that contains a transversal h-face has g+1 sites, exactly one duplicated group, all others one. Let the repeated pair be a,a' with u=|a−a'|≥s. Give each group mass1/g, each repeated-group site mass1/(2g), all other sites 1/g. All squared norms are 1/2. Its weighted mean m has squared norm by orthogonality
  |m|²=(g−1)/(2g²)+(1/g²)|(a+a')/2|²
       =1/(2g)−u²/(4g²).
For any enclosing center c, maximum site squared distance to c dominates weighted average
  Σ w_i|x_i−c|²=1/2−|m|²+|m−c|²
       ≥R_g²+u²/(4g²).
Thus its enclosing radius ≥sqrt(R_g²+s²/(4g²))≥R_g+s²/(8g²) (since R_g≤1/sqrt2 and s≤1, the sum of square-root terms ≤2). In particular no such (h+1)-simplex exists through t=R_g+s²/(16g²).

## 2. Exact persistence lower rank all fields

Keep any nonempty subsets of the g groups, with sizes q_i≥2. The complete join of these discrete vertex sets has h-dimensional reduced homology dimension ∏(q_i−1). Direct chains avoid reliance on any join theorem: fix a basepoint in each group and take the join of differences (v_i−base_i), one nonbase v_i per group. In the chain group orient each transversal simplex by group order. Expanding the product gives a signed sum of its transversal simplices. The boundary is zero because in each deleted-group face the coefficients of the corresponding difference cancel. These ∏(q_i−1) cycles are linearly independent (each has a unique all-nonbase transversal face that no other cycle has). All lie in actual Čech chains at R_g. At t=R_g+s²/(16g²), boundaries of every (h+1)-simplex have zero coefficients on transversal faces, since no simplex containing a transversal face exists by §1. Therefore no nontrivial linear combination of these cycles can become a boundary at t, proving the persistent rank lower bound. This works even with any within-group extra simplices and irrespective of support field. Total h-simplex count ≤binom(gq,g)=O(q^g), so count order exact at this gap. Under physical dilation r and geometric Hausdorff perturbation δ=r s²/(128g²), the offset interleaving preserves at least ∏(q_i−1) classes across [rR_g+δ, r(R_g+s²/(16g²))−δ] of length ≥r s²/(32g²). Both endpoints ≤r. Perturbed sample may have many points per occupied centers, or some unoccupied, exactly as in parent.

## 3. Simultaneous isolated-cluster law

Fix d, finite G=floor(d/2)−1 possible g values, and let stage j use one cluster for EACH g∈{2,…,floor(d/2)} with q=q_j=ceil(exp(j²)) or any larger increasing integers. Index all clusters by successive ℓ=(j−1)G+(g−1). Center x_ℓ=2^−ℓ e_1, scale r_ℓ=2^−ℓ/100. In that cluster place the gq_j ideal sites scaled by r_ℓ, translated by x_ℓ, and replace each ideal site by a uniform d-ball of radius δ_ℓ from §2 (shrink cap constant if necessary), fitting inside B(x_ℓ,r_ℓ). Balls disjoint inside clusters by same minimum separation. Distinct clusters have intersite distance >10 max(r scales), by same geometric center separation in H1 proof. Give each cluster mass p_j/G with p_j=2^(-j−1), uniformly among gq_j balls. Background remaining 1/2 uniform on [2,3]^d, far from all clusters. This is one fixed AC compact probability, countably many balls, no atoms at accumulation point, unbounded density allowed.

Let gmax=floor(d/2), n_j=ceil(G*gmax*q_j/p_j). At stage n_j individual tiny ball occupancy mean count ≥1, since probability per draw w=p_j/(G g q_j). For each group of q_j balls occupancy indicators have mean ≥1−e^-1 and pairwise nonpositive covariance by (1−2w)^n≤(1−w)^(2n). Therefore count ≥c q_j with failure O(1/q_j) by Chebyshev. Union bound over at most G*gmax groups and Σ 1/q_j<∞ imply one probability-one event on which this holds for all clusters of stage j, every sufficiently large j. All actual points in each cluster are Hausdorff δ_ℓ-close to occupied ideal center set, and no cross-cluster edges exist at t≤r_ℓ; persistence ranks of each cluster embed as independent direct summands of global rank at those scales. §2 lower bound yields, for each g and any a>0, total hth lifetime a-power at least
 c_(a,d,g) r_ℓ^a q_j^(g−2a/(k−1)).
Normalize n_j^(a/d−1) (a<d in claimed range; indeed a_*<d since d≥gk):
 ≥ c' r_ℓ^a p_j^(1−a/d) q_j^[g−1−a(2/(k−1)−1/d)].
For a<a_* bracket strictly positive; r_ℓ,p_j decay only exponentially in j for fixed d, whereas q_j grows like e^(j²). Diverges to infinity. All a and g assertions hold on same occupancy event, with deterministic implication for each a, not an uncountable intersection. In particular a1 at d≥6. This is a single law and stage sequence simultaneously, stronger than separate per-degree examples.

## 4. Source and prior

Adams et al arXiv1808.01079v4 §4 Conjecture4.3 uses nonsingular compact measure (positive AC part) and includes ambient Čech; seeks n^(1−1/d) finite total-length limiting constant all i<d. Our AC examples refute literal conjecture in specified degrees, even in probability. Earlier internal Dec25 R4 count-only Conj6.1 counterexample used two orthogonal circles and rare isolated clusters; credited directly, no first claim for that mechanism. Earlier H1 companion of this program 10755B uses improved higher-dimensional sphere separation; present all-low-degree theorem incorporates it.

Edelsbrunner–Pach, "Maximum Betti Numbers of Čech Complexes", SoCG2024 and DCG2025, direct https://math.nyu.edu/~pach/publications/MaxCechComplexesSoCGreprint060624.pdf, prove extremal Θ(n^m) with m=min(h+1,ceil(d/2)) using geometric Lenz-type constructions; classical Lenz circles and join-like construction are not claimed novel. EKK arXiv2409.05241 current 2026 journal discussion §5, https://arxiv.org/html/2409.05241, explicitly gives n^-2 even-dimensional gap for their prior construction and asks for improvement, odd smaller. Spherical groups replacing circles produce improved lower n^-2/(k−1) where k≥3; weighted-variance bound proves it without circumcenter perturbation. In k=2 previous even-d lifetime lower already suffices for weighted divergence where g≥3; credit this implication as prior-derived deterministic lower. Distinct stochastic conclusion unbounded total normalized persistence for one AC law simultaneously all degrees. No sharp upper or EKK Eq5 exact-strip assertion.

Current searches recorded in H1 companion and all-measure positive note (exact source IDs, current repo, targeted literature and indexed registries); no duplicate exact simultaneous weighted result located, priority provisional. Two independent cold audits and director reconstruction verified all fields, radius gap, common occupancy event and all-power range; external review remains open.


[Actual finite multisphere geometry and cycle-rank proof in Lean](Actual-Multisphere-Rank-Lean/README.md): 40 scoped theorem declarations, including actual Euclidean block sites, weighted variance and Čech face predicate, oriented cycles over an arbitrary field, and quotient-image rank. Ordinary homology identification, stochastic law and packing/interleaving remain prose.
