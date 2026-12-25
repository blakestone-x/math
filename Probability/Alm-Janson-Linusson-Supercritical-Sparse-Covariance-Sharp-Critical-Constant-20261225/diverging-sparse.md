# Negative directed-path covariance for every diverging sparse mean degree

Candidate research manuscript, Blake Stone, December 25, 2026. Independent cold mathematical and priority audits required.

## 1. Result and relation to the source

Fix distinct a,s,b in the annealed oriented G(n,p), with each unordered pair independently carrying either arc with probability q=p/2 and no arc with probability 1−2q. Write A={a reaches s}, H={s reaches b}. Let d=nq, z=(1−q)^(n−1). Alm, Janson and Linusson's 2014 Open Problem 1.3 (EJP 19, paper69, DOI10.1214/EJP.v19-2725, arXiv1304.2016, p.3) asked for negative covariance at p of order log(n)/n and more broadly to understand the gap beyond their subcritical method and before their earlier fixed-p result. Their 2011 RSA39, 486–506, DOI10.1002/rsa.20358, arXiv0906.0720, establishes the fixed-p sign change at p≈1/2.

We prove a uniform asymptotic along every diverging sparse mean sequence, including arbitrarily slow divergence:
**Theorem.** If q=q_n→0 and d=nq→∞, then
Cov(1_A,1_H) = −(1−q)^(2n−2) [1−exp(−nq²)](1+o(1)).        (1)
In particular it is negative for all sufficiently large n along every such sequence. When nq²→0 the bracket is asymptotic to nq². When nq²→a∈(0,∞) it tends to 1−exp(−a), and when nq²→∞ it tends to one.

This combines the full logarithmic regime and faster growth with the previously delicate slower-than-logarithmic divergence. In conjunction with the separately established fixed-supercritical-degree coefficient, it rules out additional critical-zero sequences in the sparse regime with n p→∞. The fixed-d→1 critical window is not addressed by this theorem; no claim that the previously conjectured ordered second critical probability is fully settled is made.

## 2. Rooted-set count, notation and reduction

For any v let C_v^+,C_v^- denote its forward/backward reachable sets including v. If an exact set S of size k is reachable it contains a directed spanning tree oriented away from/towards v, and forbids all boundary arcs in the indicated direction. The tree uses internal unordered pairs, independent of the boundary pairs. Cayley's formula therefore gives
P(|C_v^±|=k)≤binom(n−1,k−1) k^(k−2) q^(k−1) (1−q)^[k(n−k)], k≥2.    (2)
The prefactor is bounded by e(e d)^(k−1). If 2≤k≤min(n/2,1/q), the final factor is at most z^k exp(2k) because (1−q)^[−k(k−1)]≤exp(2qk(k−1)). If 1/q<k≤n/2, the full bound is at most e exp(−dk/4) for all large n (use exp(−dk/2) and log(ed)=o(d)), and summing gives O(n exp(−n/4)). The size-one probability is z.

Let F=A^c,G=H^c, so their covariance equals that of A,H. On F, C_a^+ and C_s^- are disjoint, because otherwise a reaches s, and likewise on G for C_s^+, C_b^-. Each failure therefore has a witnessing set of size≤n/2, which excludes the other root.

Let r=(1−2q)/(1−q)^2, and B=1−r^(n−1). Then B∼1−exp(−nq²), B comparable to min(1,nq²), and q/B→0 because d→∞,q→0. We prove that the covariance is −z²B(1+o(1)). First consider d≤2log n, with d→∞. In this range nq²=d²/n→0 and z∼exp(−d) uniformly. Choose
L=ceil(10 log n/d)+2.
Then L=O(log n/d+1), L≤n/2 for large n, and q L²=O(log² n/(dn))=o(1). From (2) and the split just described, for any vertex,
P(L<|C_v^±|≤n/2)=O(z (C d z)^L)+O(n exp(−n/4))=o(nq² z²).      (3)
Indeed Cd z≤exp(−d/2) for all large d, so the first bound is O(z n^−5), negligible since z≥n^−2(1+o(1)) and nq²=d²/n. The exponential term is negligible too.

Define truncated flags X={|C_a^+|≤L,s∉C_a^+}, Y={|C_s^-|≤L,a∉C_s^-}, Z={|C_s^+|≤L,b∉C_s^+}, W={|C_b^-|≤L,s∉C_b^-}. Then replacing F,G by F'=X∪Y, G'=Z∪W changes their covariance by o(nq² z²), using (3) and the small-witness property. Expand exactly
1_F'=1_X+1_Y−1_X1_Y and 1_G'=1_Z+1_W−1_Z1_W.        (4)
Each of the nine covariances now sums joint-minus-product probabilities over exact reachable-set assignments for one or two flags from each group. Within either group the sets of its two flags are disjoint, because their simultaneous occurrence implies the respective failure. We do not drop any of the terms of (4) absolutely without treating their interactions.

## 3. Generic assignments: finite relative interaction bound

A combined exact-set assignment is generic when the groups have disjoint sets except that Y,Z, if selected, share their common root s and no other vertex. Write V for the union, v=|V|≤4L. Let k_1,...,k_h be the selected set sizes, h∈{2,3,4}. For a generic assignment, the sum K=∑k_i equals the number of distinct vertex/direction incidences (the common root s counts twice). For each event group, all internal reachability events are independent of its boundary constraints. The joint/product ratio is estimated as follows.

If there is no shared root, only unordered pairs with both endpoints in V can occur in both groups' boundary constraints. None of either group's internal unordered pairs is used by the other. Each shared boundary pair has absence ratio 1+O(q) (there may be some directions forbidden twice; absence probabilities are 1,1−q,1−2q). As qv²=o(1), the full ratio is 1+O(qv²). If Y,Z share s, all n−v pairs from s to V^c supply the joint/product ratio r; other shared boundary pairs lie in V and produce factor 1+O(qv²).
The only internal unordered pairs used by the other group's boundary are between s and another vertex in its forward/backward set, on which the added forbidden arc points into s in the forward case, out of s in the backward case. Such an arc is irrelevant to any relevant simple root path. Given absence of its opposite relevant direction, the internal reachability event does not distinguish the reverse arc from a neutral pair. Its conditional probability given reachability is consequently at most q/(1−q). A union bound over O(v) such arcs changes internal probabilities by factor 1+O(qv), and removal of the original separate boundary factors for these pairs similarly costs 1+O(qv). Internal pairs of the two groups are disjoint. Thus the full ratio is r^(n−v)(1+O(qv²)). Since 1−r^(n−v)=O(nq²), in all generic cases
|P(E_A∩E_B)−P(E_A)P(E_B)|≤C(nq²+qv²) P(E_A)P(E_B).       (5)
Zero product probabilities give zero joint probabilities, so that case needs no ratio.

We sum the product probabilities using a size bound uniform even though L can grow. Within each group the selected sets are disjoint. For each size tuple across both independent group copies, count internal rooted trees by Cayley, choose each root's k_i−1 other vertices in at most binom(n−1,k_i−1) ways, and demand the selected internal tree arcs. For every directed vertex incidence in either independent copy, all boundary arcs to vertices outside the union V must be absent. Thus the total forbidden count across copies is at least K(n−v), including multiplicities across copies. Internal prescribed arcs are disjoint from these external pairs. Their absence probability is ≤(1−q)^[K(n−v)]≤C z^K since q v K=o(1), uniformly. It follows for the sum of product probabilities at fixed sizes (for generic or for unrestricted allowed assignments in the independent-copy calculation) that
sum P(E_A)P(E_B) ≤ C ∏_{i=1}^h [(C d)^(k_i−1) z^(k_i)].       (6)
For clarity, for a completely unrestricted independent-copy product we may use each copy's own union and sum of sizes, so the same estimate holds regardless of possible cross-group overlaps; its maximum union size is still ≤4L and counting labels per group only enlarges the bound. No joint-event estimate is asserted by (6).

Since d z→0, geometric summation of (6) shows that summing (1+v²) times these products over tuples with K≥3 gives O(d z³): for h=2 at least one set has size≥2, supplying an extra factor O(dz), whereas h≥3 already supplies z³; adding any polynomial in K of fixed degree preserves these bounds. Therefore (5) implies that the full generic contribution excluding singleton pairs is
O((nq²+q)d z³)=o(nq² z²).           (7)

## 4. Rare joint assignments: directed union count with small exponential base

Every nongeneric assignment has a rare overlap between two distinct-root sets, or an intersection of Y,Z beyond s. For the actual joint probability choose internal rooted directed trees for all its selected sets; let D be their directed union, with v vertices, e arcs, t undirected connected components, R distinct specified roots (R≤3), j=e−v+t≥0 forest excess. Since every component contains at least one root, t≤R. In the first overlap case t≤R−1; in the second case the two required trees contain a directed cycle, so j≥1 (no reciprocal arcs are allowed in the actual graph). Thus R−t+j≥1 for every rare joint contribution.

Once D and the specified roots/directions are given, the assigned sets are uniquely determined by reachability in D: each tree reaches its entire set, and any path of D escaping that set would contradict its forbidden boundary. This uniqueness allows us to count possible directed union graphs, not numbers of tree choices or membership colors.

There are at most binom(n−R,v−R) choices for V. Count possible directed unions by selecting an underlying spanning forest with t components, orienting its v−t edges, then adding j arcs. There are at most (v+1)^(v−1) labeled forests (add a new root connected to the smallest label of every component, injecting into trees on v+1 vertices), 2^(v−t) forest orientations, and at most (v²)^j choices for additional arcs. Each prescribed directed union occurs on its internal pairs with probability q^e. Every vertex in V belongs to at least one assigned direction, so at least v(n−v) distinct directed arcs between V and V^c must be absent; their probability is at most (1−q)^[v(n−v)]≤C z^v as qv²=o(1). Internal and external pairs are independent. As (v+1)^(v−1)/(v−R)!≤C (1+v)^3 exp(v) for fixed R≤3, the bound summed over all embeddings of such unions of sizes v,t,j is at most
C (1+v)^3 (2 exp(1) d z)^v n^(t−R) (d v²/n)^j.          (8)
We used (2d)^−t≤1 for large d. Enumerating possible forest decompositions only overcounts, which is harmless for these bounds.

Here ζ=2 exp(1) d z→0, and d v²/n=o(1) uniformly for v≤4L; j≤4L. For v≥3 sum (8) over t≤R,j≥0 with R−t+j≥1. If t<R, the n factor is ≤n^−1 and the j sum is bounded by 2. If t=R, j≥1 and its sum is O(d v²/n). Hence the combined bound over v≥3 is
O((d/n) sum_{v≥3} (1+v)^5 ζ^v)=O(d ζ³/n)=O(d^4 z³/n)=o(nq² z²),       (9)
using d² z→0. For rare v=2, if R=1 only Y,Z at s can be selected; to be rare they both share the other vertex, requiring opposite internal arcs on the same pair, impossible. If R≥2 the two vertex labels are fixed roots (R=2), and at least one prescribed internal arc occurs because a nongeneric overlap between distinct roots cannot arise with singleton sets. At least two directions/vertices impose external cuts, so its contribution is O(q z²)=o(nq² z²). There are only boundedly many such patterns. Rare v=1 is impossible, since its only admissible pair is singleton Y,Z sharing s generically. This covers the entire actual-joint rare part.

## 5. Rare independent-product terms

In the independent copies, conditional on the sizes of a group's selected exact sets, labels are uniform over the disjoint configurations obeying its root exclusions. This follows by exchangeability under permutations fixing the group's distinguished roots; the other group's distinct outer root (when unselected in this group) is exchangeable with ordinary free labels. Therefore the conditional probability of any extra equality between groups beyond the forced s coincidence is O(v_total²/n), where v_total=∑ k_i≤4L. Indeed enumerate equalities between a nonroot free-label choice in one group and one in the other, or one free choice hitting an allowed distinct fixed root of the other; each opportunity has probability at most 1/(n−3), since the groups are independent samples of label configurations. A forbidden root hit has probability zero. All assignments termed rare have at least one such extra equality. Also v_total≥3 in such an assignment, as two singleton roots either are distinct or share only s (generic). Multiplying by product weights (6) and summing size tuples gives total rare independent-product part O(d z³/n)=o(nq² z²). 
This bounds the full rare covariance contribution by (9) and the v=2 estimate together with this product estimate. We do not assume any fixed sign of the rare covariance.

## 6. Surviving singleton covariance and slower-than-logarithmic completion

Only the four generic assignments with one singleton flag from each group survive to order nq² z². Write O_v for no outgoing arc, I_v no incoming arc. Their marginal probabilities are z. The singleton pairs in (4) are (O_a,O_s), (O_a,I_b), (I_s,O_s), (I_s,I_b), all with positive sign. Their exact joint probabilities are respectively z²r, z²/(1−q), z²r^(n−1), z²r. Thus their sum of covariances equals
z² [2(r−1)+(1−q)^−1−1 + r^(n−1)−1].
For d≤2log n with d→∞, r^(n−1)−1∼−nq², and the other terms are O(q²+q)=o(nq²). Equations (3)–(9), including the rare product bound, prove Cov(A,H)∼−nq² z², which equals (1) in this range. The proof is uniform along arbitrary sequences satisfying d→∞,d≤2log n; in particular it includes d growing more slowly than every positive multiple of log n.

## 7. Faster sparse divergence (absolute cut argument)

For completeness suppose d>2log n, q→0. Then n z→0; and with B=1−r^(n−1) comparable to min(1,nq²), we have q/B→0, z/B→0, d² z/B→0. The last claims follow by comparing d²/n to one: for nq²≤1, d² z/B≤C n z→0, while for nq²≥1, d² z/B≤C d² z→0 because z≤exp(−d+q). Likewise z/B≤C n z/d² in the first case and vanishes in the second. 
From (2) and its split we obtain P(3≤|C_v^±|≤n/2)=O(d²z³)+O(n exp(−n/4))=o(z²B), and P(|C_v^±|=2)=O(d z²). Here the n exp(−n/4) error is negligible since q→0 and B≥C min(1,d²/n). 
Use F_0=O_a∪I_s, G_0=O_s∪I_b. Each has marginal probability 2z−z²/(1−q). Their joint probability equals the sum of four pair-intersection probabilities up to O(z³), because overlapping two of those intersections requires at least three singleton constraints, forbidding at least 3(n−1)−3 distinct directed arcs. The same exact calculation of Section 6 therefore shows Cov(F_0,G_0)∼−z²B by q/B→0,z/B→0.

The differences between F,G and their singleton subsets have marginal probability O(dz²)+o(z²B). As P(F),P(G)=O(z), the product-probability discrepancy is O(dz³)+o(z³B)=o(z²B). For the joint discrepancy it suffices by reversal symmetry to bound P((F\F_0)∩G). Outside the negligible events with a witnessing component of size in [3,n/2], take sets S,T with |S|=2 and |T|=1 or2 giving the requisite obstructions, the roots as in X,Y and Z,W with their exclusions. Each size-two set requires its one internal arc.
* If T is a singleton and the cuts are opposite directions or same-direction nonnested, at least 3n−O(1) distinct boundary arcs are forbidden; there are O(n) choices and one required internal pair, so O(nq z³). Same-direction nested cuts of sizes2 and1 have distinct fixed roots, determine S uniquely, forbid at least 2n−O(1) arcs and contribute O(q z²).
* If |T|=2,S≠T, same-direction union size≥3, opposite directions have summed size4 and at most four overlapping forbidden arcs. At least 3n−O(1) are forbidden, there are O(n²) choices with two distinct mandatory internal unordered pairs; contribution O(n²q²z³).
* If |T|=2,S=T, same-direction equality is impossible by the root exclusions; opposite directions give at least 4n−O(1) forbidden arcs, O(n) choices, at least one mandatory internal pair, hence O(nqz⁴).
These forbidden counts follow since same-direction cuts together forbid the appropriate arcs from every vertex of their union to outside; opposite-direction forbidden lists overlap only on arcs from the outward set to inward set. Removing the at most four forbidden arcs on required internal pairs before applying pair independence changes estimates only by a bounded factor. Incompatible arcs have probability zero. Thus the joint discrepancy is o(z²B)+O(qz²+dz³+d²z³+dz⁴)=o(z² B). This proves Cov(F,G)∼−z²B in the faster regime. 
The result extends to an arbitrary sequence q→0,d→∞ by splitting its indices into d≤2log n and d>2log n; both estimates have the same asymptotic (1), with B∼1−exp(−nq²).

## 8. Source and priority

Primary AJL2014 EJP19 paper69, DOI10.1214/EJP.v19-2725, arXiv1304.2016, published Open Problem 1.3 p.3; original fixed-p and second-critical conjectures AJL2011 RSA39 486–506, DOI10.1002/rsa.20358, arXiv0906.0720. The exploration/span-tree bound is classical, as are Cayley and elementary forbidden-arc probabilities. This proof's novelty is cancellation of all bounded or logarithmically growing cut interactions uniformly with d→∞, which extends the positive-logarithmic-multiple and above-connectivity regimes. Direct WRS exact source IDs1304.2016,0906.0720 had zero matches, title searches produced only unrelated longest-path or directed polymer/resetting results, and full-text Alm Janson Linusson critical probability random orientations / second critical probability 7.5 gave zero pages among 12,635 PDFs on December25 2026. Indexed primary/conjecture searches found no known diverging-mean asymptotic; priority provisional. No formal or expert verification claimed.
