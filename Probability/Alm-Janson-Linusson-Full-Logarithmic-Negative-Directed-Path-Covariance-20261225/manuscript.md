# Directed-path covariance is negative throughout the logarithmic sparsity scale

Candidate research manuscript, Blake Stone, December 25, 2026. Independent cold mathematical and priority audits required before publication.

## 1. Source problem and statement

Alm, Janson and Linusson, *First critical probability for a problem on random orientations in G(n,p)*, Electron. J. Probab. 19 (2014), paper 69, DOI 10.1214/EJP.v19-2725, arXiv:1304.2016, fix three distinct vertices a,s,b of G(n,p), orient each present edge independently uniformly in either direction, and study the annealed covariance between A={there is a directed path from a to s} and H={there is a directed path from s to b}. Their Theorem 1.1 settles the first critical probability at approximately 0.3617/n; their Open Problem 1.3 (published p.3) additionally asks for negative covariance when p is of order log(n)/n. The latter question was explicitly left open, together with the location of the second critical probability (conjectured about 7.5/n) and the total number of critical probabilities.

Here we settle the entire logarithmic-order sign regime, with exact leading coefficient, using connected-cut interaction cancellation. This extends the simpler absolute-cut estimate when nq−log n→∞. We give both a statement uniform for any sequence in bounded positive logarithmic multiples, and the sparser-to-denser crossover above connectivity.

**Theorem.** Set q=p/2, d=nq, z=(1−q)^(n−1), and let n tend to infinity. Suppose 0<c_0≤d/log n≤c_1<∞ for fixed constants. Then
Cov(1_A,1_H) = −n q² z²(1+o(1)).      (1)
In particular, for every fixed c>0 and p=2c log(n)/n,
Cov(1_A,1_H) ~ −c² (log n)² n^(−1−2c)<0.      (2)

The little-o is uniform for c_0≤d/log n≤c_1. Moreover, when q→0 and d−log n→+∞, without an upper logarithmic bound, the covariance satisfies
Cov(1_A,1_H)=−z²(1−exp(−n q²))(1+o(1)).       (3)
The main new proof below establishes (1)–(2) for every positive logarithmic multiple, including those below connectivity. We also prove (3) for completeness in Section 7. No location of the second critical probability on the fixed-d scale and no total-number-of-zeros assertion is made.

Every unordered pair independently carries either of the two possible directed arcs with probability q each, and carries no arc with probability 1−2q. Both arcs cannot coexist. Throughout we work in this exact annealed model.

## 2. Small rooted reachability sets and truncation

For any vertex v, write C_v^+ for its forward reachable set, including v, and C_v^- for its backward reachable set, including v. If C_v^+=S of size k, all outward boundary arcs S→S^c are absent and the induced directed graph on S has a spanning tree oriented away from v. Conversely those two properties imply exact equality C_v^+=S. The corresponding statement for C_v^- uses the reversed directions. The tree can be obtained by assigning each reached vertex other than v a predecessor on a shortest path (in the appropriate directions). There are k^(k−2) labeled trees on a fixed k-set for k≥2, each uniquely oriented away from (or toward) the root. These internal tree arcs are independent of all boundary pairs. Hence
P(|C_v^±|=k)≤binom(n−1,k−1)k^(k−2)q^(k−1)(1−q)^[k(n−k)], k≥2.     (4)

For k=1 the probability is z. The combinatorial prefactor in (4) is at most e(e d)^(k−1) by binomial and elementary power bounds. For 2≤k≤min(n/2,1/q), the boundary term is at most z^k exp(2k), since (1−q)^[−k(k−1)]≤exp(2qk(k−1)) when q≤1/2. For 1/q<k≤n/2 the full bound (4) is at most e exp(−dk/4) for all large n: use the boundary estimate exp(−dk/2) and log(ed)=o(d). The latter range contributes O(n exp(−n/4)). Thus for any fixed integer K≥2,
P(K<|C_v^±|≤n/2)=O_K(d^K z^(K+1))+O(n exp(−n/4)).      (5)
This follows by geometric summation in the former range, since dz→0. In the logarithmic band of (1), choose K>2+1/c_0 once and for all. Then the right side of (5) is o(nq² z²), uniformly in that band: the first ratio is O_K(n d^(K−2) z^(K−1)), which tends to zero because z≤e^(−d+q)≤C n^(−c_0) and d=O(log n). The exponential remainder is negligible against this polynomial scale.

Let F=A^c and G=H^c; their indicator covariance equals that of A,H exactly. On F, the sets C_a^+, C_s^- are disjoint, since otherwise concatenating the corresponding paths creates a path from a to s. Therefore one has size≤n/2, and each excludes the other root. Likewise on G the sets C_s^+, C_b^- are disjoint and exclude the other root.

Define F_1={|C_a^+|≤K and s∉C_a^+}, F_2={|C_s^-|≤K and a∉C_s^-}, and G_1={|C_s^+|≤K and b∉C_s^+}, G_2={|C_b^-|≤K and s∉C_b^-}. Put F'=F_1∪F_2 and G'=G_1∪G_2. Then F'⊆F, G'⊆G, and (5), applied to these four rooted sets, bounds
P(F\F')+P(G\G')=o(nq² z²).         (6)
By the elementary bound for changes of covariances of indicators, (6) allows replacement of F,G by F',G' with additive error o(nq² z²). We use exact finite inclusion-exclusion:
1_F'=1_F1+1_F2−1_F1 1_F2,
1_G'=1_G1+1_G2−1_G1 1_G2.           (7)
It is important not to discard triple or quadruple probabilities individually below connectivity, because such probabilities can exceed the target covariance. We will estimate each of the nine covariances from (7) by its joint-minus-product difference.

## 3. Exact cut assignment expansion and a general estimate

A term in (7) specifies one or two roots and directions from a single group. Expand it as the sum of indicators over all allowed exact reachable-set assignments, each set size≤K and obeying its stated endpoint exclusion. Assignments with a product of two cuts in the same group must give disjoint sets, because both events imply the corresponding failure F or G; other assignments have probability zero. Distinct assignments for each term are exclusive, because each set is an exact reachable set. Thus each covariance between two terms in (7) is a sum over pairs of allowed assignments of
P(E_A∩E_B)−P(E_A)P(E_B),              (8)
where E_A and E_B prescribe one or two exact reachable sets from their respective groups, and each group internally has disjoint sets. There are finitely many assignments for every n.

For one combined assignment let U be the union of its sets, u=|U|. Let R be the number of distinct specified root labels (a,s,b as applicable). Let B_* be the number of distinct pairs (v, direction) for which v belongs to at least one assigned set in that direction; thus B_* counts a vertex once if only one direction is assigned to it, twice if both directions are assigned. For every such pair, all arcs in that direction between v and vertices outside U are forbidden by the corresponding cut. Therefore at least B_*(n−u) distinct forbidden arcs between U and U^c are imposed. An arbitrary collection of k forbidden directed arcs has absence probability at most (1−q)^k: the two forbidden directions on one unordered pair have absence probability 1−2q≤(1−q)²; different pairs are independent.

Each exact-set event requires a rooted oriented spanning tree internal to that set. For sets of size≤K we may sum over their finitely many possible tree assignments, with a number bounded solely by K (at most four sets). Let e be the number of distinct ordered arcs demanded by these trees, retaining both directions if both are demanded. In the joint model oppositely directed demands on the same pair may be incompatible; then the probability is zero and the following upper bound still holds. Otherwise the demanded arcs occur with probability q^e. All tree arcs are internal to U and independent of the boundary constraints between U and U^c. Consequently
P(E_A∩E_B)≤sum_over_tree_assignments q^e (1−q)^[B_*(n−u)].
The identical upper bound holds for P(E_A)P(E_B) by working with two independent copies of the graph for the two groups and summing over the same tree choices. The two copies may require the same directed arc twice, which only reduces the probability below q^e; and the total forbidden arc count in the two copies is at least the distinct count B_*(n−u). There may be additional constraints internal to U, but ignoring them is permissible for these upper bounds.

Because u,B_* are bounded by constants depending only on K, the boundary factor in both bounds is O_K(z^B_*): its exponent differs from B_*(n−1) by a bounded integer, with q≤1/4 for all large n. For any fixed pattern of membership of vertices in these at most four sets, specifying equality of vertices and any root coincidences, the number of assignments is O_K(n^(u−R)). To see this, fix the distinct root labels, then assign the remaining u−R vertex identities; any further required distinguished labels only lower this bound. There are finitely many such membership patterns, depending solely on K. Tree shapes also form a finite collection over each pattern. Thus an individual pattern, with one fixed tree shape and arc count e, has total joint or product contribution
O_K(n^(u−R−e) d^e z^B_*).            (9)

The estimate does not assert that (8) has a fixed sign. It bounds both terms separately when there is a rare structural overlap; in all other cases we estimate the ratio instead.

## 4. Rare overlaps

Call a combined assignment generic when different groups have disjoint sets, except that the backward set rooted at s and the forward set rooted at s (if both specified) are allowed to intersect at the single shared root s and nowhere else. Every nongeneric combined assignment has one of the following two properties.

(i) Some two sets with different prescribed root labels overlap. The graph obtained by taking the union of their internal rooted trees and all other trees then has at most R−1 undirected connected components, because every component contains at least one specified root and at least one component contains two distinct specified roots.

(ii) The only inter-group overlap of sets with a common root label is between the two opposite-direction sets rooted at s, and they share at least one vertex v≠s. Their prescribed trees contain a directed path from s to v in the forward set and from v to s in the backward set. Their union contains a directed cycle. Here a two-cycle consisting of opposite arcs on one unordered pair is permitted in the independent-copy count; it is impossible in the actual joint model. If the directed cycle has length≥3, the underlying union contains an undirected cycle; if the length is 2, the count e of distinct directed arcs is at least one more than the undirected edge count.

Let t be the number of connected components of the underlying tree union. In every case e≥u−t. In case (i), t≤R−1, so e≥u−R+1. In case (ii), t≤R and the cycle gives e≥u−t+1≥u−R+1. Therefore (9) for every nongeneric pattern gains at least a factor n^−1, before multiplying the bounded power of d.

If B_*≥3, this makes the total nongeneric contribution to the absolute sum of (8) at most
O_K(n^−1 d^(4K) z³)=o(nq² z²),        (10)
because nq²=d²/n, d=O(log n), and z≤C n^(−c_0). The bound e≤4K suffices; all finite patterns are absorbed in the constant. 
If B_*=2, exactly one set from each group is specified: their root/direction pairs are distinct in the four possible choices (even the common root s is used with opposite directions). If their directions are opposite, B_* is their summed sizes and forces singleton sets, which are generic. Thus a nongeneric assignment with B_*=2 must involve same-direction sets whose union has just the two distinct specified roots. There are at most a constant number of possibilities, and at least one set has size two and hence requires at least one internal directed arc. Its total contribution to the absolute sum of (8) is O(q z²), using the bound in Section 3 directly for this fixed union. Since q/(nq²)=1/d→0 this is negligible as well. This covers all nongeneric assignments.

The root-count gain here is the reason the method remains valid below connectivity. Bounding all non-singleton cuts absolutely without considering overlaps would not yield (1) for small c_0.

## 5. Generic assignments and interaction cancellation

For a generic assignment, the event for each group is exactly the conjunction of its forbidden boundary arcs and its internal reachability events, which are independent because its own sets are disjoint. Write P_A=P(E_A), P_B=P(E_B), and suppose first that no repeated root s occurs in the two directions. Then the sets from different groups are completely disjoint. No internal unordered pair of one group is used as an internal pair or as a forbidden boundary pair of the other group: the latter would require one vertex of that internal pair to belong to the other group's set. Thus internal reachability events are unchanged and independent between groups. Shared unordered pairs in the two boundary constraints can only have both endpoints in U, since any pair with an endpoint outside U and a vertex of U inside one group has no vertex in the other group. There are O_K(1) such pairs. Per pair, the ratio of its joint absence probability to the product of individual-group absence probabilities is 1+O(q), uniformly; each group may forbid zero, one or both directed arcs, and the union of those forbidden lists gives the joint probability. Since q≤1/4, none of these absence probabilities is zero. It follows
P(E_A∩E_B)=P_A P_B (1+O_K(q)).        (11)

If the two opposite-direction sets at s occur, they share precisely s and otherwise all sets across groups are disjoint. Every pair {s,x} with x outside U is required by one group to have no incoming arc to s and by the other no outgoing arc from s. In the joint graph its absence probability is 1−2q; the product of separate absence probabilities is (1−q)². Thus those n−u pairs contribute the exact ratio r^(n−u), where
r=(1−2q)/(1−q)².
All other shared unordered boundary pairs have both endpoints in U and produce a ratio 1+O_K(q) as above.

There is one additional interaction to handle: cross-group boundary constraints may use an unordered pair internal to the other group. Such a pair must have one endpoint s (the only shared vertex) and the other endpoint v in the other group's forward or backward set rooted at s. If that set is forward, the cross-group backward cut forbids the arc v→s; if backward, the cross-group forward cut forbids s→v. The forbidden arc is directed toward the root in the forward case or away from it in the backward case, so it can never be used by a simple path relevant to the internal reachability event. More precisely, on each of these unordered pairs, conditional on the absence of the opposite (potentially relevant) arc, the internal reachability event makes no distinction between a neutral pair and the irrelevant reverse arc. In the forward case, for instance, if s→v is absent, no simple path from s to any vertex uses v→s. Thus conditional on the internal reachability event E, the probability of the forbidden irrelevant arc is
P(v→s | E) = [q/(1−q)] P(s→v absent | E) ≤ q/(1−q),
and analogously for the backward case. This follows directly by conditioning on all other unordered pairs and on whether the relevant arc is present; the irrelevant versus neutral alternatives have probabilities proportional to q and 1−2q and yield the identical indicator for E. By a union bound over O_K(1) such pairs, the joint probability of the internal event and absence of every added cross-group forbidden arc is between (1−O_K(q))P(E) and P(E). The internal edges of the two groups are on disjoint unordered pairs even when they share root s, so these conditional probabilities multiply independently between all original internal events.

To compare with the product probability P_A P_B, remove the O_K(1) cross-internal pairs from the relevant separate-group boundary products (every removed absence probability is bounded away from zero and equals 1+O(q)). Combine the remaining boundary products with the exact r^(n−u) factor and the O_K(q) correction for internal constraints. We obtain
P(E_A∩E_B)=P_A P_B r^(n−u)(1+O_K(q)).     (12)
If P_A P_B=0 both events have zero intersection, so (11)–(12) require no division by zero.

In the logarithmic band nq²→0, and
|r^(n−u)−1|≤ (n−u)(1−r)=O(nq²).
Equations (11)–(12) give the uniform bound
|P(E_A∩E_B)−P_A P_B|≤C_K (nq²+q) P_A P_B.       (13)

For every generic membership pattern, the sum of P_A P_B is O_K(d^(4K) z^B_*). Indeed the total distinct assigned vertex count is the sum of set sizes minus one if the shared root s is repeated, and R is the number of sets minus one in that same case. Within the independent-copy forest of demanded trees the arc count with multiplicities is exactly the sum of set sizes minus the number of sets, hence equals u−R; the bound directly follows from the product argument of Section 3 and counting assignments. In fact generic trees involve no common unordered pair, so their distinct arc count is the same. Summing (13) over generic patterns with B_*≥3 proves
sum |P(E_A∩E_B)−P_A P_B|=O_K((nq²+q)d^(4K) z³)=o(nq² z²).      (14)
Here as before q/(nq²)=1/d and d^(4K) z→0. 
The only remaining assignments are generic B_*=2. These are precisely one singleton set in each group, as follows: there are at least as many distinct root/direction pairs as sets, and if one set has more than one vertex while B_*=2, two same-direction sets must overlap across different roots, making it nongeneric. All triple and quadruple inclusion-exclusion terms of (7) have B_*≥3 or are among the rare overlaps already controlled. Therefore only the four singleton-pair covariances survive to leading order.

## 6. Four singleton interactions

Let O_v mean no outgoing arc at v, and I_v no incoming arc. Both have probability z. The four pairs remaining in (7) are
(O_a,O_s), (O_a,I_b), (I_s,O_s), (I_s,I_b).
They each appear with positive coefficient in (7). Their exact joint probabilities are respectively z²r, z²/(1−q), z²r^(n−1), z²r. For distinct same-direction roots, the one shared unordered pair forbids opposite arcs; for opposite distinct roots, a single directed arc is forbidden twice; for a shared root, all n−1 pairs forbid opposite arcs. This verifies those probabilities without independence assumptions between the two failure events.

Their covariance sum is exactly
z²[2(r−1)+((1−q)^−1−1)+(r^(n−1)−1)].       (15)
In the logarithmic band q→0, nq²→0, and d→∞. Therefore r^(n−1)−1∼−nq², since r=1−q²/(1−q)². The first two terms in the bracket are O(q²) and O(q), both o(nq²). Equations (6)–(7), (10) and (14), including the negligible nongeneric B_*=2 cases, imply the full covariance equals (15) plus o(nq² z²). This proves (1). For fixed c>0, q=c log n/n gives z∼n^(−c), yielding (2). Every bound used is uniform on the stated positive compact band.

## 7. Full crossover above connectivity

For completeness, when q→0 and d−log n→+∞, the proof can be shortened by absolute cut estimates. This part establishes (3) even when d grows faster than log n. Let L=1−r^(n−1). Then L∼1−exp(−nq²) and is comparable to min(1,nq²); furthermore q/L→0, z/L→0 and d²z/L→0. Indeed nz→0 by the assumption, and d² z→0 by z≤exp(−d+q); distinguish nq²≤1 and ≥1 since nq²=d²/n. Bound (4) and its splitting argument now give
P(3≤|C_v^±|≤n/2) = O(d²z³)+O(n exp(−n/4))=o(z²L),
P(|C_v^±|=2)=O(dz²).
The exponential remainder is negligible since q=o(1) and L is bounded below by a constant multiple of min(1,d²/n).

Use F_0=O_a∪I_s and G_0=O_s∪I_b. Their marginal probabilities are 2z−z²/(1−q), and the union expansion of their joint probability differs from the sum of four pair-intersection probabilities by O(z³): every such multiple overlap requires at least three singleton constraints, which forbid at least 3(n−1)−3 distinct directed arcs. Therefore
Cov(1_F0,1_G0) = expression (15) + O(z³) ∼ −z² L,
since q/L and z/L vanish.

To pass to F,G, any missing singleton obstruction on F or G can be witnessed by a component of size 2 or of size in [3,n/2], since the two rooted sets are disjoint on the failure event. The latter cases are o(z²L) already. The marginal discrepancies P(F\F_0), P(G\G_0) are O(dz²)+o(z²L), so the product discrepancy is O(dz³)+o(z³L)=o(z²L). The joint discrepancy is bounded by P((F\F_0)∩G)+P(F∩(G\G_0)). It suffices by reversal symmetry to estimate the first. Excluding the negligible size≥3 cases, choose S,T as in Section 2, with |S|=2 and |T|=1 or 2.
* For |T|=1 and opposite-direction or same-direction nonnested cuts, the forbidden boundary count is at least 3n−O(1), and there are O(n) choices with one mandatory internal arc. Hence O(nqz³). Same-direction nested cuts have two distinct fixed roots (a,s or s,b), so S is uniquely determined by them, the boundary count ≥2n−O(1), and the contribution O(qz²).
* For |T|=2 and S≠T, there are O(n²) choices and two distinct mandatory internal pairs, and the boundary count ≥3n−O(1) (same-direction union size≥3, opposite-direction summed sizes 4). Hence O(n²q²z³).
* For |T|=2 and S=T, same-direction equality is impossible by the exclusions (the outward failure for F excludes s but G's out-root is s, and G's backward failure excludes s but F's in-root is s). Opposite-direction equality has boundary count ≥4n−O(1), at most O(n) choices, at least one mandatory internal arc, hence O(nqz⁴).
The cut probability bounds follow from Section 3 with the same absolute boundary and internal-tree counting argument (for these small sizes, the number of set choices and the mandatory arcs are explicitly given). Taken together the joint discrepancy is at most
o(z² L)+O(qz²+d z³+d² z³+d z⁴)=o(z²L),
using q/L→0 and d² z/L→0. Thus (3) holds. In particular it confirms the crossover when nq² tends to a finite positive limit or to infinity. The new cancellation proof (Sections 2–6) is essential to cover positive logarithmic multiples below connectivity and is not replaced by this absolute estimate.

## 8. Priority and limitations

Primary: S. E. Alm, S. Janson, S. Linusson, First critical probability for a problem on random orientations in G(n,p), Electron. J. Probab. 19 (2014), no. 69, pp.1–14, DOI10.1214/EJP.v19-2725, https://arxiv.org/abs/1304.2016 and published primary PDF https://uu.diva-portal.org/smash/get/diva2:751029/FULLTEXT01.pdf . Their Open Problem 1.3, published p.3, explicitly identifies the logarithmic-order negative sign separately from the location of the second zero and total count of zeros. Their prior paper *Correlations for paths in random orientations of G(n,p) and G(n,m)*, RSA39 (2011), 486–506, DOI10.1002/rsa.20358, establishes the asymptotic sign for fixed p below/above 1/2; the 2014 discussion states neither prior method covers the p→0 gap. Directed exploration and Cayley tree counting are classical and not asserted to be new. 
Direct WRS searches Dec25 2026: exact source identifier 1304.2016 zero works; title/summary random orientations directed paths yielded P011147 and P011739, unrelated longest directed paths in acyclic orientations of bipartite/multipartite graphs; full-text Alm Janson Linusson critical probability random orientations zero pages among 12,635 PDF versions. Indexed exact title and quotation searches found primary and prior paper, but no solution to the logarithmic-order clause. Priority remains provisional.
No formal verification, external acceptance, fixed supercritical d expansion, exact second-zero constant, or count of all critical zeros is claimed. The result is specifically a complete affirmative answer to the logarithmic-order negativity clause of Open Problem 1.3 and a quantitative extension into the full sparse range above connectivity.
