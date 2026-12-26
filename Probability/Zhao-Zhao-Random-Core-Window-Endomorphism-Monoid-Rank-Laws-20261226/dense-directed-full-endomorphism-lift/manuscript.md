# Dense directed random graphs: full endomorphisms as acyclic lifts of pure-digon retract automorphisms

Internally independently audited, 26 December 2026 UTC. Structural extension of Zhao–Zhao arXiv:2612.40602v1, §3.7 Lemmas3.5–3.6, and the prior sparse monoid + dense directed retraction packet SHA c0f7d04d6f1cc9ba744cf2cee5f25013cd9e816b3c85122cef75b1ae947dfaa7. That packet deliberately does not classify all dense directed endomorphisms. Here we give exact deterministic full-map classification and rank generating polynomial on the complement-good event proved by Zhao–Zhao with probability tending one for nq≤log^4 n. This formula depends on automorphism groups of finitely many induced retracts and compatibility subgraphs; not an explicit asymptotic distribution or computational speed claim. No named conjecture resolution or claim of new digon structural probability. Independent mathematical and direct priority audits passed; priority remains provisional, no external review.

## 1. Setting and exact hypotheses

Let D be a finite loopless digraph on V (opposite arcs permitted). Let B be the missing-arc digraph on V: for u≠v, B has arc u→v iff D lacks it. A missing digon is an unordered pair with both B arcs present. Assume:
(i) all missing digons are vertex-disjoint;
(ii) there are no B-arcs between endpoints of distinct missing digons;
(iii) endpoints of a missing digon have no common third neighbor in underlying undirected B.
An endpoint y of a missing digon {x,y} is pure if it has no other incident missing arc in either direction. Zhao–Zhao primary source https://arxiv.org/pdf/2612.40602, printed p10 Lemma3.5 establishes all three properties w.h.p. for D~D(n,p) and q=1−p, nq≤log^4 n, with explicit expectation bounds O(n³q⁴+n⁴q⁵)=o(1). These are their hypotheses, credited.

For finite digraph, an endomorphism preserves all D-arcs and may map nonadjacent vertices to a common image. A retraction is idempotent endomorphism, so fixes its image. On (i)–(iii), all retractions R exactly independent pure-target collapses: choose any subset of missing digons with at least one pure endpoint, pick a pure target y_i on each chosen pair and set R(x_i)=y_i for its other endpoint, fixing every other vertex. At most one direction chosen per pair. This was proved in previous packet but follows briefly: every moved x and fixed image y must be missing digon by loop avoidance; if y has extra missing arc to/from z, z fixed (no cross missing digon arcs), retraction forces same missing arc at x, violates no common third neighbor. Conversely pure y has all D-arcs both ways to others except x; distinct digon pair targets have all D-arcs, so independent collapses valid. This classification strengthens source's existence criterion and is already credited prior precursor.

For each such retraction R denote X={x_i:i∈I} the removed endpoints, Y={y_i:i∈I} pure target endpoints, and C=V\X=image. Each R-fiber at y_i is {x_i,y_i}; all other fibers singleton. Every y_i universal bidirectionally in induced D[C] (D has both arcs between y_i and any other C vertex). Other C vertices may also be universal; do not assume only Y.

## 2. Full monoid parameterization

Every finite endomorphism f has a canonical eventual retraction R: take f^m for sufficiently large m divisible by all periodic cycle lengths of the self-map f. Then f^m fixes the stable image C and is idempotent; its value is independent of such sufficiently large multiple m because transient vertices eventually enter their periodic cycles and the exponent is zero mod cycle lengths. Equivalently the unique idempotent among positive powers of f. R commutes with f. Its stable image is C, and σ=f|_C is a permutation of C preserving all arcs of D[C], hence automorphism. (Finite permutation maps arc set injectively into itself and therefore bijectively.) R is one of above pure-digon retractions; this argument uses no random assumption.

Fix a possible R and σ∈Aut(D[C]). From Rf=fR, for i∈I, R(f(x_i))=σ(y_i). Thus exactly two candidate options:
- collapse f(x_i)=σ(y_i), always in C;
- lift f(x_i)=x_j if σ(y_i)=y_j for j∈I (only possible outside vertex of that fiber).
Define B-neighborhoods N_B^+(u)={v:u→v in B}, N_B^−(u)={v:v→u in B}. Call potential lift i→j available if σ(y_i)=y_j and both inclusions hold:
   σ^{−1}((N_B^±(x_j)∩C)\{y_j}) ⊆ (N_B^±(x_i)∩C)\{y_i}.   (1)
Inverse image under σ is on C. Images of y_i and y_j handled by original missing digon; actually if σ(y_i)=y_j then preimage of y_j is exactly y_i, so removing both is harmless.

Let A_{R,σ} be directed graph on I of available edges i→j. It has in- and outdegree at most one (σ injective permutation). In particular it is a disjoint union of directed paths (including isolated vertices) and directed cycles (self-loops included). Select any subset L of available edges with no directed cycle. Define f to equal σ on C, to take x_i to x_j when i→j∈L, and otherwise to collapse x_i to σ(y_i). Then:

**Theorem.** Every such f is an endomorphism having canonical eventual retraction exactly R. Conversely every endomorphism arises uniquely from one triple (R,σ,L) of this form.

Necessity of availability: if f(x_i)=x_j, for w∈C distinct from y_i, a missing arc x_j→σ(w) forces x_i→w missing (else original D arc maps to absent D arc), and similarly σ(w)→x_j. This is precisely (1); at w=y_i both directions between source and mate missing already. No loop from a lifted outside vertex to image inside C. Moreover if selected lifts formed a cycle, some outside vertices periodic under f, contradicting eventual image C. Thus necessary conditions.

Sufficiency of preserving all arcs:
(a) C×C preserved by automorphism σ.
(b) x_i versus w∈C. If collapsed to σ(y_i), this image is universal in D[C]. Only potential loop is w=y_i, but both source arcs between x_i and y_i absent. If lifted, absence of any required output arc to σ(w) would by (1) imply corresponding input arc missing, except w=y_i where both input arcs absent anyway. Thus arcs in either direction preserved.
(c) Two distinct outside vertices x_i,x_l (i≠l) belong to different digons, so both arcs are in D. If both lifted, images are x_j,x_k with j≠k from σ injective; original missing digon separation gives both D-arcs between their distinct pairs. If both collapsed, σ(y_i),σ(y_l) are distinct universal vertices of C, hence both D-arcs. If one lifted x_i→x_j and other collapsed to σ(y_l), suppose either needed output arc missing. This would involve σ(y_l)∈C distinct from y_j=σ(y_i), and inclusion (1) implies corresponding B-arc between x_i and y_l. This is impossible by separation of distinct missing digons. Thus both arcs preserved in mixed case. No other arc type exists. f is endomorphism.

Acyclicity ensures every outside index following selected lifts eventually reaches an index with no lift and then enters C; finite paths have bounded length. On C f acts σ and R commutes with f by construction (explicit fiber relation). Choose m larger than all entry lengths and divisible by σ order, then f^m fixes C and for every removed x_i has value R(f^m(x_i))=σ^m(R(x_i))=y_i. Hence f^m=R, proving it is canonical. This also proves uniqueness of triple: R forced by eventual idempotent power, σ by restriction, L by which outside vertices map to outside. No double counting across different possible retracts or different choices of σ; if two canonical eventual R have same image they still must agree as functions for a given f.

The classification allows nonidempotent endomorphisms that move vertices in C and transiently carry a removed endpoint among other removed endpoints. It does not assert every endomorphism simply factors as an automorphism of the original D after a retraction.

## 3. Exact rank generating polynomial

For fixed (R,σ), let i=|I|, a=|E(A_{R,σ})|, let cycle lengths be ℓ_1,...,ℓ_s, and h=a−Σℓ_r be number available edges not in any directed cycle. Each selected lift maps a unique removed vertex into a distinct removed vertex (σ injective), while f[C]=C. Therefore rank defect n−|im f|=i−|L|. Every unavailable outgoing lift position forced collapse contributes z, every path edge may be selected (weight1) or not (weight z), and each full cycle cannot be entirely selected. Consequently fixed (R,σ) contribution is
   z^{i−a}(1+z)^h ∏_{r=1}^s [(1+z)^{ℓ_r}−1].       (2)
The subtraction removes all-selected cycle weight1, including length1 where factor becomes z. All coefficients nonnegative. Empty product one, exponent i−a≥0. Summing (2) over all pure-digon retractions R and σ∈Aut(D[C]) gives exact polynomial
   Σ_{f∈End(D)} z^{n−|im f|}.
Setting z=1 gives product 2^h ∏(2^{ℓ_r}−1) per (R,σ). For R=id, I empty and contribution 1 per automorphism of D. For σ=id on C, every available lift is self-loop; none may be selected by acyclicity. Then f=R, as required for idempotents. Retraction polynomial from precursor follows by restricting σ=id:
   (1+z)^{Z_1}(1+2z)^{Z_2},
where Z_1,Z_2 count digons with exactly one or two pure endpoints. Maximum possible rank defect is Z_1+Z_2: any canonical R moves at most that many, rank defect of f≤|I|, and collapse every qualifying digon achieves equality. This maximum therefore has Poisson limit with source mean μ(c) when nq→c, from precursor and Zhao–Zhao Lemma3.6. This rank bound applies to all endomorphisms, not merely retractions. We do NOT assert simple asymptotic law for total End count or polynomial coefficients; the automorphism groups of sparse missing-digraph retracts can be complicated and extensive.

## 4. Scope and priority

At random D~D(n,p), q=1−p,nq≤log^4 n, all structural hypotheses w.h.p. by Zhao–Zhao's proved Lemma3.5. Their result classifies existence of pure-target missing digon retraction and total Poisson obstruction count, not all endomorphisms; previous packet supplies exact retractions. Here only new content is canonical eventual lift parameterization and full endomorphism rank formula conditional on that same high-probability event. The finite functional graph eventual idempotent power is elementary standard semigroup fact, not novel. Exact classification valid deterministically for all D satisfying (i)–(iii), regardless of n. No claim of dense undirected rank novelty here (separate packet); no claim arbitrary D or efficient automorphism-group computation; no closed asymptotic total count.

Primary source and prior precursor directly checked. Conventional search on full finite random digraph endomorphism monoids returned largely infinite random Fraïssé graph/digraph monoids and Zhao–Zhao asymmetry/retractiveness paper, not this exact missing-digon lift formula. Direct WRS and literature checks found no exact match. Two independent mathematical reviews and exact finite exhaustive checks passed. Priority remains provisional. No external acceptance, Lean, or publication.
