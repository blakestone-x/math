# Maximum unrooted rank in random recursive trees: proof of the rank part of Conjecture 2

Candidate manuscript, 27 December 2026 UTC. Independent audits required. No first-priority or external acceptance claim. Does not address the layer part of the conjecture.

## 1. Exact original question and the crucial distinction

Huck Stepanyants, P. L. Krapivsky, Harrison Hartle and Dmitri Krioukov, *The rank and layer distributions in random recursive trees*, arXiv:2608.04303v2, 17 August 2026, direct https://arxiv.org/pdf/2608.04303v2, physical p.4 (printed p.5), Conjecture 2 Eq(8) specifically predicts that maximum rank R in an n-vertex random recursive tree satisfies

R ≈ (1/2) log n / log log n.

Their rank is **undirected graph distance to the closest vertex of degree one**. It is NOT minimum distance to a descendant leaf, studied by Holmgren–Janson (HJ), arXiv:1601.03691 §10; even the root convention differs because an outdegree-one root is an undirected leaf. The source SKHK expressly works root-free. Its Theorem3 Eq(5) proves the limiting typical-node point-rank factorial logarithmic behavior with coefficient 2; this is credited as prior, and this manuscript does not contradict or correct that theorem. The conjectural layer asymptotic in the same source Eq(9) is excluded.

**Theorem.** For a random recursive tree T_n rooted at vertex 1, but with rank `r(v)` measured in the underlying undirected tree as distance to the nearest degree-one vertex, let `R_n=max_v r(v)`. Then

(1) R_n/(log n/log log n) → 1/2 in probability.

For n≥2 there is at least one degree-one leaf; n=1 is irrelevant to the limit. The theorem is proved by a growing-fringe marked-ancestor generating-function comparison for the upper bound and a long pendant-path Poisson argument for the lower bound. This proves the rank part of source Conjecture2 Eq(8) in its natural probabilistic interpretation; no precise fluctuations or stronger almost-sure result asserted. We do not use the fixed-k limiting distribution to infer the increasing-k maximum without uniform estimates.

## 2. Rooted descendant generating functions (prior recurrence and useful bounds)

Independently label the RRT vertices in insertion order; each new vertex i chooses a parent uniformly from 1,...,i−1. There are (n−1)! equally likely labeled increasing trees on n vertices, with root 1; exponential generating function T_0(x)=−log(1−x). The coefficient [x^n]T_0(x)=1/n. For i≥0 write T_i(x) for the exponential generating function (EGF) of such trees whose **root is i-protected downward**, meaning every descendant leaf (outdegree zero) lies at least i edges below the root. In particular T_0 all trees. Let f_i=T_i'. Removal of the smallest label at the root gives an unordered set of child increasing trees, each (i−1)-protected, and there must be at least one child for i≥1. Thus

(2) f_0(x)=(1−x)^−1,   T_i(0)=0,   f_{i+1}(x)=exp(T_i(x))−1.

This is precisely the shared generating-function recurrence in HJ §10.2 Eq(10.35), via x=1−e^{-t}, and SKHK Theorem1/§IV E Eq(58), already prior. We only need the following bounds, with absolute constants A,C:

(3) 0≤f_i(x)≤A x^i/i! for i≥4, 0≤x≤1;
    1+f_3(x)≤C (1−x)^−p, p=e^{-1}<1;
    1+f_2(x)≤C (1−x)^−1,  1+f_1(x)=(1−x)^−1.

For self-contained verification, recurrence gives f_1=x/(1−x), f_2=e^{-x}/(1−x)−1. Thus f_2=e^{-1}/(1−x)+O(1) near 1, f_3=O((1−x)^−e^{-1}) by integration, and f_4(1)<∞. These singularity observations are also explicitly in SKHK §IV E after Eq(61); credit the prior. All coefficients are nonnegative and begin at degree i in f_i (smallest tree is path of i+1 vertices); f_{i+1}≤f_i pointwise because rank events nested. Put B_i=f_i(1) for i≥4. Then f_i(x)≤B_i x^i, B_i≤B_4, and B_{i+1}≤exp(B_i/(i+1))−1≤C B_i/(i+1). Therefore Σ B_i/(i+1)<∞. Put A_i=sup_{0<x≤1} i! f_i(x)/x^i. Integrating f_i and using e^u−1≤u e^u gives A_{i+1}≤A_i exp(B_i/(i+1)), so sup_i A_i<∞. This proves (3). SKHK Eq(59) supplies the weaker x^(i−2)/(i−2)! upper already prior; our proof only uses a slightly sharper bound, also established with second-order expansion in the separately frozen HJ descendant-tail companion. This manuscript is self-contained in the weaker needed estimate.

We will also use

(4) T_k(x)=∫_0^x f_k(s)ds≤A x^{k+1}/(k+1)!.

## 3. Marking a center at a prescribed depth and ancestor constraints

Fix k≥8. For each integer 0≤j≤k define a class of rooted increasing trees with a distinguished marked vertex v at depth j from the root, and impose these conditions:

- the descendant subtree rooted at v is k-protected, i.e. all its leaves are at downward distance at least k;
- for each strict ancestor w of v at distance i=1,...,j from v along the unique ancestor chain, every child-subtree of w **other than the child on that chain** must be (k−i−1)-protected when k−i−1≥0; if k−i−1≤0 it is simply unrestricted.

The latter condition is necessary for undirected rank r(v)≥k: any leaf of such an off-path subtree has graph distance i+1 plus its downward distance from that subtree's root. These leaves are actual degree-one vertices in the full tree, since every such subtree root has the ancestor-edge parent and every other subtree vertex has its internal parent. No new artificial undirected leaves are created by this argument. Conversely if j=k and the tree is a fringe subtree rooted at the kth ancestor, the stated conditions suffice for all full-tree degree-one leaves to be at distance≥k: outside leaves are beyond the top ancestor, hence at distance≥k+1; the top ancestor itself, if it happens to be a degree-one root of the full tree, lies exactly at distance k. All intermediate vertices on the ancestor chain have both their incoming parent and next child (except possible full-tree root at the top), so are not degree-one leaves. The center with j≥1 has a child by k-protection and its parent, so is not an undirected leaf. We need only necessity for the upper bound. For j<k when the class is evaluated at the entire tree root, that root can itself be a degree-one leaf at distance j<k (including j=0 root center); the conditions deliberately omit this extra constraint and thus overcount, which is safe. This is the only relevant root exception.

Let G_j(x) be the EGF of the above **marked** trees: a tree with multiple admissible marked vertices contributes its count of such vertices. Here k is fixed during this construction. For j=0, G_0=T_k. For 1≤j≤k−1, remove the smallest root label: one distinguished child tree carries the center at depth j−1, all other child trees are (k−j−1)-protected. For j=k, other child trees unrestricted. The elementary labeled set construction (disjoint label partitions of all children) gives exactly

(5) G_j(0)=0,
    G_j'(x)=G_{j−1}(x)(1+f_{k−j}(x)),  1≤j≤k−1,
    G_k'(x)=G_{k−1}(x)/(1−x).

The identity exp(T_{k−j−1})=1+f_{k−j} is (2); exp(T_0)=(1−x)^−1. In particular both G_{k−1}' and G_k' involve factor (1−x)^−1 (since k−(k−1)=1). The same mark can appear in different G_j relative to different ancestors, but for a center at depth≥k we choose its unique kth ancestor, so it contributes exactly one mark in the corresponding fringe counted with G_k. This ensures the following deterministic upper bound on number of unrooted k-high-rank vertices in any T_n:

(6) #{v:r(v)≥k} ≤ Σ_{w∈T_n} g_k(T_n^w) + Σ_{j=0}^{k−1} g_j(T_n),

where T_n^w is the descendant fringe rooted at w and g_j(T) is count of the marks described by G_j. For depth≥k choose kth ancestor w; for depth<k the full tree has a G_j mark. All terms nonnegative. We do not rely on independence between those terms or confuse j=k fringe property with true root-free rank.

## 4. Uniform estimates of the marked generating functions

Let k≥8. All functions have nonnegative coefficients. Choose absolute D≥1 such that 1+f_i(x)≤D for all i≥4 and 0≤x<1, possible by (3), e.g. D=1+A. Applying (4),(5) and integrating, for 0≤j≤k−4,

(7) 0≤G_j(x)≤ A D^j x^{k+j+1}/(k+j+1)!,
and for 1≤j≤k−4,
    G_j'(x)≤ A D^j x^{k+j}/(k+j)!.

For j=0 derivative f_k obeys (3). Write
E_k=A D^{k−4}/(2k−3)!,
so G_{k−4}(x)≤E_k throughout [0,1].

Let H(x)=log(1/(1−x)). From the final four factors at j=k−3,k−2,k−1,k, respectively f_3,f_2,f_1, unrestricted, integrate using (3):

(8) G_{k−3}'(x) ≤ C E_k(1−x)^−p,
    G_{k−3}(x) ≤ C' E_k;       (since p<1)
    G_{k−2}'(x) ≤ C' E_k/(1−x),
    G_{k−2}(x) ≤ C' E_k H(x),
    G_{k−1}'(x) ≤ C' E_k H(x)/(1−x),
    G_{k−1}(x) ≤ C' E_k H(x)^2,
    G_k'(x) ≤ C' E_k H(x)^2/(1−x).

Absolute constants in (8) do not grow with k. In particular, by Fubini or direct integration,

(9) ∫_0^1 (1−x)G_k'(x)dx = ∫_0^1 G_{k−1}(x)dx
 = ∫_0^1 (1−x)G_{k−1}'(x)dx
 = ∫_0^1 G_{k−2}(x)dx ≤ C' E_k,

using ∫_0^1 H(x)dx=1. The boundary cancellation in this formula is exact because both final factors are (1−x)^−1. Alternatively (8) directly gives the same finite bound since ∫ H²=2.

## 5. Finite-n exact mean and uniform upper bound for unrooted maximum

For any nonnegative fringe functional g on RRTs, the exact mean number of occurrences summed over proper fringe subtree sizes, together with the full-tree root term, is

(10) E Σ_{w∈T_n} g(T_n^w)
  = n Σ_{l=1}^{n−1} E g(T_l)/[l(l+1)] + E g(T_n).

This is the standard HJ fringe expectation (arXiv1406.6883 Eq(1.2) and exact conditional shape law, or directly by subtree size birth process). It applies to counts of marks as any nonnegative finite functional by summing over shapes of the given size. If G(x) is the EGF of marked trees, the number of labels trees is (l−1)!, so E g(T_l)=[x^{l−1}]G'(x). Hence the infinite nonnegative sum of E g(T_l)/[l(l+1)] equals ∫_0^1 (1−x)G'(x)dx; this is simply the beta integral for x^{l−1}. Applying (10) to G_k and (9), the first term is ≤C n E_k.

For the full-tree root terms, coefficients of G_j' are nonnegative, so for x_n=1−1/n, n≥2,

(11) E g_j(T_n)=[x^{n−1}]G_j'(x) ≤ x_n^{−(n−1)} G_j'(x_n) ≤ e G_j'(x_n).

For 0≤j≤k−4, one can instead bound by G_j'(1) because finite, giving Σ_{j=0}^{k−4} E g_j(T_n) ≤ A k D^k/k! via (7) and (3) for j=0. For j=k−3,k−2,k−1,k use (8),(11), x_n at distance 1/n to endpoint, H(x_n)=log n, and n^p≤n (p<1). Their total bound is ≤ C n (1+log n)^2 E_k. Combining (6),(9)–(11), for all n≥2,k≥8,

(12) E #{v:r(v)≥k} ≤ C [ k D^k/k! + n (1+log n)^2 D^k/(2k−3)! ].

This is a uniform finite-size estimate, not a fixed-k limit statement. It accounts for vertices close to the full root even though their root-free rank may be lower; it also includes the full fringe at the root as required. Now set k=ceil((1/2+ε) log n/log log n) with any fixed ε>0. Stirling's formula yields log((2k−3)!)=(1+2ε+o(1))log n, whereas k log D and log(1+log n) are o(log n); also k D^k/k!→0. The RHS of (12) tends to zero. Markov gives P(R_n≥k)→0.

## 6. Matching lower via pendant paths and prior Poisson approximation

Set k=floor((1/2−ε) log n/log log n) with fixed 0<ε<1/2. For large n, k→∞ and 2k+1<n. Consider fringe subtrees of size 2k+1 which are rooted paths. At depth k along such a path, the distance to its terminal leaf is exactly k; every leaf outside the path lies beyond the path-root/parent edge and is at distance at least k+1. The path-root itself, if an undirected leaf, is exactly distance k (in fact it is not a degree-one leaf for a proper fringe path with its parent, k≥1). Intermediate vertices have degree two on the path, so the midpoint has undirected rank at least k. This is genuinely an unrooted witness, unlike the root of a path of just k+1 vertices.

There is exactly one increasing rooted path on a given label set, with RRT probability 1/(2k)!. The exact expected number of these fringe paths is therefore

μ_n = n/[(2k+1)(2k+2)] · 1/(2k)! = n/(2k+2)!.

HJ, *Limit laws for functions of fringe trees for binary search trees and recursive trees*, EJP20 (2015), arXiv:1406.6883, direct https://arxiv.org/pdf/1406.6883, Theorem1.9, Eq(1.11), proves total variation distance to Poisson(μ_n) tends to zero for counts of a specified class of shapes of growing fixed size per n. Here the shape size 2k+1→∞ is <n, so theorem applies even when μ_n diverges. By Stirling (2k+2)! = n^{1−2ε+o(1)}, hence μ_n→∞. The probability no such path exists tends to zero, and P(R_n≥k)→1. This supplies the desired lower and completes (1).

The source rank Conjecture2 Eq(8) is thus established without using any unsupported assumption that the rare high-rank node indicators are independent. We credit the exact growing-fringe Poisson theorem as essential prior. We do not prove the layer part Eq(9), nor a distributional refinement of the unrooted maximum beyond first-order probability asymptotic. The descendant factorial-window theorem in our separate HJ companion is a different statistic.

## 7. Priority gate and precise limitations

Direct original SKHK v2 dated Aug17 2026 explicitly labels Conjecture2 at printed p5. Their source defines undirected rank in the abstract and introduction, and uses an ancestor-side integral in Theorem1 and §IV E Eq(58), which is directly related to our marked ancestor recursion. Their Theorem3 factorial typical-node law and Eq(59) shared f_i bounds are prior and acknowledged. They do not give a uniform growing-k finite-size mean bound or the matching maximum theorem in the checked v2 text; instead Eq(8) is conjectural. Their Thm6 convergence estimate explicitly assumes fixed k and does not automatically imply our finite-size bound. No accepted correction or refutation claim is made.

The HJ2015 exact fringe-size/count formulas and growing-property Poisson approximations are prior, also the HJ2017 descendant rank recursion. Gołębiewski–Klimczak, ANALCO2019 DOI10.1137/1.9781611975505.5, studies rooted recursive-tree protection distribution. Heuberger–Selkirk–Wagner, CPC2024 DOI10.1017/S0963548324000099, and Devroye–Goh–Zhao (2022) study maximum descendant protection in simply-generated/conditioned Galton–Watson models, not this undirected nearest degree-one leaf in RRT. Exact base source arXiv2608.04303 and current direct priority recheck required before release. Current broad conventional search found the August source and prior different models; no later exact solution yet located. Since the source is recent and outside sessions add work, use fresh exact live repo and specialist archive checks. No first-priority or community acceptance claim.
