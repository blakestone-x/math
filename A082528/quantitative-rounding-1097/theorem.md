# A082528: quantitative error and a terminal-multiplicity profile

This sharpens the leading-term statement of [batch 1096](https://github.com/blakestone-x/math/blob/9337ab25a84947dd6ee21181a35f17610b807585/A082528/power-rounding-gamma-1096/theorem.md), for [Cloitre's A082528](https://oeis.org/A082528). Let p>0 be fixed, let w₁=1 and w_i>0, and assume w_i/w_(i−1)=1+p/i+O(i⁻²). Then w_i=λ i^p(1+O(i⁻¹)) for some λ>0: subtract p log(i/(i−1)) from the logarithmic weight ratios and sum the O(i⁻²) differences.

Let B_(k,M) be the least integer input with rounded value at stage k at least M w_k; M is a positive integer. Uniformly for 1≤M≤H k with any fixed H, put α=1/(p+1), β=M/k, j=⌊pβ⌋+1. Then
B_(k,M) = λ k^(p+1) Φ_p(β) + O(k^(p+1−(p+1)/(p+2))),
where
Φ_p(β) = (1/p) [(p(β+j)/((p+1)j)) Γ(j+1)/Γ(j+1−α)]^(p+1).
Constants may depend on the grid, p and H. In particular, for exact powers and M=1,
a_p(n) = [p Γ(p/(p+1))^(p+1) n]^(1/(p+1)) + O_p(n^(1/((p+1)(p+2)))).
For p=3 the additive error is O(n^(1/20)). No claim of optimality or an improvement for p=1; the Broline–Loeb linear-grid edge is stronger. See [Li's linear-grid historical discussion and array theorem](https://arxiv.org/html/2608.17517v1#S1).

## Proof

1. The exact backward recursion from batch 1096 is y_k=M and y_(i−1)=y_i+ceil(e_i y_i), with e_i=w_i/w_(i−1)−1. Thus B_(k,M)=y₁. In original units, 0≤B_(k,M)−w_i y_i≤∑_(s<i)w_s=O(i^(p+1)). This bound also covers nonmonotone early weights.

2. Let Y=Y_(K,Z)(t), 0<t≤K, be the nonnegative continuous backward curve with Y(K)=Z≥0 and −Y′=ceil(pY/t) almost everywhere. It is constructed by its positive integer slopes going backward. With β=Z/K, the first slope is j=⌊pβ⌋+1 just left of K, including when pβ is an integer. The first boundary ratio pY/t=j occurs at t/K=f=p(β+j)/((p+1)j). Later crossing times have consecutive ratios 1−α/ℓ for ℓ=j+1,j+2,…. At Z=0 take the immediate slope-one departure for t<K. The differential equation holds almost everywhere; if a terminal interval of zeros is allowed, there are also delayed solutions, which are not used. The phase product and gamma ratio give lim_(t↓0)t^p Y(t)=K^(p+1)Φ_p(β). The formulas for Φ on successive pieces match at β=j/p by the gamma recurrence, so Φ is Lipschitz on compact β-intervals. Also
−t^p ≤ (t^p Y(t))′ ≤ 0,
so 0≤K^(p+1)Φ_p(β)−t^pY(t)≤t^(p+1)/(p+1), for every t.

3. Choose constant C>0 sufficiently large that for all sufficiently large i,
p/(i+C−1) ((i+C)/(i+C−1))^p ≤ e_i ≤ p/(i−C).
This holds by expanding through O(i⁻²): the left second-order coefficient is p(p+1−C), while the right's is pC. Then the two barriers are
Y_(k+C,M−1)(i+C)+1 ≤ y_i ≤ Y_(k−C,M)(i−C).
At i=k both inequalities are equalities. For the upper bound, along a backward unit interval the ratio pY/t increases as t decreases, and the upper coefficient inequality makes the continuous gain at least ceil(e_i Y(i−C)). Monotonicity of the discrete update proves induction. For the lower bound let t=i+C, and R=(t/(t−1))^p. Integrating −Y′≤pY/t+1 after multiplying by t^p gives Y(t−1)≤R(Y(t)+1). Therefore pY(t−1)/(t−1)≤e_i(Y(t)+1). By monotonicity of the ratio on that interval, its continuous gain is at most ceil(pY(t−1)/(t−1)), hence at most the discrete gain starting from Y(t)+1. This proves the lower induction. No estimates of discrete phase-switch indices or ties are needed.

4. Evaluate both barriers at i growing with k. Each continuous terminal value in original units is K^(p+1)Φ_p(Z/K)=k^(p+1)Φ_p(M/k)+O(k^p), uniformly for M≤Hk, by compact Lipschitz continuity. Replace w_i/(i±C)^p by λ(1+O(1/i)), use the continuous bound of step 2 and the discrete bound of step 1. The total error is O(k^(p+1)/i+i^(p+1)+k^p). Choose i of order k^((p+1)/(p+2)). This proves the two-parameter estimate. At M=1, Lipschitz continuity and Φ_p(0)=1/[p Γ(1−α)^(p+1)] recover the threshold with the same error. For exact weights invert B_k: writing x=(n/Φ_p(0))^(1/(p+1)), the shift K x^(1/(p+2)) with sufficiently large fixed K makes the main-term difference dominate the displayed threshold error on either side, and integer rounding costs O(1). This yields the stated additive error for a_p(n).

## Checks and scope

Run `python3 verify.py` for the exact rational barrier checks. The proof gives an error bound, not a next-term constant or an optimality claim. There is no novelty claim for the linear case, no exhaustive priority claim, and no submission to OEIS.

