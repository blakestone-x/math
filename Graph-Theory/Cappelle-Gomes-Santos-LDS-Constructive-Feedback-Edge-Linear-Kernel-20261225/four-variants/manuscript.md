# Constructive feedback-edge linear kernels for four graph identification problems through abstract selected-label contexts

Candidate theorem, December 25, 2026 (v2, prior attribution only). Independent mathematical and priority review required. This companion extends the constructive LDS kernel mechanism; it does not claim the first existence theorem for LDS. The new primary scopes are Identifying Code, Open Locating-Dominating Set and Locating-Total Dominating Set. Constants are explicit and computable but very large, not practical small kernels.

## Abstract

Locating-dominating sets, identifying codes, open locating-dominating sets and locating-total dominating sets are distinguished by whether open or closed selected neighborhoods are used, and whether selected vertices themselves must be separated. We prove a uniform constructive linear vertex/edge kernel with respect to the feedback edge set number for all four variants. The known nonconstructive LDS kernel and the recent request for constructive gadget generation motivate the result; Cappelle, Gomes and dos Santos also explicitly note that their earlier approaches do not extend to identifying codes. The chief additional obstacle is that selected vertices in identifying codes are themselves test rows, so compressing exterior selected-neighborhood types into a small actual graph need not preserve its semantics. We instead use abstract test rows over anonymous fixed selected labels, show that these contexts are closed under moving graph vertices behind a boundary, and derive a bounded additive response signature using monotonic repair. This yields a fully effective congruence and a finite saturation of tree representatives, including dead (infeasible) states. Ordinary graph inputs are compressed to ordinary unweighted graph instances with O(r) vertices and edges; no abstract context appears in the output.

## 1. Problem and prior

For a finite simple undirected graph G, let N_G^e(v)=N_G(v) if e=0 and N_G[v] if e=1. For flags e,h in {0,1}, a vertex set S is an (e,h)-identification set if:

1. For every vertex v (selected or not), N_G^e(v)∩S is nonempty.
2. The sets N_G^e(v)∩S are pairwise distinct among all vertices v if h=1, or among v outside S if h=0.

Write opt_{e,h}(G) for the minimum |S| satisfying these conditions, infinity if none exists. The standard four cases are:

| e | h | Problem |
|---|---|---------|
| 1 | 0 | Locating-Dominating Set (LDS) |
| 0 | 0 | Locating-Total Dominating Set (LTDS) |
| 1 | 1 | Identifying Code (ID) |
| 0 | 1 | Open Locating-Dominating Set (OLD) |

In LDS, closed domination at selected vertices is automatic, and open/closed neighborhoods coincide for unselected vertices. In LTDS every vertex requires a selected neighbor, compared only outside S. ID and OLD require identification of all vertices. These are established distinctions in the code literature; see, e.g., Foucaud, Mertzios, Naserasr, Parreau and Valicov, *Identification, location–domination and metric dimension on interval and permutation graphs. I. Bounds*, Theor. Comput. Sci. 668 (2017), 43–58, DOI10.1016/j.tcs.2017.01.006, and the companion Part II, Algorithmica 78 (2017), 914–944. Linear-time algorithms for the associated neighborhood-based codes on block graphs appear in Argiroffo et al., *Linear-time algorithms for three domination-based separation problems in block graphs*, Discrete Appl. Math. (2020). Such tree/block graph algorithms and bounded-clique-width tractability are prior.

The feedback edge set number r equals m−n+c for n vertices, m edges and c connected components. We use the standard decision version opt≤k. The four properties are monotone under adding selected vertices: a nonempty selected-neighborhood stays nonempty, a pair separated by one already selected vertex stays separated as long as it must still be compared, and in h=0 mode adding vertices only removes pairs from the required comparison. It follows in particular that a graph permits a solution exactly when the full vertex set satisfies its chosen property. The infinity case is material for ID (closed twin obstruction), OLD (open twin or isolated vertex obstruction), LTDS (isolated vertex).

**Theorem 1.** For each fixed (e,h) above there is a uniform deterministic algorithm that, given (G,k) and r its feedback edge set number, outputs an equivalent instance (G',k') of the same ordinary unweighted graph problem with O(r+1) vertices and edges. An explicit computable absolute constant (dependent at most on the flags) and a uniform finite transition-table construction are specified below. Including this fixed-size preprocessing, the algorithm is polynomial-time; apart from preprocessing it uses O(n+m) constant-size table operations and polynomial bit arithmetic. No unknown finite representative table, weighted output, or external oracle is assumed.

### Source scope and attribution

Cappelle, Gomes and dos Santos, *Parameterized algorithms for locating-dominating sets*, Theor. Comput. Sci. 1060 (January 2026), 115641, DOI10.1016/j.tcs.2025.115641, explicitly identify the constructive LDS feedback-edge kernel as an open target while crediting the existence result of Chakraborty, Foucaud, Majumdar and Tale, *Structural Parameterization of Locating-Dominating Set and Test Cover*, arXiv:2411.17948v1, Theorem 2 and §4. In the earlier arXiv:2011.14849v2 (October 2023), §6, printed p23, Cappelle et al. also identify the study of Identifying Code as a further research direction and explicitly note that their approaches were not applicable. This is a broader research direction, not an explicitly formulated conjecture that the specific kernel in Theorem 1 exists.

An important general algorithmic prior is Garnero, Paul, Sau and Thilikos, *Explicit Linear Kernels via Dynamic Programming*, SIAM J. Discrete Math. (2015), DOI10.1137/140968975, arXiv:1312.6585, Theorem 13: DP-friendly bounded-range encoders support explicit protrusion replacement. The general finite-state replacement paradigm is not claimed as new. Our contribution is the concrete anonymous selected-label context encoder, its bounded range and exact transfer/congruence proof, and its effective rooted-tree saturation and feedback-edge application for these four identification variants.

The existence of a linear LDS kernel is prior. Their finite-table argument may also support an input-specific uniform search for a representative of a known realized class, by enumerating actual trees until its class occurs; no claim is made that no such procedure was previously possible. A companion LDS proof develops a fully explicit real-context summary, cost-shift equivalence, and complete grammar saturation with computable representative bound. We generalize that method here, including a new abstract context transfer to cover all-vertex location modes, and state a single theorem for all four variants rather than counting LDS again. The size bounds in this manuscript are intentionally generous; practical direct rules remain separate.

## 2. Abstract exterior contexts

Fix the flags (e,h) for the rest of the proof. Let P be a finite simple graph with a distinguished ordered boundary B of b vertices, where b=1 or 2. Write I=V(P)−B for its interior.

A candidate selection is X⊆V(P). An abstract exterior context consists of:

- A finite set Λ of anonymous fixed selected labels, disjoint from V(P).
- A finite indexed list E of exterior test rows. Each row w has data A_w⊆Λ, D_w⊆B, and a selection flag s_w∈{0,1}.
- For each boundary vertex z, a set A_z⊆Λ.
- A simple boundary graph H on B, recording extra edges contributed by an exterior.
- A required boundary subset R⊆B, whose vertices must belong to X. Boundary selection outside R remains free.

The anonymous labels need not correspond to exterior rows and their contents need not arise from any graph. This freedom is intentional; it will be used only for signatures and is logically justified by exact closure under substitution in §5. Real graph contexts are a special case. Distinct test rows remain distinct objects even if their data coincide.

For fixed X⊇R, the selected-neighborhood row associated to a piece vertex v or exterior test row w is defined as follows:

    Q_X(v)=N_P^e(v)∩X                                  v∈I,
    Q_X(z)=(((N_P^e(z)∪N_H(z))∩X)∪A_z)              z∈B,
    Q_X(w)=A_w∪(D_w∩X)                                 w∈E.    (1)

Here N_H(z) is the ordinary open neighborhood in H (the e-loop at z is already in N_P^e(z)), and the selected universe is the disjoint union X∪Λ. All rows must be nonempty. For h=1, all rows must be pairwise distinct. For h=0, compare only piece vertices outside X and exterior rows with s_w=0. The flag s_w is not used to exempt a row from domination. In particular LTDS and OLD still test domination of selected vertices. When e=1 and h=0 this includes the ordinary closed-neighborhood semantics for selected rows.

Call X compatible with the context if these conditions hold. Define the response f_P(C)=min |X| over compatible X⊇R, infinity if no such selection. Equations (1) make this an exact decidable finite optimization problem for an explicit P and C, simply by testing all subsets X.

**Real-context property.** Suppose another simple graph J on B∪W meets P precisely in B, and a fixed selected exterior subset Y⊆W is given. Take Λ=Y, E=W (one test row per exterior vertex), A_w=N_J^e(w)∩Y, D_w=N_J(w)∩B, s_w=1 if w∈Y, A_z=N_J(z)∩Y, H=J[B]. Then a selection X⊇R is compatible if and only if X∪Y is an (e,h)-identification set of the ordinary graph P∪J and it includes R. This follows term by term from (1), since no edge joins the two interiors. Edges in both boundary graphs are treated by union; no vertex besides the boundary is shared. Total and all-vertex domination and separation are exactly represented, including row w itself in A_w when e=1 and w∈Y.

**Monotonicity of compatibility tests.** If X increases by adding piece vertices, every already selected label in every row remains, because (1) is by intersection with an increased X, and Λ is fixed. Thus any nonempty row stays nonempty and any two already distinct rows stay distinct while still required to be compared. In h=0 mode the collection of comparison rows only decreases. The forced subset requirement is also monotone. This holds even for abstract contexts with no graph realization.

Define the baseline a(P) as the minimum |X| such that all piece-interior rows N_P^e(v)∩X are nonempty and all required comparisons among piece-interior vertices hold (h determines the compared rows). Boundary rows impose no condition at baseline. If impossible, write a(P)=infinity. In contrast with ordinary LDS, this can happen even for trees, e.g. open twins as two internal leaves in OLD. If a(P)=infinity, every context response is infinity because all interior rows are unaffected by exterior labels. Such a piece is called dead.

**Baseline context.** For each z∈B introduce a different anonymous label lambda_z, set A_z={lambda_z}, take no exterior rows and no extra boundary edges, R=empty. For every P its response equals a(P), including infinity. Indeed every boundary row is automatically nonempty, and any two boundary rows are differentiated by their distinct lambda_z; each is different from any interior row, which contains no anonymous labels. Thus compatibility is exactly the interior baseline property. This abstract context may not be a realized graph configuration, but it is part of the permitted explicit context language; the substitution proof in §5 ensures this additional test does not produce an invalid equivalence.

## 3. Bounded additive response above baseline

**Lemma 2.** For a live piece P (a(P) finite), every finite response satisfies

    a(P) ≤ f_P(C) ≤ a(P)+c_b,
    c_b = 4b+(2^b−1)+C(b,2).                             (2)

Here C(b,2) is a binomial coefficient. A dead piece has only infinite responses.

*Proof.* The lower bound and dead assertion follow from the definition of baseline, since a compatible selection must satisfy all piece-interior conditions. Suppose the response is finite. By monotonicity, selecting all of V(P), while holding the exterior anonymous labels and all row data fixed, is compatible. Denote this feasible full selection by F.

Choose a baseline-minimizing partial selection X_0 and add all of B, at cost at most b. Since X_0 satisfied the interior conditions, these remain true. Since every exterior row depends on X only via its boundary subset, the exterior rows under X_1=X_0∪B are identical to their rows under F. Consequently all exterior rows are nonempty and their required comparisons hold. This is true independently of whether the exterior context is realized by a graph and independently of its row flags.

Boundary domination: if any boundary row is empty, F supplies at least one new selected piece label in that row, because its anonymous contribution and all currently selected B labels are fixed. Add such a vertex for each empty boundary row (at most b). The monotonicity property ensures no previously nonempty row or established distinction fails. All domination conditions now hold.

Cross comparison repair between interior and exterior: a required interior row and a required exterior row can coincide only when their common nonempty selected-neighborhood set is contained in B, since the former has no anonymous labels and the latter has no piece-interior labels. Within either side the required rows are distinct, so at most 2^b−1 such colliding pairs exist at this stage. In h=0 mode an interior row currently requiring separation is an unselected vertex; selecting that vertex removes the pair from the required comparisons (all domination already holds). In h=1 mode the pair remains required under full selection F, which is compatible; hence some piece vertex not currently selected belongs to exactly one of the two rows under F (anonymous labels are fixed) and choosing it separates the pair. Add one such vertex for each original colliding pair not already repaired. No new collision can arise by monotonicity. At most 2^b−1 additions eliminate all required interior–exterior collisions.

Boundary comparison repair: in h=0 mode all boundary vertices are selected and so no boundary comparisons are required. In h=1 mode, for each boundary vertex there can be at most one equal required row in the interior and at most one in the exterior, because those rows are pairwise distinct within each side. Thus at most 2b boundary–interior/exterior pairs, and at most C(b,2) boundary–boundary pairs, remain to be considered. Since F is compatible and every such pair remains required, for each coincident pair there is a piece label not yet selected that separates it under F; choose one such vertex. Monotonicity again ensures no other pair is spoiled. The additional cost is at most 2b+C(b,2).

After these operations all rows are nonempty and all prescribed comparisons hold, and all B are selected so R is satisfied. Counting additions gives exactly the cap in (2). ∎

For b=1,2 the cap is 5,12 respectively. The proof does not assert that every context response is finite; some contexts cannot be repaired even by selecting all piece vertices, especially when all vertices must be distinguished. This is handled by the infinity state.

## 4. Finite anonymous context normalization and signatures

For an abstract context C, mark the distinguished anonymous label sets ∅ and all A_z (z∈B), identifying equal sets; there are at most b+1 distinguished identities. Group the exterior rows by equality of their anonymous contribution A_w. For each such group with key A record its vector of counts

    v_A(D,s) = min(2, #{w: A_w=A, D_w=D, s_w=s}),
                                  D⊆B, s∈{0,1}.           (3)

Record all distinguished groups even if they contain no rows. For any undistinguished group, retain one representative of each distinct vector (3) occurring among the undistinguished groups; repeated groups with the same vector are discarded. There are at most 3^{2^{b+1}} distinct vectors. Also retain H, R and the map z↦its distinguished group identity A_z. This data is finite.

**Lemma 3 (exact row compression).** If two abstract contexts have identical normalized data above, then every candidate X⊆V(P) including R is compatible with one if and only if it is compatible with the other, for every piece P and both flags.

*Proof.* Fix X and M=X∩B. The piece-interior rows in (1) are fixed. For exterior rows in the same A group, the full row is A∪(D∩M); its emptiness depends only on whether the group is empty and D∩M is empty. A pair of exterior rows can coincide only in the same A group, and then precisely when their D∩M masks agree. Whether both rows need comparison is fixed by h and their selection flags. Capped counts at two fully determine whether any required mask fiber contains two different rows. All rows, even inactive ones for comparison, are tested for nonemptiness from their existence. Distinct A groups have distinct anonymous contributions and cannot collide; repeated undistinguished groups with identical count vectors impose identical Boolean internal conditions, so retaining only one per such vector loses nothing.

Comparisons between exterior and interior rows are possible only for A=∅ and an interior row with no selected interior neighbor, in which case equality of boundary masks decides. A boundary row has anonymous contribution precisely A_z, selected piece-interior contribution determined by P,X, and selected boundary mask from P[B], H and the e convention. It can coincide with an exterior row only if its selected piece-interior contribution is empty and A_w=A_z, followed by equality of boundary masks. These data concern a distinguished A_z group, and its count vector records availability of any relevant exterior row with the required mask and flag. It can coincide with a piece-interior row only if A_z=∅, then equality is decided by P,X and H. Boundary domination and boundary–boundary equality use only emptiness/equality of the distinguished A_z sets and the piece/boundary contributions. These tests exhaust all required row nonemptiness and pairwise comparisons, and forced subset R is retained. Hence compatibility depends only on normalized data. ∎

**Lemma 4 (bounded abstract representative).** Every normalized context is realized by an abstract context with at most

    G_b=b+1+3^{2^{b+1}}                                    (4)
    anonymous labels, and
    W_b=2·2^{b+1} G_b                                      (5)
    exterior rows.

*Proof.* Introduce a different singleton anonymous label set {lambda_A} for every retained nonempty group identity and no label for the empty group. Use the corresponding anonymous set for every A_z. In each retained group, create exactly v_A(D,s) exterior rows with its specified D and s. Keep H,R unchanged. Distinct group identities remain distinct sets and emptiness is preserved. The group count vectors are exactly the retained vectors. There are at most G_b groups and 2·2^{b+1} rows per group by the count cap. This constructs a valid abstract context, with no need to realize it as a simple graph. Lemma 3 proves exact preservation of compatibility. ∎

Let L_b be the explicit exhaustive catalogue of abstract contexts using 0≤a≤G_b labeled anonymous labels and 0≤j≤W_b labeled exterior rows, arbitrary A_z,A_w⊆those labels, D_w⊆B, selection flags, arbitrary boundary graph H and required R. It is enumerated by finite bit masks. An explicit upper bound (indeed the cardinality with fixed abstract labels for each size) is

    ℓ_b = 2^{C(b,2)+b} sum_{a=0}^{G_b} sum_{j=0}^{W_b}
                   2^{ab+j(a+b+1)}.                       (6)

By Lemmas 3–4 this complete finite catalogue tests every possible abstract context, not just real graph contexts. It includes the baseline context of §2.

For a live piece define its normalized signature to be the vector of f_P(C)−a(P) over finite responses to C∈L_b, using infinity where the response is infinite. For a dead piece use the vector all infinity. Each coordinate lies in {0,...,c_b}∪{infinity}; the number of signatures is bounded by

    N_b=(c_b+2)^{ℓ_b}.                                     (7)

Explicit signatures and baselines of a finite piece can be computed by exhaustive subsets and tests. We will apply this only to bounded-size representatives.

**Lemma 5 (signature and shifts).** If P,Q have the same b-boundaried signature and are live, then for every abstract context C,

    f_P(C)=f_Q(C)+delta,
    delta=a(P)−a(Q),                                      (8)

where infinity plus an integer is infinity. Conversely, if such a uniform integer shift across all abstract contexts exists between two live pieces, their signatures agree, with shift exactly a(P)−a(Q). If P is dead, all responses are infinite, so equality of its signature with Q means Q is dead; all-infinity response equivalence may be assigned arbitrary shift zero.

*Proof.* For normalized signature equality use Lemmas 3–4 to extend from catalogue contexts to all contexts. For converse, use the baseline context to identify the shift, then subtract it on the whole catalogue. Dead and live signatures are distinct because the baseline context has finite response for every live piece. ∎

## 5. Exact closure under abstract context transfer

This is the extra step that makes abstract, potentially nonrealizable contexts safe for constructing real graph kernels. We show that substitution of response-shift equivalent pieces remains equivalent even with new exterior contexts drawn from the full abstract language, not just those realized by graphs.

Let P have old labeled boundary B. A larger piece W is formed from P and a fixed rest graph J intersecting P only within B, with all contacts into P through B. More explicitly, V(P)∩V(J)⊆B and the union is W; we may include all B as isolated vertices in J if needed. Let B' be a designated new labeled boundary of W of size one or two, satisfying B'∩V(P)⊆B. Thus no old P-interior vertex is newly exposed. Let Q be another piece with the same old boundary labels as P and identical signature. Replace P with Q, retaining old boundary labels and all J edges, and call the resulting larger piece W'. The new boundary labels B' are preserved. We show the responses of W,W' shift by the same old shift.

Fix an arbitrary abstract context C' for B', with anonymous labels Λ', exterior rows E', boundary contributions A'_z, boundary edge graph H' and required R'. Fix any choice U⊆V(W)−V(P) of selected vertices in the rest of the larger piece, respecting R' outside P. This exact choice corresponds to the same rest vertices in W'. Let J^+ consist of J's edges and all extra H' boundary edges on B' (including any with an endpoint in B). This graph contains no edges incident to the old P-interior, since B' meets P only in B. Its edges on B are therefore well-defined independently of P's own edges.

We transfer the fixed rest selection U and C' into an abstract context C_old for the old boundary B, as follows.

1. The anonymous label pool is the disjoint union Λ'∪U. Real selected vertices in the rest of the larger piece are now anonymous fixed labels from the old piece's perspective.
2. The extra boundary graph on B is J^+[B]. The old force condition is R=R'∩B.
3. For each old boundary vertex z∈B, set its anonymous contribution to

       A_z = (N_{J^+}(z)∩U) ∪ A'_z if z∈B',
       A_z = N_{J^+}(z)∩U otherwise.                     (9)

   The adjacency in the first term is open; the selected label of z itself, if e=1 and z selected, is already accounted for by the real piece P. Any H' edge between an old boundary vertex and selected rest vertex contributes in this first term, and any H' edge between two old boundary vertices is already in J^+[B].
4. For each old exterior row w∈E' of C', create one exterior row, retain its selection flag, set

       A_w = A'_w ∪ (D'_w∩U),       D_w = D'_w∩B.         (10)

   Here D'_w⊆B'; selected vertices of B' outside P now lie in the anonymous pool U, old boundary ones remain selectable via D_w.
5. For every actual rest vertex v∈V(W)−V(P), create a new exterior test row with selection flag 1 iff v∈U. Set

       A_v = (N_{J^+}^e(v)∩U) ∪ A'_v if v∈B',
       A_v = N_{J^+}^e(v)∩U otherwise,
       D_v = N_{J^+}(v)∩B.                               (11)

   Thus in the closed mode a selected rest vertex v retains its own label in the row, and every rest vertex remains subject to domination, even if selected. Contributions from the old anonymous labels Λ' arise only if v is one of the newer boundary vertices, as in (1).

There are no edges between the old P-interior and the rest, and the new external anonymous contributions touch only B'. For each candidate X⊆V(P), respecting R, the collection of rows in the full larger abstract context for X∪U coincides exactly, row by row as sets of labels, with the collection in the old abstract context for X. Specifically: old interior rows are unchanged; old boundary rows split their selected rest contribution into the anonymous set (9) and their extra edges on B into H; original exterior rows adjust their former boundary masks by (10); actual rest vertices become exterior rows via (11). The flags prescribing separation in h=0 are unchanged because the actual rest selection U was fixed. In either mode all nonemptiness and all required equality tests agree. The requirement R' is satisfied exactly when R⊆X and the fixed choice U respected R' outside P. Therefore compatibility of X∪U with C' is equivalent to compatibility of X with C_old.

The old context C_old is a valid abstract context even if C' was not realizable by any graph. This is the important closure property: the context language admits rows and anonymous labels independently, and steps 1–5 stay inside that language. Nothing in the construction refers to the old P-interior or depends on whether P or Q is the piece substituted; only the fixed J, U, C' and old boundary labels matter. The formula includes all selected rows in every mode as appropriate.

For this fixed U the minimum total selected size in the larger piece is exactly

    |U| + f_P(C_old).

No boundary is double counted because U excludes all V(P), including B. By Lemma 5 this expression shifts by delta under replacement with Q, with infinity allowed. Minimize over all fixed U that satisfy the rest part of R'. The minimum shifts by the same delta; thus for every old choice of arbitrary abstract C',

    f_W(C') = f_{W'}(C') + delta.                         (12)

If W,W' are live, the baseline context identifies the same delta as a(W)−a(W') by Lemma 5. If either is dead, (12) implies both are dead (the baseline response is infinite for one if and only if for the other). If P,Q were both dead, all the right-hand minima over U are infinite, and both larger pieces are dead. All-infinity shift may consistently be chosen as zero in that case. Hence signature equality is a true congruence for these operations, including dead states, boundary forgetting, and extra abstract tests.

This proof avoids a logical gap that would result from only proving equality for all real graph contexts but saturating signatures whose entries include hypothetical contexts. Here the all-abstract-context equivalence (8) itself is preserved by the explicit transfer (9)–(11). Conversely, real graph responses are included by the real-context property of §2, so the stronger equivalence suffices for actual graph replacement.

## 6. Uniform constructive tree representatives

Use the same elementary one- and two-rooted tree grammar as the companion LDS kernel, restated here:

- Start with a single vertex and one root.
- Join two disjoint one-rooted trees by an edge between their roots. Keep the first root only (one-rooted output) or keep both in order (two-rooted output).
- Extend a two-rooted tree at its second root by joining it with the root of a disjoint one-rooted tree. Retain the first old root and the newly attached root as ordered output roots.

A rooted tree decomposes recursively at its root, so the first two operations generate every one-rooted tree. For two distinct roots, decompose along their unique connecting path into rooted trees at path vertices and generate by successive extensions, beginning with the second rule to join the first two. Thus the grammar generates every two-rooted tree. Each operation exposes no old interior vertex, so it satisfies the congruence in §5 for each operand.

Maintain a dictionary of signatures with one actually constructed representative tree per encountered signature and boundary size. Starting with the singleton, enumerate every grammar operation applied to currently stored representatives. For each resulting concrete tree, compute its exact full signature on L_b by finite subset testing (Section 4). If new, insert the resulting tree. Continue until a full pass adds no new signature. At most N=N_1+N_2 entries ever exist by (7), hence at most N+1 full passes and at most N insertions. The largest stored representative has at most M=2^N vertices because each new representative is the union of two previously stored trees with a connecting edge, starting at one vertex. All tested outputs have order at most 2M. Thus the entire transition-table construction is explicitly bounded and effective, no unknown nonempty-class tests or supplied advice.

At closure, every operation on stored representative signatures has a stored result signature. If that resulting tree is live, also store the exact additive offset a(result tree)−a(result representative). If it is dead simply mark the output dead. The relevant baseline minima are computed during the same finite subset enumeration. The all-infinite signature, if realized, is handled like any other signature; it never needs a finite offset.

For any explicit rooted tree, a bottom-up grammar parse uses O(number of vertices) transitions. If a live operand differs from its representative by a known baseline shift, substitution congruence proves that using its representative shifts the output response by precisely that amount. If both operands and output are live, the new shift is the sum of both operand shifts and the stored transition offset. If any operand is dead, the resulting piece is dead by (12); and a pair of live pieces can have dead output, exactly recorded by the output signature. Inductively the parse determines whether a tree piece is dead and, when live, outputs its representative and exact shift. This proves completeness of the saturated table for the whole grammar rather than just a search over trees of an unknown bounded size. The parse only uses constant-size lookups per vertex; evaluation of huge test catalogues is confined to the fixed preprocessing.

## 7. Kernel algorithm and infinity/budget treatment

For a general graph G, compute a spanning forest F and remove the r nonforest edges, collecting their endpoints Z of size at most 2r. Decompose each tree component T of F exactly as follows (also the elementary skeleton used by the companion LDS proof).

If T has no Z vertex, then T is a complete component of G. Identification optima are additive across disconnected components when all finite: required row neighborhoods are nonempty and lie in disjoint selected-label universes, so cross comparisons cannot collide. If any forest component has no feasible selection, the whole instance is a no-instance. Root T at any vertex and use the grammar parse and the empty exterior context (no anonymous labels, no rows, no extra edges or force) to compute its full optimum from its representative and shift, or detect infinity. When finite, remove T and subtract its optimum from k. This handles the forest case r=0 without an external tree optimization theorem.

For T containing terminals U=Z∩V(T), take its minimal connecting subtree K. Mark U and all branching vertices of K of degree≥3. Every leaf of K belongs to U, hence the number of marks is at most 2|U| (also true if one terminal); after suppression of unmarked degree-two vertices the skeleton is a tree of at most that many vertices. Every component outside K attaches at exactly one vertex of K because T is a tree. Define one-rooted pieces for each mark with all off-K trees attached at that mark, and two-rooted pieces for each path between consecutive marks with all off-K trees at its internal vertices. The latter omit off-K branches at endpoints, which belong to the one-rooted pieces. Piece interiors are pairwise disjoint; each overlaps other pieces only at marked boundary vertices. All r removed edges have endpoints in Z and hence only touch marked boundaries. Thus all pieces meet the rest only through their one or two retained boundary vertices. There are at most 2|Z|≤4r marks and at most 8r total rooted pieces. The sum of their input orders is O(n+r), counting boundary incidences.

Parse each tree piece. A dead piece makes the whole graph infeasible, because its interior alone cannot be dominated/located and outside selections do not affect interior row labels except through its already designated boundary included in local selection. In that case output a fixed no-instance. Otherwise replace it by its live representative and adjust k by subtracting its exact shift. For any complete ordinary graph exterior and any fixed exterior selected set, the real-context property of §2 and (8) ensure exactly the same shift of compatible optimum. Minimizing over all exterior selections preserves this shift, allowing infinity as well. Sequential replacements are valid even when pieces share boundary marks; no interior is exposed, and any extra boundary edge coinciding with exterior edges is taken by simple union, exactly as in the context definitions. The final G' consists of at most 8r trees of order≤M united along boundaries with the r retained feedback edges (suppress duplicates). Its optimum is exactly the original optimum minus the sum of finite forest optima and all replacement shifts, with infinity preserved.

Therefore |V(G')|≤8rM and |E(G')|≤8rM+r, giving explicit constant C=8M+4 with (4)–(7) and M=2^(N_1+N_2). The resulting graph is an ordinary finite simple graph; all context data disappear. Its feedback edge set number is also O(r).

Let k' be the adjusted budget. If k'<0, output a fixed no-instance. If k'≥|V(G')|, test the full vertex set for the chosen identification property; by monotonicity this decides whether any solution exists. This check is essential for total/ID/OLD because even full selection can fail. Use a fixed yes- or no-instance accordingly (a four-vertex path with budget four is yes for all four modes, and a single isolated vertex with budget zero is no in all four). Otherwise k' is a nonnegative integer less than |V(G')| and has logarithmic bit size. Empty final graphs are likewise handled by these conventions. This proves exact instance equivalence and prevents an oversized binary budget from remaining in the output.

Computing F,Z,K and grammar decompositions uses simple forest traversals; the total number of table operations apart from the fixed complete saturation is O(n+m). Output graph merging and integer offset arithmetic can be done polynomially. The complete finite catalogue and transition saturation have explicit computable constant cost independent of G,k,r. Hence the algorithm is a specified uniform polynomial-time kernelization, proving Theorem 1. The proof concerns number of vertices and edges as in the prior LDS result, not a stronger linear-bit encoding bound.

## 8. Prior, scope and limitations

The feedback-edge linear kernel for LDS exists in Chakraborty, Foucaud, Majumdar and Tale arXiv:2411.17948v1, Thm2 and §4. Even their nonconstructive representative classes may permit a uniform per-input finite search through actual trees until a realized signature matches (with a hidden finite maximum runtime). We credit that possible interpretation; the additional LDS contribution is effective complete-table closure and an explicit computable size bound. The 2026 Cappelle–Gomes–Santos article DOI10.1016/j.tcs.2025.115641 calls a constructive LDS kernel the primary open problem. Its 2023 author version arXiv:2011.14849v2 §6 printed p23 names Identifying Code as an adjacent research direction and says their methods did not cover it. We give concrete stronger positive kernel results for that sibling and for OLD/LTDS. We do not claim that the source presents a formally numbered conjecture about any sibling.

There are prior linear-time algorithms for ID/LDS on trees and for related codes on block graphs, and bounded-clique-width algorithms via logic; those are not in dispute. The adjacent work *Distance-based (and path-based) covering problems for graphs of given cyclomatic number*, Chakraborty–Foucaud–Hakanen, Discrete Math. 348 (2025), 114595, DOI10.1016/j.disc.2025.114595, arXiv:2509.00383, studies other distance-based parameters and algorithmic consequences of bounded cyclomatic number. Its primary preprint has no matching identifying-code or kernel statement, and its focus on distance/metric/geodetic/path coverage should not be confused with the neighborhood-label kernels here. We also do not claim a new general graph kernel for distance-based metric dimension, which would require additional analysis.

Targeted indexed searches December 25, 2026 for “identifying code feedback edge set kernel,” “identifying code cyclomatic number kernel,” “open locating-dominating feedback edge set kernel,” “locating-total dominating feedback edge set kernel,” and “identifying code finite integer index kernel” returned related tree algorithms, LDS existence/constructive directions, and other graph covering results but no exact sibling constructive linear kernel. These searches are provisional and not proof of novelty. The constants in (2),(4)–(7) and M are enormous; a small direct gadget family, efficient preprocessing, and practical implementations are not supplied. The general abstract context argument and closed finite saturation establish explicit computable constants rather than a practical small table. No external human review or Lean verification claimed.

## References

1. Márcia R. Cappelle, Guilherme C. M. Gomes, Vinicius F. dos Santos. Parameterized algorithms for locating-dominating sets. Theor. Comput. Sci. 1060 (2026), 115641. doi:10.1016/j.tcs.2025.115641. Earlier arXiv:2011.14849v2 (2023), §6.
2. Dipayan Chakraborty, Florent Foucaud, Diptapriyo Majumdar, Prafullkumar Tale. Structural Parameterization of Locating-Dominating Set and Test Cover. arXiv:2411.17948v1 (2024), Theorem 2, §4.
3. Florent Foucaud, George B. Mertzios, Reza Naserasr, Aline Parreau and Petru Valicov. Identification, location–domination and metric dimension on interval and permutation graphs. I. Bounds. Theor. Comput. Sci. 668 (2017), 43–58. doi:10.1016/j.tcs.2017.01.006. Part II, Algorithms and Complexity, Algorithmica 78 (2017), 914–944.
4. Chakraborty, Foucaud, Hakanen. Distance-based (and path-based) covering problems for graphs of given cyclomatic number. Discrete Math. 348 (2025), 114595. doi:10.1016/j.disc.2025.114595. arXiv:2509.00383.


Supplementary direct WRS check (December 25): title/summary and fulltext queries identifying code feedback edge set linear kernel and open locating dominating feedback edge set kernel returned zero matching works. This is provisional, and does not establish novelty.
