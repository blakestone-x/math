# Consolidated appendix: sharp many-return asymptotics for the multi-returning secretary problem

December 26, 2026. Independently internally audited, to accompany the fixed-m limit paper, not a separate named-problem count. No research-priority claim.

Source L. Bayón, P. Fortuny Ayuso, J. M. Grau, A. M. Oller-Marcén, M. M. Ruiz, The multi-returning secretary problem, Discrete Applied Mathematics 318 (2022), 33–46, DOI 10.1016/j.dam.2022.05.020; https://arxiv.org/abs/2009.07911. Their introduction credits B. Garrod (2011 thesis, p.52) with the underlying open problems. The independent audit located Garrod's finite exact conditional V_(r,i) formulas and identical A product in Lemma 2.18 (thesis p.48, PDF p.59), finite optimal threshold in Theorem 2.2 and positive A∞ bound in Lemma 2.19. These are explicitly prior and must be credited. The main paper's contribution is unconditional fixed-m limiting analysis, not a novelty claim for these finite coefficients or for m≤2. The thesis's Problems 2 and 3 concern threshold existence and characterization; 4 and 5 concern success-limit existence and characterization; Bayón swaps the middle two numbers in its presentation. The following strengthens the newly unconditional iterated limits, beyond the source's credited fixed-n, m→∞ result (threshold ceil(n/2) and success tending to 1). Conventional searches for large-m multi-returning secretary sharp success/cutoff rate returned original paper and related/sibling variants, no matching sharp law located; specialist prior art has not been exhaustively checked, priority provisional.

## Statement

Let α_m=lim_(n→∞)K_(n,m)/n and P_m=lim_(n→∞)P_(n,m) be the optimal first-admissible-distinct-candidate fraction and success probability from the main fixed-m theorem. Then
  1/2−α_m ~ 1/[8 binom(2m,m)],
  1−P_m ~ 1/binom(2m,m),
as m→∞. In particular errors decay on the scale sqrt(πm)4^(−m) by Stirling. These are iterated limits, first n→∞ for each m, then m→∞. No uniform two-parameter finite-n law asserted.

## Proof

Write A_s=A_s^(m), V_(r,i)=V_(r,i)^(m), y_i,z_i as in the main theorem, and ε=ε_m=1/binom(2m,m). For convenience, y=1−α_m (not the indexed conditional-success functions). Recall A_1=1 and, for s≥2,
  A_s=product_(l=2)^s (1−c_l), c_l=1/[l binom(ml−1,m−1)].
Here c_2=ε. For any l≥3, by expanding binomial factors,
  c_l/c_3=(3/l) product_(j=1)^(m−1)[(3m−j)/(lm−j)] ≤ (3/l)^m.
Also c_3/c_2≤(2/3)^m by the identical comparison. Thus sum_(l≥3)c_l ≤ C c_3=O(ε(2/3)^m)=o(ε), using sum_(l≥3)(3/l)^2<∞. The elementary bound 1−product(1−u_j)≤sum u_j (all u_j∈[0,1]) now implies uniformly over every s≥2, including s=∞,
   A_s=1−ε+O(ε(2/3)^m).                                  (A1)
For all s≥1 the bound A_s≥1−ε−O(ε(2/3)^m) holds.

By the main theorem y∈(0,1) is the unique root sum_(s≥1)A_s y^s=1. Since A_1=1 and A_2<1, comparison with geometric series shows y>1/2. Uniform lower bound on A_s gives (1−ε−O(ε(2/3)^m)) y/(1−y)≤1, so y≤1/(2−ε−O(ε(2/3)^m))→1/2. Equation (A1) then gives, with uniform controlled remainder,
   1 = y/(1−y) − ε y²/(1−y) + O(ε(2/3)^m y²/(1−y)).
Subtract 1 and rearrange:
   2y−1 = ε y² + O(ε(2/3)^m y²).
It follows immediately y−1/2 ~ ε/8. As α_m=1−y, this proves the first result.

For success, let R with geometric law W_r=α_m y^(r−1), r≥1; independently let I with mass z_i(α_m), i=1,…,m. The main limit formula is P_m=E[V_(R,I)], with V_(1,i)=1{i<m}, and for r≥2,
  V_(r,m)=A_(r−1), 
  V_(r,i)=A_(r−1)(1−1/binom(mr−i,m−i)), i<m.
Consequently the nonnegative failure decomposes exactly as
  1−P_m = W_1 z_m
    + sum_(r≥2) W_r(1−A_(r−1))
    + sum_(r≥2) W_r A_(r−1) sum_(i=1)^(m−1) z_i/binom(mr−i,m−i).       (A2)

We first establish domination for the binomial count terms. Let λ_m=−log y→log 2 and t_m=1−exp(−λ_m/m). Then z_i=binom(m,i)t_m^i(1−t_m)^(m−i)/(1−y). Since λ_m bounded and α_m bounded away from zero for all large m, z_i≤C C_0^i/i! uniformly. For fixed i≥1, z_i→π_i=λ^i/[i!(e^λ−1)] with λ=log 2. Indeed mt_m→λ, (1−t_m)^m=y→e^(−λ), and binomial probabilities converge termwise. In particular,
   sum_(i≥1)2^i π_i=(exp(2λ)−1)/(exp λ−1)=3.               (A3)
The factorial bound implies 4^m sum_(i>m/2) z_i→0: take N=floor(m/2)+1, use sum_(i≥N)C_0^i/i!≤2 C_0^N/N! eventually, and N! grows superexponentially in m. Since ε^−1=binom(2m,m)≤4^m, such tails are o(ε). Therefore first term W_1 z_m=o(ε).

The middle term in (A2) has r=2 contribution zero and all r≥3 loss uniformly ε(1+o(1)) by (A1). Its weight sum is Pr(R≥3)=y²→1/4. Thus this term is ε/4+o(ε).

For last term in (A2), r=2 contributes (since A_1=1)
   W_2 sum_(i=1)^(m−1) z_i/binom(2m−i,m−i).
For fixed i its reciprocal normalization is exact:
   [binom(2m,m)/binom(2m−i,m−i)] = (2m)_i/(m)_i →2^i.
For i≤m/2 this ratio is ≤4^i, by (2m−j)/(m−j)≤4 for 0≤j<i. Thus the factorial bound on z_i dominates the normalized low-i sum by summable constants C(4C_0)^i/i!. For i>m/2, using reciprocal binomial ≤1, the normalized sum is o(1) by the tail just proved. Dominated convergence plus (A3) gives normalized sum→3. Since W_2=α_m y→1/4, r=2 contributes 3ε/4+o(ε).

For every r≥3, the reciprocal binomial for i<m is at most 1/binom(3m−i,m−i), by monotonicity in the upper argument. For i≤m/2,
   binom(2m,m)/binom(3m−i,m−i)
    = [binom(2m,m)/binom(3m,m)] (3m)_i/(m)_i
    ≤ (2/3)^m 6^i.
Here the first factor follows from the product ratio over j=0,…,m−1, and the second from j<i≤m/2. The factorial bound proves that the sum of normalized low-i contributions is O((2/3)^m), uniformly in r≥3. High-i contribution again is o(1) from ε^−1 sum_(i>m/2)z_i→0. Since A_(r−1)≤1 and total weights sum to at most 1, the aggregate r≥3 last-term contribution is o(ε). Together these estimates yield 1−P_m=ε/4+3ε/4+o(ε)=ε(1+o(1)), proving the second assertion. □

These asymptotics use the fixed-m unconditional formulas of the main paper and independent of its ODE limit calculation. The 1/4 term is loss caused by selection among at least two unseen better candidates, the 3/4 term by early completion of a rank-two incumbent before the best's first arrival. No numerical evidence is required. The prior finite coefficients are credited to Garrod; whether the sharp iterated large-m limits appeared elsewhere remains unconfirmed.