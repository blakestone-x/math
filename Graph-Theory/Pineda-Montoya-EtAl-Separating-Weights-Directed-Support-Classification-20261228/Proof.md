# Directed Laplacian separating weights: exact strong-connectivity classification by spectral irreducibility

Candidate for independent audit, 28 December 2026. Same source program as the undirected support classification in the separate companion; no additional named negative answer count. We resolve the directed support classification itself, and establish a stronger algebraic structural theorem.

## 1. Source, scope and prior

Santiago Pineda Montoya, Edisson Gallego González, Jaiberth Porras Barrera, Johan Heriberto Rúa Muñoz, *Laplacian Eigenvectors of Generically Weighted Graphs Have Pairwise Distinct Coordinates*, arXiv:2611.21979v1, https://arxiv.org/pdf/2611.21979, Question7.5 p14 asks analogues of their Theorem1.2 for directed graphs with a spanning diverging tree, citing generic simplicity in Poignard–Pereira–Pade, *Spectra of Laplacian matrices of weighted graphs: structural genericity properties*, SIAM J. Appl. Math. 78 (2018), 372–394, DOI10.1137/17M1124474, arXiv https://arxiv.org/abs/1704.01677, Theorem6.6. That simplicity result is prior; no novelty claim.

Mandatory prior: trureturing *Separating weights for three graph operators*, https://www.trureturing.org/research/pineda-montoya-et-al-2026-separating-weights-question-7-5/ , release b81acbe794c8 (historical; current dossier release 51c33a92abb2), direct formal blueprint https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/SpectralGraph/PinedaSeparatingWeightsRefutation.html . It already refutes all three literal universal analogues in Lean, using the receiving-degree directed Laplacian on the 3-vertex out-path whose last coordinate vector is a right eigenvector with zero coordinates. Dossier lines31–35 pin the receiving-degree convention, complex right eigenvectors and S3 only at nonzero eigenvalues; lines64–66 explicitly leave support classification open. No new universal-refutation claim or count. Here the new theorem gives the exact class of supports on which the full positive-weight polynomial analogue actually holds, and proves irreducibility of the moving characteristic factor.

Recent related primary [arXiv:2608.14439v3](https://arxiv.org/abs/2608.14439v3) *Positive Arc-Weight Design Makes Every Directed Laplacian Diagonalizable* provides a broader weak-connected diagonalizability result, not all-separating or the moving polynomial irreducibility; credited as unrelated spectral existence prior. Standard directed SCC block triangularity and determinant/minor expansion are classical. Direct title/phrase searches for generic weighted directed Laplacian spectral irreducibility, source ID and recent classifications found the above and trureturing, no matching exact directed support theorem; priority provisional. Current main source-ID search found no earlier public support-classification packet before this program. The undirected proof depends on the earlier audited PST Galois theorem; the present directed proof is independent of that result and of the rank-one Hermitian theorem.

## 2. Statement

Let D=(V,E) be a finite loopless simple digraph, n≥2, with independent arc variables w_e. For e=(u→v), write e_i for the standard coordinate column and set

L(w)=∑_{u→v} w_{uv} e_v(e_v−e_u)^T.

This is the receiving-degree Laplacian: entry v,u is −w_{uv}, and diagonal v,v is the sum of incoming arc weights. Thus L1=0. This matches the cited source/prior, with arc arrows from column to row (transposing an out-degree convention is not silently assumed). Work over characteristic-zero rational-function fields, or actual positive real weights and complex eigenvectors.

**Theorem A (exact irreducibility).** If D is strongly connected, the monic nonzero characteristic polynomial p(λ,w)=det(λ I−L(w))/λ of degree n−1 is irreducible over C(w), hence over Q(w) and any subfield K(w) for K⊂C. Generically the n−1 moving roots are nonzero, simple, and the fixed zero root is simple. In particular their geometric Galois group is transitive; we do not assert it is full symmetric.

**Theorem B (exact support classification).** A loopless directed support D admits positive separating weights (S1 all eigenvalues simple over C; S2 every nonzero complex right eigenvector has no zero coordinate; S3 every right eigenvector at nonzero eigenvalue has pairwise distinct coordinates) if and only if it is strongly connected. In that case there exists an explicit nonzero homogeneous integer polynomial P_D in all actual arc weights whose nonvanishing at a positive point is equivalent to separation. Hence separation is open dense, true for algebraically independent weights over Q and almost surely for all absolutely continuous joint laws on the positive orthant. If D is not strongly connected, every weighting fails S2, independently of repeated eigenvalues. This includes but is not restricted to digraphs admitting a spanning diverging tree. The strong connectivity criterion precisely characterizes that source subclass too.

No additional claim about transpose-left eigenvectors, degree-normalized directed operators, tied variables, undirected supports (separate manuscript), or all numeric weights.

## 3. Exact determinant coefficients

For each arc e let a_e=e_v, b_e=e_v−e_u. Let U,B have columns a_e,b_e respectively and W=diag(w_e), so L=UWB^T. In the field of rational functions in λ,

det(λ I−L) = λ^n det(I−λ^−1 W B^T U)
            = ∑_{S⊂E} (−1)^|S| λ^{n−|S|} det G[S] ∏_{e∈S}w_e,

where G=B^T U, G_{ef}=δ_{v_e,v_f}−δ_{u_e,v_f}. This follows from Sylvester determinant identity and principal-minor expansion. For |S|≥n, det G[S]=0 since B^T1=0 and rank G≤n−1. Dividing the whole polynomial by λ gives

p(λ,w) = ∑_{|S|≤n−1} (−1)^|S| λ^{n−1−|S|}det G[S]∏_{e∈S}w_e.     (1)

Thus p is multiaffine, monic in λ, and the singleton coefficient is −λ^{n−2} for every arc (no loops). The constant in all weights is λ^{n−1}. We need three exact coefficient properties:

(a) Two distinct arcs with the same target have identical a_e columns, thus det G[{e,f}]=0 and their pair coefficient absent, while singleton coefficients nonzero. This includes any independent parallel copies if permitted, though source simple.

(b) If S is all arcs of a directed simple cycle of length k≥2, then det G[S]=0 since ∑_{e∈S}b_e=0. Hence full cycle coefficient absent, also when k=n where it is excluded by degree in (1).

(c) Every proper subset R of the arcs of that cycle (including empty) is a disjoint union of directed path segments, with no repeated target vertex and no directed cycles. In fact for any acyclic arc set with each target distinct, a topological order on vertices induces order on its target indices. G_{ef}=δ_{e,f}−δ_{u_e,v_f} since targets distinct. The second term can be nonzero only when v_f=u_e precedes v_e in the topological order. Thus G[R] is triangular with unit diagonal, determinant1, so its coefficient is exactly (−1)^|R| λ^{n−1−|R|} and nonzero. Proper subsets of a cycle have |R|≤n−1, so valid formula.

## 4. Variable-partition proof of irreducibility

Assume D strongly connected. Work first in C[λ,w]. If the monic p factors nontrivially over C(w)[λ], Gauss's lemma gives p=F H with F,H polynomial and monic in λ (their leading coefficients in C[w] multiply to1 and therefore constant units). Denote their degrees in λ by a,b. As each w_e has degree exactly1 in p and polynomial ring is integral, degrees add, so each arc variable appears in exactly one of F,H. Let their disjoint arc sets be E_F,E_H. At all weights zero one has F(λ,0)=λ^a, H(λ,0)=λ^b.

Whenever R⊂E_F has nonzero coefficient in p, the coefficient of its monomial in F must be nonzero, since it is multiplied simply by H(λ,0)=λ^b. Similarly for a subset of E_H. For disjoint R⊂E_F, T⊂E_H with nonzero coefficients, their union monomial in p therefore has nonzero coefficient: exactly the product of their monomial coefficients in F and H, without other contributing terms since variables disjoint. This remains true even if a factor would otherwise have too small λ degree—the nonzero pure-side coefficient itself would contradict that, so no hidden negative exponents are needed.

Apply this to two arcs with common target. If assigned to opposite factors, both singleton coefficients nonzero forces their union coefficient nonzero, contradicting (a). They must belong to the same factor. Next any directed simple cycle must lie in just one factor. If split, the two nonempty parts are both proper subsets and have nonzero coefficients by (c), forcing full-cycle coefficient nonzero, contrary to (b). This applies equally to a Hamiltonian cycle whose full coefficient is absent by degree, and to length2 cycles.

Every arc of a strongly connected digraph lies in a directed simple cycle: join its endpoint to its starting point by a simple directed path (which need not and cannot retraverse that arc before reaching the endpoint of the path). Any two cycles meeting at a vertex have incoming arcs at that vertex which either coincide (shared variable) or have the same target; so they must be in the same factor. The graph of cycles joined by sharing vertices is connected. To see this, their union covers every arc and every vertex, and if there were two disjoint intersection components, their vertex unions would be disjoint, with no arc between them because each arc belongs to some cycle; underlying graph would disconnect. Thus all arc variables belong to one factor.

The other factor, involving no weights, equals a pure λ power λ^b or λ^a by evaluation at all weights zero. Such a positive power is impossible since p(0,w) is not identically zero. Indeed choose a directed spanning out-arborescence rooted at any vertex, available under strong connectivity by selecting one predecessor on a shortest root-to-vertex path for each non-root. Set all other weights zero and the tree weights to distinct positive numbers. Order vertices by tree depth; L lower triangular with root diagonal0, remaining diagonals these nonzero weights. Hence p(0,w_tree) is the signed product of the nonzero weights. The weight-free factor has exponent0, contradiction. Thus p irreducible over C(w), hence Q(w), and ordinary characteristic-zero separability yields simple moving roots. Nonzero p(0,w) gives simple fixed zero as well. This proves Theorem A and transitivity.

## 5. Coordinate separation through fields and sink SCC obstruction

For a strongly connected support work over splitting field of p over Q(w), where L generically has n distinct eigenvalues including fixed 0. All simple right eigenspaces have bases over this field by linear equations. The Galois group permutes the nonzero eigenspaces transitively; eigenvectors themselves may be scaled by the automorphism, which does not alter vanishing of a linear functional.

Take any f=e_i or f=e_i−e_j with i≠j. If f^Tv=0 for any one moving eigenvector then Galois automorphism and transitivity force it to vanish on all moving eigenvectors. These span im L (zero eigenspace complementary, n−1 nonzero roots). Hence f^TL=0 as an identity. But

f^TL = ∑_{u→v} w_{uv} f_v (e_v−e_u)^T.

Every vertex in a strongly connected digraph n≥2 has at least one incoming arc. Choose an incoming arc into coordinate i, where f_i=1 for both chosen types; its coefficient is a nonzero row because arcs loopless. Independent variables prohibit the identity. Thus all nonzero right eigenvectors are everywhere nonzero and pairwise distinct in their actual complex coordinates. The simple eigenvalue zero has vector 1, all coordinates nonzero, and is excluded from S3 by definition. This establishes the generic separation assertion symbolically. It does not assert that the moving complex coordinates have pairwise distinct absolute values.

For the converse let D not strongly connected. Its finite condensation DAG has a sink strongly connected component C (no arc from C to outside C), which is proper because at least two SCCs. The subspace of complex column vectors supported in C is invariant under L in the receiving-degree convention: for any row v outside C, all entries L_{v,u} with u∈C vanish by absence of outgoing arcs from C. The restricted nonempty square block has at least one complex eigenvector for every choice of numeric weights. Extended by zero outside C this is a nonzero right eigenvector of the whole L, violating S2. This argument includes singleton C, possibly zero block eigenvalue, and arbitrary defective block eigenvalues; S2 concerns every nonzero eigenvector at all eigenvalues, not just moving roots or simple spectrum. No sign or positivity assumptions needed for the obstruction. Reversing the row/column convention requires choosing the corresponding source rather than sink, but no such reversal is used here.

## 6. Exact positive-domain integer polynomial certificate

Let Δ(w) be the discriminant of the full monic characteristic polynomial det(λ I−L), so integer polynomial homogeneous degree n(n−1) in arc weights, nonzero symbolically on strong support by Theorem A. Homogeneity follows characteristic roots scale with w. Include it because for general nonsymmetric matrices a Krylov matrix can be full rank even with repeated eigenvalues (Jordan blocks).

For each coordinate f=e_i let O_f be the n×n real matrix with rows f^T L^k for k=0,...,n−1. At Δ≠0, choose arbitrary bases of complex right eigenspaces, giving eigenvector matrix U invertible. O_f U has k,j entry λ_j^k f^T v_j. Hence det O_f nonzero exactly if all f^T v_j nonzero (Vandermonde invertible). This is precisely the S2 test on coordinate i, including zero mode.

For each pair f=e_i−e_j take the (n−1)×n array of rows f^T L^k for k=0,...,n−2. All rows annihilate 1, since f^T1=0 and L1=0. Delete the final coordinate column, giving square matrix R_f. Its determinant is nonzero iff the full row array has rank n−1: a linear combination vanishing on first n−1 entries must also vanish on last by zero sum. At Δ≠0 multiplication by U gives zero column on simple eigenvalue-zero vector 1 and a square Vandermonde-times-diagonal on the n−1 moving eigenvalues. Thus rank n−1 exactly iff all moving f^Tv_j nonzero, the S3 pair test. Complex eigenvalues cause no difficulty; all determinant polynomials in real weights still exact.

Set

P_D(w)=Δ(w) ∏_{i=1}^n det O_{e_i}(w) · ∏_{i<j} det R_{e_i−e_j}(w).

All matrix entries integer polynomials since L linear with integer arc coefficients. Each determinant is homogeneous with degrees n(n−1)/2 (full) and (n−1)(n−2)/2 (reduced), since kth row homogeneous degree k. Therefore the product is homogeneous of degree

n(n−1)+ n·n(n−1)/2 + binom(n,2)·(n−1)(n−2)/2.

On strongly connected supports the symbolic coordinate proof gives every factor nonzero, and Δ nonzero, so polynomial nonzero. At any positive weights P_D≠0 implies Δ≠0 and every S2 and S3 test passes, while separation implies all determinants nonzero by exactly the same Vandermonde criteria. Thus equivalence, not merely sufficient exceptional polynomial. Its zero set in the positive orthant is relatively closed, Lebesgue null with empty interior; complement open dense. Integer coefficients ensure every algebraically independent choice over Q is separating. The source's existence-of-certificate analogue is therefore exactly characterized by strong connectivity. In nonstrong cases S2 always fails, so no nonzero polynomial can fulfill the equivalence on the whole positive orthant.

## 7. Scope

This fully classifies loopless receiving-degree directed supports for the source analogue; together with the separate undirected classification it answers all three support-existence/genericity branches under the pinned conventions. The universal negative answer is trureturing Lean prior, no additional count and no new named universal disproof. New algebraic theorem is irreducibility of the moving polynomial on any strongly connected support, proved by variable partitions and directed cycles, not a full Galois classification. Check actual source convention, all arc cycles and same-target links, rank-one principal expansion including full-length cycle, pure λ elimination, transitivity use on right eigenvectors, proper sink SCC complex eigenvector, exact polynomial including discriminant. No public edits or external priority/acceptance claim.
