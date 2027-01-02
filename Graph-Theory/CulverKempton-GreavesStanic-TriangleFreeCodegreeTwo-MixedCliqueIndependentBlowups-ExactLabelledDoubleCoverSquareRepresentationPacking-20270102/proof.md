# Exact two-eigenvalue mixed clique and independent blowups of all triangle-free graphs of codegree at most two

2 January 2027. Complete independently cold-audited mathematical theorem; publication pending.

## 1. Scope and exact criterion

Let G be a finite connected simple graph with at least one edge. Assume G is triangle-free and any two distinct vertices have at most two common neighbors. Replace each base vertex x by a fiber of prescribed positive size t_x. The fiber may be a clique or an independent set, according to a freely prescribed designation C or I at x. Every base edge gives complete bipartite adjacency between the two corresponding fibers, and there are no other inter-fiber edges. Denote the resulting graph by G(t,C,I). Put N=Σ_x t_x. For F=R,C,H, let q_F(H) be the minimum number of distinct real eigenvalues of a Hermitian matrix over F with arbitrary diagonal and with exactly the prescribed offdiagonal support H.

We call this graph a mixed blowup, or equivalently a mixed extension in Haemers' terminology [H]. The question here is the arbitrary weighted Hermitian inverse eigenvalue parameter, not the fixed zero-one adjacency eigenvalues treated in [H].

The preceding independent-fiber theorem [P] gives a complete finite criterion for the same base class with all fibers independent. The earlier [CK] already gives exact mixed-fiber criteria when the base has girth at least five, i.e. no square. The purpose of the present result is the complete mixed-fiber criterion when unique and doubled two-step paths occur simultaneously, allowing all squares and irregular bases satisfying the codegree hypothesis. We use the active-subset mechanism from [P] but must now retain the entire fiber-diagonal spectrum rather than replace it by one scalar. This produces a signed double of each active component and exact groupwise coverage requirements for independent fibers.

### Base states and their finite representation data

Recall the following graph data from [P], defined without any original weights or fiber sizes. Directions at x are its incident base edges. Two distinct directions xy,xz are compatible if there is a completing square x,y,w,z,x (unique by codegree at most two). A nonempty subset S of directions is compatible if every pair of distinct directions in it is compatible.

Across a base edge xy, the partial transport τ_{xy} takes xy to itself and takes each other direction xz compatible with xy to the opposite edge yw in its completing square. This is a partial bijection between its domains at x and at y, with inverse τ_{yx}. Make the state graph on (x,S) for all compatible nonempty S. If xy∈S and τ_{xy}S is compatible at y, join (x,S) to (y,τ_{xy}S). State edges project to genuine base edges; the projection π sends (x,S) to x. A connected component K is complete if every state (x,S) has all its active transitions, one for each xy∈S. A complete component is flat if the two transported active two-step routes round each completing square reach the same endpoint state. By [P], every complete flat component K is a rectagraph, of degree k_K=|S|≥1 independent of its state. The projection is locally injective on edges; squares project to base squares.

For a finite rectagraph L (including an edge), let \mathcal D_F(L) consist of zero and all positive integers d admitting a d-dimensional unitary gain assignment to oriented edges, inverse-adjoint on reversal, with gain product -I_d on every square. Equivalently this is the dimension set of F-unitary representations of the spanning-tree square presentation with a central involution z sent to -I, as in [R,P]. For an edge all d≥0 are allowed. We do not assume that every rectagraph has scalar gains.

Let \widetilde K be the ordinary bipartite double cover of K: its vertices are (s,σ) with state s∈V(K) and σ∈{+,-}; its edges join (s,σ) to (s',-σ) for each edge ss' of K. It has either one or two connected components. Each component is itself a complete rectagraph: a two-step path lifts uniquely once its start lift is fixed; the two routes round a square have the same final parity. Thus the square relation dimension data are separately defined for each connected component of \widetilde K. Crucially we do not replace these data by those of K, which can be stronger.

### Finite labelled pieces

Fix a universal rational palette of exactly N distinct positive magnitudes a_j=j/(N+1), 1≤j≤N, all strictly between 0 and 1. The complete palette of labels is \mathcal A={0,±1,±a_1,...,±a_N}. Use the following finite collection of pieces:

- For every complete flat state component K, a zero-labelled piece with underlying graph K and label zero at every state.
- For every such K, each j∈{1,...,N}, and each connected component L of \widetilde K, a signed piece with graph L and label σ a_j at lifted state (s,σ). The state projection and the active directions are inherited from s.
- Two isolated inactive slots at each base vertex x, labelled +1 and -1 respectively. These have no active directions and no edges.

Choose a nonnegative integer multiplicity d_L for each piece with underlying rectagraph L, requiring d_L∈\mathcal D_F(L), and arbitrary nonnegative integer multiplicities for the inactive slots. (Different copies of the same underlying graph with different labels or components are separately indexed.) The multiplicity of a piece is contributed once at every state of that piece, including when more than one state projects to the same base vertex. An inactive slot contributes only to its physical base vertex.

For every x and label a let m_{x,a} count the resulting total dimension of all piece states over x with label a, including inactive slots. For every base edge e incident to x let m_{x,a,e} count just the contributions from those states with an active direction projecting to e (inactive slots count zero). The dimension formula and support conditions are finite integer tests:

(i) For every x, Σ_{a∈\mathcal A}m_{x,a}=t_x.

(ii) For every base edge e=xy there is a positive dimensional piece state over x whose e-direction is active, equivalently Σ_a m_{x,a,e}>0. The equivalent condition at y follows from the reverse state transitions.

(iii) At every independent-designated vertex x, every nonempty label group must cover every incident direction: m_{x,a}>0 implies m_{x,a,e}>0 for every e∋x.

(iv) If x and y are both independent-designated and xy is a base edge, each of x,y has exactly one nonempty label group and their labels are negatives of each other.

(v) At each clique-designated vertex x with t_x≥2 there are at least two distinct labels a with m_{x,a}>0. No such condition is imposed if t_x=1.

**Theorem.** Over each F=R,C,H, q_F(G(t,C,I))=2 if and only if this finite labelled piece packing has a solution.

The complete criterion concerns arbitrary positive variable fiber sizes and arbitrary mixed designations, including degenerate one-vertex fibers. Every representation dimension to be tested is bounded by N, and more tightly by any fiber size receiving one of that piece's states. All quantities except the finite dimension sets depend only on the discrete data just defined. The theorem is not a polynomial-time algorithm for general bases; the finite state set and representation tests may be large. It gives a complete exact reduction of the continuous Hermitian pattern problem to a finite capacity/coverage problem and smaller square representation tests, now retaining the diagonal spectral labels. No arbitrary triangle-free base of higher codegree is claimed.

## 2. Involution and joint fiber spectra

Take a faithful Hermitian realization with exactly two real eigenvalues. By a real affine shift and nonzero scaling it becomes an Hermitian involution A²=I, preserving every offdiagonal zero and nonzero. Group coordinates by base fibers H_x=F^{t_x}. Write its diagonal block D_x, and on a base edge xy write M_{xy}:H_y→H_x, M_{yx}=M_{xy}^*. Each M_{xy} has all its entries nonzero in the given coordinate bases. D_x is real diagonal at an independent vertex; at a clique vertex it is Hermitian with all offdiagonal entries nonzero, hence nonscalar if t_x≥2. For either designation there is no restriction on the diagonal entries themselves.

There is no triangle in the base. Consequently the adjacent block equation and the diagonal block equation of A²=I are exactly
\[
 D_x M_{xy}+M_{xy}D_y=0,\qquad
 D_x^2+\sum_{e=xy\ni x}P_{x,e}=I_{H_x},\qquad
 P_{x,xy}=M_{xy}M_{yx}\succeq0.                              \tag{1}
\]
In particular the spectrum of D_x is contained in [-1,1]. Multiplying the first equality by M_{yx} and using its adjoint gives D_xP_{x,e}=P_{x,e}D_x for every incident e.

The local Gram identities of [P] hold *without* assuming D_x=0 or scalar. For clarity, when y,x,z is a two-step path with distinct endpoints, triangle-freeness implies y,z are nonadjacent. Thus no D block appears in the (y,z) block equation of A²=I. If x is their sole common neighbor then
\[
 M_{yx}M_{xz}=0,\quad P_{x,xy}P_{x,xz}=0,\quad
 P_{x,xz}M_{xy}=0.                                           \tag{2}
\]
The second equality follows by multiplication on left and right, and the third by taking the adjoint of the first and multiplying on the left by M_{xz}. If the path completes to the square x,y,w,z, put P=M_{xy}, Q=M_{xz}, R=M_{yw}, S=M_{zw}. The opposite-corner block equations are
\[
 PR+QS=0,\qquad P^*Q+RS^*=0.
\]
Multiplying and substituting gives
\[
 PP^*Q=QSS^*,\qquad QQ^*P=PRR^*.
\]
For example the first follows by using PR=-QS after multiplying P^*Q=-RS^* by P. Multiplication by Q^* makes the right-hand side QSS^*Q^* Hermitian, proving that PP^* commutes with QQ^*. In the notation above this proves pairwise commutation of every local family P_{x,e}, and the exact transport laws
\[
 P_{x,f}M_{xy}=M_{xy}P_{y,\tau_{xy}f}\quad
 (f\text{ in the domain of }\tau_{xy}),\qquad
 P_{x,f}M_{xy}=0\quad(f\text{ unmatched}).                    \tag{3}
\]
The own-direction law follows simply by multiplying M_{xy}M_{yx}M_{xy}. These proofs use ordered products and adjoints, so hold equally over the quaternions.

Because D_x and the finite Gram family are commuting Hermitian matrices, the spectral theorem on invariant eigenspaces gives a simultaneous orthogonal decomposition into real joint eigendata
\[
 H_{x,a,\lambda},\qquad
 D_x=a,\quad P_{x,e}=\lambda_e,\qquad
 a^2+\sum_{e\ni x}\lambda_e=1,\quad \lambda_e\ge0.             \tag{4}
\]
Here the displayed values denote restrictions as scalar multiples of the identity. The spectral theorem applies over R,C,H; coefficients a and λ_e are real. For λ_e>0 call e active. If |a|=1, all λ_e vanish, and every M_{yx} annihilates the joint space by the own Gram norm. This is an inactive ±1 slot. Otherwise at least one direction is active, and (2) shows that the active direction set S is pairwise compatible (two incompatible directions cannot both have positive λ on a nonzero joint space).

## 3. Transport preserves magnitude, reverses the diagonal label and preserves square gains

Fix a nonzero active joint space in (4), with |a|<1, compatible support S, and e=xy∈S. From (1), M_{yx} maps the D_x=a eigenspace into the D_y=-a eigenspace. By (3), its action on the Gram eigendata transports λ to the coordinates at y by τ_{xy}, assigning zero to unmatched directions. All positive entries are transported, since every active f is compatible with e. Also
\[
 \|M_{yx}v\|^2=\lambda_e\|v\|^2
\]
for v in the starting joint space. Thus this image is nonzero; the transported tuple at y has a compatible support and gives an existing state transition. The reverse transport matches all positive entries, assigns zero to unmatched directions at x, and flips −a back to a. Taking adjoints and using the same Gram norm identity at the target proves that the restrictions of M_{yx}/\sqrt{\lambda_e} and M_{xy}/\sqrt{\lambda_e} are inverse unitary maps between these entire joint spaces, not only between their images. The positivity and reverse map show both compositions are the appropriate identities on their eigenspaces. If λ_e=0 then M_{yx} vanishes on that joint space. In this way the label flips across each active edge while all matched positive Gram eigenvalues are preserved.

Now aggregate all the joint spaces with one fixed real label a and one fixed nonempty active support S:
\[
 H_{x,S,a}=\bigoplus_{\lambda:\ \operatorname{supp}\lambda=S}
                         H_{x,a,\lambda}.                    \tag{5}
\]
If a=0 these aggregates follow the original state graph. If a≠0, at fixed |a| they follow its bipartite double, with a=σ|a| at lifted state (s,σ). Each is a direct sum of mutually orthogonal joint eigenspaces. The normalized unitary edge maps in the previous paragraph, taken on their respective λ summands, identify the entire aggregate with that of the transported state and label. Indeed if the target supported tuple has any nonzero component then its reverse transport also has the correct original support and label; no further target spaces can be missed. Thus dimensions agree on every available state edge even when zero; across each connected component they are constant.

Every positive-dimensional aggregate component must be complete: at each of its states each positive direction admits a nonzero transported target, which by (2) is compatible. For nonzero |a| we may first consider the double of the full (possibly incomplete/nonflat) state graph. Any connected component of a double graph projects onto its entire underlying connected component: lift an arbitrary connecting path from any start state, and every lifted endpoint stays within the component. Therefore if a positive double component is complete, its underlying state component is complete. There is no separate admissible partial support ending at an unliftable transition.

We show flatness with its gain relation. Take two active directions xy,xz at a nonzero aggregate and the associated completing square x,y,w,z. At each leg, the transported active restriction is an invertible unitary map times a positive scalar on each joint tuple. Therefore each of the two leg compositions maps the entire original aggregate bijectively onto the endpoint aggregate of its corresponding two-step state path. Both endpoints are over w, with the same diagonal label as the start (two sign reversals), whatever their active support. The opposite-corner relation is
\[
                   M_{wy}M_{yx}=-M_{wz}M_{zx}.              \tag{6}
\]
Hence the two products have the same nonzero image. Distinct aggregate supports (or labels) at w are orthogonal, so their destination states must coincide. In the zero case this proves flatness directly. In the nonzero case every base state of the underlying component has a lifted state in the positive double component, so every base flatness test follows from the lifted one. This proves that only complete flat underlying K occur.

On each individual source tuple the two path compositions have exactly the same positive scale factor \sqrt{\lambda_{xy}\lambda_{xz}}: the first transported edge maps the other direction to the corresponding opposite square edge, with its λ value unchanged by (3). Dividing (6) on each source tuple by that common scalar gives the negative square relation for the normalized unitary edge maps. The target joint tuples agree as well since the same nonzero image lies in both. Taking the orthogonal sum over source tuples in (5) yields the full negative square identity on the aggregate component. The inverse-adjoint property follows from the normalized inverse maps across each edge. This gives precisely a unitary gain system in its constant aggregate dimension d_L, so d_L∈\mathcal D_F(L). This is true for zero-labelled components K and independently for each positive-magnitude double component L, even when K is nonbipartite.

There are at most N distinct positive absolute diagonal eigenvalues strictly between 0 and 1 appearing anywhere in the original finite-dimensional matrix. Their exact numerical values are immaterial to every derived condition: the labels only record equality and sign, and all the admissible gain equations from (6) are normalized by strictly positive factors. Injectively rename these magnitudes by the fixed a_j, preserving signs, zero and ±1. This preserves all aggregate counts and conditions. At |a|=1 retain the dimension of the inactive eigenspace separately at x. We have constructed a packing indexed by exactly the finite palette and pieces of §1.

## 4. Necessity of the coverage and distinct-label tests

Counting the orthogonal decomposition (4)–(5), including the inactive slots, gives condition (i). A base edge block acts as zero on every tuple whose direction is inactive, and only on the active tuple maps just described. Since every base edge block is faithful and in particular nonzero, some active piece must supply that edge. This is condition (ii).

At an independent fiber, D_x was already real diagonal in the actual faithful coordinate basis. Its a-eigenspace is exactly the span of the coordinate rows with that scalar diagonal value. If this nonempty group's e-direction had no active tuple at all, the entire map from this group's space across e would be zero (also true of an inactive ±1 group). This would give zero entries in the full base-edge block, impossible. Thus every such group has nonzero active dimension along every incident edge, namely condition (iii). It follows automatically that no ±1 slot is used at an independent fiber because the base is connected with an edge.

If both endpoints x,y of an edge are independent, in their original coordinate bases the adjacent block identity in (1) reads
\[
                    (a_i+b_j)(M_{xy})_{ij}=0
\]
for every row i and column j. All entries of M_{xy} are nonzero, so a_i=-b_j for every pair. In particular all diagonals at x equal a single a, all at y equal -a. This proves condition (iv), including singleton fibers. This is more than the separate nonzero group coverage of (iii).

Finally a clique fiber of dimension at least two has all offdiagonal entries of D_x nonzero; a scalar Hermitian matrix has none. Hence D_x has at least two distinct eigenvalues, precisely condition (v). A singleton clique has no internal required entry and no nonscalar restriction. These observations prove every necessary test.

## 5. Sufficiency and generic densification

Conversely suppose the finite packing meets (i)–(v). For every piece of positive dimension d and underlying graph L select any admissible unitary gains U_{ss'} with inverse-adjoint reversal and square product -I_d. All states have the same active degree k≥1. On its direct sum of state spaces F^d form the block-hollow Hermitian matrix B whose nonzero block on each oriented edge is U_{ss'}/\sqrt k. It satisfies B²=I: diagonal contributions are k copies of I/k, and between distinct states there are either zero two-step paths or the two sides of a unique completing square, whose contributions cancel by the negative gain relation. This applies to singleton-edge components as well as to the double components.

For a zero-labelled piece use the Hermitian involution B. For a piece with magnitude a=a_j, let E be the diagonal matrix with scalar +1 or -1 on each state according to its lifted sign σ. The double is bipartite with E B+B E=0 and E²=I. Therefore the Hermitian operator
\[
                         a E+\sqrt{1-a^2}\,B               \tag{7}
\]
squares to I; it has the stipulated diagonal label σa at each state, and all its active edge restrictions are invertible nonzero. On each inactive ±1 slot use the corresponding scalar ±I. Take the orthogonal direct sum of all pieces and regroup according to their base projections. By (i) this gives exactly the prescribed fiber sizes. The resulting Hermitian matrix A_0 squares to I. Every inter-fiber block on a base nonedge is zero, because every piece edge projects to a base edge. No piece edge stays inside one base fiber, so the diagonal block at x is diagonal in these coordinates, with each label a repeated m_{x,a} times.

We now ensure the exact pattern by independent real orthogonal coordinate rotations (also permitted unitary maps over C,H). At a clique vertex take arbitrary SO(t_x); at an independent vertex take the product of SO(m_{x,a}) over nonempty label groups, rotating only within each equal-label coordinate group. This preserves a scalar matrix on each independent group, so its full diagonal fiber stays diagonal. Orthogonal conjugation on the entire direct sum preserves self-adjointness and the relation A²=I, and preserves every blocks' zero support across base nonedges. In a clique fiber with t_x≥2 the original diagonal block has two distinct real labels by (v). For any specified offdiagonal coordinate pair we can choose determinant-one signed coordinate permutations to put two different labels there, followed by a rotation through π/4 in their coordinate plane; this makes that entry nonzero. Thus the squared F-norm of each specified clique internal entry is a nonidentically-zero real analytic function of the permitted rotation parameters.

For required inter-fiber entries we check that the relevant initial block on the permitted rotation groups is nonzero:

- On a clique–clique edge use the entire block; it is nonzero by (ii).
- On an independent–clique edge, for each independent label group use that group and the entire clique fiber. Condition (iii) means some active piece contributes to this restricted block, hence it is nonzero. There is no cancellation among separate piece summands because their source and target state coordinates are separate.
- On an independent–independent edge, condition (iv) says there is only one label group at either endpoint; their entire edge block is nonzero by (ii).

This is the complete list, also when one or both endpoints have size one. In each of these nonzero rectangular blocks, determinant-one signed coordinate permutations at the endpoints move some nonzero entry to any desired row and column; in dimension one the sole coordinate needs no permutation. Since a signed permutation changes no entry from nonzero to zero, the corresponding squared F-norm on the permitted group product is nonidentically zero. This argument works with arbitrary complex or quaternionic entries: the permutations and coordinate-plane rotations are real.

All functions in the finitely many required entries are real analytic on the connected compact manifold of permitted SO-group products, with SO(1) the trivial connected group. Each has a dense open nonzero set by the real analytic identity theorem (the squared norm is nonnegative and not identically zero). A finite intersection of such sets is dense and nonempty. Choose one collection of rotations there. The resulting matrix is fully faithful: every required internal clique or inter-fiber entry is nonzero, independent fibers and base nonedges still have zero offdiagonal entries. It is an Hermitian involution and cannot have just one eigenvalue, because then the Hermitian spectral theorem would make it scalar, whereas the base has an edge. Thus q_F=2. This proves the sufficiency and completes the theorem over all three fields.

We emphasize that the active Gram eigenvalues of an arbitrary witness need not have been equal among directions, nor globally uniform. Necessity retained arbitrary tuples through the normalized transport; sufficiency replaced each component's scales by the fixed equal-weight value \sqrt{(1-a^2)/k}. This replacement preserves all square identities and support-group coverage. The capacity constraints never impose invertibility of a full physical edge block.

## 6. Boundary checks and specializations

### Single edge and all-independent case

Take a base consisting of a single edge, with sizes m and n. The only zero component is the edge, and each nonzero-magnitude double consists of two edges. All positive dimension data are unconstrained; every active copy uses equally many dimensions at the two endpoints and opposite labels. If both endpoints are independent, there are no inactive slots and equality of the two sizes is necessary; it is sufficient via the zero piece with dimension m=n. This gives the exact usual complete-bipartite pattern criterion. If the m endpoint is independent and the n endpoint clique, no inactive slots occur on the independent side, so m≤n is necessary. If m=n≥2 take two distinct active labels on the independent side (zero and a_1, for example), distributing the m copies nontrivially among them, and opposite labels on the clique side. Condition (iii) is automatic with only one edge. If m<n, take all m active dimensions with label zero and use n−m inactive +1 slots on the clique side; its two labels give nonscalarity whenever n≥2. For m=n=1 use just the zero edge. Thus m≤n is also sufficient exactly. If both endpoints are cliques, choose one scalar zero edge and pad either side by inactive +1 slots; this works for arbitrary positive sizes. The one-vertex internal designation indeed has no nonscalar requirement; no ambiguity of the graph convention arises.

For an all-independent base, the adjacent-fiber condition (iv) forces one scalar per fiber, with opposite signs across every base edge. Connectivity and all-group coverage force a common magnitude strictly below one; on a nonbipartite base this magnitude must be zero. On a bipartite base one can remove the diagonals and rescale all offdiagonal blocks by 1/\sqrt{1-a^2}, exactly as in [P]. Hence one recovers the earlier independent packing without needing any signed label pieces. Conversely every solution of [P] is a solution here via all-zero pieces. This verifies full consistency with the earlier theorem, including odd cycles.

For a concrete mixed odd-cycle example, take a base five-cycle, designate all vertices cliques, and set every size to two. Each base edge gives a degree-one component, so use one scalar active piece on each edge with five distinct positive magnitudes a_j and opposite signs across the edge. Each vertex receives two distinct absolute labels and hence two distinct labels; every base edge is covered. No globally alternating scalar label exists on the original odd cycle, yet the exact mixed criterion is satisfied because different active components carry different scalar labels inside the same clique fiber. Generic rotations give a real faithful two-eigenvalue matrix, also valid over C,H. The same example can be spelled without signed double terminology using the direct sum of the five 2-by-2 scalar involutions (7). This illustrates why one cannot simply force a common globally alternating diagonal in the mixed problem.

### Girth at least five

If G has girth at least five, no pair of distinct directions is compatible, so every complete-flat base piece is a single edge. Its signed double has two single-edge components and every positive multiplicity is admissible over every field. The present packing then requires nonnegative integer edge ranks assigned to label pairs (a,-a), with local ±1 inactive fillers. Condition (iii) requires all incident edge ranks positive within every nonempty independent label group; (iv) merges adjacent independent scalar groups to one pair of opposite labels; (v) is exactly two distinct scalar groups at each nonsingleton clique. This is the earlier mixed criterion in [CK], recast in the present notation. Thus the new result does not claim first mixed blowup criterion on girth at least five, or first generic rotation construction. Its scope is the additional square transport, which may force multi-state representation dimensions rather than individual edge ranks.

### Limits

The theorem does not characterize graphs with triangles in the base, where (1) and the corner equations contain additional intermediate-block terms, nor bases of codegree greater than two, where the two-step cancellation may involve more than two products and need not imply local Gram commutation. It gives a finite exact criterion, not a compressed polynomial algorithm for arbitrary mixed fibers. The edge-disjoint-square binary-polynomial result of [P] was for independent fibers and is not asserted to carry over here. We do not claim that gain feasibility over one field implies another except via the ordinary representation inclusions and the separate results already proved.

## 7. Sources and status

[P] *Exact two-eigenvalue independent blowups of all triangle-free graphs of codegree at most two and binary-polynomial edge-disjoint-square criterion*, separate January 2, 2027 audited and published result, immutable https://github.com/blakestone-x/math/blob/2a95753c1d284ddf727e8883e9f018033130c55e/Graph-Theory/CulverKempton-GreavesStanic-PartialRectagraphIndependentBlowups-ExactTwoEigenvaluePacking-AllTriangleFreeCodegreeTwo-CactusAlgorithm-20270102/proof.md (proof blob 31c38967d1da8859c8686468c2dee3f671fc7041). Its local identities, active state graph and complete-flat gain extraction are credited as the parent. The present paper derives the extension with arbitrary scalar spectra, covers both signs and inactive slots, and proves the exact new group-coverage support conditions.

[R] *Exact two-eigenvalue independent blowups of every rectagraph and the complex-versus-real Sims–Gewirtz separation*, January 2, 2027, immutable https://github.com/blakestone-x/math/blob/d3e17038952c2976a1a52018c3a08617d2460a3b/Graph-Theory/GreavesStanicEgolfFurst-RectagraphTwoEigenvalueBlowups-SquareHolonomyActiveSubsetTransport-GewirtzComplexWitness-20270102/proof.md (proof blob cae3e276d0c8bceecc9947ef4069d7bdfb330ce0). The square-group representation criterion and rectagraph base cases are prior own results.

[CK] *Culver–Kempton weighted two-eigenvalue blowups: exact criteria for arbitrary independent, clique and mixed fiber sizes over graphs of girth at least five*, earlier January 2, 2027 manuscript, actual main d492ceb845baa3ca06cccd4935a0cfabcdf62529, proof blob 68f63833efceaa996b883c72695268696f9223cd. The exact mixed no-square theorem and generic rotation mechanism are prior. E. Culver and M. Kempton, *Two distinct eigenvalues from a new graph product*, arXiv:2501.04297, original weighted-pattern question in §4 and journal ELA 41 (2025) Thms. 3.7, 3.9 credited there.

[H] W.H. Haemers, *Spectral characterization of mixed extensions of small graphs*, Discrete Mathematics 342 (2019), 2760–2764, DOI https://doi.org/10.1016/j.disc.2018.02.005, also arXiv:1712.01749. The terminology and definition of mixed extension in §2 are precisely the same graph construction here. The actual Theorem 7.1 classifies fixed ordinary adjacency spectra with all but a few eigenvalues equal to 0 or -1, not q_F allowing arbitrary weights and arbitrary diagonal. This distinction matters and no novelty claim for the graph construction itself is made.

Greaves–Stanić, signed (0,2)-graphs and symmetric spectrum, J. Combin. Designs 30 (2022), DOI 10.1002/jcd.21828; Wissing–van Dam, unit gain graphs with two eigenvalues, Discrete Math.345 (2022), DOI 10.1016/j.disc.2022.112827. The negative-square gain cancellation antecedents are credited. Standard simultaneous Hermitian spectral theorem and real analytic nonzero-locus arguments are used explicitly.

Prior-art pre-screen: independent direct focused mixed extension searches found [H] fixed adjacency, the earlier [CK] and [R] scopes, and signed-gain results, with no exact arbitrary weighted clique/independent mixed criterion for this triangle-free codegree-at-most-two class. Fresh independent native dual ranked statement-only 16:08 UTC (AIRR 5,406 live, WRS cached complete recent 14,045 because fresh timed out) likewise found no exact mixed label/active-state packing. These are scoped checks, not exhaustive priority proof. Independent root and combinatorics claim-only adversaries found no obstruction. Root, prior specialist, and combinatorics each independently cold-reconstructed the full 31,786-byte mathematical manuscript (all HARD): diagonal/Gram commutation, reversible normalized tuple maps, surjective double-component projection, complete-flat and gain tests, all five coverage/nonscalar constraints, and generic real-SO conjugation over every field. The prior specialist's final independent exact direct screening confirmed the distinction from Haemers fixed adjacency, the own no-square mixed theorem and signed-gain antecedents. No exact matching broader mixed result identified. Actual own main 49d33f2f broad complete relevant subtree gate included rectagraph/Culver/Kempton/codegree/two eigenvalue/mixed blowup and found only precisely credited CK/SG/code/Cartesian work and distinct split graphs. The mathematical version is frozen for publication with immutable [P] parent link now inserted.
