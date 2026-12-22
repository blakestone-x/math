# Every integer m≥2 is the least eventual quasipolynomial period of an ordinary DP color function

December 22, 2026. This strengthens the [13-vertex counterexample](../nonpolynomial-RP2-4405/theorem.md) to every integer period at least two. Independent cold audit passed. The [finite-group criterion](theorem.md) also proves the general period mechanism. All constructions of graphs and bounds below fix m; no uniform q threshold in m claimed.

**Theorem.** For every integer m≥2 there exists a finite simple graph G_m on 16m+8 vertices such that its ordinary minimum DP color function is eventually a quasipolynomial of least period exactly m. The polynomial on multiples of m differs from the polynomial on every nonzero residue. The p=2/RP² construction is smaller for period2. No claim of all m pieces pairwise distinct for composite m, nor quasipolynomiality for arbitrary graphs.

## 1. Same topological graph, but essential four-cycles in EVERY nontrivial group class

Take X=C_{2m}*C_{2m} (two disjoint cycle complexes, each of length 2m), geometrically S³. Let R rotate indices by2 simultaneously, action C_m free on X. Define G_m as the graph of face orbits in sd(X), edges strict inclusion of representatives. The diagonal even rotation acts freely: a point's minimal support face would have to be preserved, but within each cycle a nonempty face is a singleton or adjacent pair and its even nonidentity translate is disjoint. Every nonidentity rotation therefore maps each face F to a disjoint face gF, and a vertex v and its translate gv lie in the same cycle at even nonzero distance and cannot share a simplex. A path of length at most three in the face comparability graph from F to gF is impossible. For length two, common subfaces are empty and common cofaces would contain v,gv. For length three F–U–V–gF, two intermediate subfaces are disjoint and incomparable, two cofaces would force one to contain both endpoints, and a subface of F comparable with a coface of gF would either contain gF or force the coface to contain v,gv for some v in that subface. The other mixed case is symmetric. Thus edges lift uniquely from a specified representative; triangles lift closed; every clique lifts to a chain of faces by choosing one representative and lifting its incident edges. Clique complex is exactly |sd(X)|/C_m, universal cover simply connected S³, giving π1 ≅ C_m. Vertex count ((4m+1)^2−1)/m=16m+8. Filling graph triangles suffices for the fundamental group.

**Strengthened essential four-cycle:** choose v in the first cycle and w in the other. For each nonidentity g=R^k, 1≤k<m, the cross-factor path
 \[
 \{v\}\longrightarrow\{v,w\}\longrightarrow\{w\}
 \longrightarrow\{gv,w\}\longrightarrow\{gv\}
 \]
 exists because every cross-factor pair is an edge of the join. In quotient the last equals first; the rank-one singleton orbits differ by factor, rank-two edge-face orbits also differ: if a translate mapped {v,w} to {gv,w}, it would have to be g on v and fix w, impossible. These four orbits therefore distinct. Its lift ends at gv, so its essential group element is R^k, up to inversion according to traversal direction (and basepoint conjugation has no effect in abelian C_m). Every essential four-cycle is chordless since any chord splits it into two filled triangles. There are no essential loops of length≤3. In particular each nonidentity group element occurs up to inversion among the essential four-cycles. Denote finite set of those cycles by \mathcal C_4^{ess} and their exponents by k_C∈{1,…,m−1} selected with either orientation.

## 2. All minimizers flat for large q, no change in repair proof

Gauge a full q-cover along spanning tree to identity; non-tree edge permutations realize free generator words g_e. Triangle relators present C_m. Choose word w representing generator R; g_e w^−ε_e and w^m in normal closure for fixed ε_e∈{0,…,m−1}. As in audited RP², finite normal-closure expressions and bi-invariant Hamming distance yield d(ρ(g_e),σ^ε_e)≤C_e Δ and d(σ^m,id)≤C_0 Δ, σ=ρ(w), Δ=sum triangle holonomy Hamming defects. Fix each point of cycles of σ whose length does not divide m, leave all other cycles untouched. Result τ^m=id changes exactly d(σ^m,id) points; d(σ^ε_e,τ^ε_e)≤ε_e d(σ,τ). Repaired full flat cover has total edge distance≤CΔ. This works for arbitrary defects and unrestricted permutations.

The same inclusion-exclusion coercivity proof as RP² now applies regardless of m being composite. Forest anti-counts q^{c(A)} unchanged; triangle terms have negative sign and improve by Δq^{n−3}; all other cyclic edge sets rank≥3. Hamming edit anti-count difference ≤2Σ_{e∈A}d_e q^{c(A)−1} by choosing one changed matched edge's tail root color then propagating along tree of its component. Total possible remainder ≤KΔq^{n−4}, K fixed. Thus every full minimizing cover is triangle-flat for q>K, and partial matchings extend to full without increasing proper count.

## 3. Optimize composite cyclic actions by bounded short-orbit patterns

After gauge, a flat cover is a permutation action of C_m generated by τ with τ^m=id. Let a_d be the number of orbits (cycles) of τ of length d for each d|m. The tuple of short orbit counts \mathbf a=(a_d)_{d|m,d<m} has total short label count
 s(\mathbf a)=\sum_{d|m,d<m} d a_d,\qquad s(\mathbf a)≡q\bmod m,
 and there are (q−s)/m full m-cycles. Every such tuple with s≤q can be realized. For k∈{1,…,m−1}, fixed count
 F_k(\mathbf a)=Fix(τ^k)=\sum_{d|m,d|k}d a_d
 does not involve full m-cycles. It equals F_{m-k} because Fix of inverse same. It is bounded above by s(\mathbf a).

For edge set A, each connected component has a loop holonomy subgroup of C_m. If trivial, the component permits q root choices; if nontrivial it is generated by R^k for some proper divisor k|m (k<m), and permits F_k(\mathbf a) choices. This follows by anti-assignment propagation along a spanning tree and requiring every loop permutation fix chosen root. Therefore the proper count for a fixed short tuple is a polynomial P(q,\mathbf a): inclusion-exclusion over A, product of q for trivial components and F_k(\mathbf a) for nontrivial ones.

Let B(q) denote the polynomial consisting of just terms all of whose components have trivial loop subgroup:
 \[
 B(q)=\sum_{A:\,\text{all component loop subgroups trivial}}(-1)^{|A|}q^{c(A)}.
 \]
 It is the flat count for all-full-orbit action, valid when m|q. For any tuple, the rank≤2 terms agree with B (no essential cycles ≤3); rank3 nontrivial terms are exactly essential chordless four-cycles and isolates, positive sign. Thus
 \[
 P(q,\mathbf a)=B(q)+C(\mathbf a)q^{n-4}+R(q,\mathbf a),
 \quad C(\mathbf a)=\sum_{C\in\mathcal C_4^{ess}}F_{k_C}(\mathbf a),
 \]
 where R includes only rank≥4 edge sets with at least one nontrivial component. Crucially C(\mathbf a)≥s(\mathbf a): express C as nonnegative linear combination of the short label counts d a_d. For every proper divisor d|m, the essential cycle of §1 in class R^d makes coefficient of d a_d at least1. This is why essential generators alone would not suffice for composite order.

Initially use crude uniform |R(q,\mathbf a)|≤2^{|E|}q^{n−4}, since rank≥4 implies at most n−4 components and all fixed counts ≤q. For every q, canonical short pattern a_1=r=q mod m∈[0,m−1], all other short counts zero, feasible and C≤(m−1)|\mathcal C_4^{ess}|. Any minimizing flat tuple therefore satisfies
 \[
 C(\mathbf a)≤(m-1)|\mathcal C_4^{ess}|+2^{|E|+1}
 \quad\Longrightarrow\quad s(\mathbf a)≤K_m
 \]
 with K_m fixed independent of q. This step does NOT assume beforehand that optimal short count is bounded and does not need a sharp comparison of the costs of different divisors.

Consequently all flat optimizers belong to a finite collection of short tuples. For each residue r mod m the feasible bounded tuples are those with s≡r, once q≥K_m. Each determines one fixed polynomial P(q,\mathbf a). Minimum of finitely many real polynomials is a single polynomial eventually (pairwise polynomial signs stabilize), so on that residue class there is a fixed eventual minimum polynomial Q_r(q).

For these bounded tuples the rank≥4 remainder is now O_m(q^{n−5}), since at least one nontrivial component has F_k≤s≤K_m while other factors≤q. In particular polynomial Q_r differs from B at leading q^{n−4} coefficient C of some optimal tuple. For residue0 all-full tuple has C=0 and R=0; any nonempty bounded tuple has C≥s>0 and is strictly worse for large q. Thus Q_0=B. For any r≠0, each feasible short tuple has s≥1 and C≥s≥1, so Q_r≠B: its q^{n−4} excess positive. (We do not need Q_r≠Q_s for both nonzero.)

We have proved an eventual quasipolynomial of period m with Q_0 distinct from every other piece. It has no smaller or non-multiple period d: if d not divisible by m, the residue0 class modulo d contains infinitely many q divisible by m and also infinitely many q≡d mod m≠0 (take q=k·lcm(d,m) and q=d+k·lcm(d,m)). Its proposed polynomial would have to equal B on the first subsequence and Q_{d mod m} on the second, hence identical to both as polynomials, contradiction. Therefore least eventual period exactly m.

## Literature and status

Inherits targeted December 22, 2026 prior gate for ordinary unrestricted eventual polynomial question (Kaul–Mudrock arXiv:1904.07697, reasserted Aug2026 arXiv:2608.02335 Question2; bipartite positive theorem; dual maximum negative arXiv:2407.04807 is different). Latest Dec14 arXiv:2612.22875 concerns degeneracy lower bound, no eventual polynomial resolution. Targeted ordinary DP-color quasipolynomial-period search no matching result. Standard topology, Hamming repair and inclusion-exclusion credited; this composite extension adds bounded short-orbit optimization. No exhaustive priority, external verification or universal quasipolynomiality claim. Independent cold proof audit passed.
