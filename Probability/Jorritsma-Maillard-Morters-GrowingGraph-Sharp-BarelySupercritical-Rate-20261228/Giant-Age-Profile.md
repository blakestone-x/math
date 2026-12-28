# Exact log-age profile of the barely-supercritical growing-graph giant

Internally audited consequence of the exact 41,416-byte full JMM theorem and exact3273 B L¹/susceptibility note, and also exact10037 B near-boundary extension when independently reviewed. Same source arXiv:2512.18937v1, no additional named solve count. Two independent cold reviews passed the restricted-root argument (expectations and total alone do not give concentration).

Let G_n be exact source graph under β_n→β_c and liminf κ_n log n>π (or under near-boundary R_n/log(1/κ_n)→∞ which has also passed two independent cold reviews). Let x_j=log(n/j) be log relative age, a=1/2−γ, θ=θ(β_n). For largest component L_n define random finite measure
 Λ_n=(n θ)^{-1}Σ_{j∈L_n} δ_{x_j}.
Then Λ_n converges weakly in probability to probability measure μ_γ(dx) with density
 f_γ(x) = e^{-x/2}(1+a x)/(2+4a), x≥0.
Equivalently for a uniform vertex of the giant, conditional on the graph, empirical log-age law has this limit in probability. Moreover every fixed r>0,
 ∫x^r Λ_n(dx) → [2^{r+1}Γ(r+1)+a 2^{r+2}Γ(r+2)]/(2+4a)
in L¹. The same moment of the empirical measure divided by |L_n| rather than nθ converges in probability (no L¹ claim for that random normalization). For bounded continuous test functions the finite measure integrals converge in L¹ as well. No pointwise density in finite graph or deeper local neighborhood limit is claimed.

## 1. Branching profile and arbitrary fixed age interval

The truncated and marked BP prefactor lemma of full parent proves locally uniformly on every fixed bounded original age interval, and with the dominated integration described below,
 ρ_trunc,β_−(x)/θ(β_n)→e^{x/2}(1+a x)/(2+4a)
for lower cutoff Poisson law, where β_−=β−O(κ⁴) and its exact prefactor ratio tends1. This follows from exact q(0) prefactor and critical linearized initial value limit; similarly for marked/absorbing upper at β_+=β+O(κ⁴). Both age intervals contain any bounded x set eventually. Root measure e^{-x}dx gives μ_γ. This integrates to one because ∫ e^{-x/2}dx=2 and ∫ x e^{-x/2}dx=4.

Fix a nondegenerate bounded interval I⊂[0,∞) and set ν(I)=∫_I e^{-x}dx>0. Let V_I={j∈[n]:log(n/j)∈I}; its count divided by n tends to ν(I). Retain complete lower-graph bins wholly inside V_I. The log-age coordinates relative to retained endpoint N_* differ from x_j by at most O(h), and each bin's log diameter h→0; omitted bins at interval endpoints total width O(h). Alongside the uniform count approximation N_i/n=(1+o(1)) times continuum bin mass, the compact-uniform truncated profile gives
 Σ_{i: B_i⊂V_I} (N_i/n) π_i ≥ (1−o(1)) θ μ_γ(I),
where π_i binomial BP survival dominates continuum truncated survival at all ages in bin i by parent Section5. The relative omitted endpoint mass is o(θ), since on bounded age ranges ρ_trunc≤C_I θ and width O(h).

## 2. Restricted adaptive root probes give interval lower bound

Use the same connected seed construction, same base-graph offspring and prepay active queue, same S2 links and weighted budget as parent Sections4–7. The seed component C of the full graph is determined before the probe labels are drawn. For this interval proof, sample probe labels iid uniformly **from V_I** rather than [n]; reveal one at a time. Ignore roots outside complete bins in I or already discovered. Prior to bad capacity/budget stop, unused fraction in every retained bin is 1−o(1) by identical deterministic weighted depletion bound. Therefore conditional ideal hit probability of each fresh sampled label is at least
 (1−o(1)) (n/|V_I|) Σ_{i:B_i⊂V_I} (N_i/n)π_i
 ≥(1−o(1)) n θ μ_γ(I)/|V_I|.
This differs from full uniform-root bound by a fixed positive factor.

Take same target hit count S_0 growing without bound as in parent. Use list length
 T_I=ceil((1+ξ) S_0 |V_I|/[n θ μ_γ(I)])
for any fixed small ξ>0, stop after S_0 ideal hits or exhaustion/bad stop. Conditional weighted cost per initiated probe is still bounded by H_0 poly(κ^-1) times its conditional hit probability, independently of its root type distribution. Sum over predictable initiated probes as parent, finishing the final failed ideal probe abstractly if needed, so expected global weighted charge ≤S_0 H_0 poly(κ^-1), negligible relative to available budget. Thus no capacity/budget failure whp. Conditional Bernoulli domination and S2 uniform posthit connection probability yield ≥(1−ξ)S_0 sampled members of C by T_I whp, precisely as parent proof.

Conditional on **full graph and seed-stage choices only**, C is fixed, and the entire list remains iid uniform on V_I (unrevealed until needed during algorithm). Its membership count is Bin(T_I, |C∩V_I|/|V_I|). If |C∩V_I|≤(1−3ξ)n θ μ_γ(I), mean ≤(1−2ξ)S_0+o(S_0), contradicting achieved count with probability tending1 by conditional Chernoff. Let ξ↓0. Hence |C∩V_I|/(nθ)≥μ_γ(I)−o_P(1).

For finitely many fixed intervals the analysis can be run separately with fresh probe-list randomness from the same seed stage; no requirement that different proofs share an exposure filtration (each may reveal the same already sampled graph separately). Each statement about fixed C has failure probability o(1), so any finite collection holds jointly by union bound. Since |C|/(nθ)→1 and μ_γ probability measure, the lower bounds on [0,t] and [t,M] for fixed M>t give corresponding upper bound on [0,t] by subtracting from total, then let M→∞; endpoint double counting negligible (one label at fixed age, nθ→∞). Thus the distribution functions of normalized age measure for C converge in probability to μ_γ at every t, yielding weak convergence in probability (finite partitions and tightness from total mass). Parent proves C=L_n whp, therefore same for largest. Bounded test function integrals converge in L¹ since total mass |L_n|/(nθ)→1 in L¹ ensures uniform integrability.

## 3. All positive age moments

For fixed r>0, marked/absorbing upper proof is valid with nonnegative monotone age weight and age cutoff: define U as parent counted union. Uniform graph root j maps to uniform relative age t∈((j−1)/n,j/n], with x(t)=−log t≥x_j. Hence
 E[(nθ)^{-1} Σ_{j∈U, x_j>M} x_j^r] ≤ θ^{-1} ∫_M∞ x^r e^{-x}ρ_mark(x) dx,
where ρ_mark=1 beyond old absorbing cutoff. On [0,x_ζ] (first q=small fixed ζ) the parent proof has q(x)/q(0)≤C e^{(1/2+e)x}, fixed e∈(0,1/4); q(0)/θ bounded. Mark probability p/θ→0, so marked part on this interval is bounded by an integrable C(1+x^r)e^{−(1/2−e)x}, with compact pointwise limit x^r f_γ. The tail beyond x_ζ gives ≤θ^{-1}∫_{x_ζ}∞ x^r e^{-x}dx→0 because x_ζ=x_center+O(1)=π/κ_++O(1) and θ∼D e^{-π/(2κ_+)}; polynomial x_ζ^r negligible against exp(−π/(2κ_+)). This also includes forced old-root contribution. Consequently weighted tails on U, divided by nθ, vanish in expectation uniformly in limsup n then M→∞, and total weighted expectation upper has limit at most ∫ x^r μ_γ.

To transfer tail bound to largest even on the rare event it misses U, condition on full graph and seed-stage choices, not marks. If L_n misses U, it misses all independent marks; on size s this has probability ≤(1−p)^s. Its total age r-weight is at most s(log n)^r. Thus expected contribution off U divided by nθ is ≤(log n)^r/(e p nθ) (maximize s e^{-ps}). This tends zero for parent strict slack (p nθ polynomial in n), and near-boundary extension (p nθ≈D² exp(R/2) dominates every fixed power log n in near region, while other subsequence strict). Hence largest age-r tails also vanish in expectation. Combine weak probability convergence on bounded continuous truncations, L¹ convergence there, and expected weighted tails to get L¹ of ∫ x^r Λ_n. Explicit integral follows by Gamma integrals. Normalizing by |L_n|/(nθ)→1 in probability gives empirical-age moments in probability only. No unproved uniform integrability of susceptibility used.

Prior connections: source local limit and sequential survival curve are credited. This is a distributional consequence of the exact moving-prefactor proof from restricted root sampling, not a claim for general near-critical IRGs or fixed-degree dependent preferential attachment. No equality-window statement.


**Interpretation.** The limiting fraction of all giant vertices belonging to the earliest fixed cohort of fraction t of births (0<t<1) is $\sqrt t[1+\frac{a}{1+2a}\log(1/t)]$, by integrating the limiting age density above log(1/t). For γ=0 (a=1/2) and t=0.01 this equals approximately 0.2151: the first 1% of births supply about 21.5% of the giant's vertices in the limit. This is a fraction of the giant, not the inclusion probability for individual early vertices; no finite-n or shrinking-cohort claim.
