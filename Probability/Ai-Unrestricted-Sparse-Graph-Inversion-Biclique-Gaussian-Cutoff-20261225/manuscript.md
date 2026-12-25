# Unrestricted inversion walks on sparse graph orientations: sharp Gaussian cutoff controlled by biclique motifs

Reviewed manuscript, December 25, 2026. The exact candidate source (23,678 bytes, SHA256 ac8ca5ba0b00e37994f4ab5eb412e1dc7d21f0d482dc582c8eab3f146fbae9c2) passed two fresh internal mathematical cold audits and a third independent reconstruction with overlapping concept disclosed. No formal verification or external expert acceptance. We answer the unrestricted uniform-subset sparse simple-graph direction of Ai [1, §7(3)] in every bounded-degree family and more generally whenever the maximum degree is little-oh of the square root of the logarithm of the edge count. The number of nonempty complete bipartite edge subsets gives the exact profile. Ai's quadratic Fourier identity and the standard binary rank-two graph classification are credited; the new arguments are the connected-rank entropy bound in sparse bases, the approximation by disjoint rank-two motifs, and the motif-likelihood Gaussian limit with the integer-time lattice accounted for. This is distinct from the separately reviewed complete-tournament triangular profile and fixed-cardinality walk results. No formal proof or human-expert acceptance claimed.

## 1. Statement

Let G_n be any deterministic finite simple graph (vertex number may be n, with arbitrary isolates), g_n=|E(G_n)|→∞, maximum degree Δ_n, and assume

    Δ_n^2 = o(log g_n).                                      (1)

The logarithm in asymptotic estimates is natural unless subscript 2. An orientation is encoded by its disagreements with the fixed starting orientation in F_2^{E(G_n)}. At each discrete time choose a uniform subset of vertices among every subset (not a fixed-cardinality sample), independently, and reverse the orientation of each edge whose endpoints both lie in that subset. The walk may stay put; a subset of two adjacent vertices flips just that edge, so the exact state space is all orientations and the stationary distribution π_n is uniform; the chain is irreducible and aperiodic. Translation makes TV from any fixed start the same. For integer t≥0 write d_n(t) for that TV distance.

Let ℬ_n be the collection of all distinct nonempty edge subsets B⊂E(G_n) such that the graph with edge set B, after deleting isolated vertices, is complete bipartite (both sides nonempty). We count edge subsets, not ordered vertex-set pairs, not necessarily induced subgraphs. Let W_n=|ℬ_n|.

**Theorem.** Under (1), g_n≤W_n≤g_n^{1+o(1)}, and uniformly over all nonnegative integer t,

    d_n(t) = 2Φ( (√W_n 2^(-t))/2 ) −1 + o(1),               (2)

where Φ is the standard normal CDF. In particular, with real-valued location τ_n=(1/2)log_2 W_n, for any integer times t_n and any limit c∈R such that t_n−τ_n→c,

    d_n(t_n) → 2Φ(2^(-c)/2)−1.                              (3)

The limits at t_n−τ_n→−∞ and +∞ are 1 and 0 respectively. This is sharp cutoff in an O(1) integer-time window; its location is τ_n∼(1/2)log_2 g_n. For each 0<ε<1, define a(ε)=2Φ^(-1)((1+ε)/2)>0. The mixing time satisfies

    t_mix,n(ε) = τ_n−log_2 a(ε)+O(1).                       (4)

More precisely if τ_n−log_2 a(ε) stays a fixed positive distance away from integers on a subsequence, then eventually on that subsequence

    t_mix,n(ε) = ceil(τ_n−log_2 a(ε)).                       (5)

Without this separation one must allow rounding ambiguity. Formula (2), rather than a continuum profile at floor(τ_n+c) without its fractional phase, is the precise lattice-sensitive result.

For every fixed maximum degree bound Δ, (1) holds automatically, W=Θ_Δ(g), and the theorem covers forests, arbitrary cycles and bounded-degree graphs with any pattern of local cliques or other cycles. In particular, if G has no cycle of length four (not necessarily no triangle), every nonempty complete bipartite edge subset is a star, and

    W_n = Σ_(v∈V(G_n)) (2^(deg(v))−1) − g_n.                 (6)

Every single edge was otherwise counted at both centers, and every star with ≥2 edges has a unique center. Thus for a forest or any C4-free d-regular graph with fixed d, W=n(2^d−1)−g=n(2^d−1−d/2) in the regular example. For a matching W=g, with exactly independent biased edge coordinates after each t (the usual Gaussian product profile). These are not separate novelty claims. General unbounded-degree families outside (1), repeated arcs, and the distinct fixed-k chain are not claimed resolved.

## 2. Finite exact Fourier facts, including rank-two nonzero modes

Suppress n in finite calculations and use g,Δ,W. For any edge character F⊂E(G) put χ_F(y)=(-1)^{Σ_{e∈F} y_e}. Its one-step eigenvalue under the uniform vertex subset is the quadratic Gauss average

    λ(F)=E_(b uniform in F_2^V) (-1)^(Q_F(b)),
    Q_F(b)=Σ_(uv∈F) b_u b_v mod2.                           (7)

This character identity is classical and explicit in Ai [1, §§2–3]. Let A_F be the symmetric zero-diagonal adjacency matrix of F over F_2. Its associated alternating bilinear form is B_F(b,c)=b^T A_F c, rank(A_F)=2j(F) even. For completeness, by changing variables to (b,b+c) in the square of the average,

    λ(F)^2 = 2^(-|V|) Σ_(c∈ker A_F) (-1)^(Q_F(c)).         (8)

On the radical ker A_F the quadratic form is linear since its polar bilinear form vanishes there; hence (8) is zero or 2^(-rank A_F)=2^(-2j(F)). Consequently λ(F)=0 or ±2^(-j(F)). Disconnected edge components use disjoint vertex sets and the eigenvalue factors exactly over them; their matrix ranks also add. Isolates do not matter.

If F is a nonempty connected graph with rank(A_F)=2, then it is complete bipartite or complete tripartite. The binary symplectic representation giving this fact is prior [2, Prop3.4]; a direct proof in rank two is short. Choose an edge uv and give each vertex w label (A_(u,w), A_(v,w)) in F_2². The two rows at u,v are independent because their restrictions to these columns form the invertible alternating 2×2 matrix, so every row lies in their span with coefficients determined by entries at columns u,v. Explicitly A_(w,w')=A_(v,w) A_(u,w')+A_(u,w) A_(v,w'). Label zero implies isolated, excluded here. Nonzero labels are the three vectors (1,0),(0,1),(1,1); different labels have bilinear pairing 1, equal labels 0. At least two classes appear because edge uv exists. This gives complete bipartite if two nonempty classes, tripartite if all three.

For complete bipartite F, Q_F=ab for independent uniform bits a,b obtained as the parity of vertex bits in the two classes. Its average (-1)^(ab) is 1/2. For three classes, Q_F=ab+bc+ca, with three independent fair bits; four triples produce zero and four produce one, so the average is zero. Therefore the *nonzero* rank-two connected characters are precisely ℬ, and

    λ(B)=1/2 for every B∈ℬ.                                (9)

We use connected nonzero eigenvalue components of a general character; a component with eigenvalue zero annihilates the entire character at every t≥1. Rank-zero nonempty edge graph impossible because it would have nonzero A_F.

Relative to uniform π, the t-step start-zero density f_t(y) expands exactly

    f_t(y)=Σ_(F⊂E(G)) λ(F)^t χ_F(y),                       (10)

using t≥1 when zero eigenvalues appear. Characters are orthonormal under π, whose g edge signs are independent fair signs. The initial all-zero vector corresponds to all signs plus. For this unrestricted walk no parity adjustment or unreachable cosets occur.

## 3. Connected-rank entropy

Any nonempty F without isolated vertices, not necessarily connected, has vertex count ≤Δ rank(A_F). Indeed choose a row basis of A_F of size rank; every nonzero column must contain at least one nonzero entry within those basis rows, or it would be zero on every row. Each basis row has at most Δ nonzero entries. Thus a connected rank-2j graph has at most 2Δ j nonisolated vertices.

There is one absolute constant C>0 for which we may take

    L_n=exp(C(Δ_n+1)^2)

and have, for every j≥1, the bound

    #{nonempty connected F⊂E(G_n): j(F)=j} ≤ g_n L_n^j.     (11)

Also, each fixed vertex lies in at most L_n bicliques in ℬ, and each B∈ℬ has at most 2Δ_n vertices. To see the count, a connected s-vertex edge graph has a spanning tree, and traversal of the tree from a specified root gives a length 2(s−1) walk, with at most max(1,Δ) choices per step. Its vertex set is the set visited by this walk. Thus for any root, at most max(1,Δ)^(2(s−1)) possible connected vertex sets of size s can occur. Once the set chosen, at most 2^(Δs/2) edge subsets on it. Sum over 2≤s≤2Δj and roots (at most 2g nonisolated vertices), obtaining (11) by enlarging absolute C: logarithm per j is bounded by C(Δ+1)^2 because Δ log(Δ+1)≤(Δ+1)^2 and the prefactor 2Δj is at most exp(C(Δ+1)^2 j). Restricting root to one fixed vertex and j=1 gives the second assertion. This counts even zero modes and therefore is a valid overcount. We may increase C below to absorb any factor polynomial in Δ. No enumeration of all g-edge subsets at high rank is required.

Hence g≤W≤g L_n, since each edge a biclique. Define a graph of dependence on motif indices B∈ℬ: connect two distinct motifs whenever their vertex supports intersect. By the root count and the support bound, its maximum degree plus one is ≤2Δ L_n+1; increase C in L_n if necessary so this too is ≤L_n. Distinct motifs can share vertices yet their signs be independent if edges disjoint; the chosen graph only overestimates dependencies and suffices. Under (1),

    L_n=g_n^{o(1)},   W_n=g_n^{1+o(1)},   L_n=W_n^{o(1)}.   (12)

A basic counting observation used twice later: in any collection of p fixed labelled occurrence positions of motifs (repetitions allowed), connect positions whose motifs coincide or have intersecting supports. The number of assignments producing exactly c connected components is at most C_p W^c L_n^{p-c}. Indeed choose a partition of the fixed positions and for each component a spanning tree of its finite occurrence graph (only a p-dependent number of choices); root each tree, choose its root motif in W ways, and assign remaining motifs successively subject to coincidence or adjacency to parent, at most L_n choices. This counts at least all desired assignments. In particular if c≤c0 fixed then the count is O_p(W^c0 W^{o(1)}). This is valid without fixed Δ.

## 4. Removing all higher-rank connected components in L²

Consider a sequence of integer times t=t_n for which

    x=2^(-t),    √W x → z∈(0,∞).                          (13)

Then t→∞ and eventually t≥1. For each connected edge component H with nonzero λ(H), its squared Fourier power at time t is x^(2j(H)). Let T be the sum of these weights over all nonempty connected candidates H and T_hi the analogous sum over j(H)≥2. By (9),(11),(12),

    T = W x²+T_hi,
    T_hi ≤ g Σ_(j≥2)(L_n x²)^j
         = O(g L_n² x^4)=g^(-1+o(1))→0.                   (14)

Here W≥g, x²=O(1/W), so L_n x²→0 and the geometric bound is uniform. Thus T bounded.

Every character F with λ(F)≠0 decomposes uniquely into a set of vertex-disjoint nonempty connected nonzero modes. The squared coefficient is product of their weights. If we drop the vertex-disjointness constraint we overcount using all subsets of connected modes, whose sum of weights is ≤Π_H(1+w_H)≤exp(T). Those having at least one higher-rank component contribute at most T_hi exp(T), by counting a chosen offending component and allowing any remaining components (overcount harmless). This tends to zero. Characters with zero component already have zero coefficient at t≥1.

The remaining characters are precisely unions of pairwise vertex-disjoint bicliques in ℬ, each contributing coefficient x^r for r components, by (9). Their representation as set of components unique. The squared norm of the tail r>R is bounded by

    Σ_(r>R) choose(W,r)x^(2r) ≤ Σ_(r>R)(W x²)^r/r!,        (15)

which tends uniformly to zero as R→∞ under (13). Therefore, writing

    U_r(y)=Σ_(S⊂ℬ, |S|=r, pairwise vertex-disjoint)
                        Π_(B∈S) χ_B(y),    U_0=1,

Parseval yields

    lim_(R→∞) limsup_(n→∞)
         || f_t − Σ_(r=0)^R x^r U_r ||_(L²(π)) = 0.         (16)

No approximation has used the number of all orientations, and no independent motif-sign assumption is made anywhere.

## 5. Replacing disjoint motifs by elementary symmetric functions

Define Y_B=χ_B(y) (signs indexed by ℬ), and E_r(Y)=Σ_(S⊂ℬ, |S|=r) Π_(B∈S)Y_B, the ordinary elementary symmetric polynomial in all W motif signs. For every fixed r we prove

    W^(-r/2) ||E_r(Y)−U_r(y)||_2 →0.                       (17)

For r=0,1 there is no difference. For r≥2, E_r−U_r sums over r distinct motifs with at least one pair intersecting in vertices. Square it and average under π, giving pairs of such unordered distinct-motif collections. A summand equals 1 if the symmetric difference of all 2r edge sets is empty, otherwise 0, by independent fair edge signs. To bound this count regard the 2r positions as labelled (overcount) and use the occurrence graph from §3. Different occurrence components have disjoint vertex supports, indeed no shared vertex by construction. Therefore for nonzero expectation, the symmetric difference of edge sets in each occurrence component must separately be empty. A singleton cannot have empty difference, since every motif nonempty. A component of size two has empty difference only if its two motifs are identical. But within either r-element collection all motifs distinct, and at least one collection has a pair of distinct motifs sharing a vertex. That pair lies in a common occurrence component, which cannot be size two with empty difference. Thus every contributing assignment has at least one component of size ≥3, all others size ≥2. With 2r total occurrences, number c of components at most r−1. By the counting observation and (12), number of such paired assignments O_r(W^{r−1} L_n^{2r})=W^{r−1+o(1)}. This bounds the squared unnormalized norm, proving (17). The argument handles identities among products of several distinct motif signs; it does not falsely assume global orthogonality of arbitrary motif products. Because √W x is bounded at (13), combining (16),(17) gives

    lim_(R→∞) limsup_(n→∞)
         ||f_t − Σ_(r=0)^R x^r E_r(Y)||_2 =0.              (18)

## 6. Motif CLT and the Gaussian likelihood

Each Y_B is a nonconstant edge character and hence has mean zero, variance one. Distinct Y_B,Y_B' are orthogonal since B≠B' as edge subsets, even if their supports intersect. Thus

    Z_n=W^(-1/2) Σ_(B∈ℬ) Y_B,   E Z_n=0, Var Z_n=1.       (19)

Here is a direct moment-method proof of its standard normal limit, including growing Δ. For the a-th moment, use ordered a occurrence positions. Components with a lone occurrence have expectation zero by a nonempty character on vertex-disjoint support. Hence nonzero terms require c≤floor(a/2). All terms with c<a/2 have total after division by W^(a/2) at most O_a(W^(floor((a−1)/2)) L_n^a/W^(a/2))→0; also when a even and c≤a/2−1 the same tends zero. This includes all odd moments. For a=2h even, the remaining c=h terms consist of h size-two components, each having expectation nonzero only if its two motifs identical. Choose a pairing of the 2h positions; distinct pair components must not intersect in support. The number of ways assign mutually nonadjacent motifs to h pairs is W^h+O_h(W^(h−1)L_n) since each forbidden pair of assignments can be counted by first motif, at most L_n choices for the overlapping/identical second, and W^(h−2) other choices. By (12) this is W^h(1+o(1)). The leading moment tends to the number of pairings (2h−1)!!. (For a=0 value one.) The normal moment sequence determines its distribution, e.g. by its finite moment generating function near zero. Thus Z_n⇒Z∼N(0,1) with convergence of every fixed nonnegative integer moment, and absolute moments of each fixed order are uniformly bounded by the next even moment.

Now use the Newton identities for the W signs Y_B. Their power sums are exactly W for even powers, √W Z_n for odd powers since Y_B∈{−1,1}. Let e_(r,n)=W^(-r/2) E_r(Y). For each fixed r the identity

    r E_r = Σ_(j=1)^r (-1)^(j−1) E_(r−j) Σ_B Y_B^j

after normalization retains only j=1,2 in the limit; j≥3 are multiplied by vanishing powers of W (and, for odd j, by Z_n, which is tight). Recursively the limiting polynomials in Z satisfy r h_r= Z h_(r−1)−h_(r−2), h_0=1,h_1=Z, hence h_r=H_r(Z)/r!, the probabilists' Hermite polynomial divided by r!. This gives joint convergence for every fixed finite r range. Moreover the coefficients of each e_(r,n), as a real polynomial of Z_n of degree ≤r by the exact recurrence, are bounded and converge to those of H_r/r!. Therefore convergence of all fixed moments of Z_n also gives bounded second moments of these normalized polynomials (or convergence of them). No independence of motif-indexed signs was needed in Newton identities.

Under (13), for each fixed R,

    Σ_(r≤R) x^r E_r(Y) ⇒ Σ_(r≤R) z^r H_r(Z)/r!,          (20)

with uniformly bounded second moments, hence uniform integrability for the absolute-deviation TV functional. By Hermite generating function and orthogonality, the RHS converges in Gaussian L² as R→∞ to

    exp(z Z−z²/2),

since Σ z^(2r)/r!<∞. This classical generating function identity and the Hermite likelihood approach are not new; the proof that the actual sparse inversion likelihood has this limit is the result here. Apply (18) and the fact that | |f−1|−|h−1| |≤|f−h|. First pass n→∞ for fixed finite R using (20) and uniform integrability; then R→∞. This yields

    d_n(t)=(1/2)E_π |f_t−1|
      → (1/2)E|exp(z Z−z²/2)−1|
      = 2Φ(z/2)−1.                                        (21)

For the final equality exponential tilt replaces standard normal density by the mean-z normal density, the two crossing at z/2. Thus (21) is the exact finite-positive-z profile for every admissible graph sequence and every integer-time sequence satisfying (13), not just along a fixed aspect ratio or fixed degree.

## 7. Uniformity over times; endpoint and lattice guards

If z_n=√W 2^(-t_n)→0, then t_n≥1 eventually. The same connected-component overcount as §4 gives

    ||f_(t_n)−1||_2² ≤ exp(W x²+T_hi)−1→0,

since W x²=z_n²→0 and T_hi≤O(g L_n² x^4)→0. Thus both sides of (2) tend zero.

If z_n→∞, fix M>1 and choose the first nonnegative integer s_n≥t_n with √W 2^(-s_n)≤2M. For large n the initial z_n>2M, hence the value at s_n lies in (M,2M]. By compact subsequences, (21) implies liminf d_n(s_n)≥2Φ(M/2)−1: any violating subsequence has a further z'_n→z'∈[M,2M]. TV decreases under the walk since uniform stationary, so d_n(t_n)≥d_n(s_n). Let M→∞ to obtain d_n(t_n)→1. RHS of (2) tends one as well. This argument includes bounded t_n or t_n=0, without using the t≥1 expansion there.

For any sequence t_n, every subsequence has further z_n limit in compact extended half-line [0,∞]; the three cases prove difference between LHS and RHS of (2) tends zero on that further sequence. Contradiction with any fixed positive error establishes full uniformity over all integer times, without requiring subsequential phase selection. Equation (3) is immediate. For ε∈(0,1), monotonicity and a constant displacement around τ_n−log2 a(ε) give (4). Indeed take integer times at least one unit below and above that real value, within distance two, whose z values are respectively ≥2a and ≤a/2; uniform error and strict monotonicity of Φ separate ε on each side eventually. If the real value stays a fixed distance from Z, its surrounding floor, ceil likewise give strict fixed contrast and thus the exact ceiling (5). When it approaches an integer, the leading profile alone cannot distinguish threshold equality: we explicitly leave rounding ambiguity.

Since W→∞, location tends ∞, and endpoint criterion establishes cutoff for any sequence of diverging windows small relative to the location; the intrinsic integer profile (2) has bounded width and a nonvanishing transition. No ordinary period-two obstruction for unrestricted subset sampling (empty/singleton choices are identities). This completes the theorem.

## 8. Source, prior work, computation and scope

[1] Jiangdong Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3 dated 11 July 2026, https://arxiv.org/pdf/2603.01368v3. Already proved the tournament unrestricted triangular cutoff and characterized the fixed-size inversion subgroup. Its §7(3), physical p14, explicitly calls extension of cutoff to orientations of noncomplete graphs (and repeats arcs) a natural generalization. The unrestricted version used here is exactly its uniform all-subsets operation. Its §§2–3 establish the quadratic Walsh/Fourier rank approach, including eigenvalue magnitude via quadratic forms, and that algebra is prior. The complete-tournament unrestricted central likelihood, the separate fixed-k complete tournament Gaussian result, and the fixed-k all-simple-base projection theorem are separately reviewed research; this proof does not claim them again. It solves the sparse-base unrestricted direction, including (1); it does not settle arbitrary dense base graphs, repeated arcs, or nonuniform subset laws.

[2] Calum Buchanan, Alexander Clifton, Eric Culver, Jiaxi Nie, Jason O'Neill, Puck Rombach and Mei Yin, *Odd covers of graphs*, J. Graph Theory, 2023, DOI10.1002/jgt.22970, arXiv:2202.09822, §3 Prop3.4, https://arxiv.org/abs/2202.09822 . The alternating form factorization implies the rank-two biclique/triclique classification, which is credited as known. Here one further filters for nonzero Gauss sum; no claim of novel binary-rank graph classification.

[3] Finite abelian Fourier inversion, Gaussian/Hermite likelihood expansions, Newton polynomial identities, and combinatorial bounded dependency graph moment arguments are standard. The contribution is the correct sparse-base statistic W, its rank-two nonzero motif characterization in this walk, higher-rank connected-character estimates, and the uniform sharp likelihood/TV profile for deterministically varying graph sequences with Δ²=o(log g).

The auxiliary exact finite checker `checker.py` (1,275 bytes SHA256 da402f71cd44adde71a8ecc499cfda9eeb576babdedea084aa3c560f38ca0838) enumerates every labeled simple graph n=2,...,6, computes all one-character Gauss sums by explicit vertex masks and independent F2 Gaussian elimination, verifies squared nonzero magnitude, all rank-two nonzero iff complete bipartite with positive 1/2, and support-size rank bound. Actual run: PASS 33,866 exact finite graph Fourier/rank/motif checks. The checker does not claim to verify infinite limits, which are proved above.

Direct conventional author/source and alternate terminology searches found Ai's source and adjacent rank/cover literature but no exact sparse-base profile. Internal repository direct targeted queries locate the separate complete unrestricted and fixed-k companion scopes, not the unrestricted bounded-degree profile. Independent direct WRS targeted catalogue (12,447 works), exact source previously checked for Ai companions, fresh terms “uniform subset inversion bounded degree graph mixing cutoff”, “inversion walk complete bipartite edge subsets Gaussian”, and “inversion walk forest matching rank cutoff” all zero. This is a provisional priority screen, not assurance of novelty. No human-expert acceptance or Lean proof claimed. 

Review receipts: `audit-director.md` and `audit-predual2.md` are independent mathematical PASS reviews; `audit-taranenko3.md` is an independent derivation of the bounded-degree core with overlap disclosed, followed by review of the stronger growing-degree scope. The original exact mathematical source and finite checker remain unchanged; this version changes status and receipt references only.

**End reviewed manuscript.**
