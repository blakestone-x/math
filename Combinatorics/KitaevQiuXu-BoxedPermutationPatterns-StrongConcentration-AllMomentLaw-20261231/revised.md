# Strong concentration and all-moment laws for boxed permutation patterns

## Scope and result

Kitaev–Qiu–Xu, *Coincidences and Growth of Boxed Mesh Patterns*, arXiv:2609.13764v1, §6.2 (PDF pp.16–17), Proposition 6.4 and Remark 6.5, obtain an exact common first moment of boxed occurrences in uniform random permutations for every fixed pattern length. Remark 6.5 explicitly points out that the first-moment calculation does not establish concentration. We give quantitative concentration in every finite positive moment and an almost-sure law valid under arbitrary coupling of the random permutations.

Write B_τ(π) for the number of occurrences of the boxed pattern τ∈S_k, k≥2, in a permutation π: a set of k selected positions of relative order τ such that their axis-parallel bounding rectangle in the permutation plot contains no additional plot point. The coordinates are distinct, so using the closed rectangle or its interior plus selected boundary points changes no condition for additional points.

**Theorem.** For uniform π_n∈S_n, any fixed k≥2 and τ∈S_k, and every fixed 1≤p<∞,

    ||B_τ(π_n)−E B_τ(π_n)||_p ≤ C_(k,p) sqrt(n) [1+log n]^2.     (1)

Consequently, for every fixed real p>0,

    E | B_τ(π_n)/(n log n) − 1/(k−2)! |^p → 0,                 (2)

and under **any** coupling of the uniform π_n (in particular, no assumption of independence across n),

    B_τ(π_n)/(n log n) → 1/(k−2)! almost surely.                 (3)

All statements hold jointly for any fixed finite family of patterns, by a finite union bound and the individual moment bounds. For k=2 these give both the strong Bruhat up- and down-degree laws and their sum (with limits 1,1,2). This interpretation is classical, as in source Proposition 8.1 and Adin–Roichman, *On Degrees in the Hasse Diagram of the Strong Bruhat Order*, arXiv:math/0505020, who also computed the mean. No claim about avoidance probabilities or the Box(2143) growth conjecture is made.

## 1. The known mean and IID realization

Represent π_n by ranks of IID continuous uniform U_1,…,U_n on [0,1]. Almost surely all values are distinct; every selected subset's relative order and whether an additional plot point lies in its bounding rectangle depend only on the ranks. Thus we may count the same statistic directly in the plot (i,U_i), 1≤i≤n.

For reference we reproduce the source's mean calculation in our notation. For a selected set of k positions with endpoint difference d, the interval of d+1 input values has uniform relative order. The selected ranks among these d+1 values must be exactly a consecutive interval of length k in the order prescribed by τ, because any skipped rank between the extreme selected values would give an unselected point inside the bounding rectangle. There are d−k+2 such rank intervals, and (d+1−k)! arbitrary orders of the remaining entries. Hence the probability is (d−k+2)!/(d+1)!. There are (n−d) binom(d−1,k−2) such sets. For n≥k,

    E B_τ = 1/(k−2)! Σ_(d=k−1)^(n−1) [(n−d)(d−k+2)/(d(d+1))]
           = [(n+k−1)(H_n−H_(k−2))−2(n−k+2)]/(k−2)!,
    
where H_j=Σ_(a=1)^j 1/a and H_0=0. The last identity follows by splitting (d−k+2)/(d(d+1))=−(k−2)/d+(k−1)/(d+1) and summing. At fixed k this yields

    E B_τ = n log n/(k−2)! + O_k(n).                            (4)

We use (4) as an existing result, not a new mean theorem.

## 2. Local participation in empty rectangles

For a fixed configuration of distinct real values u=(u_1,…,u_n), and each index i, let C_ell(u,i) count all ell-element selected position sets containing i whose bounding rectangle contains no additional plot points. No prescribed relative order is imposed in C_ell. We prove for all fixed ell≥2 and p≥1 that

    ||C_ell(U,i)||_p ≤ C_(ell,p) (1+log n)^2                    (5)

uniformly in i, including i=1,n.

For any such boxed ell-set containing i and any other selected j, the rectangle with opposite corners (i,u_i),(j,u_j) is a subset of their entire bounding rectangle. Among plot points having indices strictly between i and j and values strictly between u_i and u_j, at most ell−2 are possible, because every such point must be one of the other ell−2 selected points. This necessary condition depends only on i,j and not on the other chosen positions.

Define R_i(u) to count all j≠i satisfying that same condition with ell−2. To bound R_i, scan positions from i outwards in four directions: j>i with u_j>u_i; j>i with u_j<u_i; j<i with u_j>u_i; j<i with u_j<u_i. In each position direction, process indices in increasing distance from i, and use the specified one-sided value subsequence. For values above u_i, a scanned arrival is eligible exactly when it is among the ell−1 smallest values seen so far in this value-side sequence (its current distance-ranked insertion rank from u_i is ≤ell−1). For values below u_i, reverse the value order; again it is eligible exactly when its insertion rank from u_i is ≤ell−1.

Condition on U_i=t∈(0,1) and on the entire vector recording whether U_j>t or U_j<t for all other indices. Within each of the four resulting deterministic subsequences, the values are independent uniform samples on their respective interval (t,1) or (0,t), and the order of observation is deterministic. For any IID continuous sample sequence of fixed length m, the insertion ranks at arrivals a=1,…,m are mutually independent uniforms on {1,…,a}. This follows directly from the bijection between permutations of m labels and insertion-rank vectors in the Cartesian product Π_(a=1)^m{1,…,a}; the uniform random global order gives every rank vector probability 1/m!=Π 1/a. Reversing value order has the same law. Thus, conditional on the side assignments, the number of eligible arrivals in each sequence is a sum of independent Bernoulli variables with parameters min(1,(ell−1)/a), 1≤a≤m. Empty sequences contribute zero. The sum of these parameters is at most (ell−1)(1+log n).

For clarity, independence between the four counts is not needed. For any integer b≥1, a sum Y of independent Bernoulli variables with mean μ satisfies E[(Y)_j]≤μ^j for its falling factorial moments, because each ordered j-tuple of distinct indices contributes a product of success probabilities. The expansion Y^b=Σ_(j=0)^b S(b,j)(Y)_j with nonnegative Stirling coefficients implies E Y^b≤C_b(1+μ)^b. Every real a≥1 follows by taking b=ceil(a) and applying moment monotonicity. Conditional on t and the membership assignments, each of the four counts therefore has L^a norm ≤C_(ell,a)(1+log n); averaging preserves this bound, and Minkowski gives

    ||R_i(U)||_a ≤ C_(ell,a)(1+log n).                        (6)

Every C_ell set has its two positional endpoints in the set consisting of i and these R_i possibilities. Thus there are at most (1+R_i)^2 candidate pairs of positional endpoints. For each such pair (a,b), the selected ranks within the full positional interval [a,b] form a consecutive rank window of length ell containing the rank of U_i in that interval, since the bounding rectangle is empty of other plot points. There are at most ell possible windows containing a given rank; each determines the selected positions uniquely. Consequently C_ell(U,i)≤ell(1+R_i)^2, and (6) with exponent 2p proves (5). This improves the direct binomial bound in its logarithmic exponent and gives a common exponent for every fixed ell.

## 3. Single-coordinate resampling, including blockers

For each i form an independent replacement U_i' with the same distribution, and let U^(i) be the vector obtained from U by replacing only the i-th coordinate. Both configurations have distinct values almost surely. Write F(u)=B_τ(u) for the count in the rank plot, and for a k-subset J write its boxed occurrence indicator. To count the difference, distinguish J containing i from J not containing i.

If J contains i and its indicator changes, it is a boxed τ-occurrence in exactly one configuration; charge it to C_k(u,i) or C_k(u^(i),i), according to that configuration. These charges are one per J.

If J does not contain i, the selected point positions and values do not change. Its relative order and bounding rectangle are identical in the two configurations. If the indicator changes, J has order τ, is an empty rectangle in one configuration, and its only obstruction in the other is the plot point at index i. That point is strictly inside the rectangle, since distinct coordinates rule out a boundary point sharing the minimal/maximal position or value. In the obstructed configuration J∪{i} is an empty boxed set of size k+1 with exactly the same bounding rectangle, and contains i. The charge to C_(k+1) of the obstructed configuration is injective: removing i from the charged set recovers J. It need not have any prescribed order; this is why C_ell counts all orders. There cannot be another obstructing point, since that point would already have obstructed the original configuration's box.

Therefore deterministic pointwise counting yields

    |F(u)−F(u^(i))|
      ≤ C_k(u,i)+C_k(u^(i),i)+C_(k+1)(u,i)+C_(k+1)(u^(i),i). (7)

The two configurations have the same IID law; no independence between their statistics is needed. Combining (5) and Minkowski,

    ||F(U)−F(U^(i))||_p ≤ C_(k,p)(1+log n)^2,                 (8)

uniformly in i for every p≥1.

## 4. Martingale moment inequality and convergence

Let F_i=σ(U_1,…,U_i) and D_i=E[F(U)|F_i]−E[F(U)|F_(i−1)]. On a probability space also carrying the independent replacement, conditional on F_i the variables (U_i',U_(i+1),…,U_n) remain independent uniforms. Conditional on F_(i−1), replacing U_i by U_i' changes no joint law of these unexposed coordinates. Hence

    D_i=E[F(U)−F(U^(i)) | F_i].

Conditional Jensen and (8) imply ||D_i||_p≤C_(k,p)(1+log n)^2. The sum of these real martingale differences is F(U)−E F(U).

For p≥2, the classical discrete martingale square-function inequality (Burkholder–Davis–Gundy) applied to the finite real martingale of these differences gives

    ||Σ_i D_i||_p ≤ C_p ||(Σ_i D_i²)^(1/2)||_p
                 = C_p ||Σ_i D_i²||_(p/2)^(1/2)
                 ≤ C_p (Σ_i ||D_i||_p²)^(1/2).

The last inequality is Minkowski in L^(p/2), valid for p≥2; the p=2 case is exact martingale orthogonality. This standard square-function theorem does not require independence of the increments. Thus ||F−EF||_p≤C_(k,p) sqrt(n)(1+log n)^2. For 1≤p<2 use monotonicity of L^p norms from p=2. This proves (1).

For any fixed p≥1, combine (1) and (4):

    || B_τ/(n log n) − 1/(k−2)! ||_p
      ≤ C_(k,p) [log n/sqrt(n) + 1/log n] →0.

The case 0<p<1 follows from Jensen applied to the first moment of the absolute difference, proving (2). To prove (3) take any fixed p>2 in (1); for each ε>0 and n≥2, Markov's inequality gives

    Pr(|B_τ−E B_τ|>ε n log n)
      ≤ C_(k,p,ε) n^(−p/2) (1+log n)^p.

The right side is summable in n because p/2>1. This uses only the marginal law of each π_n; regardless of coupling, the first Borel–Cantelli lemma and a countable sequence ε→0 yield (B_τ−E B_τ)/(n log n)→0 almost surely. The deterministic mean limit then implies (3). For fixed finite families of patterns, intersection of their probability-one events proves joint convergence; a finite sum of L^p errors supplies joint moment convergence and finite union bounds supply probability tails.

## 5. Prior results and exact scope

Kitaev–Qiu–Xu arXiv:2609.13764v1 Proposition 6.4 gives the exact expectation (4), with Remark 6.5 distinguishing this from concentration. Adin–Roichman arXiv:math/0505020v2 compute the strong Bruhat means and extrema; source Proposition 8.1 identifies Box(12) with the strong Bruhat up-degree. He, WRS-P000083-v1 (30 Nov 2026), https://worldresearchstate.com/research/papers/WRS-P000083/v/1/text.txt, treats exact finite distribution recursions for boxed 12, boxed 123 and joint patterns whose maximum is last, plus fixed-small-degree eventual polynomials; it does not state the concentration or LLN estimates here. The raw WRS14,045 record search identifies that exact antecedent only; AIRR5,021 titles/queries give no boxed-pattern match. The live own source ID search finds the unrelated Elizalde ordered two-block vincular EGF manuscript citing this source, not a boxed concentration theorem. Historical and current searches on boxed mesh concentration and Bruhat degree variance, including aiXiv, Hexagon, Dualverse and WRS, found no explicit matching all-pattern LLN with quantitative moment and arbitrary-coupling almost-sure control. Independent current/source and cold audits requested. The insertion-rank law, Bernoulli moment argument and martingale square-function inequality are classical tools, not claimed new.

The claim is the concentration result for every fixed pattern length k≥2, with explicit uniform-in-n moment bounds and a strong law under arbitrary coupling. We do not assert a sharp variance scale, a central limit theorem, concentration uniform in growing k, a full finite distribution formula, or avoidance asymptotics. In particular no resolution is claimed of source Conjectures 7.4–7.5 on Box(2143).
