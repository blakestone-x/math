# Largest induced star-free subgraphs of interval graphs: a uniform fixed-order entropy bound

For a fixed integer t≥2 let s_t(n) be the largest integer such that every interval graph on n vertices contains an induced subgraph on at least s_t(n) vertices with no induced K_{1,t}. In particular t=3 is exactly the Fishburn maximum induced semiorder problem, since a claw-free interval graph is unit interval.

**Theorem.** For every fixed t≥2,
\[
 \log_2 t
 \le\liminf_{n\to\infty}\frac{s_t(n)\log_2 n}{n}
 \le\limsup_{n\to\infty}\frac{s_t(n)\log_2 n}{n}
 \le (t-1)\log_2(t-1)-(t-2)\log_2(t-2)\quad(t\ge3).                    \tag{1}
\]
For t=2 the two normalized limits are exactly 1 (the maximum induced disjoint union of cliques). The upper estimate is a strengthening and generalization of the log-length entropy proof in the companion Fishburn manuscript; t=3 gives its new main upper coefficient 2. The lower estimate is a direct consequence of the exact partition theorem of Rain Jiang, Kai Jiang and Minghui Jiang (2021), fully credited below; no new partition result is claimed. The two constants in (1) have ratio tending to one as t tends to infinity, since their difference tends to log₂ e. The limits in n are taken for fixed t before this comparison; no uniform error in growing t is claimed.

## 1. General greedy-witness entropy bound

Use the same explicit family as the companion: for fixed ρ=e^h>1 and large N, take every interval [j/N,j/N+ℓ] contained in [0,1], where j is integer and ℓ runs through the geometric lengths \(\lambda_N\rho^i\) from \(\lambda_N=\lceil(\log_2N)^3\rceil/N\) up to \(1/\lceil\log_2N\rceil\). There are q_N=(ln N+O(ln ln N))/h+O(1) length classes, with total vertex count \(n_N\sim N\ln N/h\). All log-mesh and endpoint conventions are as in the Fishburn companion. This family defines an interval intersection graph.

Let S be any nonempty induced K_{1,t}-free subgraph of it, and work with its inherited intervals. Greedily choose the remaining interval of smallest right endpoint p_j and remove all intervals containing p_j. The chosen witness intervals are pairwise disjoint in strict increasing order, the selected endpoints p_1<...<p_k hit every interval of S, and k≤1/λ_N. A selected interval cannot contain t distinct chosen endpoints: it would intersect the t mutually disjoint witness intervals at those endpoints, forming an induced K_{1,t}. The interval would be distinct from those witnesses because each witness is disjoint from each other, and t≥2. Assign each interval to its first contained point p_j.

Let C_j denote the intervals first containing p_j. No interval I in C_j can meet an interval J in C_l of index l≥j+t−1. Indeed the start of J is strictly greater than p_{l−1}≥p_{j+t−2}. Since I contains p_j and reaches J, it intersects all t−1 witnesses at p_j,...,p_{j+t−2}. They and J form t pairwise disjoint neighbors (each witness ends no later than p_{j+t−2}, before J starts). Together with I this is an induced forbidden K_{1,t}. This generalizes the span refinement of the Fishburn case.

Write L_j and R_j for the minimum left and maximum right endpoints in C_j. Then \(p_{j-1}\le L_j\le p_j\le R_j\), with p_0=0. The nonintersection just proved implies \(R_j<L_{j+t-1}\) whenever j+t−1≤k, since all intervals of that later group start beyond p_j. Pad L_{k+1},...,L_{k+t−1} by 1 and obtain \(R_j\le L_{j+t-1}\) for every j. Define a_j=p_j−L_j, b_j=R_j−p_j. These nonnegative values satisfy
\[
 A:=\sum_j a_j\le1,\qquad A+B:=\sum_j(a_j+b_j)=\sum_j(R_j-L_j)\le t-1.
\]
Indeed each forward gap of the nondecreasing sequence L_1,...,L_{k+t−1} is counted at most t−1 times in the telescoping sum, and all endpoints lie in [0,1]. An interval of length ℓ assigned to p_j must have start in [L_j,p_j] and end in [p_j,R_j]; thus its possible-start count is bounded by \(N L(\ell;a_j,b_j)+1\), where \(L(\ell;a,b)=|[-a,0]\cap[-\ell,b-\ell]|\) after translation by p_j.

The exact logarithmic integral and quadrature from the companion can be briefly reconstructed. For a,b≥0,
\[
 \int_0^\infty L(\ell;a,b)\frac{d\ell}{\ell}
    =\int_0^a\ln((z+b)/z) dz
    =(a+b)\ln(a+b)-a\ln a-b\ln b=:F(a,b).
\]
Zero arguments have the continuous value. The function is increasing, homogeneous and concave (its Hessian quadratic form in the positive quadrant is \(-(bu-av)^2/[ab(a+b)]\)). Hence superadditivity gives \(\sum_j F(a_j,b_j)\le F(A,B)\). For t=2 the span budget is A+B≤1, so F(A,B)≤ln 2. For t≥3, monotonicity in B permits B=t−1−A, and \(F(A,t-1-A)\) increases for \(0\le A\le (t-1)/2\). Since A≤1≤(t−1)/2, its maximum is F(1,t−2). Denote these respective upper bounds by E_t. As a function of log ℓ the length L has total variation 2min(a,b) (trapezoid rise, plateau, decline). On a mesh of spacing h in log length, the difference between h times a sample and its cell integral is at most h times cell variation. The sum over length classes is bounded above by F(a,b)/h+2min(a,b). Sum over j, with Σa≤1, to obtain an upper bound E_t/h+2 for the total possible-start length sum over all groups and scales.

The grid rounding cost is k q_N≤O_h(N/(ln N)^2)=o(N). Thus
\[
 |S|\le N\{E_t/h+2\}+o(N).
\]
As \(n_N\sim N\ln N/h\), this yields normalized upper coefficient \((E_t+2h)/\ln 2\). Every intermediate order n follows by taking the least sufficiently large N with n_N≥n, using n_N/n_{N−1}→1 and restricting to an arbitrary n-vertex induced subgraph of the constructed graph. Then let h↓0. This gives the upper estimate of (1), since for t≥3 the entropy bound E_t equals (t−1)ln(t−1)−(t−2)ln(t−2), and for t=2 it is ln 2. No assertion that K_{1,t}-free graphs for t>3 possess a proper interval representation is used.

## 2. Established lower coefficient and exact t=2 consequence

Rain Jiang, Kai Jiang and Minghui Jiang, arXiv:2109.11498v1, Theorem 1 and Corollary 1 (actual text https://arxiv.org/html/2109.11498v1), prove that the exact largest, over n-vertex interval graphs, minimum number of vertex parts inducing subgraphs of claw number at most v is \(\lfloor\log_{v+1}(nv+1)\rfloor\). Their v=t−1 is exactly our induced K_{1,t}-free restriction (larger induced stars already contain K_{1,t}). By the pigeonhole principle
\[
             s_t(n)\ge n/\lfloor\log_t(n(t-1)+1)\rfloor.
\]
This gives the credited lower coefficient \(\log_2 t\) in (1). For t=2, the new upper bound equals this lower coefficient, proving the exact normalized limit 1. Their v=1 partition case itself is attributed to Broersma, Fomin, Nešetřil and Woeginger, *More about subcolorings*, Computing 69 (2002), 187–203, Lemma 2.4. Our result concerns maximum single induced subgraph size, not the already established exact number of parts. The weaker elementary quantile-depth partition proof from the initial draft is omitted in light of this stronger antecedent.

## Scope and references

Peter C. Fishburn, *Maximum semiorders in interval orders*, SIAM J. Algebraic Discrete Methods 2 (1981), 127–135, DOI 10.1137/0602016. His prediction three for t=3 is addressed in the separate companion. Frédéric Gardi, *On partitioning interval and circular-arc graphs into proper interval subgraphs with applications*, LATIN 2004, pp.129–140, actual https://www.fredgardi.com/downloads/Gardi_LATIN_04.pdf p.6 explicitly notes generalized O(log_t n) K_{1,t+2}-free partitions; *On partitioning interval graphs into proper interval subgraphs and related problems*, J. Graph Theory 68 (2011), 38–54, DOI 10.1002/jgt.20539, actual https://www.fredgardi.com/downloads/Gardi_JGT_08.pdf Theorem 1.1 gives the prior sharp leading log₃ n partition upper and thus lower coefficient log₂3 for t=3. Rain Jiang, Kai Jiang and Minghui Jiang, *Partitioning an interval graph into subgraphs with small claws*, arXiv:2109.11498v1, Theorem 1 and Corollary 1, exact all-v partition theorem https://arxiv.org/html/2109.11498v1 ; its Appendix also identifies a flaw affecting Gardi's earlier partition proof, so the definitive lower bound here is their repaired theorem. These are credited antecedents, not duplicative novelty claims about finding proper interval subgraphs. The new contribution is the general entropy upper for maximum induced K_{1,t}-free size. The companion upper proof is reused explicitly. Except for t=2, we do not assert that either endpoint of (1) is the exact limit for fixed t, nor that the two limits coincide. Prior, discovery and Director independently cold HARD on the original 8,385-byte witness-point proof and the stronger span delta in the revised proof: no adjacency between greedy groups at distance t−1, padded sum spans at most t−1, left portion at most one, entropy maximization and exact all-order upper. The previously weaker lower proof is replaced by the exact Jiang et al. partition antecedent, correcting Gardi, with Broersma et al. credited for v=1. Fresh 07:39 UTC broad WRS 14,045/AIRR 5,362 interval graph/order, semiorder, star/claw-free, proper interval and Gardi title/topic screening returned 19 WRS and 3 AIRR unrelated records; targeted exact largest-induced cluster/disjoint clique, star-free and Fishburn upper-two queries found no matching largest-size result. Adjacent maximum induced cograph results are distinct (stars are cographs), and Jiang's exact partition number is not this size extremum. Scoped prior screening only. Frozen after all three cold reviews and these attribution edits.
