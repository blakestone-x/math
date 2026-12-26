# Full endomorphism monoid at the dense undirected random graph complement-leaf window

Internally independently audited 26 December 2026 UTC. Structural companion to Zhao–Zhao arXiv:2612.40602v1 (The probability limits of a random graph or digraph being asymmetric, unretractive, or rigid) and the sparse monoid candidate SHA c0f7d04d6f1cc9ba744cf2cee5f25013cd9e816b3c85122cef75b1ae947dfaa7. This proves a full monoid classification in the dense UNDIRECTED window, not the dense directed model. Primary source Lemmas2.1,2.3,3.1,3.4 verified and fully credited. Source studies existence of nontrivial retractions and rigidity; its dense-leaf witness is credited. New content proposed is every-map structure, composition and rank distribution. No named conjecture resolution, external review, or novelty certainty. Independent mathematical audits passed on the exact frozen source. Priority remains provisional; no external peer review.

## Theorem

Fix c∈R. Let G~G(n,p) and q=1−p satisfy nq=ln n+ln ln n+c+o(1). Let B be its complement (simple undirected G(n,q)). Label pendant (degree-one) vertices of B as y_1,...,y_J and their parents x_i. With probability 1−o(1), all 2J vertices are distinct. Put P={y_i}, X={x_i}, W=V\(P∪X). Then with probability 1−o(1) simultaneously:

- G[W] is rigid (only identity endomorphism). G[W∪P] is a core, with automorphism group naturally Sym(P) fixing W. This is the unique smallest induced endomorphic image of G, of size n−J.
- Every endomorphism f is uniquely described by a permutation σ of [J] and a subset K⊆Fix(σ). It fixes W and satisfies
  f(y_i)=y_{σ(i)},   f(x_i)=x_i if i∈K, or y_{σ(i)} if i∉K.
Conversely each such pair gives an endomorphism.
- With inner-first composition, (τ,L)∘(σ,K)=(τσ,K∩L). In particular retractions (idempotents) are exactly σ=id. The rank defect is J−|K|; for every integer r≥0, number of endomorphisms of rank defect r is (J)_r=J!/(J−r)! if r≤J and 0 if r>J. Total |End(G)|=J!Σ_{k=0}^J1/k!; retractions 2^J, retraction rank-defect r count binom(J,r), automorphism only identity.
- J⇒Poisson(e^(−c)) by credited Zhao–Zhao Lemma2.1. Thus entire finite endomorphism monoid has the limiting law of the above explicit pair monoid with independent Poisson-sized index set (monoid isomorphism type determined by J, label choice irrelevant). All count/rank laws follow jointly. Under a uniformly chosen endomorphism conditional on G and J=j, the number |K| of retained parents has mass (1/k!)/(Σ_{l=0}^j1/l!) for k=0,...,j, precisely Poisson(1) conditioned ≤j. Asymptotic joint distribution is therefore mixed by J~Poisson(e^(−c)). Maximum defect equals J. This differs from sparse window, where all endomorphisms idempotent and cardinality grows like (ln n)^J.

## Source framework and good structural event

Primary https://arxiv.org/pdf/2612.40602, printed pp4–5, Lemma2.1 (pendant Poisson, zero isolates since mean ~e^(−c)/ln n), Lemma2.3 (all automorphisms fix nonisolated vertices with high probability if q≤3/4 and nq≥ln n−O(1)); printed p6 Lemma3.1 (if d=nq in [ln n+ln ln n−O(1),ln^4 n], codegree ≤2 for every pair and distinct low-degree≤30 vertices at distance≥3); printed pp8–9 Lemma3.4 (with d=nq≤ln^4 n, dense G=overline B unretractive iff B has no pendants w.h.p.). The E=δ(B)≥2 fresh-graph condition therefore implies rigidity w.h.p. in the sense P(E and nonrigid)=o(1): unretractiveness from Lemma3.4, asymmetry from Lemma2.3 and zero isolates under E. Finite noninjective endomorphism has a proper retraction as an idempotent power, because after sufficiently many iterates its image is stable, permutation thereafter, and take a multiple of its order; any injective endomorphism of a finite graph is a permutation preserving all edges and thus an automorphism. Therefore unretractive+asymmetric implies rigid.

Apply to B itself: leaves are low, so no pair leaves adjacent or sharing parent (distance one/two violates separation); every parent high (degree≥31). All leaf-parent pairs distinct. Every low vertex of W is nonadjacent in B to any parent, because a B-edge w−x_i would place low w within distance2 of low y_i. Every vertex W is also nonadjacent in B to every leaf (by leaf definition).

We need two additional high-probability properties: no B-edge between distinct parents, and no vertex of W B-adjacent to two distinct parents. Count ordered disjoint candidate pairs (y,x),(y',x') for degree-one leaves with prescribed parents. Their probability is q²(1−q)^{2n−5}, since 2n−3 unordered edges touch the two leaves and exactly two prescribed edges present. Parent-parent B-edge is independent additional q event, so expected configurations ≤ n^4 q³(1−q)^{2n−5}=O((ln n)/n)=o(1). Adding distinct third w adjacent to both parents requires two additional independent B-edges, expected ≤ n^5 q⁴(1−q)^{2n−5}=O((ln n)²/n)=o(1). Markov gives both properties. They were not assumed in source. On this event, a high vertex w∈W loses at most one incident B-edge when deleting X and P (none to leaves), so its degree in B[W]≥30. Low vertices W lose none, and original B has no isolates w.h.p. and all original leaves removed. Thus δ(B[W])≥2. Every parent x_i has at least 30 B-neighbors in W, since original degree≥31, exactly its own leaf removed and no other parent adjacency. Codegree≤2 remains a property of full B.

## Rigidity of G[W] with dependent deletion

Fix M and any ordered disjoint labelled leaf-parent pairs (y_i,x_i) for i=1,...,k≤M. Let E_pairs be the event every listed y_i has x_i as its only B-neighbor; no requirement that this exhausts all leaves. It depends only on B-edges incident to the listed leaves, independent of B on complement W of all listed 2k endpoints. Number of unordered edges incident to k leaves is k(n−k)+binom(k,2)=kn−k(k+1)/2, of which k required and the rest absent. Thus
  P(E_pairs)=q^k(1−q)^{kn−k(k+3)/2} ≤ C_M n^{−2k},
because nq=ln n+ln ln n+c+o(1), q∼ln n/n, k bounded, and (1−q)^{kn−O(M²)}∼exp(−knq). k=0 convention probability one.

The induced B[W] is fresh G(n−2k,q) independent of E_pairs. Its mean (n−2k)q remains ln(n−2k)+ln ln(n−2k)+c+o(1), so Lemmas2.3,3.4 yield
  ε_{n,k}:=P(δ(B[W])≥2 and overline{B[W]} nonrigid)=o(1),
uniform over the finitely many k≤M. There are at most n^{2k} ordered pair lists, hence union bound over all sets satisfying listed-degree conditions and δ(B[W])≥2 but nonrigid complement gives ≤Σ_{k≤M} C_M ε_{n,k}=o(1). Since actual J tight by Lemma2.1, let n→∞ then M→∞. On previous min-degree event this proves actual induced dense graph G[W] rigid. No erroneous independence conditioning on exact P or on deletion of parents.

## The core with universal vertices

Write C=G[W∪P]. Since every y_i is B-adjacent only to x_i removed from C, the P vertices form a clique universal to W and to each other. Thus C is the graph join of G[W] with K_J. No vertex of W is universal in C, because B[W] minimum degree≥2. Any automorphism of C permutes P, is identity on W by rigidity, and every such permutation is valid.

C is a core: in any retraction (endomorphism fixing its image), a universal vertex cannot be moved to any distinct fixed image vertex, since their edge would map to a loop. Nor can any base vertex move to a universal vertex, for same reason. Thus a retraction fixes P and restricts to a retraction of G[W], necessarily identity. By finite idempotent-power fact C is unretractive iff core, and every endomorphism of C is an automorphism.

Define R:G→C by R(x_i)=y_i and fixing C. Each x_i is nonadjacent in G to y_i; replacing it by leaf y_i preserves any other incident edge since y_i universal within C. Simultaneously distinct moved parents map to distinct leaves, adjacent within C. Hence R is retraction. For any endomorphism f of G, R∘f|_C is an endomorphism C→C and thus its aforementioned automorphism fixing W and permuting P by σ. Since R^{-1}(w)={w} for w∈W, f fixes W. For each i, f(y_i)∈{y_{σ(i)},x_{σ(i)}}. If it were parent x_{σ(i)}, take any B-neighbor w∈W of that parent (at least 30 choices). The edge y_iw exists in G (leaf's only B-neighbor own parent) while image x_{σ(i)}w absent, since f fixes w. Contradiction. Thus f(y_i)=y_{σ(i)}.

## All remaining parent images

Fix parent x_i. Possibility f(x_i)=w∈W: because f(w)=w and graph loopless, original G edge x_iw cannot exist. Hence B-edge x_iw present, which rules out low w by low-distance separation (w,y_i distance≤2). Thus w high and |N_B(w)∩W|≥30. For every z in that set, image w-z is absent in G, so original x_i-z must also be absent in G. Thus ≥30 common B-neighbors of w and x_i, contradicting codegree≤2. So no parent maps into W.

If f(x_i)=x_j with j≠i, x_j has ≥30 B-neighbors in W; same preservation argument since W fixed gives ≥30 common B-neighbors of x_i,x_j, contradiction. Hence no parent maps to a distinct parent.

If f(x_i)=y_j, then j=σ(i), since otherwise choose k=σ^{-1}(j)≠i; edge x_i y_k exists in G and maps to loop y_j y_j. Thus collapsing destinations forced.

Finally if f(x_i)=x_i, then σ(i)=i. If not, k=σ^{-1}(i)≠i yields G-edge x_i y_k mapping to nonedge x_i y_i, contradiction. Therefore only the stated maps with K⊆Fix σ exist.

Conversely choose σ and K⊆Fixσ and map as stated. Check all possible G-edges:
- W-W fixed; W-leaf preserved since leaves universal to W.
- W-parent preserved if parent kept, otherwise image a leaf universal to W.
- Leaf-leaf preserved by permutation.
- G-edge x_i y_j exists exactly j≠i. If x_i collapses, maps yσ(i),yσ(j) distinct and adjacent. If kept, σ(i)=i, σ(j)≠i, so x_i adjacent to yσ(j).
- Distinct parents x_i,x_j are adjacent in G (no B-edge). If both kept images same; both collapsed give distinct leaves; one kept x_i, other collapsed yσ(j), then σ(i)=i and σ(j)≠i, so adjacent.
No loop/nonedge violation. This verifies all images independently and no other endomorphisms.

## Monoid, count and rank law

Kept parent index set K is any subset of Fixσ. Under outer (τ,L) after inner (σ,K), leaf permutation τσ. Parent i remains a parent iff i is kept at both steps, giving K∩L; any collapsed parent follows the leaf permutation and ends at y_{τσ(i)}. Thus composition formula. Idempotent iff σ²=σ, equivalent to σ=id for permutation; then any K, so all such maps retractions and count 2^J. Automorphism iff all parents kept, forcing σ=id. Rank = |W|+J+|K| = n−J+|K|; parent images are absent iff collapsed; leaf permutation covers every leaf and W fixed. Thus each defect r corresponds to choosing r collapsed parents and arbitrary permutation of those r indices, fixing the remaining K, exactly binom(J,r) r! mappings. Rank polynomial Σ_{r=0}^J (J)_r z^r. Minimum rank n−J attained iff K empty and image exactly C, proving uniqueness as an induced image (even though f on C may permute its universal clique). Total cardinality J! Σ_{k=0}^J1/k!. Conditional uniform endomorphism probability of retained count k equals 1/k! divided by sum through J. Tight J and w.h.p. exact structural laws yield joint discrete convergence for monoid isomorphism type, total/rank/retraction counts, and mixed conditional uniform rank defect; no moment convergence asserted. This is the dense UNDIRECTED complement-leaf window only. Dense directed model has a different critical missing-digon window, and no full dense directed monoid assertion is made here.

## Prior and audit status

Source Zhao–Zhao arXiv:2612.40602v1 PDF printed pp4–9 verified directly: Lemma3.4 gives only event unretractive iff no complement pendants and explicitly witness collapse parent to pendant, plus codegree/low separation in Lemma3.1. That witness, asymmetry/core threshold and Poisson J are credited. Proposed extension is independent dependent-pair deletion estimate, core rigidity after join with universal leaves, exhaustive every-map structure and rank/composition law. Searches Dec26 2026 using exact source ID plus monoid/dense/complement pendants, random graph endomorphism monoid and complement pendant rank, and indexed WRS-domain Zhao unretractive endomorphism returned original source and unrelated infinite Rado graph endomorphism monoid or classical random rigidity; no exact dense finite threshold extension found. Direct full-current WRS catalog searches completed with no matching finite dense monoid result located. Independent mathematical audits passed on the frozen 12,523-byte source SHA b596d1b79f6d086afed9fd9c7ccfad17dda969e0ba5d45ca2ce93588551865d2 (director, probability and energy lanes); see the accompanying audit receipts. Prior-art uncertainty persists; no external accepted review or stochastic Lean proof.
