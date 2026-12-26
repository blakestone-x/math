# Exact limit law for the overhead of Greedy Random Walk on odd complete graphs

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review.

## 1. Source and result

Tal Orenshtein and Igor Shinkar, *Greedy Random Walk*, Combinatorics, Probability and Computing 23 (2014), 269–289, DOI 10.1017/S0963548313000552, arXiv:1101.5711v4, https://arxiv.org/pdf/1101.5711. Remark 2.3 (PDF p7) explicitly conjectures that for odd n the expected edge-cover overhead under the uniform random unused-edge rule is O(n), improving their O(n log n) bound. Conjecture 4.2 and §4.3 Question 1 ask for matching Θ(n) overhead, with odd n motivation in §4.1 and the latter questions not explicitly restricting parity. We prove exact odd-n Θ(n), stronger distributional and moment convergence. We do not claim an even-n theorem or full all-n Conjecture 4.2 as literally phrased. Their prior even-degree concatenation of simple steps (Observation 2.7/Lemma 2.10), and Omer Angel's mirror-model coupling on the square lattice (§3.1), are credited. The source reports Angel–Yaari's 2011 result that expected remaining unused edges after the first greedy phase on odd K_n are linear in n, citing Y. Yaari M.Sc. thesis; this is distinct from expected repeat-edge overhead until complete edge coverage.

Fix odd n≥3 and complete simple undirected graph K_n, start at any deterministic vertex. At each step, if the current vertex has an unused incident edge, choose uniformly among such edges and traverse it, marking it used; otherwise choose uniformly among all n−1 incident edges. Let C_n be the first time every edge has been used. The overhead B_n=C_n−binom(n,2) is exactly the number of repeat-edge steps before cover.

**Theorem.** As n→∞ through odd integers, B_n/n converges in distribution to a strictly positive random variable W with continuous cdf
\[
 \Pr(W\le x)=
 \begin{cases}
 0,&x\le0,\\[2mm]
 \sqrt{1-e^{-x}}\,\exp(e^{-x}/2+e^{-2x}/4),&x>0.
 \end{cases}
\tag{1}
\]
For every positive integer r, E[(B_n/n)^r]→E[W^r]<∞. In particular,
\[
 E[C_n]=\binom n2+c\,n+o(n),\qquad
 c=\int_0^\infty [1-\sqrt{1-e^{-x}}\,e^{e^{-x}/2+e^{-2x}/4}]\,dx
 \in(0,\infty).
\tag{2}
\]
Thus the odd-order distinction in the source is essential to the proof: the graph has even vertex degrees because its order is odd. The limiting formula also identifies the leading constant, not merely the order conjectured.

The proof is a direct reduction to hitting the vertex sets of all circuits in an independent random transition system, followed by a small-circuit Poisson limit and a uniform bound on large circuits.

## 2. Exact random transition-system coupling

This section works on every finite connected simple undirected graph with all degrees even (isolated single vertex may be handled trivially). At each vertex independently sample a uniform perfect matching of the incident edge ends. For an edge entering a vertex, its matched edge end prescribes the next edge to leave along that vertex. The local pairings partition the undirected edges into edge-disjoint closed circuits. More formally, make one auxiliary vertex per original edge and connect two auxiliary vertices whenever their ends at a common original vertex are paired. Every auxiliary vertex has degree two, because each original edge has two ends. Simplicity of the original graph prevents loops or double edges in this auxiliary graph; its components are cycles, and following these cycles gives closed original-graph edge-trails without edge repetitions. These are the transition circuits; they may repeat original vertices.

Take an independent ordinary simple random walk Y_0,Y_1,... on the original graph beginning at the specified starting vertex. The following exploration realizes the Greedy Random Walk (GRW). At Y_j, if any of its incident edges remain unused, choose one uniformly at random, traverse its entire not-yet-traversed circuit from Y_j, returning to Y_j, then choose another unused edge there uniformly and do likewise until Y_j is exhausted. Follow the next skeleton step Y_j→Y_{j+1}, and repeat. If all graph edges are consumed, stop immediately (before the next skeleton step). The extra uniform choices at circuit starts are independent of the unexposed matchings and of Y. Whenever Y_j has no unused adjacent edge, its red phase is empty. Each nonempty red phase deletes precisely all currently unused circuits having Y_j in their vertex sets.

We justify exact law, including the start vertex at intermediate returns, as this is not the naive rule of simply following a preassigned partner at the start. Expose perfect matchings only as traversals require. Within a not-yet-completed circuit, let s be its starting vertex and e_0 its starting edge end. It has been traversed out of s without revealing its pairing at s. At the current arrival vertex w, expose the partner of the incoming edge end among those still unpaired at w. Except when w=s, all previously traversed ends at w are already paired, so the partner is uniformly distributed among exactly the unused outgoing incident edges. Moving along it continues the same unused circuit, which can close only at the pending start end e_0. This assertion can also be read directly from the auxiliary 2-regular graph: following one circuit returns to the initial auxiliary edge via its other end, without repeating any edges earlier.

At w=s, the possible partners are all currently unused outgoing incident ends, plus the single pending initial end e_0. If there are a≥1 unused outgoing ends, the exposed partner is uniform among a+1. If it is one of the a ends, take that end and continue the circuit. If it is e_0, the circuit closes, and select a new starting edge uniformly from the a unused ends, beginning another circuit. For each of the a choices the conditional probability of being the next outgoing edge is
\[
 \frac1{a+1}+\frac1{a+1}\frac1a=\frac1a.
\]
If a=0, the partner must be e_0, the circuit closes, and the next step is an ordinary random-walk step from s, unless cover is complete. Whenever a vertex is exhausted away from pending starts, all its pairings have already been exposed, so the next skeleton step is precisely a uniformly chosen incident edge. At the start of a fresh circuit the uniform outgoing choice is by construction independent of unexposed pairings. Every exposure is the sampling of a partner in a uniform remaining matching, leaving a uniform matching on the unpaired ends by elementary conditional symmetry. All choices are conditional on the enriched exploration history (not the full pre-sampled environment, which is hidden); the projected walk therefore has exactly the GRW transition probabilities given its own history. The independent skeleton provides the simple-step choices; the current skeleton index is determined by already revealed skeleton steps and pairing exploration, so its next step has the usual Markov law even conditionally on the enriched past.

In this construction the red steps traverse each graph edge exactly once by the moment of cover; no skeleton step traverses an unused edge since its departure vertex is exhausted. Every circuit is fully traversed at its first skeleton hit, because the red phase at a vertex exhausts all circuits passing through it and only such circuits. Since the graph is connected and finite, the skeleton eventually visits all vertices almost surely. Thus, samplewise,
\[
 B_n=T_n:=\max_{D\in\mathcal D_n}\inf\{j\ge0:Y_j\in V(D)\},
\tag{3}
\]
where \(\mathcal D_n\) is the independent random collection of transition circuits on K_n and V(D) is the set of distinct original vertices on a circuit. More generally the same exact overhead identity holds on every finite connected even-degree simple graph. This extends the source's simple-step concatenation to an explicit independent random family of hit sets. No such coupling is asserted for odd-degree graphs, where greedy phases need not return to their starting vertex.

## 3. Counting circuits, including repeated vertices

For odd n let N_{n,k} count transition circuits whose set of distinct vertices has size k. Every circuit has length l with k≤l≤binom(k,2): it is a closed edge-trail with distinct edges in a simple graph; in particular k≥3. A simple circuit with k vertices has length k and visits each exactly once apart from closure.

For a specified simple k-cycle in K_n, the pairings necessary at each of its k vertices are single specified pairs of ends, independent across vertices. A vertex has n−1 incident ends, so a specified end's partner is uniform among n−2 others. Therefore the exact expected number S_{n,k} of simple transition circuits is
\[
 \mathbb E S_{n,k}=\frac{(n)_k}{2k(n-2)^k},
\tag{4}
\]
where (n)_k=n(n−1)...(n−k+1). For every fixed A>0, uniformly 3≤k≤A log n as n→∞,
\[
 \mathbb E S_{n,k}\le\frac{1+o(1)}{2k}.
\tag{5}
\]
Indeed (n)_k≤n^k and (n/(n−2))^k=1+o(1) uniformly in that range.

For a specified closed trail using l distinct edges on k distinct vertices, let 2a_v be the number of incidences (ends) of its edges at vertex v. Its required transition pairs are a_v mutually disjoint prescribed pairs there; if any inconsistent requirements arise the trail cannot be a circuit, and can be ignored. For a consistent trail the probability these pairings occur is
\[
 \prod_v\prod_{j=1}^{a_v}(n-2j)^{-1}.
\]
Each 2a_v≤k−1 by the distinct-edge condition and simplicity, and sum_v a_v=l. For k≤A log n and n sufficiently large that n−2k>0, this probability is bounded by (n−2k)^{-l}.

To bound the number of possible closed trails of length l=k+r, represent each as an ordered list of its l original vertices before closing to the first. Choose distinct labels in order of first appearance in at most (n)_k ways, then choose which positions are first appearances in at most binom(l,k) ways, and give each remaining position a label in at most k^r ways. This count deliberately overcounts invalid trails and cyclic symmetries; every actual circuit has a representation and so it is a valid upper bound. Since l≤binom(k,2)≤k²,
\[
 (n)_k\binom lk k^r\le n^k l^r k^r\le n^k k^{3r}.
\]
The expected number of nonsimple transition circuits using exactly k vertices is consequently bounded by
\[
 \sum_{r\ge1}^{\binom k2-k} n^k k^{3r}(n-2k)^{-k-r}
 \le \left(\frac n{n-2k}\right)^k
 \sum_{r\ge1}\left(\frac{k^3}{n-2k}\right)^r.
\tag{6}
\]
For k≤A log n, the prefactor is uniformly bounded (indeed tends to1) and geometric ratio tends to0. Thus (6) is O(k³/n), uniformly in that range. Equations (5),(6) give
\[
 \mathbb E N_{n,k}\le \frac{1+o(1)}{2k}+C k^3/n
 \quad(3\le k\le A\log n),
\tag{7}
\]
where A is any fixed constant and n is sufficiently large depending on A. Deterministically the total number of all transition circuits is at most binom(n,2), which will suffice for k>A log n. This avoids any unjustified approximation for very large circuits or those visiting many vertices repeatedly.

## 4. Poisson limit of small unhit circuits

For a deterministic k-set S of vertices of K_n, a simple random-walk skeleton started outside S avoids S up to and including step t with exact probability
\[
 \Pr(\forall j=0,\dots,t:Y_j\notin S)
 =\left(1-\frac{k}{n-1}\right)^t
\tag{8}
\]
when k≤n−1. For a starting vertex in S the probability is zero. This follows because from every vertex outside S exactly k of the n−1 neighbors are in S. For k=n avoidance is impossible, so the bound by exp(−kt/(n−1)) continues to hold for all sets and all t≥0 (with zero avoiding probability when k=n even at t=0). For k=n−1 and t=0 define the zeroth power as one.

Fix x>0, t_n=floor(nx), and integer K≥3. Let Z_{n,K}(x) count simple transition circuits with 3≤length≤K whose vertex sets have not been hit by Y_0,...,Y_{t_n}. We prove
\[
 Z_{n,K}(x)\ \Rightarrow\ \operatorname{Poisson}\left(\lambda_K(x)\right),
 \qquad \lambda_K(x)=\sum_{k=3}^K\frac{e^{-kx}}{2k}.
\tag{9}
\]
For fixed m, expand the factorial moment E[(Z_{n,K}(x))_m] over ordered distinct choices of cycles of lengths k_1,...,k_m between 3 and K, sum over these lengths, and set L=sum_i k_i. Here (z)_m=z(z−1)...(z−m+1).

For vertex-disjoint choices with these prescribed lengths and excluding the deterministic starting vertex, their count is (n−1)_L/prod_i(2k_i). This chooses an ordered list of distinct labels and quotients independent cyclic rotations and reversals in each cycle of length k_i≥3. All required pairs involve distinct vertices, and their probability is (n−2)^{-L}. The skeleton is independent of the pairings, and avoids their union of size L with exact probability (1−L/(n−1))^{t_n} for all large n by (8). Hence the vertex-disjoint contribution for these lengths tends to
\[
 \prod_{i=1}^m \frac{e^{-k_i x}}{2k_i}.
\tag{10}
\]
Choices containing the initial vertex contribute zero, exactly accounted for by (n−1)_L.

If the selected distinct cycles share an edge, they cannot all be transition circuits of one partition, so their contribution is zero. Otherwise any overlapping tuple has L distinct edges and at most L−1 vertices. For fixed m,K there are finitely many abstract overlap patterns. If one has v vertices, its choices of labels are O(n^v). Their specified pairing probability is at most C_{m,K} n^{-L} by the prescribed disjoint pairs argument of §3 (for n large, each denominator n−2j is n−O_{m,K}(1)). The avoidance probability is at most one. Its contribution is therefore O(n^{v-L})=O(1/n). Summing finitely many patterns and length choices still tends to zero. Thus all factorial moments converge to λ_K(x)^m from (10). Ordinary moments are finite linear combinations of factorial moments, so they converge to those of the Poisson law, which is moment determinate by its finite moment generating function near zero. The usual method of moments yields (9). In particular P(Z_{n,K}(x)=0)→e^{-λ_K(x)} by evaluating the cdf at 1/2.

For fixed K, the expected number of nonsimple circuits on at most K vertices tends to zero by (6), so counting all circuits of at most K vertices instead of simple ones does not change this limit.

## 5. Removal of large circuits and the distribution formula

Fix x>0. Let \(a_n=t_n/(n-1)\to x\). By the independent skeleton and (8), the probability that any circuit with >K vertices remains unhit at time t_n is bounded from above by the expected sum of exp(−a_n k) over those circuits. Choose A>8/x, a fixed constant, and split at A log n. For 3≤k≤A log n use (7); for large n its simple term is ≤C/k and its nonsimple term ≤C k³/n. Since a_n≥x/2 eventually,
\[
 \begin{split}
 \Pr(\exists\text{ unhit circuit with }>K\text{ vertices})
 &\le
 C\sum_{k>K} \frac{e^{-xk/2}}k
 +\frac Cn\sum_{k\ge3} k^3 e^{-xk/2}\\
 &\hspace{1cm}+\binom n2\,e^{-(x/2) A\log n}.
 \end{split}
\tag{11}
\]
Here the last term uses the deterministic total-circuit bound; it tends to zero by choice of A. The second term also tends to zero. Taking limsup_n and then K→∞ makes (11) vanish.

By (3), P(B_n/n≤x) equals the probability no circuit is unhit at time t_n (integer-valued overhead). This differs from P(Z_{n,K}(x)=0) only if a nonsimple small circuit or a large circuit remains unhit, whose probabilities vanish in the double limit. Equations (9),(11) give
\[
 \lim_{n\to\infty\text{ odd}}\Pr(B_n/n\le x)
 =\exp\left(-\sum_{k\ge3}\frac{e^{-kx}}{2k}\right)
 =\sqrt{1-e^{-x}}\exp(e^{-x}/2+e^{-2x}/4).
\tag{12}
\]
It is continuous and strictly increasing for x>0 because the series decreases continuously and strictly to zero; it tends to zero as x↓0 by divergence of the harmonic series and to one as x↑∞. For x<0 the discrete cdf is identically zero. At zero, use monotonicity and arbitrarily small positive x to get limit zero. Thus (12) proves full weak convergence, and W is almost surely positive, finite and nondegenerate.

Interpretation: in the limit there are independent Poisson(1/(2k)) counts of circuits of each fixed length k≥3; each becomes hit by the skeleton on linear time at rate k. At any positive scaled time only finitely many remain unhit almost surely. The proof needs only the fixed-time marked factorial moments and uniform large-circuit bound, not any stronger functional marked process convergence.

## 6. Uniform exponential tails and sharp expected overhead

For every x≥2 and n≥3, take t=floor(nx). Then t/(n−1)≥x, since floor(nx)≥nx−1≥(n−1)x for x≥1. For sufficiently large n split the circuit counts at log n (A=1). The estimate (7) implies there is a uniform constant C_0 with E N_{n,k}≤C_0 for k≤log n: the O(k³/n) term is uniformly bounded, and so is the simple term. By (8) and independence,
\[
 \Pr(B_n/n>x)
 \le C_0\sum_{k\ge3}e^{-kx}
       +\binom n2 e^{-x\log n}
 \le C_1e^{-3x}+\tfrac12 n^{2-x}.
\tag{13}
\]
For x≥2 the second term is at most 3^{2-x}/2. Hence there are constants C,c>0 such that P(B_n/n>x)≤C e^{-cx} uniformly in large odd n and all x≥0 (adjust C on [0,2]). Each of the finitely many smaller n also has exponential tail by a union bound over at most binom(n,2) circuits of size at least 3 and (8), with n=3's sole possible set already hit at time zero; constants can be enlarged if desired.

This exponential bound gives uniform integrability of all positive integer powers of B_n/n, by the tail integral formula or domination of higher moments. Therefore the moments converge to those of W. Its mean is the convergent positive integral (2), by (12) and W>0 almost surely. This proves exact sharp leading order beyond the number of edges.

## 7. Prior and scope record

Primary arXiv:1101.5711v4 PDF directly checked pp1–2 transition probabilities, p7 Remark2.3, pp11–12 Lemma2.10 even-degree concatenation, pp16–17 §3.1 Angel square-lattice mirror coupling, pp17–18 Conjecture4.2 and §4.3 Question1. The 2014 journal DOI confirms bibliographic data. The paper explicitly credits Yaari M.Sc. thesis 2011 with the expected remaining-unused-edge result after the first phase. That thesis's full text was not located in the present search, and no novelty claim is made about the underlying pairing idea or the first-phase bound. The new candidate is the exact full overhead identity in the even-degree setting as used here, the odd-complete-graph sharp limit law, and first/all-moment asymptotics. The source's stronger literal unqualified Conjecture4.2/Question1 might encompass even n; this note settles all odd n asymptotics as explicit in Remark2.3, not even n.

Conventional and targeted indexed searches (December 26, 2026) for original source ID, both authors, greedy random walk complete graph clique overhead, transition circuits, exact conjecture, aiXiv and GitHub incl. Long namespace returned source and adjacent work, no matching complete-overhead resolution. User repo exact 1101.5711 query yielded no files before work. Specialist archive completeness remains unverified; no first-priority claim. No outside mathematical acceptance, Lean checking, publication or contact claimed. The Poisson approximation used here is proved by direct factorial moments rather than presumed from a random permutation model.

