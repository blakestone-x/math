# Finite-group actions and ordinary DP color periods

December 22, 2026. Structural extension of the [13-vertex counterexample](../nonpolynomial-RP2-4405/theorem.md) and [linear-size cyclic construction](cyclic-period.md). Independent cold proof audit passed. The new ingredient in the DP argument is the use of established finite-group permutation stability to force exact triangle-flat optimal covers, followed by orbit optimization. The full unrestricted eventual-quasipolynomial question remains open.

**Theorem (finite fundamental-group criterion).** Let G be a finite connected simple graph, K(G) its clique (flag) complex, Γ=π_1(K(G)) finite of order m. Suppose m≥2 and every nonidentity conjugacy class of Γ, up to inversion, is represented by a simple graph four-cycle. Then the ordinary **minimum** DP color function of G is eventually quasipolynomial of least period exactly m. Define
 \[
 B_G(q)=\sum_{A\subseteq E(G):\,\text{each component has trivial loop image in }\Gamma}
              (-1)^{|A|}q^{c(A)}
 \]
 (all A spanning, c(A) includes isolates). On multiples of m the eventual polynomial is exactly B_G(q); on every nonzero residue mod m its degree-(n−4) coefficient is strictly larger. Furthermore, for every sufficiently large q the minimum is achieved by a cover given by an exact Γ-action with only O_G(1) colors in nonregular orbits. No claim that all nonzero residue polynomials are pairwise distinct, or that every graph is eventually quasipolynomial.

**Explicit realization.** Every finite group Γ of order m≥2 occurs in this theorem for a graph with m²+3m+3 vertices. In particular the least-period conclusion holds for arbitrary finite, including nonabelian, fundamental groups with no need of an abelian quotient. For m=1 the repair argument alone gives the corollary: every graph with simply connected clique complex has eventual ordinary DP function equal to its chromatic polynomial (all full optimal covers then identity up to vertex gauge); related established DP-good classes noted below.

## 1. Realize an arbitrary finite Γ by a flag quotient with all essential classes of length four

Take three disjoint discrete simplicial complexes D_1,D_2,D_3, each vertex set a copy of Γ. Let X=D_1*D_2*D_3 be the simplicial join. Its faces contain at most one vertex per factor. The diagonal left multiplication of Γ sends (i,x) to (i,gx). It acts simplicially and freely on |X|: a point has a unique minimal support simplex; if g fixes it, support simplex must be preserved setwise. Each factor contributes at most one vertex and factors are preserved, so each support vertex is individually fixed, which forces g=e by the regular action. The complex X is simply connected: Y=D_1*D_2 is the connected complete bipartite graph K_{m,m}; X is the union over third-factor vertices of cones v*Y. Each cone contractible, pairwise/common overlap Y path connected. Inductively apply van Kampen to the union of cones along connected subcomplex Y. The standard CW-subcomplex version follows by small neighborhoods/deformation retraction after subdivision; hence π1(X)=1. Thus |X|→|X|/Γ is a covering (finite free action on the finite complex, choose a sufficiently small disjoint translate neighborhood of each point), universal, with deck group Γ.

Use barycentric subdivision sd(X) whose vertices are nonempty faces F, graph edges strict face comparability. Form graph G with vertices Γ-orbits of nonempty faces, adjacent if any representatives comparable. For nonidentity g, F and gF disjoint because each factor contributes at most one vertex and no vertex individually fixed. Moreover for any v∈F, v,gv lie in same factor and are distinct, so cannot belong to a single simplex of X. Hence no comparability path of length ≤3 from F to gF:
- length1 impossible, consequences of equal size and disjointness;
- length2, common smaller face impossible by disjointness, common larger impossible as it contains v,gv, mixed containment forces one to contain the other;
- length3 F–U–V–gF: if both intermediates below endpoints, U,V disjoint incomparable; if both above, comparability gives a common overface containing v,gv; if U⊂F,V⊃gF, then V⊂U impossible (forces gF⊂F), and U⊂V forces V to contain v∈U and gv∈gF, impossible. Reverse mixed case analogous.
Thus no loops under quotient and no ambiguity of lifted adjacency: if one face had neighbors in two distinct representatives of same orbit, those two translates would be joined by a length-two path. Every graph triangle lifts to a path of length3 that must close. More generally each graph clique can be lifted to a clique: choose lift F of one base vertex, lift each adjacent edge from F; for any other pair, the triangle closing guarantees their chosen representatives adjacent. A clique of the comparability graph is a chain and hence simplex of sd(X). Conversely every simplex projects injectively to a clique. Each quotient simplex has exactly |Γ| lifts (unique from one base vertex's lift), so the clique complex of G is the simplicial quotient sd(X)/Γ and its realization |X|/Γ. In particular its π1 is Γ; attaching higher dimensional simplices beyond the triangle-filled graph does not alter π1.

Vertex count: each of three factors supplies empty or one of m vertices, so (m+1)^3−1 nonempty faces of X. Every orbit has size m; G has n=m²+3m+3 vertices. It is finite connected simple.

For each g≠e, choose v∈D_1, w∈D_2. The comparability path
 \[
 \{v\}\to\{v,w\}\to\{w\}\to\{gv,w\}\to\{gv\}
 \]
 exists in sd(X). Its quotient forms a *simple* four-cycle: singleton orbits differ by factor, edge-face orbits differ because a translate sending {v,w} to {gv,w} would require the translating element to be g on v while fixing w (impossible). Ranks differ between singleton and edge orbits, so all four distinct. Lift ends at gv, giving nontrivial deck element g relative to that vertex and lift, or its inverse depending convention; at a fixed basepoint this is a conjugate of g because basepoint transport changes by conjugation. Thus every nonidentity conjugacy class up to inversion occurs among simple four-cycles. Every triangle is filled and contractible, and essential four-cycle chordless because a chord would split it into two filled triangles. This verifies theorem hypotheses explicitly for arbitrary Γ.

## 2. General finite-group Hamming repair

Fix any connected finite simple G with finite π_1(K(G))=Γ (for now no essential-cycle assumption), m=|Γ|. Gauge full q-fold covers along a spanning tree T so tree edge permutations identity. Non-tree oriented edges form free generators e of π1(G) with images ρ(e)∈S_q, and triangle relators r_i present Γ. This is the standard spanning-tree 2-cell presentation; relator image Hamming defect equals q−Fix of corresponding triangle holonomy (conjugating basepoint paths has no effect on fixed count). Define total Δ=Σ_i d(ρ(r_i),id), unnormalized Hamming metric.

For every g∈Γ choose once a representing word w_g, w_e empty for group identity, and write σ_g=ρ(w_g). For all pairs g,h, word w_g w_h w_{gh}^{−1} lies in normal closure of triangle relators. Fix finite normal-closure expressions (products of conjugate relators or inverses) for all such words; likewise for each non-tree generator e and its image γ_e∈Γ, the word e w_{γ_e}^{−1}. All expressions finite because Γ is the actual quotient group, not only a homology approximation. By bi-invariance and triangle inequality for d,
 \[
 d(\sigma_g\sigma_h,\sigma_{gh})\le C_{g,h}\Delta,\quad
 d(\rho(e),\sigma_{\gamma_e})\le C_e\Delta .
 \]
 Constants fixed G/word choices; no assumption Δ small or normalized.

Let Ω_good be labels x∈[q] on which every multiplication equality holds pointwise:
 σ_gσ_h(x)=σ_{gh}(x) for all g,h. Its complement has size ≤Σ_{g,h} C_{g,h}Δ by union bound. The key exact invariance: if x good and y=σ_k(x), then
 \[
 \sigma_g\sigma_h(y)=\sigma_g\sigma_h\sigma_k(x)
 =\sigma_g\sigma_{hk}(x)=\sigma_{ghk}(x)
 =\sigma_{gh}\sigma_k(x)=\sigma_{gh}(y)
 \]
 by three uses of the defining good identities at x. Thus y good. Each σ_k permutation, so good set invariant bijectively, as is complement. On good labels g↦σ_g is now exact action, including identity (σ_1=id by empty word). Extend to all labels by letting Γ act trivially on complement, obtaining exact homomorphism τ:Γ→S_q with d(σ_g,τ_g)≤|Ω_bad|≤CΔ for every g. Repaired gauged cover puts τ_{γ_e} on non-tree edges, identity on T, reverse inverse. It is triangle-flat, and total edge distance ≤C'_GΔ. This is a deterministic linear-in-defect repair despite arbitrary initial permutation action errors.

## 3. Repair optimizes the ordinary DP function

As in the audited RP² proof, for A⊂E spanning let F_H(A) count anti-assignments satisfying each prescribed edge matching in A (other edges unrestricted). Ordinary proper DP count is Σ_A(−1)^|A| F_H(A). Forests F_H(A)=q^{c(A)} independent of cover. A single triangle plus isolates has F_H(A)=Fix(triangle holonomy) q^{n−3}; these are only cyclic rank≤2 edge sets in simple graph (rank n−c(A)). Repair H→H' changes their aggregate proper contribution by −Δ q^{n−3}. For any A, if old and new matching edge distances d_e, the absolute anti-count difference ≤2Σ_{e∈A}d_e q^{c(A)-1}: a differing assignment must satisfy some changed old matching while violating new, yielding ≤d_e possible tail root colors; propagate on spanning tree of that component (at most one extension), ≤q other component choices, and sum two directions. Thus for remaining cyclic rank≥3 sets total adverse change ≤K_G Δ q^{n−4}. Hence
 \[
 P_H-P_{H'}\ge Δq^{n−4}(q-K_G).
 \]
 For sufficiently large q every nonflat full cover strictly worse. Partial matches extend to perfect matches without increasing proper count; thus restricting to full covers loses no minimum. Flat full covers after gauge are exactly actions of Γ. This proves the structural flat-minimizer conclusion for any finite fundamental group, with no four-cycle hypothesis.

In particular Γ trivial: all flat gauged edge permutations identity, count equals ordinary chromatic polynomial, giving eventual equality. (Only full-minimizer uniqueness up to gauge follows from strict repair directly; no extra claim about arbitrary partial-cover uniqueness needed.)

## 4. Bounded nonregular orbit optimization for exact least period m

Now assume every nonidentity conjugacy class up to inversion represented by an essential four-cycle, and m=|Γ|≥2. An action on q labels is disjoint union of transitive Γ-sets. Their isomorphism types Γ/H correspond to conjugacy classes of subgroups H≤Γ; regular orbits (H trivial) have size m, other types smaller. Write \mathbf a the finite tuple of multiplicities of nonregular types, s(\mathbf a) total label count therein. Then s≡q mod m, s≤q, remaining (q−s)/m regular orbits. Each feasible tuple realizable.

For A spanning edge set, choose one root in each connected component. Anti-assignments propagate uniquely along a spanning tree; root label must be fixed by the subgroup K_A generated by that component's loop images in Γ, up to conjugating base paths. If K_A trivial, q choices; otherwise root fixed labels come **only** from nonregular orbits (regular action free, no nonidentity fixes a point) and number depends only on \mathbf a and conjugacy class of K_A. Denote f_{K_A}(\mathbf a)≤s. Thus flat proper count P(q,\mathbf a)=Σ_A(−1)^|A| product of q over trivial components and f_K over nontrivial. It is one polynomial in q for each fixed tuple, including B_G(q) from edge sets all trivial.

No difference from B at rank≤2 (all triangles filled). At rank3, a nontrivial component must contain an essential simple cycle: any loop in graph decomposes into conjugated simple cycles, so if all simple cycles trivial in Γ all loops trivial. Such cycle length≥4; rank3 forces exactly one four-vertex component, its essential 4-cycle chordless as a chord would split into two filled triangles, and all others isolated. Thus rank3 nontrivial terms correspond exactly to individual essential four-cycles, positive sign. Let \mathcal C_4^{ess} be their set, and g_C nontrivial group element represented (up to conjugacy/inversion). Then
 \[
 P(q,\mathbf a)=B_G(q)+C(\mathbf a)q^{n−4}+R(q,\mathbf a),
 \quad C(\mathbf a)=\sum_{C\in\mathcal C_4^{ess}} \operatorname{Fix}_{\mathbf a}(g_C).
 \]
 Here Fix counts fixed labels in the action, all within nonregular part; well-defined despite loop convention, since conjugate/permutation inverse has same fixed count. R sums only rank≥4 edge sets with at least one nontrivial component.

Every nonregular label has nontrivial stabilizer, so union bound gives
 \[
 s(\mathbf a)\le \sum_{g\ne1}\operatorname{Fix}_{\mathbf a}(g)
            \le (m-1) C(\mathbf a).
 \]
 Last inequality uses hypothesis for each g: some essential four-cycle represents a conjugate of g or g^-1, contributes exactly its fixed count; sum over all g may reuse cycles but each individual ≤C. Thus C≥s/(m−1), strictly positive for nonempty nonregular pattern. This reasoning requires no commutativity or uniform subgroup size.

Crude uniform |R|≤2^{|E|}q^{n−4} from each edge set rank≥4 and ≤q choices per component. At each q take canonical tuple consisting of r=q mod m singleton (trivial-action) orbits and remaining regular orbits; feasible, C≤(m−1)|\mathcal C_4^{ess}|. Any flat minimum therefore has C≤(m−1)|\mathcal C_4^{ess}|+2^{|E|+1}, by direct comparison and crude remainder bound. Hence s≤(m−1)[(m−1)|\mathcal C_4^{ess}|+2^{|E|+1}]=constant independent of q. This bounds all optimal nonregular patterns.

There are only finitely many transitive types and bounded tuples. For q large, on each residue r mod m, feasible bounded tuples are exactly those with s≡r. The finite minimum of their fixed polynomials is eventually one polynomial Q_r(q) by pairwise eventual sign of polynomial differences. Thus ordinary DP function eventually quasipolynomial of period m.

For bounded tuples, each term of R has at least one factor f_K≤s=O(1) and at most q per remaining component, refining R=O_G(q^{n−5}) uniformly. For r=0, all-regular action gives C=R=0 and polynomial B_G, while any nonempty nonregular tuple has C>0 hence eventually strictly worse. Thus Q_0=B_G. For any r≠0, s≥1 in every feasible tuple, so C≥1 (integer) and Q_r−B_G has strictly positive coefficient at degree n−4, lower terms O(q^{n−5}). It follows that least eventual period is exactly m: an alternative period d not divisible by m would have residue0 mod d simultaneously intersect q≡0 mod m and q≡d mod m≠0 infinitely (q=k lcm(d,m) and q=d+k lcm(d,m)). Its proposed polynomial would coincide identically with B_G and Q_{d mod m}, contradiction. Every period must be multiple of m, and m itself works.

The explicit graph of §1 realizes these hypotheses for every finite Γ. For cyclic groups, the separate 16m+8 construction of sd(C_{2m}*C_{2m}) quotient is smaller for large m; for m=2 the RP² graph on 13 is smaller still. No optimal vertex-size assertion.

## Literature gate and limits

Primary literature December 22, 2026: original ordinary eventual-polynomial Question 7 in Kaul–Mudrock arXiv:1904.07697v3 / Adv. Appl. Math. 2021; explicitly unrestricted open as Question2 in Aug2026 arXiv:2608.02335 (positive bipartite theorem). The prior parity counterexample arXiv:2407.04807 concerns **dual maximum**, not ordinary minimum. Dec14 arXiv:2612.22875 proves different degeneracy lower bounds. Searches specifically for DP color function finite fundamental group, clique complex, simply connected, quasipolynomial periods and group quotients returned related DP-good and group-coloring work but no matching structural criterion or arbitrary-group period theorem. Relevant Dong–Yang successor arXiv:2203.07704 Theorem1.3 proves their DP-good spanning-tree ordering criterion; includes chordal, near-triangulation and complete multipartite examples. This overlaps some simply connected clique complexes but is not stated as a general π1 criterion; do not claim novelty of those classes or strict containment without explicit example. Standard finite presentation/covering and transitive action structure credited. No external peer review, exhaustive priority or assertion about **all** finite-fundamental-group graphs' quasipolynomiality without the essential-four-cycle hypothesis. Repair itself is unrestricted for finite Γ.

Additional crucial attribution (checked primary December 22, 2026): the finite-group linear Hamming repair is established in group stability literature, not a claimed original lemma. Glebsky–Rivera, *Almost solutions of equations in permutations*, Taiwanese J. Math. 13 (2009), 493–500, arXiv:0709.1134, Theorem 2 first part and its proof, explicitly takes finitely many representative words, isolates good vertices, repairs remaining vertices trivially, and obtains d(f_i,\widetilde f_i)≤Cε with fixed presentation. Becker–Chapman, *Stability of approximate group actions: uniform and probabilistic*, JEMS DOI 10.4171/JEMS/1267, introduction restates the same finite-group uniform strict stability result. Our direct good-set multiplication proof is a self-contained variant of that established repair. Credit it in publication; the new mathematical contribution is its use with DP inclusion-exclusion, triangle-priority coercivity, and essential four-cycle constructions/period optimization, not group stability itself. Primary links https://arxiv.org/pdf/0709.1134 and https://ems.press/content/serial-article-files/32931.
