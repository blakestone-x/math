# The sharp density criterion for geometric crossing-number saturation of random simplicial complexes

**Private mathematical candidate for independent review; December 25, 2026.** The sufficiency directions for both geometric drawing models are already Theorems 11 and 36 of Hubard, Ndiaye and Solé-Pi [1]. We prove the converse by extending the component-removal mechanism of Spencer and Tóth [2] from graphs to every fixed dimension. The finite-component refinement below gives an explicit stronger deficit at every finite density and vanishing normalized crossings in the subcritical and critical hypergraph component regimes. Mathematical candidate only, no Lean or human peer review, and priority checks provisional.

## Abstract

Write X for the d-dimensional Linial–Meshulam complex on n labeled vertices with independent d-face probability p in (0,1) and all lower-dimensional faces present, for fixed d≥1. In each of the rectilinear R^(2d) and geodesic spherical S^(2d) models, let C(X) be the minimum geometric crossing number and C_n that of the complete d-skeleton. Then

C(X)=p²C_n+o_P(p² n^(2d+2))

holds **if and only if** pn^d→∞. Sufficiency is [1, Theorems 11 and 36]. For necessity and a stronger finite-density estimate, if pn^d→c∈[0,∞), then

C(X)/(p²C_n) ≤ (1−q(c)^(d+1))²+o_P(1),

where the inequality means the positive part of the difference tends to zero in probability, and q(c) is the least solution in [0,1] of

q=exp[−(c/d!)(1−q^d)].

In particular C(X)=o_P(p² n^(2d+2)) throughout finite limiting densities c≤(d−1)!, including c=(d−1)!. At c>0, the same bound holds for the normalized expectation in the limit superior, and also at c=0 if p binom(n,d+1)→∞. At every finite c, q(c)>0, so the complete-complex saturation formula fails. The component threshold here is for the hypergraph of present top-dimensional faces connected by sharing any vertex; it is not a claim about the codimension-one adjacency or cohomological thresholds of the complete-lower-skeleton complex. We do not determine the exact normalized crossing count above the hypergraph branching threshold.

## 1. Source question and deterministic geometry

Hubard, Ndiaye and Solé-Pi, *Crossing numbers of simplicial complexes*, arXiv:2610.21017v1 (14 October 2026), §1.3.2 Theorem 11 proves the stated Euclidean saturation formula under pn^d→∞ and immediately asks whether this requirement is tight. Their §4 Theorem 36 gives the spherical counterpart. For graphs (d=1), Spencer and Tóth's 2002 paper [2], Theorem 2 and proof in §2 pp.350–351, already proved the failure of saturation for every fixed positive np, in expectation, using isolated-edge removal and uniform random relabeling of a complete optimal drawing. The exact upper proportional factor (1−e^(−2c))² appears there. Thus neither the d=1 necessity mechanism nor the isolated-edge factor is claimed new. The present result extends to all fixed d, to both geometric models, and gives the sharper finite-component bound with proof at the critical component threshold.

Put r=d+1≥2 and write M=binom(n,r) for the number of potential top faces, μ=pM for the expected count. Define

D_n=(1/2) binom(n,r) binom(n−r,r),

the number of unordered pairs of disjoint top faces in the complete complex. Both drawing models have the property that in generic vertex position two independent d-simplices meet in at most one transversal interior point; simplices of lower dimension have no nontrivial crossings, and top faces sharing vertices meet only in their common face. For Euclidean affine simplices, any nontrivial intersection beyond the shared face gives an affine dependence among the at most 2d+1 vertices of intersecting/shared faces, contradicting generic affine position. A pair of disjoint d-simplices in 2d dimensions has at most one transversal interior intersection. For spherical simplices the corresponding argument uses linear general position in R^(2d+1) and the intersection of positive cones; a pair of independent d-face spans meets in one line and the two antipodal directions cannot both lie in either pointed positive cone. These are exactly the geometric models considered in [1]; their Remark just before Theorem 36 also states the at-most-one count.

For n≥2d+3,

C_n ≥ binom(n,2d+3)/(n−2d−2)
    = n^(2d+2)/(2d+3)! + O_d(n^(2d+1)).                 (1)

This is [1, proof of the bounds in Theorem 6], using the classical van Kampen–Flores obstruction on every set of 2d+3 vertices and double counting, since a crossing uses 2d+2 vertices. The independent-pair crossing lower bound applies to either geometric model; in the spherical case remove a point outside the finite union of simplex images and use the ambient homeomorphism to R^(2d). Always C_n≤D_n. Thus C_n is of order n^(2r) with positive lower and upper constants depending only on d.

For any deterministic r-uniform set of m top faces Y on at most n vertices, place its vertices into the n positions of a generic crossing-minimal complete drawing, choosing a uniform injection. For each independent pair of faces the image is a uniform unordered independent pair of top faces. Its crossing probability is exactly C_n/D_n; other pairs cannot cross. Therefore there exists such a drawing with

C(Y) ≤ binom(m,2) C_n/D_n.                                (2)

The minimum C_n exists: every generic drawing has an integer crossing count in the finite nonempty set {0,...,D_n}, hence some drawing attains the least value. This random-relabeling argument is the direct higher-dimensional analogue of [2, p.351], and applies on the sphere too.

Call a component the vertex-connected component of the hypergraph consisting of just the present r-sets, ignoring the complete lower skeleton. Thus any two faces in different components have disjoint supports. For a fixed integer K≥1, delete every component having at most K top faces. Write m for the total present face count, m_K for the count in the retained components, and L_K=m−m_K. Draw the retained hypergraph using (2). In Euclidean space put each deleted component's vertices in a separate small ball with convex closure, disjoint from the bounded convex hull of the retained drawn vertices and all other such balls. In spherical space the finite union of retained top-face geodesic images is compact and has surface measure zero. Its open complement contains finitely many pairwise disjoint tiny closed caps of angular radius less than π/2, one for each deleted component. Each cap can hold a generic configuration; its faces, normalized positive hulls of its vertices, remain in the cap. Both models permit choosing locations so that the complete resulting vertex configuration, including unused vertices, is in global general position: each new point avoids finitely many proper affine or linear spans of already chosen points, and the permitted open balls/caps are nonempty. Remaining transversality can be enforced by sufficiently small generic perturbation, preserving all finite strict separation and pair-crossing statuses of the original generic configuration.

All lower-dimensional faces of the original complex are now drawn with their specified vertices. They cause no extra nontrivial crossing by general position, even when a lower face uses vertices of different hypergraph components. The retained component drawing is unchanged up to a generic perturbation, all cross-component top-face crossings with removed components are absent, and each removed component with ℓ≤K faces makes at most binom(ℓ,2)≤(K−1)ℓ/2 crossings. Consequently

C(X) ≤ binom(m_K,2) C_n/D_n + (K−1)L_K/2.                 (3)

This does NOT use an unjustified general spherical subadditivity claim: [1, §1.4] warns that arbitrary optimal spherical drawings cannot generally be relocated into disjoint balls. Our deleted components are small, and they are redrawn from scratch in tiny caps, paying the explicit quadratic cost in their face count.

## 2. Face-rooted local hypergraph law at finite limiting density

Assume pn^d→c<∞. Condition on a specified r-set S being a present top face. Explore its hypergraph vertex component by a breadth-first search initialized with the r vertices of S; ignore the already present initial face when counting additional edges. At each new visited vertex expose every not-yet-exposed r-set containing it. For a bounded exploration, the number of such candidate sets having no previously discovered vertex besides the visited one is

binom(n−O_{r,K}(1),r−1).

Their indicators are independent Bernoulli(p) conditional on all past exposures: the current vertex is previously unprocessed, and the candidate sets avoid all earlier processed vertices, so none has been tested yet. The number of successful new edges at this vertex converges to an independent Poisson variable of mean λ=c/(r−1)!=c/d!.

The local approximation can be formulated precisely with any fixed exploration cap K: stop if more than K hyperedges, including the root, have been found, or if the queue empties. Process trials in deterministic lexicographic order and stop the entire search as soon as K+1 successes are found. Before stopping the number of discovered vertices is bounded by r(K+1) and the number of processed vertices by the same value. For each processed vertex, the number of candidate sets containing at least one other previously discovered vertex is O_{r,K}(n^(r−2)). A union bound over the bounded number of processed vertices and the probability p gives O_{r,K}(p n^(r−2))=O(1/n) for any successful such extra edge (excluding the root and already discovered edges). This bound uses only conditional independence of untested edges; tested ones are either absent or already recorded. Additionally, within one processed vertex's successful sets, stop after at most K+1 and note that overlap between their other r−1 vertices has probability O_{r,K}(1/n); for instance, conditional on a fixed count ≤K+1 among all unused candidates, the successful sets are a uniformly sampled subset, and if there are >K+1 one may instead expose them in a fresh uniform random order and keep only the first K+1. The event of hitting the cap is already decided by that count; the particular identities are irrelevant on that terminal step. Thus away from probability o(1), each revealed non-root edge brings exactly r−1 new vertices. The bounded sequence of conditional binomial offspring laws converges uniformly to the Poisson law; inductively couple the bounded exploration with a branching process in which vertices independently produce Poisson(λ) new groups, each of r−1 children.

Let B_K(c) be the probability that this branching forest, started at r individual ancestors and supplemented by the connecting initial face, contains at most K hyperedges in total, the initial face included. We have proved

P(component of S has ≤K edges | S present) → B_K(c).      (4)

For two disjoint specified root faces S,T conditioned both present, perform the two capped explorations together. Before they finish, the newly discovered set sizes are bounded by a constant depending on r,K. The same estimates show that a successful tested edge meeting both exploration sets occurs with probability O(1/n). More explicitly, start with both disjoint root sets in the discovered list; any untested edge meeting another discovered vertex is a bad success, and a candidate entirely outside both explored sets except for its processed vertex has the fresh independent binomial law above. Thus, conditioned on S,T present, their local size-at-most-K indicators converge jointly to two independent copies, with probability B_K(c)² that both are one. We have not assumed independence of the original finite component events.

Let L_K count faces in components having ≤K edges. Write L_K=Σ_S I_S, with I_S the indicator that the potential face S is present and its component qualifies. By (4),

E L_K = μ(B_K(c)+o(1)).

For disjoint distinct S,T the just-proved joint approximation gives E[I_S I_T]=p²(B_K(c)²+o(1)), uniformly by label symmetry. There are O_r(n^(2r−1)) pairs of distinct intersecting potential faces, and for each E[I_S I_T]≤p² because the two edge indicators are independent. Diagonal contributions are at most μ. As M=Θ_r(n^r), expansion of E L_K² now yields

Var(L_K) ≤ μ+o(μ²)+O_r(μ²/n).                            (5)

When μ→∞, Chebyshev yields L_K/μ→B_K(c) in probability, while m/μ→1 by the binomial law.

The branching forest is finite exactly when all r vertex-rooted processes become extinct. The ordinary single-vertex offspring pgf is exp[λ(s^(r−1)−1)], since the number of groups is Poisson. From the iteration of this pgf at zero, the extinction probability is its smallest nonnegative fixed point q, and hence

lim_(K→∞) B_K(c)=q^r,     q=exp[−λ(1−q^(r−1))].           (6)

The pgf is strictly convex for λ>0, with derivative λ(r−1) at one. If λ(r−1)≤1, the only fixed point in [0,1] is one (also true for λ=0); if λ(r−1)>1 there is a smaller positive fixed point. Positivity always follows from q≥exp(−λ)>0. Equivalently q=1 exactly when c≤(d−1)!.

This derivation is standard finite-radius branching approximation, proved here to avoid relying on a full hypergraph giant-component theorem or its critical-window estimates; the new role is the quantitative crossing bound.

## 3. Crossing deficit, sparse endpoints and exact iff

Suppose first μ→∞. For each fixed K, divide (3) by p²C_n. Since D_n~M²/2, m_K/μ→1−B_K(c), and p²C_n is of order μ² by (1), we obtain

C(X)/(p²C_n) ≤ (1−B_K(c))²+o_P(1).                        (7)

Indeed the discarded-component contribution is O(Km/μ²)=o_P(1) for fixed K. For any desired tolerance first choose fixed K large by (6), then let n→∞ in (7). This proves the claimed upper bound (1−q^r)²+o_P(1), with no interchange of random and growing exploration caps.

If μ remains bounded along a subsequence and pn^d→c<∞, necessarily c=0 because μ~pn^(d+1)/(d+1)!=n(pn^d)/(d+1)!. The expected number of intersecting distinct present face pairs is O_r(n^(2r−1)p²)=O_r(μ²/n)→0. Thus with probability tending to one all present faces have pairwise disjoint vertex sets, and C(X)=0 in either model by placing each face in a disjoint tiny ball or cap. This proves convergence of the normalized crossing number to zero in probability even if p²C_n→0; p>0 and n sufficiently large ensure the division is meaningful. Combining the bounded and diverging μ cases by subsequences proves the upper bound at c=0 for every sequence, including oscillating μ.

At any finite c, q>0 and so the upper bound is strictly below 1. For every sequence for which pn^d fails to tend to infinity, there is a subsequence on which pn^d is bounded, then a further one converging to some finite c≥0. The ratio C(X)/(p²C_n) fails to tend to 1 along it. By (1), p²C_n has the same order as p² n^(2d+2); hence the source's saturation equality would imply that ratio tends to 1. This proves necessity for both metrics.

The sufficiency is exactly [1, Theorems 11 and 36]: not reproved or claimed independently. Therefore the criterion pn^d→∞ is necessary and sufficient.

For μ→∞ the bound also holds for the limit superior of expectations. The deterministic C(X)≤binom(m,2) and (1) give C(X)/(p²C_n)≤O_d((m/μ)²). The binomial fourth-moment bound E m^4/μ^4=O(1) holds uniformly when μ≥1 by expressing the fourth moment as a finite linear combination of factorial moments E(m)_j≤μ^j. Thus the normalized counts are uniformly integrable. Combine with (7), taking positive parts and then K→∞. No expected-ratio claim when μ remains bounded or tends to zero is necessary for the source convergence in probability.

As a sanity check, K=1 in (7) yields B_1(c)=exp(−rλ), the probability all r root vertices have no additional groups, so the explicit simpler bound is (1−exp(−(d+1)c/d!))². At d=1 this is exactly the isolated-edge factor of Spencer–Tóth [2]. The sharper q includes all finite tree components in the limiting branching law.

## 4. Scope and prior record

[1] A. Hubard, C. S. Ndiaye and O. Solé-Pi, *Crossing numbers of simplicial complexes*, arXiv:2610.21017v1, https://arxiv.org/html/2610.21017v1 . Theorems 11 and 36, exact density sufficiency, §1.3.2 immediately following Theorem 11 states tightness as an open expectation. Theorem 6 proof gives the complete-complex lower bound used here. Their §1.4 caveat about spherical disjoint unions is respected.

[2] J. Spencer and G. Tóth, *Crossing numbers of random graphs*, Random Structures & Algorithms 21 (2002), 347–358, DOI 10.1002/rsa.10053, https://page.math.tu-berlin.de/~felsner/Lehre/SemProbMeth/04-Spencer%2BToth.pdf . Theorem 2(1–9) and §2 pp.350–351: graph critical/subcritical normalization and finite-density non-saturation; explicit isolated-edge mechanism and quantitative (1−e^(−2c))² factor in expectation; proposed improvement by all finite tree/unicyclic outside components. This article is the direct conceptual prior. We claim only the extension to every d, both geometric settings and the sharper probability/expectation finite-component formula with a self-contained local-law derivation, not a first discovery of the mechanism or graph-level strict gap.

Internal GitHub code search exact 2610.21017 returned zero at the time of work. Conventional author/title/identifier queries, targeted high-dimensional random hypergraph crossing and finite-density converse queries, and indexed Hexagon/EvidencePress/LeftToSolve queries located the primary source [1] and predecessor [2], not an exact later converse in all dimensions. Independent direct WRS catalog gate, 12,447 works: exact 2610.21017, full title 'Crossing numbers of simplicial complexes', and 'simplicial complexes crossing isolated faces' all returned zero. This is provisional only, not proof of priority. Absolute priority remains unestablished. Classical branching process extinction, first/second moment counting, and van Kampen–Flores obstruction are expressly prior. No external communications or repository edits by the author of this private note.

**End of candidate.**
