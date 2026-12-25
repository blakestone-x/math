# Negative covariance of successive directed reachability above the sparse connectivity scale

Candidate research note, Blake Stone, December 25, 2026. Independent mathematical and priority audits required before publication.

## 1. Problem and theorem

Alm, Janson and Linusson, *First critical probability for a problem on random orientations in G(n,p)*, Electronic Journal of Probability 19 (2014), paper 69, DOI 10.1214/EJP.v19-2725, arXiv:1304.2016, fix three distinct vertices a,s,b of the binomial random graph G(n,p), orient each present edge independently uniformly, and consider the annealed covariance of the events A={a reaches s by a directed path} and B={s reaches b by a directed path}. Their Theorem 1.1 gives a precise subcritical expansion for p=2c/n with c<1. Their Open Problem 1.3 (published p.3) explicitly leaves open negative covariance when p is of order log(n)/n, in addition to the harder location of the second critical probability and the conjecture that there are only three zeros.

We establish the former negative-sign question, with a sharp asymptotic and a broad sparse range. This does not locate the second critical probability to constant/n precision or establish the total number of zeros.

**Theorem.** Set q=p/2 and d=nq. Suppose q=q_n→0 and d−log n→+∞. With z=(1−q)^(n−1),

Cov(1_A,1_B) = −z² (1−exp(−n q²))(1+o(1)).    (1)

In particular for every fixed c>1 and p=2c log(n)/n,

Cov(1_A,1_B) ~ −c² (log n)² n^(−2c−1)<0.    (2)

The result also includes the crossover nq²→t and the full sparse range nq²→∞, q→0, where the covariance is asymptotic to −(1−q)^(2n−2). This is a partial resolution of Open Problem 1.3, specifically the logarithmic-regime sign clause. It is not a proof that all logarithmic constants c>0 have negative covariance.

The model has independent unordered vertex pairs, with the two possible arcs each having probability q, and no arc with probability 1−2q. There are no bidirectionally present pairs. This dependence is essential.

## 2. Exact singleton-cut covariance

Write F=A^c and H=B^c. Cov(1_A,1_B)=Cov(1_F,1_H) exactly. For a vertex v let O_v denote absence of all outward arcs and I_v absence of all inward arcs. Each event has probability z. The obvious singleton obstructions give F_0=O_a∪I_s⊆F and H_0=O_s∪I_b⊆H.

The following exact probabilities follow by inspecting unordered pairs. For distinct u,v:

P(O_u∩O_v)=P(I_u∩I_v)=z² r,
P(O_u∩I_v)=z²/(1−q),
where r=(1−2q)/(1−q)²=1−q²/(1−q)².

For a common vertex,
P(O_v∩I_v)=(1−2q)^(n−1)=z² r^(n−1).

Consequently P(F_0)=P(H_0)=2z−z²/(1−q). In expanding the joint event F_0∩H_0 as the union of the four intersections O_a∩O_s, O_a∩I_b, I_s∩O_s, I_s∩I_b, the sum of their probabilities is
z²[2r+(1−q)^−1+r^(n−1)].
The error in replacing the union probability by this sum is O(z³). Indeed any intersection of two distinct members requires at least three of the four singleton constraints. Any three impose at least 3(n−1)−3 distinct forbidden directed arcs: distinct singleton constraints can share at most one directed arc, even when their common vertex is s (then the directions are opposite, so no sharing). For any collection of k distinct forbidden directed arcs the probability of their simultaneous absence is at most (1−q)^k: a pair with both directions forbidden contributes 1−2q≤(1−q)², and unordered pairs are independent. Thus the error is bounded by a constant times z³ for q sufficiently small.

Subtracting the product of singleton-union probabilities gives

Cov(1_F0,1_H0)
= z²[−(1−r^(n−1))+2(r−1)+((1−q)^−1−1)]+O(z³).   (3)

Set L=1−r^(n−1). As q→0,
L∼1−exp(−nq²), and therefore L is bounded above and below by constant multiples of min(1,nq²) for large n. For the asymptotic equivalence, the logarithm of r is −q²(1+O(q)); if nq²→∞ both terms tend to one, and otherwise the small or bounded product gives the ratio directly. Since d→∞ and q→0, q/L→0: for nq²≤1 this ratio is O(1/(nq))=O(1/d), whereas for nq²≥1 it is O(q). Also nz→0, because z≤exp(−q(n−1)) and d−log n→∞. It follows z/L→0 (if nq²≤1, z/L=O(nz/d²), otherwise O(z)). Thus (3) is asymptotic to −z² L. The rest of the proof controls the errors from every non-singleton obstruction on the finer covariance scale z² L.

## 3. Reachability cut bound

For a vertex v let C_v^+ be its forward reachable vertex set including v and C_v^- its backward reachable set including v. If C_v^+=S and |S|=k then there is no arc from S to its complement and S contains a directed spanning out-tree rooted at v. A directed spanning tree can be obtained by choosing, for each reached vertex other than v, a predecessor on a shortest reaching path; distance decreases toward the root, so these predecessors form a tree. For the backward set the directions reverse. The tree uses k−1 specified arcs, all on unordered pairs internal to S, independent of the absent outward (or inward) boundary arcs. By Cayley's formula there are k^(k−2) choices of labeled tree on S, each with a unique prescribed orientation away from or toward the root. Hence

P(|C_v^±|=k) ≤ binom(n−1,k−1) k^(k−2) q^(k−1)(1−q)^[k(n−k)], k≥2.    (4)

For k=1 the probability is z. The formula is an upper bound and needs no assertion of independence between different tree choices.

A convenient elementary upper bound for the prefactor in (4) is e(e d)^(k−1), because binom(n−1,k−1)≤(en/(k−1))^(k−1) and k^(k−2)/(k−1)^(k−1)≤e. For 2≤k≤min(n/2,1/q), the boundary factor is
(1−q)^[k(n−k)] = z^k(1−q)^[−k(k−1)]≤z^k exp(2q k(k−1))≤z^k exp(2k)
for all large n with q≤1/2. Since d z→0, summing over k≥3 in this range gives O(d² z³). Summing k=2 alone gives O(d z²).

For 1/q<k≤n/2, the bound is instead at most e(e d)^(k−1) exp(−dk/2). Since d→∞ and log(ed)=o(d), each term is bounded by e exp(−dk/4) for all large n. Since dk>n, the sum of at most n terms is O(n exp(−n/4)). The same bound trivially holds if this second range is empty. Because q→0, z² L=exp(−o(n)) times at least a factor of order 1/n when nq²≤1 (d→∞), so this exponential error is o(z² L).

We have proved, uniformly over the four relevant rooted sets, 
P(3≤|C_v^±|≤n/2)=O(d² z³)+O(n exp(−n/4))=o(z² L),    (5)
P(|C_v^±|=2)=O(d z²).    (6)
The last little-o in (5) follows since d² z/L=O(nz) for nq²≤1 and O(d² z)=o(1) for nq²≥1. Indeed z≤e^(−d+q), so d²z→0. These statements are stronger than absolute small-probability estimates: (5) is negligible even on the covariance scale.

If F occurs, C_a^+ and C_s^- are disjoint: otherwise concatenating paths yields a path a→s. Thus one has size at most n/2, and excludes the other root. Analogously, on H the sets C_s^+ and C_b^- are disjoint and each excludes the other root. This yields
P(F\F_0)+P(H\H_0)=O(d z²)+o(z² L).    (7)
In particular P(F),P(H)=O(z) as d z→0. We cannot simply discard the error in (7) when estimating a joint probability; the boundary-size-two terms must be paired explicitly.

## 4. Joint errors from size-two cuts

We bound P((F\F_0)∩H); the other error follows by the symmetry reversing all arcs and swapping a,b. Cases with either one of the four relevant rooted reachable sets having size in [3,n/2] are negligible by (5) and union bound. For the remaining events there exist sets S,T, with |S|=2 and |T|∈{1,2}, giving one selected rooted obstruction for F and one for H. S is either C_a^+ (a∈S,s∉S) or C_s^- (s∈S,a∉S); T is either C_s^+ (s∈T,b∉T) or C_b^- (b∈T,s∉T). For any size-two reachable set its single internal unordered pair must contain the arc with the required orientation, of probability q. The boundary forbids the arcs in the corresponding outward or inward cut.

For two outward cuts or two inward cuts (same direction), let u=|S∪T|. Each vertex of the union has its corresponding outward or inward arcs to or from every vertex outside the union forbidden by at least one cut, giving at least u(n−u) distinct forbidden directed arcs. For opposite directions, the sets of forbidden arcs overlap in at most |S||T|≤4 arcs: a shared arc must run from the outward set to the inward set (and lie on both corresponding boundaries). Thus at least |S|(n−|S|)+|T|(n−|T|)−4 distinct directed arcs are forbidden. In both cases the probability of the forbidden-arc constraints alone is at most C z^u in the same-direction case, and C z^(|S|+|T|) in the opposite-direction case, where C is an absolute constant for q≤1/4. The difference in exponents from the relevant multiples of n−1 is bounded by a universal constant because |S|,|T|≤2.

If r_0∈{1,2} distinct internal unordered pairs have specified required arcs, the joint probability of the cuts and these requirements is at most C q^(r_0) times the same z power. To see this, first remove from the forbidden list arcs on these internal pairs (at most 2r_0), then use independent pair probabilities q^(r_0) and the previous forbidden-arc estimate. If required arcs contradict one another on a pair or contradict the cuts, the actual probability is zero. The constant loss from deleting at most four forbidden arcs is bounded for q≤1/4.

There are now the following exhaustive cases.

* T has size one. There are O(n) possible S for each of the four root/direction pairs, while T is determined by its root. If the cuts are opposite-direction, the exponent is |S|+|T|=3; if same-direction and nonnested, u=3. Their combined contribution is O(nq z³). If same-direction and nested, u=2. The roots in these same-direction cases are distinct (a,s for outward cuts, s,b for inward cuts), so S must consist of the two prescribed roots and has at most one possible value for each root/direction pair. Their combined contribution is O(q z²), not O(nq z²). In fact some of these nested configurations are forbidden by the endpoint exclusions; our generous bound suffices.
* T has size two and S≠T. There are O(n²) choices. The two mandatory internal pairs are distinct, giving q². In the same-direction case u≥3, and in the opposite-direction case the exponent is 4. These cases have total probability O(n² q² z³).
* T has size two and S=T. Same-direction equality is impossible: in the outward case S excludes s whereas T contains s, and in the inward case S contains s whereas T excludes s. In the opposite-direction case the exponent is 4; there are at most O(n) choices of the common set, and at least one mandated internal arc. This contributes O(nq z⁴), even allowing incompatible orientations in the bound.

Combining with (5) gives
P((F\F_0)∩H) ≤ o(z² L)+O(q z²+nq z³+n² q² z³+nq z⁴)=o(z² L).    (8)

For the last step, dividing by z² L, the first term contributes O(q/L)=o(1). The next terms are O(dz/L), O(d²z/L), and O(dz²/L); since d→∞, all are controlled by d²z/L=o(1) already proved in (5). This yields the corresponding error P(F∩(H\H_0))=o(z² L) as well.

Therefore
0≤P(F∩H)−P(F_0∩H_0)≤P((F\F_0)∩H)+P(F∩(H\H_0))=o(z² L).

The marginal product discrepancy is also negligible. From (7) and P(F),P(H)=O(z),

|P(F)P(H)−P(F_0)P(H_0)|=O(d z³)+o(z³ L)=o(z² L),

using d z/L≤d² z/L→0. Thus the actual complement-event covariance is asymptotic to the singleton-event covariance (3), which proves (1).

For fixed c>1 and q=c log n/n, z∼n^(−c) by the second-order log expansion and nq²=c²(log n)²/n→0. Formula (2) follows. The negative covariance originates from the joint failure of all incoming and outgoing arcs at the shared intermediate vertex s, whose forbidden pairs are negatively correlated at matching order; nested two-vertex cuts contribute a smaller bounded-order correction. This proves the stated logarithmic-regime sign clause without making a claim in the bounded-d supercritical phase where larger components are no longer negligible by this argument.

## 5. Source and priority scope

Primary reference: S. E. Alm, S. Janson, S. Linusson, First critical probability for a problem on random orientations in G(n,p), Electron. J. Probab. 19 (2014), no. 69, 1–14, DOI 10.1214/EJP.v19-2725, https://arxiv.org/abs/1304.2016 and the published primary PDF https://uu.diva-portal.org/smash/get/diva2:751029/FULLTEXT01.pdf . Open Problem 1.3, p.3, explicitly asks the negative sign at p of logarithmic order divided by n, separately from the second zero and global number of zeros. Their earlier paper *Correlations for paths in random orientations of G(n,p) and G(n,m)*, Random Structures & Algorithms 39 (2011), 486–506, DOI 10.1002/rsa.20358, proves the asymptotic sign for fixed p below or above 1/2; it does not cover the p→0 regime (the 2014 published text specifically identifies that gap). The standard directed exploration/Cayley spanning-tree union bound is classical. No novelty in that elementary tool is asserted.

Direct WRS search on December 25, 2026: exact source identifier 1304.2016, zero matching works; title/summary 'random orientations directed paths', two unrelated papers P011147 and P011739 (longest paths in acyclic orientations of bipartite/multipartite graphs); full-text 'Alm Janson Linusson critical probability random orientations', zero pages among 12,635 PDF versions. Indexed exact title and quotation/conjecture searches found the primary and earlier paper, not a resolution of this logarithmic-regime clause. Priority screening is provisional and independent expert input remains required. No claim of external acceptance or formal verification.
