# Deterministic polynomial-time acyclic parity orientations on subcubic graphs

Candidate theorem for independent review, 25 December 2026. No priority or external verification claim.

## 1. Problem and statement

Let G=(V,E) be a finite undirected simple graph, and T⊆V. A T-odd orientation has odd indegree exactly at vertices in T. We seek such an orientation that is acyclic.

Gravier, Petiteau and Sivignon, *Note about the complexity of the acyclic orientation with parity constraint problem*, Discrete Applied Mathematics (2026), DOI 10.1016/j.dam.2026.03.013, arXiv:2504.20935v2, Problem 1, explicitly leave deterministic polynomial-time solvability open for general T even on 3-regular graphs (discussion after Proposition 1.1 and §4 conclusion). Their Theorem 1.2 concerns the different extension problem with prescribed directed edges, which is NP-complete under strong degree restrictions. The theorem below concerns the unconstrained-edge version only.

**Theorem.** Suppose

    deg_G(v) + 1_{v∉T} ≤ 4  for every v∈V.                 (1)

There is a deterministic polynomial-time algorithm to decide whether G has an acyclic T-odd orientation, and if one exists, to produce one. In particular this settles the degree-three side of the above explicit question: arbitrary T on every subcubic graph, including all planar cubic graphs. It also covers graphs of maximum degree four when every vertex of degree four belongs to T. It does not settle arbitrary planar graphs or arbitrary maximum degree four.

The algorithm is a reduction to ordinary linear matroid parity over the fixed field F₂. Only the reduction and the resulting degree class are claimed as the contribution here; the generic symbolic criterion and matroid parity algorithm are credited prior results.

## 2. Root augmentation and exact prior criterion

A graph is called dual-critical if it possesses an acyclic orientation with exactly one even-indegree vertex. By Király and Kisfaludi-Bak, Theorem 3 in *Notes on dual-critical graphs*, arXiv:1410.1653 (2014), any specified vertex of such a graph can be the unique even-indegree vertex. It must be the source, since an acyclic orientation has a source and every source has indegree zero.

Every nonempty component of G must contain a member of V\T, otherwise the desired orientation cannot have a source there. Reject if this condition fails. The empty graph has the empty orientation. Otherwise form G' by adding a new vertex r adjacent to exactly V\T. It is connected, and

    (G,T) has an acyclic T-odd orientation  iff  G' is dual-critical.      (2)

For the forward implication, put r first in a topological ordering and orient its new edges outward. For the reverse implication, use the prescribed-source result above with r and remove it; exactly the original even-target vertices lose one incoming edge. This is the standard root reduction already stated in Gravier et al., Proposition 1.1 and attributed to Szegedy. The purpose here is to overcome the failure of this reduction to preserve degree-three regularity. The augmented root's arbitrary degree will not matter.

Let G' have m' edges and n' vertices, and let ℓ=m'−n'+1. Fix a spanning tree and make the ℓ×m' binary matrix M whose rows are fundamental cycle vectors. Write m_e for its column at edge e. The rows are independent, and their span U is the cycle space over F₂. Its orthogonal space consists of cuts. The matrix represents the cographic matroid. Since G' is loopless, this matroid has no coloops (in graph terms a coloop in the dual matroid would be a loop of G').

The following symbolic criterion is the prior Szegedy–Szegedy characterization, not a new assumption. In the field of fractions of the polynomial ring over F₂ on variables x_e modulo all cycle-space linear equations, put D=diag(x_e). Then G' is dual-critical if and only if

    det(M D D^T M^T) ≠ 0.                                  (3)

Indeed, dual-criticality corresponds to an odd ear decomposition blockwise in the cographic matroid (Király–Kisfaludi-Bak Proposition 21 and §4, which expressly states the criterion for general graphs). Szegedy–Szegedy, *Symplectic Spaces and Ear-Decomposition of Matroids*, Combinatorica 26 (2006), 353–377, DOI 10.1007/s00493-006-0020-3, §8 and Theorems 10.5, 10.6, 10.8, identify the odd-ear obstruction with the bicycle space of the symplectification. Its Gram matrix on the row basis MD is the matrix in (3), and bicycle freedom is exactly its nonsingularity. The rows remain independent because each edge coordinate x_e is a nonzero element of this field in a loopless graph. Bridges of G' simply give zero cycle columns and cause no difficulty. An equivalent concrete implementation of this generic criterion appears in Christian Szegedy's author exposition, https://szegedy.wordpress.com/2011/02/03/parity-constrained-acyclic-orientations/. Király–Kisfaludi-Bak §4 gives the equivalent fundamental-cycle-overlap test; the alternating Gram formulation in the original Szegedy–Szegedy source is used here to keep the diagonal convention explicit.

For a connected graph and a fixed root r, set z_r=0 and introduce independent variables z_v for v≠r. The substitution x_{uv}=z_u+z_v identifies the above quotient polynomial ring with the polynomial ring in the z_v. In detail, every cycle relation vanishes after the substitution; conversely, along the spanning-tree path from r to v, the sum of x_e gives z_v, and the fundamental-cycle equations determine every nontree x_e from the tree variables. The tree edge variables and the nonroot vertex variables are related by mutually inverse linear maps over F₂.

Characteristic two now gives

    M D D^T M^T = Σ_{v≠r} z_v² A_v,
    A_v = Σ_{e∋v} m_e m_e^T.                                (4)

The substitution y_v↦z_v² is injective on the polynomial ring, since it sends distinct monomials to distinct monomials. Thus (3) is equivalent to det B(y)≠0 for

    B(y) = Σ_{v≠r} y_v A_v.                                 (5)

Notice that there is no coefficient for r. Its degree is unrestricted. This is the crucial benefit of the vertex-potential parametrization of the generic cycle-space relations.

## 3. Low-degree coefficients have rank at most two

For any vertex v, each fundamental cycle has an even number of incident edges there. Consequently Σ_{e∋v} m_e=0. Every A_v is symmetric, and its diagonal equals this sum, so A_v is alternating over F₂. If v has d≥1 incident edges, their columns span dimension at most d−1 because their sum is zero. The image of A_v is contained in that span. An alternating matrix has even rank, including in characteristic two: a nonzero off-diagonal pivot yields a nonsingular alternating 2×2 block, and congruence elimination reduces the remaining dimensions in increments of two.

By (1) every nonroot vertex of G' has degree at most four. Thus rank A_v∈{0,2}. The d=0 case would have A_v=0 directly.

For rank two, A_v can be computed as one alternating decomposable term. Pick indices i,j with (A_v)_{ij}=1. Let a_v=A_v[:,i] and b_v=A_v[:,j]. These columns are independent by the 2×2 pivot on rows i,j, and all columns belong to their span. Comparing rows i,j of each column gives

    A_v = a_v b_v^T + b_v a_v^T.                            (6)

Discard rank-zero terms. This construction uses exact binary linear algebra.

## 4. Deterministic parity-basis criterion

If ℓ is odd, an alternating matrix of size ℓ is singular; reject. If ℓ=0, the determinant of the empty matrix is one; accept. Suppose ℓ=2k>0.

Put all pairs (a_v,b_v) as columns of an ℓ×2h binary matrix C, where h is the number of rank-two coefficient terms; retain the pair partition. For any set I of k indices, C_I contains the complete pairs from I in a fixed order. Pfaffian minor summation gives

    Pf B(y) = Σ_{I: |I|=k} det(C_I) ∏_{v∈I} y_v.           (7)

For clarity this identity is valid over F₂ with no division: use the integer-coefficient Pfaffian Cauchy–Binet identity, then reduce it modulo two. One proof of that identity works first in characteristic zero via the exterior k-th power of the alternating 2-form. In the expansion, choosing repeated decomposable terms gives zero, and the k! copies of each distinct ordered collection cancel the normalization of the Pfaffian. This proves the identity of polynomials over the integers, so reduction to F₂ is legitimate. Equivalently use the Pfaffian minor identity for C J C^T with J block diagonal and blocks [[0,y_v],[-y_v,0]]; only complete pair subsets have nonzero Pfaffian minors. In characteristic two the minus sign is the plus sign in (6). The ordering of pairs changes no sign.

The monomials ∏_{v∈I} y_v are distinct as I varies. Hence there is no cancellation between different pair selections. The standard polynomial identity det B=(Pf B)^2, also valid after reduction to characteristic two, yields

    det B(y)≠0 iff some whole-pair subset of C is a basis of F₂^ℓ.  (8)

This is exactly the linear matroid parity basis problem, with all pair weights zero. It is deterministic polynomial time. For an explicit primary algorithm valid in characteristic two, see S. Iwata and Y. Kobayashi, *A Weighted Linear Matroid Parity Algorithm*, SIAM J. Comput., DOI 10.1137/17M1141709, arXiv:1905.13371, Theorem 11.1 and Corollary 11.2: infeasibility or a parity basis can be determined with polynomial arithmetic complexity over an arbitrary fixed finite field. Their formulation requires the row rank to equal ℓ; if C does not have that rank, (8) already gives rejection. The earlier deterministic algorithms of Lovász and Gabow–Stallmann provide related unweighted algorithms. There is no use of probabilistic identity testing in this reduction.

Combining (2), (3), (5), (6), and (8) proves decision. The augmented graph has at most n+1 vertices and O(n) edges under (1), so ℓ=O(n) and h≤n. The spanning tree and fundamental cycles have polynomial cost, as do the ℓ×ℓ binary coefficient matrices and their rank-two factorizations. The matroid parity algorithm is strongly polynomial on this fixed field; every operation uses a constant-size field element. For example, Iwata–Kobayashi's stated operation count gives O(n⁴) for the parity algorithm, in addition to polynomial matrix construction. No optimal complexity exponent is asserted.

## 5. Constructing an orientation within the same degree class

The existence test already resolves the original decision problem. To obtain a witness, repeatedly choose a possible source v∉T. For each candidate, delete it and toggle T-membership of all its neighbors. A valid acyclic orientation with source v exists exactly when this smaller instance is feasible: all removed edges are directed from v to its neighbors, contributing one to each neighbor's indegree. Any acyclic orientation of the residual instance then extends by placing v first. Every feasible nonempty acyclic instance has at least one such source.

Condition (1) is hereditary under this operation: at a neighbor the degree decreases by one and the even-target indicator toggles, so the sum either stays unchanged or decreases by two; other remaining vertices are unchanged. Therefore each residual feasibility query is of the proved class, including disconnected residual graphs with the same source-in-component rejection test. Apply the decision algorithm to each candidate until a feasible residual instance is found, orient the removed edges outward, and iterate to the empty graph. This makes at most O(n²) decision calls and returns a topological order and its orientation. This self-reduction does not prescribe any edge orientation in the oracle input, and hence does not conflict with the NP-completeness of the partially directed extension problem.

## 6. Reproducible finite regression (not a proof)

The companion JavaScript exhaustively enumerates every simple graph on n=0,…,5 labeled vertices and every T satisfying (1). For each graph it enumerates all permutation topological orders to compute the exact set of realizable parity targets. Independently it constructs the augmented graph, fundamental cycles, coefficient matrices over F₂, rank-two decompositions and every possible whole-pair basis, comparing the decision outcomes. It tests all 29,316 admissible instances, including 25,675 subcubic instances and 3,641 additional allowed quartic instances, with 10,683 YES outcomes and no mismatch. It is a finite check of the reduction, not an implementation of the polynomial-time general matroid parity algorithm and not the basis of the theorem.

## 7. Priority and limitations

Primary source checked directly: Gravier–Petiteau–Sivignon arXiv:2504.20935v2, https://arxiv.org/html/2504.20935v2, §1 discussion after Proposition 1.1; §4 final discussion. Their separate arXiv:2603.09475 study supplies further structural conditions and does not supply an algorithm for arbitrary cubic T in the accessible text. Earlier Király–Kisfaludi-Bak arXiv:1410.1653, §5 Theorem 24 and Corollary 26 provide a deterministic cubic algorithm for dual-criticality, i.e. one even vertex only; they do not cover arbitrary T after the added root changes degrees. The present reduction differs exactly by eliminating the root's coefficient and bounding the remaining coefficient ranks. The general randomized symbolic criterion is entirely prior.

Direct public WRS searches using both GPS arXiv IDs, the title/abstract phrases "acyclic parity orientation cubic matroid parity", and the full-text phrase "Gravier Petiteau Sivignon acyclic cubic parity orientation" yielded no relevant record on 25 December 2026. Indexed literature searches for general-T degree-three/four versions likewise located the sources above rather than this extension. Matthieu Petiteau defended the thesis *Orientations contraintes de graphes* on 3 November 2026; the university defense abstract mentions work on dual-criticality, but the complete thesis was not available in the checked public sources. Priority is therefore provisional and must not be described as settled. University announcement: https://g-scop.grenoble-inp.fr/fr/recherche/soutenance-de-these-de-matthieu-petiteau-oc-mardi-03-novembre-2026-a-9h00-a-linstitut-fourier-et-en-visio.

There is no claim for arbitrary planar graphs of unbounded degree, arbitrary quartic targets, orientation with predirected edges, or a general deterministic identity test for sums of higher-rank alternating forms. The rank-two property, not just bounded coefficient rank, is essential to the squarefree pair-basis argument above.

References:
- S. Gravier, M. Petiteau, and I. Sivignon, DOI 10.1016/j.dam.2026.03.013, arXiv:2504.20935v2.
- Z. Király and S. Kisfaludi-Bak, Notes on dual-critical graphs, arXiv:1410.1653.
- B. Szegedy and C. Szegedy, Symplectic Spaces and Ear-Decomposition of Matroids, Combinatorica 26 (2006), 353–377, DOI 10.1007/s00493-006-0020-3.
- S. Iwata and Y. Kobayashi, A Weighted Linear Matroid Parity Algorithm, SIAM J. Comput., DOI 10.1137/17M1141709, arXiv:1905.13371.
