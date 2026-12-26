# Connected components of the split-and-drift random graph: affirmative resolution of Conjecture 5.4 by joint degree limits

Research manuscript, December 26, 2026. Independently internally audited. No first-priority or external acceptance claim.

## 1. Main theorem and exact source

François Bienvenu, Florence Débarre, Amaury Lambert, *The split-and-drift random graph, a null model for speciation*, Stochastic Processes and their Applications 129 (2019), 2010–2048, DOI 10.1016/j.spa.2018.06.009; arXiv:1706.01015v2, https://arxiv.org/pdf/1706.01015. The author-hosted published PDF https://www.normalesup.org/~bienvenu/articles/BienvenuSPA2019.pdf p.2032 independently confirms the same Conjecture 5.4 as the preprint printed p.28. In the intermediate regime r_n→∞, r_n=o(n), it asks for positive constants α,β with

  P(α r_n≤#CC_n≤β r_n)→1.

The source's Theorem 5.1 gives the lower bound r_n/2+o_p(r_n) and the upper bound 2r_n log n+o_p(r_n log n).

Write G_(n,r_n) for their random graph, C_n for its number of connected components, D_v for vertex degrees, and f_n=n/r_n. We prove the following for all intermediate-regime sequences:
  (i) For every fixed integer ell≥1 and distinct labelled vertices v_1,...,v_ell, the vector
       (D_(v_1)/f_n,...,D_(v_ell)/f_n)
      converges jointly, with all nonnegative integer mixed moments, to independent Gamma(2, rate 2) variables.
 (ii) The empirical mean of reciprocals obeys
             (1/r_n) Σ_(v=1)^n 1/(D_v+1) →2 in probability.
(iii) Therefore P((1/2−ε)r_n≤C_n≤(2+ε)r_n)→1 for every ε>0.
In particular Conjecture 5.4 has a positive answer, with for example α=1/4 and β=3, both uniform over the allowed parameter sequences.

The one-vertex degree law and one-vertex weak limit are already Theorems 4.1 and 4.2 of the source. We credit these, prove the missing joint limits through a contraction recursion for arbitrary fixed required-edge patterns, and use these limits to establish concentration for an unbounded reciprocal statistic. The lower bound is credited to their Theorem 5.1. The value of an actual limiting constant for C_n/r_n, if one exists, is not asserted.

## 2. Exact inclusion probability for a fixed required-edge graph

The source's Proposition 2.4 represents the graph using a Kingman coalescent and Poisson deletion marks on its genealogy of unordered pairs of distinct current blocks. Conditional on the genealogy, the marks form a Poisson process of intensity r times time-length measure on pair-lines. An edge between two original leaves exists precisely when its ancestral pair-line remains unmarked before the two leaves have coalesced. The Kingman coalescent has rate one per pair of current blocks, independent waiting times, and uniform pair mergers.

For a finite simple graph F on v vertices, denote by P_F(r) the probability that all its specified edges are present among v distinct sampled vertices of G_(n,r), where n≥v. No restriction on its nonedges is imposed. This probability does not depend on ambient n. Indeed the partition process restricted to these v labels is a Kingman v-coalescent: each pair of distinct restricted blocks is in two distinct full blocks, which merge at rate one, and merging any other pair does not change the restricted partition. This is also the usual sampling consistency of Kingman coalescents. Given the full genealogy, required pair-lines among restricted blocks have exactly the ordinary time-length measure and Poisson independent increments for distinct contemporaneous lines. Marks affecting only omitted labels do not enter those trajectories. Restricting to the chosen labels therefore gives exactly the same pair-line construction with v leaves.

For an unordered pair of distinct vertices x,y of F, write F/xy for the simple graph formed by identifying x,y, deleting any loop, and replacing any parallel edges by a single edge. The two vertices need not be adjacent. If F has at least one edge then the following exact recursion holds:
          P_F(r) = [Σ_({x,y}⊂V(F)) P_(F/xy)(r)]
                         / [binomial(v,2)+r|E(F)|].                  (1)
If F is edgeless its probability is 1, including the one-vertex case.

To establish (1), condition on the first holding time of the restricted v-coalescent. It is Exp(b), b=binomial(v,2), and its merging pair is uniform independently of this holding time. During this interval every one of the |E(F)| distinct required edges has a distinct pair-line. Conditional on the full genealogical tree the probability they are all unmarked for time t is e^(−r|E(F)|t). After the merger, the required ancestral constraints become precisely the simple contraction F/xy: the identified pair's edge, if any, is satisfied once coalescence occurs, and any parallel pair requirements become a single common ancestral trajectory. Poisson independent increments on the post-merger time interval and the Markov property of the coalescent give P_(F/xy)(r) for all remaining constraints. Even if omitted lineages merged into selected full blocks during a restricted holding interval, this does not affect its time-length or the conditional no-mark factor, so integrating the full tree preserves the argument. Averaging over the uniform merger and integrating density b e^(−bt) gives (1). This proof also verifies projective consistency for the probabilities used here without requiring any independence between overlapping edges.

## 3. Sparse inclusion asymptotics: arbitrary fixed required patterns

Let c(F) be the number of connected components counting isolated vertices, and w(F)=v−c(F). We prove as r→∞
                          P_F(r)∼ A_F r^(−w(F)),                     (2)
where A_F is a strictly positive constant, with multiplicativity
                          A_(F1 disjoint-union F2)=A_F1 A_F2.        (3)
For any edgeless F set A_F=1.

Induct on the number of vertices. If F has an edge, among the contractions in (1):
* identifying vertices within a connected component reduces v by one and leaves c unchanged, hence reduces w by one. The component remains connected after contracting even a nonedge.
* identifying vertices in different connected components reduces both v and c by one, hence leaves w unchanged.

By the induction hypothesis, every same-component term in (1) is asymptotic to a positive constant times r^(−w+1), and every cross-component term is O(r^−w). At least one same-component pair exists, because F has an edge. Thus (1) proves (2) with
 A_F = (1/|E(F)|) Σ_({x,y}: x,y in same component) A_(F/xy).          (4)
This argument simultaneously proves strict positivity and the big-O upper order in (2). Constants depend only on the fixed finite pattern, not on n or r.

For multiplicativity, use induction on vertex count and take F=F1 disjoint-union F2. If both are edgeless the assertion is trivial. In (4) split the within-component contractions between F1 and F2. By induction their constants factor as A_(F1/xy) A_F2 or A_F1 A_(F2/xy). The sum of the first type equals |E(F1)| A_F1 A_F2 by (4) when F1 has an edge, and is zero with the same expression when F1 is edgeless (no within-component pairs); similarly for F2. Dividing by |E(F1)|+|E(F2)| proves (3). The induction uses only contractions to strictly smaller total vertex count, and covers isolated vertices.

Let S_a be the star with a specified center and a leaves, a≥0. For a≥1 every pair contraction is isomorphic to S_(a−1), including a contraction of two distinct leaves, which simply identifies those leaves and removes their duplicate edge. Equation (4) thus yields A_(S_a)=((a+1)/2)A_(S_(a−1)); with A_(S_0)=1,
                           A_(S_a)=(a+1)!/2^a.                       (5)

## 4. Joint fixed-vertex degree limits with all mixed moments

Fix ell, and distinguish ell labelled roots v_1,...,v_ell. Let a_1,...,a_ell be arbitrary fixed nonnegative integers and A=Σ_i a_i. If A=0 the moment claim is trivial. Expand the ordinary mixed moment ∏_i D_(v_i)^(a_i) into sums of products of edge indicators, with one terminal-neighbor label for each of the A ordered slots. Each assigned label differs from its own root. Labels may repeat between slots, or be other distinguished roots. The underlying required-edge graph F is formed on all ell roots plus all distinct nonroot labels, with duplicate edge indicators reduced to one; isolated roots remain as vertices. There are finitely many coincidence patterns determined by ell and the a_i. For each fixed pattern with v total distinct vertices the number of assignments of nonroot labels is O(n^(v−ell)). Every component contains at least one distinguished root because every nonroot is joined by at least one required edge to its root. Consequently c(F)≤ell, and v−ell≤A.

The contribution of a fixed coincidence pattern to the normalized mixed moment ∏_i (D_(v_i)/f_n)^(a_i) is bounded by
 O(n^(v−ell) r_n^(−(v−c)) f_n^(−A))
      = O(r_n^(c−ell) f_n^(v−ell−A)).                                (6)
Here (2) is applied only to a fixed pattern; the finite implicit constants are uniform over the finitely many patterns. Both r_n and f_n tend to infinity. If any coincidence occurs (including a slot using another root), then v−ell<A and its contribution tends to zero, since c≤ell. The unique all-new-distinct-slots pattern uses A distinct nonroot vertices, has (n−ell)_A assignments, and required graph equal to the disjoint union of stars S_(a_i), counting isolated stars for zero exponents. By (2), (3), (5), its normalized contribution tends to
                             ∏_(i=1)^ell (a_i+1)!/2^(a_i).           (7)
Thus every fixed nonnegative integer mixed moment converges to (7).

These are the mixed moments of independent Gamma variables of shape 2 and rate 2; each has density 4x e^(−2x) on x>0. The product measure has a moment-generating function finite on a neighborhood of zero and is uniquely determined by its moments. For completeness, marginal bounded second moments give tightness of the ell-dimensional vectors. All bounded higher mixed moments imply uniform integrability of each fixed monomial (e.g. use its squared monomial moment), so every weak subsequential limit has exactly the moments (7). Each coordinate's exponential moment at any t∈[0,2) follows by monotone convergence of its power series and the prescribed moments. Hölder then gives integrability of exp(δΣ coordinates) for any sufficiently small δ>0, so the multivariate moment-generating function is analytic near zero and uniquely determined there by all mixed moments. This identifies every subsequential limit with the independent product Gamma law, giving full convergence and proving (i). This also extends the source's Theorem 4.2(ii), which identifies only the single fixed vertex limit.

## 5. Empirical reciprocal-degree concentration

Let f=f_n and define U_v=f/(D_v+1). It is essential not to rely on a bounded-continuous empirical statistic alone, because U_v can grow when degrees are small.

First check exact uniform small-degree control from the source. Its Theorem 4.1 (preprint p.20 and published author's PDF) states for j∈{0,...,n−1}
 P(D_v=j)= [2r_n(2r_n+1)/((n+2r_n)(n−1+2r_n))]
            (j+1) ∏_(i=1)^j (n−i)/(n−i+2r_n−1).                   (8)
Since r_n→∞, eventually every product factor is at most one, the numerator is O(r_n²), and the denominator is at least a constant times n². Thus for all sufficiently large n and every j,
                     P(D_v=j)≤ C (j+1)/f².                          (9)
For every threshold M>0 we obtain the uniform integrability estimate
 E[U_v 1_(U_v>M)]
    = Σ_(j+1<f/M) (f/(j+1)) P(D_v=j)
    ≤ C/f × #{j≥0: j+1<f/M} ≤ C/M.                                 (10)
The formula automatically covers the empty sum if M≥f and is uniform in v by exchangeability.

For fixed M>0 set g_M(x)=min(M,1/x) for x>0 and g_M(0)=M. This is bounded continuous on [0,∞), indeed Lipschitz with constant M². Hence
 min(M,U_v)=g_M(D_v/f+1/f),
 and changing the argument to D_v/f changes this bounded statistic by at most M²/f, uniformly in v. By the joint degree limit for ell=2 from Section 4, the means of these truncated variables tend to E g_M(X), and the covariance of two distinct vertices' truncated variables tends to zero, where X∼Gamma(2, rate2). Therefore the variance of their empirical average tends to zero: the diagonal terms contribute at most M²/n, while the off-diagonal terms all have the same covariance by exchangeability. Its mean tends to E g_M(X), establishing convergence in probability (and L²) of the truncated average to that number.

By (10), the mean of the difference between the untruncated and truncated empirical averages is at most C/M, so its magnitude tends to zero in probability uniformly in n as M→∞ by Markov. The limiting means increase by monotone convergence to
                     E[1/X]=∫_0^∞4e^(−2x)dx=2.
Choose M large first, then n large; this proves
          (1/n) Σ_v U_v →2 in probability.
Since f/n=1/r_n, this is exactly statement (ii). This argument does not assert the untruncated reciprocal statistic has bounded second moment; it only uses uniform first-moment tails and truncated concentration.

## 6. Component bound and resolution

For every finite graph and every vertex v, let c_v denote the number of vertices in its connected component. Since D_v+1≤c_v, we have 1/c_v≤1/(D_v+1). Summing over the vertices yields the deterministic inequality
                   #CC(G)=Σ_v1/c_v≤Σ_v1/(D_v+1).                   (11)
By (ii), C_n≤(2+o_p(1)) r_n. The source's Theorem 5.1 supplies C_n≥(1/2+o_p(1))r_n for the same intermediate regime. Consequently, for every fixed ε>0, both inequalities
                     (1/2−ε)r_n≤ C_n≤(2+ε)r_n
hold jointly with probability tending to one. Taking ε=1/4 gives the claimed fixed positive α and β, for example α=1/4 and β=3, thus proving the full Conjecture 5.4. □

## 7. Prior and limitations

Exact primary source arXiv:1706.01015v2 Proposition 2.4, Theorems 4.1, 4.2, 5.1 and Conjecture 5.4 checked directly; author's published PDF independently shows same statements and conjecture wording. Conventional searches December 26, 2026 for split-and-drift connected-components conjecture proof and authors with Conjecture 5.4 yielded the original paper and summaries, with no matching proof located. These searches are limited; specialist prior art has not been exhaustively checked and research priority is unconfirmed.

The new proof does not compute the limiting component-count coefficient, distinguish component-size laws, or claim the components are dense. It resolves the specified two-sided high-probability order conjecture, supplies an improved concrete upper factor 2+o_p(1), and gives the broader fixed-pattern inclusion recursion and independent degree joint limits. It is separate from the clique-number conjecture counterexample, presented in the accompanying manuscript.