# Sharp ReLU parameter-to-realization sensitivity: exact L∞ constant, full Lp architecture order, and sharp infinitesimal quantization

**Review status:** Independent internal mathematical audits recorded; original frozen source SHA256 `4537374e9bf282dfbe717bf46701698c6e43f90dcf9a03dc06d5e6f21d7585c4`. No external peer review or settled priority.

Internally audited mathematical proof, 26 December 2026; comprehensive priority remains provisional. Source Antoine Gonon, Nicolas Brisebarre, Rémi Gribonval and Elisa Riccietti, *Approximation Speed of Quantized Versus Unquantized ReLU Neural Networks and Beyond*, IEEE Trans. Inf. Theory (2023), arXiv:2205.11874v2, https://arxiv.org/pdf/2205.11874. Printed p9 Theorem III.1 gives upper O(W L² r^(L−1)) and lower Ω(L r^(L−1)), and immediately asks whether the WL gap can be improved and whether finite-p lower holds without the hypothesis that input dimension is the smallest layer width. We give the exact L∞ constant for the source's entrywise-max parameter norm and q output norm on arbitrary admissible nonzero input measures, a matching architecture-dependent order for every finite p even on mixed-sign inputs, and show the original upper width-depth factor is genuinely sharp in the regime r≈1 (with sharper r-dependent growth elsewhere). For the source's quantization section IV we give exact infinitesimal worst-case constants on a box, for both floor and ordinary nearest-grid rounding. The source Lemma C.1 and Appendix D already derive telescoping estimates and prove a different-norm perturbation inequality sharp; these are explicitly credited. Novel scope is the exact max-entry parameter optimization, its sharp architecture scaling and resulting quantization coefficient, not a new telescoping inequality or general neural approximation result.

## 1. Setting and exact theorem

Use source architecture (L,N) with L≥1, N=(n_0,...,n_L), every n_l a positive integer. With x=h_0∈R^{n_0}, hidden layers h_l=ReLU(W_l h_{l−1}+b_l) for l<L, and final affine realization R_θ=W_L h_{L−1}+b_L (if a final ReLU is included all bounds and witnesses remain valid). For q∈[1,∞] let q' be its conjugate and write 1/∞=0. Let Θ be source Definition III.1: each layer's induced ℓ_q→ℓ_q matrix norm and bias ℓ_q norm are bounded by r>0 (source studies r>1). The parameter difference norm δ=||θ−θ'||∞ is the largest absolute difference of any matrix or bias entry. On measurable Ω⊂R^{n_0}, take nonzero measure μ as in source condition (5): 1+||x||∞∈L^p for finite p, or ||x||∞ essentially bounded when p=∞. Use q output norm first. Write
a_l = n_l^(1/q)n_{l−1}^(1/q'), b_l^*=n_l^(1/q),
H_j(t)=r^j t + r Σ_{i=0}^{j−1} r^i, j≥0 (sum empty for j=0).
Define the pointwise nonnegative continuous function
C(x)=r^(L−1)b_1^*(||x||_1+1)
+ Σ_{l=2}^L r^(L−l)[ a_l H_{l−1}(||x||_q)+b_l^*].                      (1)
For clarity b_l^* denotes a scalar dimension factor, not the network bias vector.

Let K_p be the best (global) Lipschitz constant of θ↦R_θ from Θ with entrywise max distance to L^p(Ω,μ;ℓ_q). Then
K_∞=ess sup_{x∈Ω} C(x).                                                     (2)
For 1≤p<∞,
2^(−n_0/p) n_0^(−1/q') ||C||_{L^p(μ)} ≤ K_p ≤ ||C||_{L^p(μ)}.          (3)
On Ω contained in a single closed coordinate orthant the factor 2^(−n_0/p) can be omitted. More particularly the lower in (3) holds with the exact function obtained by replacing ||x||_q in H_j by n_0^(−1/q')||x||_1, then only the orthant factor is needed. Thus the order is exact uniformly in all other widths, L,r, for fixed input dimension. If the source uses another fixed output norm, equivalence to ℓ_q gives the corresponding multiplicative constants depending only on output dimension and norm; exact equality (2) is asserted for ℓ_q.

The theorem settles the two stated open comparisons: no restriction on minimum of hidden widths is needed for finite-p lower, indeed even mixed-sign domains are covered with quantitative constants; the WL gap cannot be reduced uniformly when r may approach1, but (1) provides a sharper factor for other regimes and the exact dependence on layer widths.

## 2. Exact pointwise upper

For a vector of dimension n, ||v||_q≤n^(1/q)||v||∞. For a matrix M with dimensions n×m and max entry≤δ, each coordinate of Mu is bounded by δ||u||_1≤δ m^(1/q')||u||_q. Hence ||M||_{q→q}≤δ n^(1/q)m^(1/q'). The layer scalar a_l is exact for the all-ones matrix. Coordinatewise ReLU is 1-Lipschitz and maps zero to zero for every ℓ_q; final affine layer obeys the same difference inequality. Iterating the single-layer norm bound gives ||h_j(x)||_q≤H_j(||x||_q). For parameter differences, first layer difference bounded by δ b_1^*(||x||_1+1) directly by entrywise summation (retaining ℓ_1 of actual input rather than crude Hölder). At subsequent layers,
||h_l−h_l'||_q ≤ r ||h_{l−1}−h_{l−1}'||_q
+ δ [a_l H_{l−1}(||x||_q)+b_l^*].
This follows by adding/subtracting W_l h_{l−1}' and applying the norm bounds. Inducting to output proves ||R_θ(x)−R_{θ'}(x)||_q≤δ C(x). Taking the L^p norm proves all upper claims. This is source telescoping framework (Lemma C.1, Appendix D) with exact rectangular factors and bias accumulation retained.

## 3. Exact pointwise attainment and L∞ sharpness

Let u_l=n_l^(−1/q) 1_{n_l}, v_l=n_l^(−1/q')1_{n_l}; thus ||u_l||_q=||v_l||_{q'}=1 and v_l^T u_l=1. For l≥2 define T_l=u_l v_{l−1}^T, positive rank-one matrix of operator norm1, and J_l=a_l T_l, the all-ones matrix. Define B_l=1_{n_l}=b_l^*u_l.

Fix x*∈R^{n_0}. Choose any dual unit vector v at x* with v^Tx*=||x*||_q (choose any when x*=0). Let T_1=u_1 v^T (norm1). Put s_j=sign(x*_j), with s_j=0 at zero, and define J_1^s=1_{n_1}s^T. Its max entry≤1 and induced norm≤a_1.

For a scalar δ>0 small enough (δ max_l(a_l,b_l^*)<r) choose two networks:
baseline W_l^0=(r−δa_l)T_l,
W_1^+=(r−δa_1)T_1+δJ_1^s,
W_l^+=W_l^0+δJ_l for l≥2;
baseline biases b_l^0=(r−δ b_l^*)u_l and b_l^+=b_l^0+δ B_l=r u_l.
They are both in Θ by the triangle inequality, since rank-one T_l norm1, perturbing matrix norm at most a_l, and bias vectors have the stated norm. Their parameter distance is exactly δ because all bias entries change by δ. At x*, all baseline preactivations are strictly positive for sufficiently small δ: first aligned scalar is (r−δa_1)||x*||_q+r−δ b_1^*>0, and subsequent weights and biases positive. The perturbed first scalar is increased by δ b_1^*(||x*||_1+1), so it is also positive; all later ones positive. Thus hidden ReLUs are exactly identity along these evaluations. Both hidden outputs are nonnegative scalar multiples of u_l. Let α_l^0,α_l^+ be those scalars (output also affine along u_L); α_l^0→H_l(||x*||_q) as δ↓0 by scalar recursion. At first layer,
(α_1^+−α_1^0)/δ=b_1^*(||x*||_1+1).
At subsequent layers, W_l^+=r T_l and bias difference δ b_l^* u_l, so
(α_l^+−α_l^0)/δ = r(α_{l−1}^+−α_{l−1}^0)/δ + a_l α_{l−1}^0+b_l^*.
Taking δ↓0 gives limiting quotient C(x*), with vector direction u_L of norm1. This constructs legitimate pairs within the original norm constraints at arbitrary finite architecture, without assuming a lower width or injective first layer.

To conclude (2) for arbitrary μ, define essential support within Ω as points whose every relative open ball has positive μ measure. Its complement is a μ-null set by countable basis of Euclidean topology: every excluded point belongs to a relative rational ball of measure zero. For any point of this support, a continuous function's absolute norm at the point is bounded by its essential supremum, by continuity and positive measure of each ball. For any fixed δ>0 both realizations are continuous, hence their quotient L∞ norm is at least its value at x*. Choose essential-support x* with C(x*) arbitrarily close to ess sup C (exists by the same full-measure argument), then let δ↓0. Together with upper bound this proves equality. For a centered box [−D,D]^{n_0} with D>0 and Lebesgue measure, the essential supremum is C(D 1), since both ℓ_q and ℓ_1 maximized at a corner. No assumption of attained essential maximum was necessary.

## 4. Finite-p sharp order, no bottleneck assumption

Partition Ω into at most 2^{n_0} measurable disjoint orthants, assigning zero coordinates consistently. At least one orthant Ω_s, with fixed sign vector s∈{−1,+1}^{n_0}, accounts for at least 2^{−n_0} of ∫ C(x)^p dμ. In the preceding construction choose v=n_0^(−1/q')s and replace J_1^s by exactly 1_{n_1}s^T. This parameter pair is now independent of x across the selected orthant. For every x∈Ω_s, v^T x=t(x)=n_0^(−1/q')||x||_1≥n_0^(−1/q')||x||_q. The first baseline and perturbed scalars are positive for every such x, including zero (bias positive). The same recursion gives derivative quotient limit with H_j(t(x)) replacing H_j(||x||_q), but the first difference is unchanged at b_1^*(||x||_1+1). Denote this modified expression C_s'(x). It is pointwise ≥n_0^(−1/q') C(x) because all coefficients nonnegative and t≥that fraction of ||x||q. Fatou on selected orthant yields
K_p ≥ ||C_s'||_{L^p(Ω_s)} ≥ n_0^(−1/q')2^(−n_0/p)||C||_{L^p(Ω)}.
If instead choose the orthant maximizing modified C_s'^p, we obtain improved lower with the full modified function and only 2^(−n_0/p), since modification depends on absolute x and not which orthant. For Ω entirely in one orthant use it directly. This applies also when n_0 is greater than some/all hidden widths and output width arbitrary. In particular for r≥1, (1) gives C(x)≥L r^(L−1) on any x: first b_1^*≥1, subsequent H_{l−1}(0)≥r^(l−1), a_l≥1. Thus finite-p K_p≥ c' Lr^(L−1) for any Ω with positive finite measure, c'=n_0^(−1/q')2^(−n_0/p) μ(Ω)^(1/p)>0, and stronger width-sensitive bound (3). The analogous p∞ follows (2). This provides the specific missing converse of source Theorem III.1 without its width and sign restrictions.

## 5. Width-depth regimes and optimality

Let W=max_l n_l. For r≥1 and l≥2,
r^(L−l)H_{l−1}(t)=r^(L−1)[t+Σ_{j=0}^{l−2}r^(−j)].
All a_l,b_l^*≤W. So, with r/(r−1) interpreted ∞ at r=1, (1) is bounded by
C(x)≤ W r^(L−1) [ ||x||_q+1 + (L−1)(||x||_q+min(L,r/(r−1))) +(L−1) ],
using the first term b_1^*||x||_1≤a_1||x||_q. Hence a uniform improved upper order O(W L r^(L−1)(1+min(L,r/(r−1)))) for fixed domain norms; if r≥1+κ with κ>0 fixed this drops a factor L from the source worst-case bound. Formula (1) is sharper than W substitution for arbitrary rectangular or bottleneck architectures.

Conversely take fixed input/output dimensions 1, all hidden widths W≥1 and L≥4, Ω=[−1,1] with Lebesgue. For l=2,...,L−1, a_l=W for every q, and these terms alone give C(1)≥ W r^(L−1) Σ_{l=2}^{L−1}Σ_{j=0}^{l−2}r^(−j). For l in the upper half of these indices (at least cL indices for L≥4), the inner sum is bounded below by c min(L,r/(r−1)) for absolute c>0: write t=1−1/r, sum (1−(1−t)^{l−1})/t and use 1−e^(−(l−1)t)≥c min(1,(l−1)t); r=1 limit exact. This proves two-sided order
K_∞ ≍ W L r^(L−1) min(L,r/(r−1))
with uniform constants for this architecture, for all r≥1. The finite-p lower (3) also gives same order for fixed p, since the accumulated bias term independent of x already supplies this lower and μ(Ω)>0. In particular r=1+1/L has geometric sum ≳L, and K_p=Θ(W L² r^(L−1)). Thus no uniform improvement o(WL) of the gap between the source upper and its stated generic lower is possible over all r>1, L,W. The gap is resolved by the stronger lower, not a universal upper reduction; away from r=1 it truly improves. Statements for r≤1 handled by exact (1)–(3), without extrapolating regime comparisons unnecessarily.

## 6. Exact infinitesimal worst-case quantization on a box

Fix the architecture, q,r>0, and Ω=[−D,D]^{n_0}, D>0, with Lebesgue measure and q output norm. Put C_*=C(D1) at the original r. Let Q_h round every parameter independently on hZ, using either floor Q_h(t)=h floor(t/h), as in source IV.2, or ordinary nearest-grid Q_h^near with arbitrary tie rule. Let c_Q=1 in floor case and 1/2 in nearest case. The exact limits are
lim_{h↓0} [ sup_{θ∈Θ(r)} ||R_θ−R_{Q_h(θ)}||_{L∞(Ω;ℓ_q)} / h ] = c_Q C_*.

Upper: every entry error≤c_Q h, hence layer operator/bias bounds for quantized network are at most r_h=r+c_Q h max_l(a_l,b_l^*). Both networks lie in Θ(r_h), so exact L∞ upper (2) gives sup error≤c_Q h C_*(r_h). The explicit polynomial expression C_*(r_h) is continuous at r, hence limsup≤c_Q C_*.

Lower: take every layer to have all entries positive and equal within weights and within biases. For each l choose matrix entry t_l(h)≤r/a_l approaching r/a_l, and bias entry s_l(h)≤r/b_l^* approaching r/b_l^*. For floor rounding, choose each to lie just below an upper grid endpoint, e.g. t=(floor(t_limit/h))h−h² for sufficiently small h; it is positive, ≤limit, and floor error h−h². For nearest rounding, choose each just below a grid midpoint, e.g. t=(floor(t_limit/h−1/2)+1/2)h−h², so nearest rounds downward and error h/2−h². Apply similarly to biases. All rounded entries positive for small h. The unquantized network lies in Θ(r), its rounded network also (all normed rank-one coefficients decrease). At x=D1 hidden states positive aligned u_l, scalar weights approach r and bias scalars approach r. Matrix scalar difference divided by h equals a_l c_Q+o(1), bias scalar difference divided by h equals b_l^* c_Q+o(1); at first input x=D1, matrix contribution divided by h is c_Q b_1^*||x||_1+o(1). Subtract scalar recursions and divide by h, obtaining limiting difference c_Q C_* by the same recurrence as §3. Since continuous realized difference and every neighborhood of the corner inside box has positive measure, L∞ is at least the corner value. This gives exact matching liminf. Ties excluded by construction. This result concerns fixed architecture and infinitesimal h; no uniform joint finite-h/depth scaling or optimal training/quantization algorithm claim.

## 7. Source comparison and priority

Direct original arXiv:2205.11874v2 Definition III.1, Theorem III.1 and exact open paragraph p9–10, source condition (5), Lemma C.1/Appendix D telescoping inequality and its rectangular bound replaced by W, and section IV.2 floor quantization all checked. Author's own Curves & Surfaces slide deck repeats the WL gap as open. 2025 Gonon–Brisebarre–Riccietti–Gribonval, *A Rescaling-Invariant Lipschitz Bound Based on Path-Metrics for Modern ReLU Network Parameterizations*, ICML PMLR267:20047–20074, https://proceedings.mlr.press/v267/gonon25a.html, addresses a different rescaling-invariant path metric and general DAGs, and is credited. Here we optimize the original max-entry parameter metric with the original induced-norm layerwise constraints for ordinary layered networks. Prior work on input-space Lipschitz constants is a different question, not claimed. Exact conventional title/author/width-depth/parameter-Lipschitz searches found original and later path-metric paper, not the exact architecture formula or matching max-entry witnesses. Exact repository search for 2205.11874 gave no results. This is provisional priority, not an exhaustive novelty certification. No hardware/implementation performance claim, and no resolution of source's unrelated approximation-speed/existence questions.
