# Strict density gaps disprove the historical 1/t conjecture for every t≥3 in greedy strict t-sumfree sequences

Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## Abstract

For every greedy strict t-sumfree sequence with t>=2 positive increasing seeds, the upper Banach density is at most 1/t. More strongly, for t>=4 every such sequence has upper Banach density at most 2/(2t+1), and for t=3 every such sequence has upper Banach density at most 3/10 (indeed 2/7 unless its first two seeds are 1 and 2). Thus the historical conjecture in van Berkel–Bosma arXiv:2609.16843v1, §2, that maximal density should be 1/t is false for each t>=3, even if "maximal" is interpreted as supremum over all choices of seeds and even for sequences lacking an ordinary density. The revised v2 has removed the general 1/t conjecture; our theorem settles the historical statement and strengthens the current qualitative density observations. The proof uses a forced initial block, exact intervals of restricted sums from this block, and overlapping translation cliques. No assumption of eventual periodicity is made; that major separate conjecture remains untouched. We do not determine the exact supremum for t>=3.

## 1. Source and version discipline

D. van Berkel and W. Bosma, On t-sumfree sequences, arXiv:2609.16843:
- v1, September 15, 2026, https://arxiv.org/html/2609.16843v1, §2 paragraph on sumfree sets and sequences. This version proposes 1/t as maximal density for the greedy strict sequences. In the text this is an informal conjecture, not one of the numbered periodicity conjectures. The paper's precise sequence definition in §1 requires exactly t positive, increasing starting values, and every subsequent value to be the smallest larger integer not expressible as the sum of t distinct previous values.
- latest v2, revised November 11, 2026, https://arxiv.org/html/2609.16843v2, §2. The paragraph now says that for t=2 natural densities appear bounded by 1/2 and that only a few observed t=3 examples have density greater than 1/5. It no longer proposes the arbitrary-parameter 1/t maximum. Therefore our negative answer is to the historical v1 conjecture, not to a statement still asserted in v2. We do not imply any accepted erratum or why the authors changed the paragraph.
- The same latest version still states its distinct main Conjecture 5 asserting eventual periodicity of every strict greedy 3-sumfree sequence and Conjecture 2 for t=2. Nothing in this proof settles those periodicity questions.

We use the exact strict (distinct summands) notion. For t>=2 write seeds a_1<...<a_t with all a_i positive integers, and S for the resulting set. A new integer greater than the last selected one is rejected precisely if it is a sum of t distinct previous members. Positivity ensures selected s>a_t cannot be a t-fold sum of distinct elements anywhere in S: each such summand would be strictly smaller than s and hence already selected when s was considered. Seed values themselves need not satisfy a global sumfree property, but our proof works on a tail excluding all fixed prefix summands, so imposes no unwarranted assumptions on seeds.

## 2. Main theorem

For any T⊆Z, write its upper Banach density as
  d^*(T)=limsup_{L→∞} sup_{x∈Z} |T∩[x+1,x+L]|/L,
where L is a positive integer. This upper bounds the ordinary natural density when it exists. 

Theorem. For the greedy strict t-sumfree sequence S with any t>=2:
1. d^*(S)<=1/t.
2. If a_1+...+a_{t−1} >= 2(t−1), then d^*(S)<=2/(2t+1).
3. For t=3 and first two seeds 1,2 (the only remaining t=3 case), d^*(S)<=3/10.
4. Consequently for all t>=4 the bound in part 2 applies, and for t=3 the uniform bound is 3/10. In particular the supremum of upper Banach densities over all seeds is strictly less than 1/t for EACH t>=3. This refutes the historical v1 conjecture, even its supremum interpretation. For t=2, the maximum 1/2 is indeed realized by the known S_{1,2e+1} (e>=1) of odd numbers after its initial gap, as in v1 Theorem9/v2 Theorem10. For t=2 and a_1>=2, part 2 additionally shows density <=2/5.

The theorem gives quantitative finite-interval estimates with constants depending on the fixed seeds and t; the limsup bounds are uniform over seeds. It makes no claim that 2/(2t+1) or 3/10 is optimal.

## 3. A forced prefix and its arithmetic difference intervals

Put
  g=a_t,
  A=sum_{i=1}^{t−1} a_i,
  b=a_{t−1},
  d_0=sum_{i=1}^{t−2} a_i=A−b,
  m=g+d_0.
The empty sum for t=2 is zero. Since the smallest possible sum of t distinct seed-or-later elements is the sum of the t smallest elements, g+A, every integer from g through g+A−1 is accepted (g is already selected). Indeed if some candidate in that range were the first rejected one, its putative t summands would need to be at least the t seeds in ordered size, and their sum at least g+A, contradiction. Thus the complete initial interval
  B=[g,g+A−1]∩Z
is in S and is disjoint from the first t−1 seed values. Set
  P={a_1,...,a_{t−1}} union B,
  D={sum of t−1 distinct members of P}.
A belongs to D. For every d in D the tail T={s∈S:s>g+A−1} has no two distinct members differing by d. In fact if x,x+d belong to T, choose t−1 distinct elements of P whose sum is d. Since x is strictly above all P-elements, these plus x are t distinct earlier members summing to x+d, contradicting acceptance. Therefore T∩(T+d)=∅ for all d∈D. Removing a finite prefix does not change upper Banach density.

Lemma. For each j=1,...,t−1,
  [j m, j m+A−j]∩Z ⊆ D.

Proof. Choose t−1−j smallest of the original t−1 seed values, and let C_j=sum_{i=1}^{t−1−j} a_i, with C_{t−1}=0. These are distinct and outside B. The sums of j distinct elements of B are precisely all integers in
  [jg+j(j−1)/2, jg+j(A−1)−j(j−1)/2].
For completeness, write the elements as g+i_1<...<g+i_j with 0<=i_1<...<i_j<=A−1; let y_l=i_l−(l−1). Then 0<=y_1<=...<=y_j<=A−j. Every total in [0,j(A−j)] occurs by choosing the y_l differing by at most 1 (quotient and remainder on dividing the total by j), so all intermediate sums occur. Here A>=t−1 ensures j<=A, as needed.

Adding C_j gives a full interval in D. We prove that this interval covers the stated range. Its lower endpoint is at most jm iff
  j d_0−C_j >= j(j−1)/2.
When j=1, C_1=d_0 and equality holds. For j>=2, necessarily t>=3. Since C_j<=d_0 and d_0=sum of t−2 positive distinct numbers>= (t−2)(t−1)/2 >= j/2 for 2<=j<=t−1, we obtain
  j d_0−C_j >= (j−1)d_0 >= j(j−1)/2.
For its upper endpoint, subtract jm:
  C_j+j(A−1)−j(j−1)/2−j d_0
   = C_j+j b−j−j(j−1)/2.
The j largest among the first t−1 seeds are distinct integers at most b, so their sum A−C_j <= j b−j(j−1)/2. Therefore the displayed upper margin is at least A−j. This proves the lemma for all indices, including t=2,j=1.

## 4. Finite-window translation packing and rigidity

Call a finite set F of integers a D-clique if every positive difference of two distinct elements of F is in D. For any x∈Z the sum over f∈F of indicators 1_T(x+f) is either 0 or 1, because T contains no such differences. In particular F_0={0,m,2m,...,(t−1)m} is a D-clique with t vertices by the lemma.

We work with actual finite intervals rather than any invariant mean. Let I=[x+1,x+L] with integer L>=1, and let K=|T∩I|. For a fixed integer shift f,
  ||T∩(I+f)|−K| <= |f|.
This holds because translating an interval by f removes and adds at most |f| endpoints, and the difference of counts is bounded by either number added or number removed. The estimate remains valid when |f|>L. Thus for any t-vertex D-clique F,
  0 <= sum_{z∈I} (1−sum_{f∈F}1_T(z+f))
      = L−sum_{f∈F}|T∩(I+f)|
      <= L−tK+sum_{f∈F}|f|.                         (1)
The lower bound for F_0 implies K <= L/t + O_seeds,t(1), proving main part1 uniformly in interval basepoint.

Now take any integer k with 1<=k<=A−(t−1). The lemma gives jm and jm+k in D for every j=1,...,t−1. Hence both
  F(k)={0,m,2m+k,3m+k,...,(t−1)m+k},
  F'(k)={0,m+k,2m+k,3m+k,...,(t−1)m+k}
are t-vertex D-cliques, where the list of vertices from 2m+k onward is empty when t=2. Distances to 0 are multiples jm or jm+k; differences between the common later vertices are multiples of m; differences from their exceptional second vertices are (j−1)m+k and (j−1)m. All nonzero differences thus belong to D by the lemma. Distinctness of vertices is immediate from m>0 and k>0. The two cliques share every vertex but m or m+k.

For fixed z, subtract their two 0/1 packing sums, or their two nonnegative 0/1 deficits; the absolute difference is exactly |1_T(z+m)−1_T(z+m+k)| and is at most the sum of the two deficits. Using (1) yields
  sum_{z∈I}|1_T(z+m)−1_T(z+m+k)|
    <= 2(L−tK)+sum_{f∈F(k)}|f|+sum_{f∈F'(k)}|f|.
Define H_I(k)=sum_{z∈I}|1_T(z)−1_T(z+k)|. The left side is H_{I+m}(k). Translating I by fixed m changes this sum of [0,1]-valued terms by at most m (or 2m, either suffices). Therefore, with constants depending only on seeds, t, k, not x or L,
  H_I(k) <= 2(L−tK)+O_seeds,t,k(1)                   (2)
for each allowed k. No sign ambiguity: although L−tK may be negative by a bounded amount for finite windows, the explicit deficit inequality (1) supplies the corresponding additive constant.

For any fixed positive shifts k_1,...,k_r, the pointwise triangle inequality and summation give
  H_I(k_1+...+k_r) <= sum_{i=1}^r H_{I+k_1+...+k_{i−1}}(k_i).
Replacing each shifted interval by I costs at most a constant (depends only on these fixed shifts). Thus if every k_i is allowed in (2), substitution gives
  H_I(k_1+...+k_r) <= 2r(L−tK)+O_seeds,t,k_i(1).     (3)

Since A∈D, T and T+A are disjoint, and H_I(A)=|T∩I|+|T∩(I+A)|>=2K−A. Hence whenever A is a sum of r positive allowed shifts,
  (2+2rt) K <= 2r L + O_seeds,t(1),
or
  K <= r/(rt+1) L+O_seeds,t(1).                     (4)
This estimate holds uniformly over all intervals, and implies the same bound on upper Banach density.

If A>=2(t−1), both k_1=t−1 and k_2=A−(t−1) belong to [1,A−(t−1)] and sum to A. Take r=2 in (4) to obtain 2/(2t+1). For t>=4, A>=t(t−1)/2>=2(t−1) automatically. For t=3 the remaining A<4 must be A=3 (a_1=1,a_2=2); in that case the allowed interval for k is [1,1], and A=1+1+1, so r=3 gives 3/(3·3+1)=3/10. For t=2 and a_1>=2 the generic r=2 case applies. If a_1=1, only part1 needed, and prior odd-seed sequences attain1/2.

All inequalities hold for the tail T and hence S, completing the proof of the theorem.

## 5. Discussion, limitations, and provenance

The argument proves a strict density gap for every t>=3 without resolving periodicity or existence of a natural density. Its bounds are uniform over all positive strictly increasing choices of given t seeds because the constants depending on seeds disappear in the density limit for each sequence. Thus no sequence, and no supremum over sequences, can achieve1/t: for t>=4 the difference is 1/[t(2t+1)], and for t3 the uniform difference is 1/3−3/10=1/30. This is stronger than merely showing that some sequence has smaller density than1/t. It does not quantify the optimal density below these bounds or imply that the revised authors still conjecture1/t. The strictness uses the forced initial block and restricted sums (distinct summands in a consecutive interval): it is NOT asserted for arbitrary t-sumfree subsets, where parity can yield counterexamples, nor for arbitrary longer starting prefixes.

Conventional prior screening December26, 2026: exact source 2609.16843 and author names in research repository returned no prior result (ID exact); ordinary searches on t-sumfree density 1/t van Berkel Bosma, source ID and "maximum density of t-sumfree sequences" returned v1 statement, v2 revised observations, the Emergent Mind listing of the v1 historical problem, and distinct density questions for unrestricted/non-greedy sumfree sets. No corresponding strict density-gap proof was located. Specialist archive access not available/authorized, so no negative WRS/AI Proof Watch claim; priority provisional. Exact source v1 and v2 checked separately. All proof ingredients are elementary, finite-window estimates, no empirical premise and no external contact. No formal verification or external peer review claimed. 

Primary citation: D. van Berkel, W. Bosma, On t-sumfree sequences, arXiv:2609.16843v1 (2026-09-15), §2; revised v2 (2026-11-11), §2, https://doi.org/10.48550/arXiv.2609.16843. The t=2 odd-seed construction in v1 Thm9/v2 Thm10 is credited. 

