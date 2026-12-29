# Exact stochastic distance comparison for the two-short-arm broom

**Status:** Internally audited theorem; 29 December 2026. No machine formalization or external expert acceptance, and priority remains provisional.

## Problem and prior literature

[Evan Drake, MathOverflow 519876](https://mathoverflow.net/questions/519876/does-the-path-minimize-the-collision-probability-of-the-survivor-under-random-le), 20 December 2026, proposed that the path strictly maximizes the survivor-distance upper tail among all equal-order trees under uniform random leaf deletion. However, [Xiao Yichen, Survivor collisions and short distances under uniform leaf deletion, aiXiv:2612.10207v1](https://aixiv.online/html/2612.10207v1), 24 December 2026, reports explicit and asymptotic balanced-spider counterexamples to the unrestricted conjecture, and cites a Lean development. We do not claim to resolve the original question, independently certify the entire preprint, or formalize our theorem in Lean. Our result establishes a contrasting, exact positive regime for brooms with two short arms.

The pruning model has earlier work by Métivier and Saheb (Probabilistic analysis of an election algorithm in a tree, CAAP 1994), Métivier, Saheb-Djahromi and Zemmari (Locally guided randomized elections in trees: The totally fair case, Information and Computation 198, 2005), and Marckert, Saheb-Djahromi and Zemmari ([Election algorithms with random delays in trees, arXiv:1507.04909](https://arxiv.org/abs/1507.04909)). The model and path binomial law are not claimed novel. Two primary-source searches on 29 December found no identical theorem for this broom family.

## Theorem
For every n≥4, let T_n have one degree-three vertex v0, two leaf neighbors a,b, and one path arm of length n−3 ending at v_{n−3}. Let X,Y independent uniform-leaf-removal survivors. Then for every integer 1≤k≤n−1,
Pr_{T_n}(d(X,Y)≥k) < Pr_{P_n}(|I−I'|≥k),
where I,I' independent Bin(n−1,1/2) (path label minus1). In particular T_n collision probability strictly exceeds path. This exact family of strongly unbalanced spiders contrasts recent balanced-spider counterexamples. No assertion for other spiders or general trees.

## Exact merged generating recurrence
Merge the two short leaves into position0, put v0 at position1 and v_i at position i+1. Let Z denote survivor's merged position, F_n(z)=E z^Z. By symmetry the short leaves each have mass F_n(0)/2. For n≥4 there are three leaves. First deletion removes a short leaf with probability2/3, leaving an (n−1)-vertex path with remaining short leaf at position0 and other positions unchanged. Its survivor law Bin(n−2,1/2) since each path deletion chooses left or right with probability1/2, independent choices until one remains. Otherwise delete long endpoint probability1/3, leaving T_{n−1} same coordinate convention; at n4→3, residual graph is path a−v0−b, whose merged law at positions0,1 both1/2. Hence with q(z)=(1+z)/2, F3=q,
F_n=(2/3)q^(n−2)+(1/3)F_{n−1}.
Iterate finite geometric terms:
F_n=(2/3) Σ_{a=2}^{n−2}3^{-(n−2−a)} q^a + 3^{-(n−3)} q.
Set m=n−1, ε=3^{−(n−3)}. Algebra (multiply by 3q−1, polynomial identity) gives
F_n=(2q^m+ε q(q−1))/(3q−1).
Denominator not zero on unit circle; identity extends through polynomial cancellation elsewhere. F_n(0)=2^{3−n}−ε/2≤2^{3−n}.
For independent merged Z,Z', distances equal |Z−Z'| except when one survivor is a, other b; actual distance 2 instead of0. This event probability 2(F_n(0)/2)^2=F_n(0)^2/2≤8⋅4^{−m}. Hence actual tail = merged tail plus this amount for k1,2, identical for k≥3. Actual collision = merged coefficient squared norm minus this amount.

## Smoothing identity and strict path comparison
Take independent Bernoulli B with success3/4, W=Z+B. Its pmf polynomial ((1+3z)/4)F_n=q^m+(ε/2)q(q−1)=q^m+δ(z²−1), δ=ε/8. Thus W law is path Bin(m,1/2) with δ mass moved from endpoint0 to2. Let p_j=binom(m,j)/2^m, zero outside0..m. For any 1≤k≤m, direct expansion of independent pair probabilities gives
Pr(|I−I'|≥k)−Pr(|W−W'|≥k)
=2δ[p_k+p_{k+1}−Pr(I≤2−k)]+2δ² 1_{k≤2}.
For k1 bracket p2−p0>0 as m≥3; k2 p2+p3−p0>0; k≥3 bracket p_k+p_{k+1}>0. Therefore path strictly exceeds smoothed W for all thresholds. No claim W is a survivor law of a distinct graph.

## Unimodality of merged law and smoothing tails
Write a0=n−2, f_j coefficients of F_n. From finite mixture, f_j=Σ_{a=1}^{a0} h_a binom(a,j), with h_a positive mixture weights times2^{−a}. For a≥3, h_{a−1}/h_a=2/3, while h1/h2=1. For any j≥1, the posterior distribution on a weighted h_a binom(a,j) gives deficiency D=a0−a with consecutive ratio ≤2/3: for a≥3 multiply ratio2/3 by (a−j)/a≤1; for a2→1 and j1 ratio1/2; otherwise zero past support. Thus tail probability Pr(D≥s+1)≤(2/3)Pr(D≥s), sum gives E D≤2. Identity f_{j+1}/f_j=E[a−j]/(j+1) implies sign of increment controlled by E[a]−2j−1. For j≥1, increase/nonnegative when a0−2j−1≥2, decrease/nonpositive when a0−2j−1≤0. At most one intervening integer j has value1 of that decreasing-by2 threshold, so any sign there still yields unimodality. j0 satisfies f1/f0=E[a]≥1 (support a≥1), and final drop to zero obvious. This also handles a0=2,3 small cases. Thus f unimodal, nonnegative finite sequence; no stronger logconcavity claim.

Let h(k)=Pr(Z−Z'=k)=Σ_j f_j f_{j+k}, symmetric. For k≥0, h(k) nonincreasing: layer-cake express each f as integral of indicators of its superlevel integer intervals. Any two such intervals nested; overlap of one with other shifted left by k is nonincreasing in k≥0 (small interval initially contained in large; as translate moves left only loss after possible plateau). Integrate this property. W−W' adds independent B−B' with mass3/16 each at ±1 and5/8 at0. For any k≥1, central mass of shifted difference by ±1 equals original central mass minus h(k−1)+h(k). Therefore
Pr(|W−W'|≥k)−Pr(|Z−Z'|≥k)=(3/8)[h(k−1)−h(k)]≥0.
Combining strict path>W and W≥merged proves theorem for every k≥3 (actual tail same). At k1,2 must overcome split penalty; next exact analytic bounds do so.

## k=1 collision bound for all n≥10
Parseval normalized angular measure dθ/(2π), z=e^{iθ}, q=(1+z)/2. Define U=2q^m/(3q−1), error E=ε q(q−1)/(3q−1), F=U+E. |3q−1|²=(10+6cosθ)/4 between1 and4, |q(q−1)|≤1/2, so |U|≤2, |E|≤ε/2. Therefore ∫|F|²≥∫|U|²−2ε. Main gain above path collision B_m=binom(2m,m)/4^m=∫|q|^{2m}:
4/|3q−1|²−1≥(4−|3q−1|²)/4=(3/4)sin²(θ/2).
Hence ∫|U|²−B_m≥(3/4)(B_m−B_{m+1})=3B_m/(8n), using B_{m+1}/B_m=(2m+1)/(2m+2) and m+1=n. B_m≥1/(2m+1) since central coefficient maximal among 2m+1 probabilities of Bin(2m,1/2). Split loss≤8 4^(−m)=2^(5−2n). Actual collision minus path collision ≥
3/[8n(2n−1)]−2·3^(−(n−3))−2^(5−2n).
At n10 positive (3/1520 > 2/2187+1/32768). Thereafter positive term ratio n(2n−1)/((n+1)(2n+1))>1/3, whereas each error ratio ≤1/3. Thus strict for n≥10. This comparison equivalently path tail strictly greater k1.

## k=2 analytic bound for n≥10
Use h1−h2 =∫ |F|² K(θ), K(θ)=cosθ−cos2θ=(1−cosθ)(1+2cosθ). Path autocorrelation g_j=binom(2m,m+j)/4^m, so integral |q|^{2m}K=g1−g2=3m B_m/[(m+1)(m+2)]≥1/[(m+2)(2m+1)] (3m/(m+1)≥1). Main multiplier |U|²/|q|^{2m}=4/|3q−1|²∈[1,4]; where K≥0, main not less than path integrand. Where K<0, cosθ<−1/2 ⇒ |q|²≤1/4, |K|≤2, extra negative contribution bounded by 3⋅2⋅4^(−m)=6⋅4^(−m) over normalized total measure≤1. Error difference ||F|²−|U|²|≤2ε+ε²/4, multiplied |K|≤2 gives loss ≤4ε+ε²/2. Therefore
h1−h2≥1/[(m+2)(2m+1)]−6⋅4^(−m)−4ε−ε²/2.
Path tail k2 strictly > W tail; W−merged gain (3/8)(h1−h2); actual split increase ≤8⋅4^(−m). So path−actual > (3/8)/[(n+1)(2n−1)]−(41/4)⋅4^(−m)−(3/2)ε−(3/16)ε². At n10 strictly positive (can cross-multiply exact fractions; LHS term3/1672≈.001794, errors <.000725). Positive term ratio (n+1)(2n−1)/((n+2)(2n+1))>1/3 for n≥10, all error ratios ≤1/3. Hence strict for n≥10. No floating point essential to comparison.

## Exact finite endpoint checks and broader validation
Using common denominator D_n=3^(n−3)2^(n−2) for merged f_n, numerator recurrence F3 numerator [1,1], D3=2; f_num(n,j)=2 f_num(n−1,j)+2⋅3^(n−4)binom(n−2,j), D_n=6D_{n−1}. Original broom vertex weights at common denom2D_n are [f0,f0,2f1,..,2f_(n−2)] (two short leaves then long arm). Distances between short leaves2, short-to-arm v_i=i+1, arm-to-arm index difference. Path numerator binom(m,j), denominator2^m. Enumerated ordered vertex-pair distance hist exactly BigInt, accumulated tails and cross-multiplied denominators. For n4..9, broom tail k1,k2 numerator /denB and path numerator /denP:
n4 B(384,96)/576, P(44,14)/64;
n5 B(14664,4968)/20736, P(186,74)/256;
n6 B(550632,227304)/746496, P(772,352)/1024;
n7 B(20449992,9574920)/26873856, P(3172,1588)/4096;
n8 B(754069512,385076232)/967458816, P(12952,6946)/16384;
n9 B(27667409160,15065885160)/34828517376, P(52666,29786)/65536.
All inequalities strict. Also exact BigInt recurrence checked every threshold k=1..n−1 for all n4..100, 4,947 comparisons, no violations. Finite corroboration beyond essential small cases. No numerical asymptotic extrapolation.

## Scope
This is unbounded exact stochastic-distance dominance for one natural near-path family, not arbitrary tree or fixed number of arms. Recent balanced-spider preprint reports a refutation of the general path conjecture, so this is a restricted opposite regime, potentially informative for smallest counterexamples. Could extend recurrence to multi-short-arm brooms, but not claimed here. No priority beyond provisional current-source/overlap screen, no external peer review.

## Verification receipt

Two independent internal referees reconstructed the exact generating recurrence, smoothing identity, unimodality via the posterior deficiency bound, nested-interval autocorrelation, and both Parseval estimates including the split cost. Referee 1 independently tracked exact rational subset-state deletion probabilities for orders 4–14 (99 vertex probabilities) and all 4,947 BigInt tail comparisons through order 100. Referee 2 used actual labelled leaf-state integer dynamic programming, confirming 102 threshold decisions through order 15 and 1,190 mask states. Both essential small-order checks and the exact positive base inequalities at order 10 passed. Root independently reran a JavaScript BigInt recurrence and compared 4,947 tail pairs, reproducing the listed endpoint numerators. `verify.py` is a portable standard-library reproduction of the same recurrence (Python not run for this particular published file; JS exact execution did run). The analytic proof is the unbounded result, with finite checks limited to the indicated ranges.

