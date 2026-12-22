# Full ordinary and suppressed-actor Boyer comparison for all split graphs

**Theorem.** Every finite simple split graph (vertex set partitioned into a clique A and an independent set B) satisfies the ordinary Boyer path-extremal zero-forcing coefficient conjecture. Moreover every arbitrary-one-actor-suppressed comparison is bounded by the endpoint-suppressed path of the same order. This is a complete class theorem, beyond threshold graphs, not the unrestricted conjecture or all chordal graphs.

Prior sources: [Boyer et al. Conjecture 2](https://arxiv.org/abs/1801.08910); [Menon–Singh, Lemma 3.8 and threshold case](https://arxiv.org/abs/2405.01423); [German's distance-hereditary/split-decomposition theorem](https://arxiv.org/abs/2605.10836v2); repo [rooted arbitrary-actor low-degree contractions 4370](https://github.com/blakestone-x/math/blob/dd025ca99bf15c03b04866d2bf2ce79759549f1e/Zero-Forcing/all-line-graphs-4370/rooted.md), whose rooted contraction and leaf recurrences do not require the line-graph hypothesis. Targeted primary-source search on 22 December 2026 located Menon–Singh's threshold-graph result and German's split-decomposition reduction, neither of which is the full split-graph result (a split graph is a clique plus an independent set). No matching all-split theorem was found; novelty remains subject to broader review. No external-review claim.

## 1. A robust-failure count for split graphs

Write m=|A|, b=|B|, n=m+b. Suppose all eligible actors have degree at least three, and in the suppressed setting allow the specified root to have smaller degree if it lies in B. First prove the stronger endpoint-suppressed failed-seed target binom(n−k,k), even with no suppression in the actual graph when all its degrees are at least three.

Ranks k≤2 admit no first force, and ranks 2k>n have zero target. At k=floor(n/2), take a maximum cut, its larger shore blue. Each eligible actor has at least two white neighbors by maximality of the cut; one obtains a proper stalled set of size≥ceil(n/2), all its k-subsets fail, and this exactly meets the benchmark. Thus assume 3≤k and n≥2k+2. If b≥n−k, all k-subsets of B stall and suffice. If m≥n−k, every clique k-set leaves ≥2 white clique vertices and suffices. Otherwise both m,b≥k+1, hence m,b≥4.

Fix a uniformly random j-subset of A, 0≤j≤min(k,m−2). The chosen clique vertices already have≥2 white clique neighbors. A chosen B vertex will also have two white neighbors if at least two of any fixed three of its distinct A-neighbors are white. For each eligible B vertex the probability that this fails (at least two selected among its fixed triple) is
p_j=[binom(j,2)(m−j)+binom(j,3)]/binom(m,3)
 = j(j−1)(3m−2j−2)/[m(m−1)(m−2)].
A suppressed B root requires no white witnesses and can always be treated as eligible for selection. Set g_j=1−p_j. The expected number of admissible B vertices is at least b g_j. Given the clique subset, every (k−j)-subset of admissible B produces a proper stalled seed (every eligible blue vertex has two distinct white neighbors). The generalized binomial B_l(x)=(x)_l/l! for x≥l−1 and zero below is nonnegative, increasing and convex on nonnegative x (on the product interval this follows by differentiating products of nonnegative affine factors, and the zero extension is convex; l=0 gives 1). Thus Jensen and disjointness across j give the rigorous lower bound
F_k ≥ Σ_{j=0}^{min(k,m−2)} binom(m,j) B_{k−j}(b g_j).       (1)
For integer-only finite tests we may lower B by binom(floor(bg_j),k−j).

The useful exact identity, writing t=j/m, is
g_j = (1−t)+c_m t(1−t)(1−2t),    c_m=m²/[(m−1)(m−2)].
In particular g_j≥1−j/m for j≤m/2. Also with g(t)=(1−t)²(1+2t)=1−3t²+2t³, g_j≥g(j/m) for j≤m/2, since c_m≥1.

## 2. The case b≥m: a real-star coefficient inequality

We prove for any real α≥1 and integers 1≤k≤m the model inequality
Σ_{j=0}^k binom(m,j) B_{k−j}(α(m−j)) ≥ B_k((α+1)m−k+1).       (2)
All arguments of the binomials on the left are ≥their lower indices (except j=k=m, with index zero), so they are ordinary falling factorial polynomials here. Put α=1+u, u≥0, A_i=m−i for i=0,...,k−1, and B0=m−k. We prove coefficientwise in u, hence at all such α. For u^s set λ=k−s. Multiply that coefficient by k!/m^s. On the left it becomes
Σ_{j=0}^λ binom(k,j)(m)_j (1−j/m)^s e_{λ−j}(A_j,...,A_{k−1}),
where e_t is the elementary symmetric polynomial, derived by choosing s factors u(m−j) in the falling-factor product. Use 0^0=1 in the lone j=m,k=m,s=0 case. On the right it becomes
e_λ(A_0+B0+1,...,A_{k−1}+B0+1)
 = Σ_{j=0}^λ (B0+1)^j binom(k−λ+j,j)e_{λ−j}(A_0,...,A_{k−1}).
Indeed select λ−j A factors and then j constant factors among the remaining positions.

For fixed j let p=λ−j=k−s−j. Write
R=[e_p(A_j,...)/binom(k−j,p)]/[e_p(A_0,...)/binom(k,p)].
We prove (m)_j (1−j/m)^s R≥(B0+1)^j. Together with binom(k,j)binom(k−j,p)=binom(k,p)binom(k−p,j), this gives the desired termwise comparison.

Choose a random p-subset of {0,...,k−1} weighted by the product of its A_i's. Its complement C has size s+j and weights w_i=1/A_i, multiplicatively. The ratio R is the probability that C contains 0,...,j−1 divided by that probability in a uniform complement of size s+j. Condition sequentially on the first i elements having been selected, i=0,...,j−1. The remaining sample size is T=s+j−i and universe N=k−i. For multiplicative weights, inclusion probability of a specified i is w_i e_(T−1)(w_rest)/e_T(all remaining). By counting each T-subset T times,
e_T(w_rest)≤[(N−T)/T] w_max e_(T−1)(w_rest), with w_max=1/(B0+1).
This is also valid at T=N, when e_T(w_rest)=0. Compare inclusion probability to uniform T/N, obtaining ratio at least
r_i ≥ N(B0+1)/[T(B0+1)+(N−T)(m−i)].
Multiplying by (m−i) recasts this as
(m−i) r_i ≥ (B0+1)/(1−λ_i),   λ_i=T(k−i−1)/[(k−i)(m−i)].
As T≤k−i and T=s+j−i≥s+1, we have λ_i≥(T−1)/(m−i)≥s/(m−i). Therefore
(m)_j R≥(B0+1)^j Π_{i=0}^{j−1}(1−s/(m−i))^(−1)
=(B0+1)^j [(m)_s/(m−j)_s].
Since (m−j)_s/(m)_s=Π_{h=0}^{s−1}(1−j/(m−h))≤(1−j/m)^s, this gives the claimed inequality. All denominators are positive when s+j≤k≤m except the trivial s=0 empty product case, already covered. The j=0 case has R=1. This proves (2).

## 3. Pair compensation: g_j improves the real-star model for b≥m

Take α=b/m≥1 in (2) and suppose the hard domain m,b≥k+1. We show the sum in (1) with j running all the way to k is at least the model LHS in (2). Low indices j≤m/2 have termwise improvement. Pair each high index j>m/2 with l=k−j<m/2; these pairs are disjoint. Set t=j/m,t'=l/m. If l=0, both relevant perturbations are zero, so assume l≥1. We have t'>0 and t+t'=k/m<1.

The baseline high term T_H=binom(m,j)B_l(M_H) uses M_H=b(1−t); the baseline low term T_L=binom(m,l)B_j(M_L), M_L=b(1−t'). They satisfy T_L≥T_H. At α=1 the two terms are equal by the binomial product identity. For general α≥1,
T_L/T_H = [ (α(m−l))_j/(m−l)_j ] / [ (α(m−j))_l/(m−j)_l ].
A factor in the numerator is α+(α−1)i/(m−l−i), i=0,...,j−1. Match denominator index i=0,...,l−1 to numerator index i+j−l; denominators m−l−(i+j−l)=m−j−i agree and numerators weakly increase. The j−l extra factors are ≥1, proving the comparison.

The actual high term uses available size M_H−Δ_H and the low term M_L+Δ_L, where Δ_H=b c_m t(1−t)(2t−1) and Δ_L=b c_m t'(1−t')(1−2t'). The high term's loss is at most T_H Σ_{i=0}^{l−1} Δ_H/(M_H−i). Indeed if every factor 1−Δ_H/(M_H−i) is nonnegative, use 1−Π(1−x_i)≤Σ x_i with x_i∈[0,1]. Otherwise the real-binomial zero extension counts zero and the sum already exceeds one. The low term's gain is at least T_L Σ_{i=0}^{j−1} Δ_L/(M_L−i) by multiplying (1+x_i)≥1+Σ x_i.

These sums compare in the good direction. Since t'≤1−t, we have 1−2t'≥2t−1 and t(1−t)≥t'(1−t') (the latter follows because x(1−x) increases on [0,1/2]). Thus j/(M_L)≥l/(M_H), with both ratios strictly below one because k<m and b≥m. The normalized average of (1−i/M_L)^(-1) over i=0,...,j−1 is at least that of (1−i/M_H)^(-1) over i=0,...,l−1. Here is a rigorous elementary grid fact: for an increasing convex smooth function F on [0,1], the averages (1/N)Σ_{i=0}^{N−1}F(i/N) increase with integer N. Write F as a constant, a nonnegative multiple of x, plus an integral with nonnegative weight of hinges (x−t)_+ (integrate F'' twice). For a hinge put c=1−t. Its grid average is max over integer r≥0 of rc/N−r(r+1)/(2N²), with optimal r≤cN≤r+1, as seen by taking consecutive differences. For real N within each such branch this expression has derivative r[(r+1)−cN]/N³≥0, and branches agree at the boundaries. Thus the hinge average is nondecreasing; the linear and constant cases are immediate. Apply the lemma to F(x)=1/(1−λx), λ=l/M_H, and then increase λ to j/M_L. This gives the stated average comparison.

Finally the multiplicative constants in the gain/loss sums are c_m t'(1−2t') and c_m t(2t−1), respectively, because Δ_L/M_L and Δ_H/M_H simplify to those values. Since j t'=l t and 1−2t'≥2t−1, the low normalized weighted sum is at least the high sum. Combined with T_L≥T_H, the low term's gain dominates the high term's loss. This proves the pair compensation.

Summing and applying (2) gives count ≥binom(n−k+1,k). If m≥k+2 every j≤k is valid in (1), so this even exceeds the target. If m=k+1, the single invalid j=k=m−1 term (all selected clique vertices but one) is discarded; its size is binom(m,k)=m, since no B vertices are selected. The surplus binom(n−k+1,k)−binom(n−k,k)=binom(n−k,k−1)=binom(b+1,m−2)≥m for b≥m and m≥4. Thus the target remains achieved.

## 4. The case b≤m: exact Vandermonde and compact high-rank guard

When k≤m/2, all selected clique sizes j≤k have g_j≥1−j/m≥1−j/b (b≤m), so the count in (1) is at least
Σ_{j=0}^k binom(m−k+j,j) binom(b−j,k−j)=binom(n−k+1,k).
The equality is the convolution of (1−z)^(−(m−k+1)) and (1−z)^(−(b−k+1)), since m,b≥k+1; compare each binomial with those in (1). Here j≤m−2 automatically. Thus only b≤m and k>m/2 remain, so r=k/n>1/4 and m≥n/2, b>k. We give an analytic proof for n≥500 and an exact bounded integer check below.

Define h(t)=−t ln t−(1−t)ln(1−t), with continuous endpoints, and H(x,y)=x h(y/x). The standard binomial entropy lower and upper bounds are exp(H(x,y))/(x+1)≤binom(x,y)≤exp(H(x,y)) for integer 0≤y≤x (by the binomial distribution at parameter y/x; its mode is y, verified by consecutive ratios). First assume 1/4≤r≤9/20. Choose j=floor(r m), l=k−j. By monotonicity g_j≥g(j/m)≥g(r), so pick e=floor(b g(r)), a valid integer lower bound on eligible B. The leading entropy
m h(r)+b g(r) h(r/g(r))
is at least H(n−k,k)+m E(r), since g(r)≥1−r and H(x,r) increases in x, and
E(r)=h(r)−(1−r)h(r/(1−r))=(1−2r)ln(1−2r)−2(1−r)ln(1−r).
Using E'(r)=2 ln((1−r)/(1−2r))≥2r+3r² by the positive logarithm series, E(r)≥r²+r³≥5/64. Thus the entropy gap ≥5n/128.

Rounding loses at most 6. Indeed m≥n/2≥250 gives j/m≥1/5 and ≤9/20, so |h'|≤ln4<2 and m h(j/m)≥m h(r)−2. On the rectangle x∈[bg(r)−1,bg(r)], y∈[rb,rb+1], the ratio y/x lies between 1/4 and 5/6 because b>k≥n/4≥125, g(r)≥g(9/20)=2299/4000, and 6((9/20)b+1)≤5((2299/4000)b−1) at these b. Hence |∂H/∂x|=ln(x/(x−y))≤ln6<2 and |∂H/∂y|=|ln((x−y)/y)|≤ln5<2. The rounding from (bg(r),rb) to (e,l) loses at most 4. In particular e≥l, and j is valid (m−2≥j). Thus the single term in (1), using integer e, is at least exp(H(n−k,k)+5n/128−6)/(n+1)², exceeding the target. Indeed at n=500, 5n/128>6+2 ln(n+1), using ln501<9 ln2<6.3; the gap increases since 5/128>2/(n+1) for n≥500.

For 9/20≤r≤1/2 choose j=floor(9m/20). Put q=9/20. The eligible B count lower bound e=floor(b g(q)) is enough for l=k−j:
e−l≥(299/4000)b−(1/20)m−2≥(491/80000)n−2>0,
since b≥9n/20 and m≤11n/20. We need only binom(m,j) itself. The leading entropy m h(q)≥(n/2) h(q)≥(297/899)n (apply −ln x≥2(1−x)/(1+x) to x=q and 1−q, yielding h(q)≥594/899). The path entropy is ≤(11/20)h(9/11)≤(31/100)n per n, since h decreases beyond 1/2, −ln(9/11)≤2/9, and ln(11/2)<3ln2<2.1. Precisely H(n−k,k)≤31n/100. Rounding j loses at most 2 as above, and the coefficient denominator m+1≤n+1. Hence the single clique-binomial exceeds the target, because (297/899−31/100)n>2+ln(n+1) at n=500 (ln501<6.3), and the gap grows.

For n≤500, the finite exact checker scans every b≤m, 3≤k≤b−1, k>m/2, and the hard domain m,b≥k+1. Use j=floor(km/n) if 20k<9n, otherwise j=floor(9m/20). Compute e=floor(bg_j) via the displayed integer quotient defining p_j. Every one of 862,846 profiles passes the single term binom(m,j)binom(e,k−j)≥binom(n−k,k), with exact BigInt arithmetic. Thus (1) proves the stronger failure comparison for all eligible-minimum-three split graphs.

## 5. Complete induction for all split graphs

Both ordinary and arbitrary-one-actor-suppressed comparisons now follow by induction on n in the split class, using the same leaf and eligible-degree-two contraction recurrences as [4370](https://github.com/blakestone-x/math/blob/dd025ca99bf15c03b04866d2bf2ce79759549f1e/Zero-Forcing/all-line-graphs-4370/rooted.md) (these recurrences were proved for arbitrary simple graphs, with central reduced vertex different from suppressed root). Small orders direct, disconnected comparisons by product/path concatenation as there. Vertex deletions preserve split graphs. Both degree-two contractions preserve split graphs: if v lies in independent side B, its two neighbors lie in clique A and a contraction replacing v and one or both neighbors by a single clique vertex keeps the remaining B independent. If v lies in A, choose the contracted neighbor in A when present. Any other neighbor in B is merged into the clique representative if included in the triple contraction. The remaining clique stays a clique and remaining independent vertices stay independent. If both neighbors are in B then A consists of v alone and the same representation works after merging. Thus smaller induced/deleted/contracted graphs stay in the class. The suppressed root maps to its image when one of the contracted vertices. Leaf-root and leaf-exterior-root cases are the exact or injected recurrences of that proof; all targets add by Pascal.

A connected minimal ordinary counterexample would therefore have minimum degree at least three; Section 1–4 already excludes it. A connected minimal rooted counterexample has every eligible actor of degree at least three; root degree zero/one already treated by connectedness or leaf reduction, and if the root alone has degree two, it may lie in independent B, allowed in our robust count. If it lies in A then m≤3 because its clique degree is m−1. With m≤2 no eligible B vertex could have degree at least three; with m=3 every eligible B vertex is adjacent to all three clique vertices, forcing the root's degree above two unless B is empty. The remaining complete graph cases are direct (and with n≥3 all other degree-two vertices would be eligible). Thus the only residual rooted exception is already covered. This completes both full split-graph comparisons.

The separate checker has no graph enumeration. Its exact finite arithmetic is solely used in the b≤m high-rank small-order region; the full b≥m comparison is analytic. Independent cold audits passed the general real-star comparison, paired compensation, entropy margins, and rooted contraction reductions. Three independent exact replays of [the finite guard](check.cjs) passed all 862,846 profiles, with minimum margin 10. Run `node check.cjs` to reproduce. No external referee endorsement.