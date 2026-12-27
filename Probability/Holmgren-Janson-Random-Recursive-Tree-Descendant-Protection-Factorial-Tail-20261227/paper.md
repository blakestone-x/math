# Random recursive trees: factorial protection tail, fringe-path domination, exact Poisson critical maximum and two-point concentration

Candidate mathematical companion, 27 December 2026. Separate model from the fixed branching m-ary search-tree exponential-tail proof; no public release or first-priority assertion. Independent audits required.

## 1. Source and statements

C. Holmgren and S. Janson, Fringe trees, Crump–Mode–Jagers branching processes and m-ary search trees, Probability Surveys 14 (2017), 53–154, arXiv:1601.03691, https://arxiv.org/pdf/1601.03691, §10.2 physical PDF p60 (printed p61), Eqs (10.33)–(10.35), derives the exact recursion for the random recursive tree (RRT) cumulative rank probability at independently exponential age, reports closed forms for small k and notes larger closed forms unavailable. The stated m-ary exponential-tail conjecture in §10.1 concerns a different model. The theorem below is a quantitative extension of the exact RRT recurrence, NOT another resolution of that m-ary conjecture, and not a claim to give exact closed forms for all fixed k.

The random recursive tree T_n starts with vertex 1 and at each integer i≥2 attaches new vertex i to a uniformly random existing vertex. Rank/protection number R(v) is minimum downward graph distance from v to any descendant leaf. Write M_n=max_v R(v), Z_{n,k}=#{v:R(v)≥k}, and P_k the cumulative rank probability in the limiting uniform-vertex fringe distribution.

**Theorem.** As k→∞,
\[
P_k=\frac{1}{(k+2)!}\left(1+\frac{2}{k+3}+O(k^{-2})\right).
\]
The first term is precisely the contribution of fringe trees that are rooted paths of size k+1. For any integer sequence k=k_n→∞, put λ_n=n/(k+2)!. Then

(i) if λ_n remains bounded, d_TV(L(Z_{n,k}),Poisson(λ_n))→0;

(ii) for every such sequence, even with unbounded λ_n,
[
P(M_n<k)=e^{-n/(k+2)!}+o(1).
]

In particular M_n/(log n/log log n)→1 in probability, and M_n is concentrated with probability tending to one on an explicitly specified pair of consecutive integers. This is an exact factorial lattice crossover, not a claim that there is a continuously rescaled Gumbel limit.

The standard Poisson approximation for counts of a specified growing fringe-tree class is prior due to Holmgren–Janson, Limit laws for functions of fringe trees for binary search trees and recursive trees, EJP20 (2015), arXiv1406.6883, direct https://arxiv.org/pdf/1406.6883, Theorem1.9. We apply it to paths; the new ingredient is a uniform analytic large-rank estimate showing that all the other fringe shapes contribute negligibly in the critical window. Exact root-rank distribution for recursive trees was studied by Gołębiewski–Klimczak, ANALCO2019 pp45–53 DOI10.1137/1.9781611975505.5 (direct publisher abstract available, full paper access not independently obtained; do not claim novel exact root generating recursion or fixed-k distribution).

## 2. Exact recursion in factorial variables

In the Yule embedding each existing vertex gives birth independently at rate 1. At deterministic time t the tree size N(t) has the geometric distribution with parameter e^{-t}; conditional on size n the tree is exactly an RRT. The holding times at each total size j and the uniformly chosen parent are independent, so this conditional distribution is valid and unaffected by the event N(t)=n.

Let p_k(t)=P(root of the Yule tree at time t has rank≥k), where p_0≡1. Source Eq(10.35) follows from marking children independently by whether their subtrees at remaining age t−s are (k−1)-protected: there must be no failing child and at least one child. Thus for k≥1,

p_k(t)=e^{-t}(exp(∫_0^t p_{k−1}(s)ds)−1).

Set x=1−e^{-t}∈[0,1), f_k(x)=p_k(t)/(1−x). The substitution dx=(1−x)dt gives

(1) f_0(x)=1/(1−x),  f_{k+1}(x)=exp(∫_0^x f_k(u)du)−1.

Writing p_{k,j}=P(root of RRT with j vertices has rank≥k), the geometric Yule-size law also gives

(2) f_k(x)=Σ_{j≥1} p_{k,j} x^{j−1}.

All coefficients are nonnegative; p_{k,j}=0 if j≤k, and at j=k+1 exactly the path has this rank. Its probability is 1/k!, since at every addition the new vertex must choose the unique current leaf (product of reciprocal choices 1,1/2,...,1/k). Equivalently the leading coefficient x^k/k! follows directly inductively from (1). Rank events nested imply pointwise f_{k+1}≤f_k on [0,1). The limiting fringe formula (HJ Eq10.34) at independent Exp(1) age yields

(3) P_k=∫_0^∞ e^{-t}p_k(t)dt=∫_0^1 (1−x)f_k(x)dx.

The change of variable matters: for a uniform-vertex fringe, the coefficient 1/[j(j+1)] weights root probability, not an unweighted root law in a large tree.

## 3. Uniform large-k analytic estimate

Write Lf(x)=∫_0^x f(u)du. We prove the stronger uniform expansion

(4) f_k(x)= x^k/k! + 2 x^{k+1}/(k+1)! + O[x^{k+2}/(k+2)!],
uniformly 0≤x≤1 for sufficiently large k, with absolute constant in O.

First, there is an index at which the functions are bounded all the way to 1. Indeed (1) gives

f_1=x/(1−x),  f_2=e^{-x}/(1−x)−1.

As x↑1, f_2(x)=e^{-1}/(1−x)+O(1), and f_3(x)=exp(L f_2(x))−1 =O((1−x)^−e^{-1}). The latter is integrable since e^{-1}<1. Hence f_4(1)=exp(∫_0^1 f_3)−1<∞. Set B_k=f_k(1) for k≥4; the nonnegative coefficients imply f_k(x)≤B_k x^k and, by nesting, B_k≤B_4. Therefore

B_{k+1}≤exp(B_k/(k+1))−1 ≤ C B_k/(k+1)

for absolute finite C=e^{B_4}, by (1) and e^u−1≤u e^u. Iteration implies factorial decay of B_k (possibly with a preliminary exponential factor C^k), and in particular Σ_{k≥4} B_k/(k+1)<∞. One could also use monotonicity and eventually B_k≤2 B_{k−1}/k.

Define A_k=sup_{0<x≤1} k! f_k(x)/x^k. It is finite because nonnegative coefficients actually show the ratio is increasing in x and A_k=k!B_k, but we still use the sharper recurrence below. From L f_k(x)≤A_k x^{k+1}/(k+1)! and L f_k(x)≤B_k/(k+1),

A_{k+1}≤ A_k exp(B_k/(k+1)).

The convergent sum just proved gives A_k≤A uniformly k≥4. In particular f_k(x)≤A x^k/k!, and each individual finite-tree coefficient p_{k,j}≤B_k≤A/k! uniformly in j (from (2)).

For the second-order expansion, define r_j=f_j−L f_{j−1}=exp(L f_{j−1})−1−L f_{j−1} for j≥5. The preceding estimates and e^u−1−u≤(1/2)u² e^u imply

0≤r_j(x)≤C' x^{2j}/(j!)².

By repeated integration,

f_k=L^{k−4} f_4 + Σ_{j=5}^k L^{k−j} r_j.

The second coefficient of every f_k with k≥2 agrees under linear integration: f_1=x+x²+..., and the nonlinear correction begins at degree 2k (for the construction of f_k), which is strictly greater than k+1 for k≥2. Hence f_4=x^4/4!+2x^5/5!+O(x^6), with nonnegative remainder bounded by C_4 x^6 on [0,1] using the finite sum f_4(1). After k−4 integrations this gives

L^{k−4}f_4=x^k/k!+2x^{k+1}/(k+1)!+O[x^{k+2}/(k+2)!].

For the sum of nonlinear corrections, use L^r x^s = s! x^{s+r}/(s+r)! to obtain

L^{k−j} r_j ≤ C' binom(2j,j) x^{k+j}/(k+j)!
≤ C' 4^j x^{k+j}/(k+j)!.

Dividing by x^{k+2}/(k+2)! (for x>0) and using x≤1, the sum over j≥5 is at most

C' Σ_{j=5}^k 4^j (k+2)!/(k+j)! =O(k^{-3})

for large k, by domination with a geometric series of ratio 4/(k+3). At x=0 everything vanishes. This proves (4) uniformly, including endpoint 1 by monotone convergence. No assumption of any analyticity across x=1 is made.

Integrating (4) against 1−x gives exactly

P_k=1/(k+2)! + 2/(k+3)!+ O(1/(k+4)!),

because ∫_0^1 (1−x)x^i dx=1/[(i+1)(i+2)]. Thus the asserted formula follows. The dominant 1/(k+2)! is precisely j=k+1 term of (2) against (3). In particular the ratio of nonpath-size contribution to full P_k is O(1/k), with the displayed explicit leading correction.

The same method gives further fixed numbers of expansion terms by starting the unrolling at a sufficiently large index and retaining a longer initial Taylor polynomial. No whole asymptotic expansion is needed for the theorem.

## 4. Actual finite-n growing rank and Poisson law

Let Y_{n,k} count fringe subtrees of size k+1 that are paths, for k+1<n. Then every such path root is k-protected. The exact recursive-tree fringe expectation and Poisson approximation HJ arXiv1406.6883 Eq(1.2), Theorem1.9 (using the specified class of rooted paths, not all subtrees) give

E Y_{n,k}=n/[(k+1)(k+2)] · 1/k! = λ_n,
d_TV(L(Y_{n,k}),Poisson(λ_n))→0 if k+1→∞ and k+1<n.

The theorem is explicitly uniform for growing size and arbitrary tree property (or choose the single fixed shape at each size; its bound (1.11) only improves with small shape probability). This is prior, not a new Poisson approximation.

For every j<n, HJ supplies exact expected number of fringe trees of size j satisfying a given property as n p_{k,j}/[j(j+1)]. The only full-tree fringe is at the root, with probability p_{k,n}. Therefore, for k+1<n,

0≤E(Z_{n,k}−Y_{n,k})
 =n Σ_{j=k+2}^{n−1} p_{k,j}/[j(j+1)] +p_{k,n}
 ≤ n(P_k−1/(k+2)!)+A/k!
 = O(λ_n/k)+O(1/k!).

For bounded λ_n and k→∞, this tends to zero. Since these are integer counts with Z≥Y on the same tree, their TV distance ≤P(Z≠Y)≤E(Z−Y)→0. The triangle inequality with the prior Poisson approximation proves (i).

For any sequence k→∞ with λ_n→∞, the path-count approximation gives P(M_n<k)≤P(Y_{n,k}=0)=e^{-λ_n}+o(1)→0. For bounded λ_n, (i) gives the desired additive CDF approximation because M_n<k iff Z_{n,k}=0. The two results together imply (ii) for arbitrary sequence by the subsequence principle. Cases k+1≥n cause no difficulty: if k≥n, M_n≤n−1<k deterministically and λ_n→0; if k=n−1, only a full path T_n gives M_n≥k, with probability 1/(n−1)!→0, and λ_n→0.

## 5. Exact lattice concentration and scale

Let k_n^*=max{k≥0:(k+2)!≤n} for n≥2. Then 1≤λ(k_n^*)<k_n^*+3, while λ(k_n^*−1)≥k_n^*+2→∞ and λ(k_n^*+2)<1/(k_n^*+4)→0. The CDF estimate implies preliminary concentration on {k_n^*−1,k_n^*,k_n^*+1}. Define an explicit two-point center

h_n = k_n^*−1 if λ(k_n^*)≤√(k_n^*+3),
      k_n^* otherwise.

In the first case λ(k_n^*+1)≤1/√(k_n^*+3)→0, excluding the upper point; in the second case λ(k_n^*)≥√(k_n^*+3)→∞, excluding the lower point. Thus P(M_n∈{h_n,h_n+1})→1. Stirling's formula implies k_n^*~log n/loglog n and hence the stated scale. On any subsequence with λ(k_n)→λ∈[0,∞), the exact CDF at that k converges to e^-λ. A continuous Gumbel interpretation would obscure the factorial lattice; no such limit is asserted.

These results are about max over the actual finite RRT vertices, distinct from root rank at fixed n. The uniform coefficient estimate in §3 in fact gives p_{k,j}≤A/k! for every j and k≥4, but no exact root asymptotic in j is claimed.

## 6. Direct prior and scope

The original HJ §10.2 exact Volterra recursion and independent fringe age are prior. The direct HJ2015 Theorem1.9 and exact fringe counts are also prior and credited explicitly; it is their combination with the large-k uniform expansion and path dominance that yields the new quantitative conclusion. Gołębiewski–Klimczak ANALCO2019, DOI10.1137/1.9781611975505.5, determine root protection distribution for recursive trees via generating functions; direct abstract scope, full paper inaccessible in this search. Do not assert new basic root recurrence or fixed-k root probabilities. Direct 2024 Heuberger–Selkirk–Wagner, The distribution of the maximum protection number in simply-generated trees, DOI10.1017/S0963548324000099, and Devroye–Goh–Zhao 2022, On the peel number and the leaf-height of Galton–Watson trees, are important exact prior for maximum protection in simply-generated/conditioned Galton–Watson trees, which are not RRTs (RRT label-increasing attachment law is different). The RRT factorial window is not an application of their geometric/doubly exponential GW regimes.

Current focused author/title and exact terms for RRT max, factorial rank, fringe path protection, and specialized archive site-index queries found these prior studies but no exact same RRT factorial+Poisson result. Live default-branch code search at displayed immutable c338743502cc349a5582be50cf9588707a7f461f: 1406.6883 zero; Holmgren Janson recursive rank zero; broad random recursive tree maximum protection number returned unrelated graph-only root-finding program references. Exact base 1601.03691 program is concurrently being reviewed, so grouping is essential; this is a distinct RRT theorem, not duplicate m-ary proof nor additional named-solve count. Full specialty archive and exact current repo recheck before any release. No first-priority claim.

No claim for plane-oriented recursive trees, preferential attachment, m-ary search trees, weak limits of all protected counts when mean diverges, exact global maximum moments, or any other family of simply-generated trees.
