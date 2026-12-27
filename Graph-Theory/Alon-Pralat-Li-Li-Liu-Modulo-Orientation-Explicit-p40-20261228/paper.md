# Explicit large-degree modulo-orientation threshold p≥40 for random (4p+1)-regular graphs

Two independent internal mathematical/source audits passed; priority provisional. This is an improvement of the quantitative range, not a first qualitative large-p theorem or a proof of Jaeger's original conjecture.

## 1. Source and prior

Jiaao Li, Xinyuan Li, Jianbing Liu, *Modulo k-orientations of random regular graphs*, Discrete Applied Mathematics (2025), DOI 10.1016/j.dam.2025.06.060, direct journal https://www.sciencedirect.com/science/article/pii/S0166218X25003762. Their Theorem 1.2 states (as a quantitative reading of an older result) that p≥10^13 suffices for almost all random (4p+1)-regular graphs to admit modulo-(2p+1) orientations. They prove p≤4 and explain the failure of their small-subgraph-conditioning method for p≥5, leaving a huge finite range unresolved. The genuinely prior qualitative sufficiently-large-p theorem is Noga Alon and Paweł Prałat, *Modular orientations of random and quasi-random regular graphs*, Combinatorics, Probability and Computing (2011), https://web.math.princeton.edu/~nalon/PDFS/modorient3.pdf . Their Theorem1.5, Hakimi reduction Theorem1.4 and dense-bisection plus expansion argument are essential prior: they prove a stronger uniform partition inequality with λ<c d^(2/3) and local-neighborhood triangle constraints for sufficiently large d. They do not provide the much smaller threshold below. We credit their prescribed-outdegree cut criterion and near-bisection strategy throughout. We do not claim to supersede their full deterministic theorem or to solve general Jaeger (which is false for p≥3 as the 2025 source notes).

**Theorem.** For every fixed integer p≥40, the uniform random simple (4p+1)-regular graph on n vertices, along admissible even n→∞, admits an orientation with outdegree at every vertex either p or 3p+1 with probability 1−o(1). Equivalently, at every vertex its outdegree and indegree agree modulo 2p+1. Together with the 2025 source results for p≤4, the remaining range in this approach is only p=5,...,39, rather than p<10^13. Our method does not classify those remaining values and is not a first positive asymptotic large-p result.

An explicit deterministic sufficient criterion underlies the improvement: for any finite simple d=4p+1 regular graph of even order n with nontrivial absolute adjacency spectral bound λ<d/3, if it has a balanced bisection of size at least
 nd/4 + [1/4 + λ²/(2(d−3λ))]n,                               (1)
then the corresponding high/low bisection admits the prescribed modulo orientation. No triangle condition is needed for this implication once the displayed cut is given. In particular when a bisection has margin c n√d, condition (1) can hold even with λ=o(d^(3/4)); contrast the prior global deterministic sufficient hypotheses λ<c d^(2/3) plus neighborhood sparsity. This is a **conditional** spectral criterion from given bisection, not a blanket replacement of their theorem.

Current live repo broad searches modular orientations random regular, Jaeger Alon Prałat, modulo orientation Li Liu returned no matching exact package; latest main should be rechecked before publication. Current exact source/prior searches located the 2011 and 2025 results, not this explicit p≥40 improvement. Priority provisional, independent review needed.

## 2. Alon–Prałat/Hakimi reduction and sharper spectral comparison

Let d=4p+1 and h=(d+1)/2=2p+1. An orientation has the required modular property exactly when at each vertex outdegree is p or 3p+1: solve 2b−d≡0 mod h with 0≤b≤d, equivalently b≡p mod h. Exactly half vertices must take each value, because the sum of outdegrees is nd/2. A prescribed balanced partition with high demand 3p+1 and low demand p admits such orientation if and only if every vertex subset X satisfies
 e_G(X)≤sum_(v∈X) b_v,
by the standard prescribed-outdegree orientation criterion (Hakimi), with the total equality. For completeness, sufficiency follows from a unit-capacity bipartite maxflow/matching from edge-nodes to their two incident vertex-nodes, vertex-node sink capacity b_v: Hall's capacity inequality for any selected edge family follows by taking its union of endpoints X and using number selected≤e_G(X)≤sum b_v. Assign each edge's chosen endpoint as its tail. Necessity immediate. In 2011 source Theorem1.4 this is rewritten, using regularity and complement, as
 e_G(X,X^c) ≥ h | |X∩L|−|X∩R| | for every X,                (2)
where (L,R) is the balanced high/low partition. This equivalence is prior, not novel.

Let A be the adjacency matrix and λ=||A−(d/n)11^T||_op, i.e. including all nontrivial eigenvalues in absolute value. For a balanced cut with sign vector f∈{−1,1}^n, Σ f=0, its size is (nd−f^T A f)/4. Take a balanced cut (L,R) satisfying (1). Suppose (2) fails at some X. By complement take a=|X|≤n/2, and relabel L,R so the majority in X lies in L. Write b=|X∩R|, t=n/2−a≥0 and s=|L triangle X|=t+2b. Then
 | |X∩L|−|X∩R| |=a−2b=n/2−s≥0.                           (3)
(The symbol triangle denotes symmetric difference.) Standard expander mixing on the centered indicator of X gives
 e_G(X,X^c)≥(d−λ)a(1−a/n).
Since the allegedly violated right side of (2) is at most h a, and a>0 (empty X cannot violate), failure forces
 (d−λ)(1−a/n)<h,
 t<n (λ+1)/[2(d−λ)].                                       (4)
This describes the nearly-half aspect of a problematic set. No separate bound on b is needed.

Let g be f restricted to the symmetric difference S=L triangle X (chosen with f=+1 on L, −1 on R), zero elsewhere. The sign vector of X is f'=f−2g; ||g||²=s, sum g=t, since removed L elements count t+b and added R elements count b. Exact quadratic expansion gives
 e_G(X,X^c)=e_G(L,R)+g^T A f−g^T A g.
Because f centered and g centered component has norm at most sqrt(s),
 |g^T A f|≤λ sqrt(sn).
Decompose g into its constant component t/n and centered remainder, using regularity:
 g^T A g≤d t²/n+λ(s−t²/n)
          =λs+(d−λ)t²/n
          ≤[λ+(λ+1)/2]s,                                    (5)
by t≤s and (4). This sharper t² term, plus the exact decrease in the required cut when s vertices change sides, is the quantitative improvement over naively bounding cut perturbations by large multiples of λ sqrt(sn).

Combining (3),(5), the deficit relative to the required cut is controlled by
 e_G(X,X^c)−h(n/2−s)
 ≥e_G(L,R)−(nd/4+n/4)−λ sqrt(sn)+[(d−3λ)/2]s.
For B=(d−3λ)/2>0, the maximum of λ sqrt(sn)−Bs over all s≥0 is λ² n/(4B)=λ² n/[2(d−3λ)] (complete the square in sqrt(s)). Condition (1) makes the last display nonnegative, contradicting strict failure. Thus every X obeys (2), proving the deterministic criterion. It works for arbitrary finite n,d under the stated hypotheses, with no local-cycle assumptions. The proof uses prior expansion and balanced-cut framework but retains the amount by which the demanded cut decreases; the result is an explicit scalar inequality.

## 3. A quantitative high bisection on fixed-degree locally tree-like graphs

We need a high cut in the random regular graph, with explicit constant and no reliance on an unspecified sufficiently-large-d Parisi asymptotic. Use standard Gaussian sign rounding of a finitely supported alternating radial field on the d-regular tree (classical spectral/local Gaussian rounding mechanism; related known random-graph MaxCut algorithms are not claimed novel). We include a direct calculation.

Fix d≥3 and integer radius R≥2. For any d-regular simple graph on n vertices, let G_v be iid standard real normal variables. For k=1,...,R define a_k=(-1)^k sin(π k/(R+1)) and
 c_k = a_k/[d(d−1)^(k−1)]^(1/2), c_0=0, c_k=0 for k>R.
At each v set W_v=Σ_u c_dist(v,u) G_u, and give v sign f_v=sign W_v (event W_v=0 has probability zero since at least its d neighbor coefficients nonzero). Each sign centered by Gaussian symmetry. Assume all but o(n) vertices have radius-(R+1) neighborhoods that are trees. Call an edge good if its one endpoint has such a tree ball (it suffices to count edges with both endpoints good). All but o(n) edges good for fixed d.

On an infinite d-regular tree, the coefficient vector at root v has squared norm S=Σ_{k=1}^R a_k² because each shell cardinality is d(d−1)^(k−1). For any neighbor w, covariance of the two unnormalized fields equals the radial vector inner product ⟨c^(v),c^(w)⟩; it is the same for all d neighbors by tree automorphisms. Summing over w gives ⟨c^(v), A_tree c^(v)⟩, because for each vertex u distance k from v, the multiset of distances from neighbors w to u is one k−1 and d−1 copies k+1 (k≥1), and at k=0 all distances1. In the orthonormal radial shell coordinates the adjacency off-diagonal between shells k and k+1 is sqrt(d−1) for k≥1, while shell0 coefficient is zero. Therefore this inner product is
 2 sqrt(d−1) Σ_(k=1)^(R−1) a_k a_(k+1)
 =−2 sqrt(d−1) cos(π/(R+1)) S.
The last equality is the elementary sine eigenvector identity for a path of R shell coordinates with a_0=a_(R+1)=0, alternating signs. It also verifies directly the tree covariance, without importing a local algorithm theorem. Since radius-R supports of both endpoints lie inside a radius-(R+1) tree ball for a good edge, the same covariance holds exactly there, including both variances S. The normalized correlation is
 r_d=−[2 sqrt(d−1)/d] cos(π/(R+1)).
For two standard bivariate normal variables with correlation r_d, their signs differ with probability 1/2−arcsin(r_d)/π (classical rotationally invariant Gaussian rounding). Since arcsin u≥u for u≥0, this is at least 1/2+[2 sqrt(d−1)/(π d)] cos(π/(R+1)). The expected number of crossing edges thus at least
 dn/4 + n sqrt(d−1)/π cos(π/(R+1)) − o(n),                  (6)
where ignoring the o(n) bad edges costs only o(n) at fixed d,R.

Balance the cut by flipping exactly |Σ f_v|/2 signs (n even) in the majority, in any deterministic order. Each flip loses at most d crossing edges. If graph distance between v,w exceeds 2R then their Gaussian fields use disjoint sets of independent normals, so their signs independent. Each vertex has at most a d,R-dependent finite number of vertices within distance2R, hence Var(Σ f_v)=O_(d,R)(n). Cauchy-Schwarz gives E|Σ f_v|=O_(d,R)(sqrt n). The balancing loss has expectation o(n), and the expected final cut satisfies (6). Therefore some actual balanced cut satisfies (6) on every such locally tree-like graph sequence.

For fixed d, uniform random simple d-regular graphs have the requisite tree-neighborhood property whp: every non-tree radius-(R+1) ball contains a cycle of length ≤2R+3 (BFS tree plus an extra edge). Each fixed short length has O_d,R(1) expected cycles by the elementary configuration-model count, and conditioning on simplicity costs a fixed positive probability for fixed d. Every such cycle lies within distance R+1 of only O_d,R(1) vertices, so fraction bad→0 in probability by Markov. Thus (6) holds whp. No uniform n,d,R joint limit is needed. For fixed d and arbitrary finite but large R, constants can be extremely large, still o(n) as n→∞. This is compatible with the source's fixed-p asymptotics.

The general near-deep-cut strategy is 2011 prior; the explicit radial field makes its margin approach sqrt(d−1)/π, much larger than tiny unspecified constant. Known local/semidefinite MaxCut rounding methods must be credited in any priority attribution; the novel claimed improvement here is the explicit modulo range after combining with criterion (1), not Gaussian rounding itself.

## 4. Explicit p≥40 verification

Set R=100 for definiteness. By Friedman's theorem for uniform random simple fixed-d regular graphs, arXiv:cs/0405020, for every fixed d≥3 and any fixed positive η all nontrivial absolute adjacency eigenvalues are at most 2 sqrt(d−1)+η whp. In particular λ≤2 sqrt d whp for each fixed d, since the difference is strictly positive.

For the deterministic criterion at λ=2sqrt d, with r=sqrt d>6, required bisection margin per vertex is
 1/4 + λ²/[2(d−3λ)] =1/4+2r/(r−6).
This decreases in r>6. The actual margin coefficient in (6) increases with d. For d≥165 (p≥41), it suffices to check d=165 even using smaller R=20 (cos(π/101)≥cos(π/21)). Crude exact rational inequalities suffice:
 sqrt(164)>64/5=12.8, sqrt(165)>321/25=12.84,
 π<22/7, cos(π/21)≥1−(π/21)^2/2>247/250.
Thus the margin coefficient > (64/5)(247/250)(7/22)>4.0238,
while required coefficient <1/4+2(1+6/(321/25−6))<4.0044.
Hence strict positive slack for every d≥165. For each fixed d, the o(n) error in (6) is eventually smaller than this positive constant times n.

For d=161 (p=40) use the slightly more accurate Friedman bound λ≤25.3=253/10, valid because 2 sqrt160<25.3. Then the required margin coefficient is at most
 1/4+(253/10)^2/[2(161−3·253/10)]<4.0109.
Meanwhile sqrt160>12649/1000=12.649 and cos(π/101)>1999/2000=0.9995 by the same elementary cosine quadratic bound. Thus (6)'s margin coefficient >(12649/1000)(1999/2000)(7/22)>4.0226. Again strict slack. All displayed decimal comparisons represent rational inequalities (can directly cross-multiply); no numerical conjecture or asymptotic in p is used.

For any fixed integer p≥40, d=4p+1, combine Friedman and locally tree-like Gaussian bisection events, each probability 1−o(1). Their intersection gives the explicit criterion (1), hence the prescribed orientation. This proves the theorem for every fixed p≥40 separately as n→∞; no simultaneous growing-degree randomness claim. Together with Li–Li–Liu p≤4, remaining unresolved in this program p=5,...,39. We make no claim that those values fail, that threshold 40 is best achievable, or that all fixed-p regular graphs meet the conditions.

## 5. Scope and audit

Verify 2011 prior Theorem1.4/Theorem1.5, 2025 Theorems1.2–1.3 and exact p≥10^13 attributed bound; Hakimi balanced cut sign and complement handling; sharp cut expansion with t² rather than s², t bound from spectral fail, and scalar complete square; Gaussian radial covariance on tree using shell sizes/root zero, local tree event and balance variance; exact rational comparisons d161/≥165; fixed d Friedman's absolute bound and configuration conditioning simplicity. No claim of first qualitative large-p result, no arbitrary Jaeger solution, no resolution p5..39, no priority over later stronger threshold if discovered. No external acceptance claim.