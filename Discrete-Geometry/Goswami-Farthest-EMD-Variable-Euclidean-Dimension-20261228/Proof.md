# Farthest Earth Mover's Distance is strongly NP-hard in Euclidean space of variable dimension

Candidate; independent cold review and priority gate required. No public edits or external claims.

## Source
Mayank Goswami, FWCG 2025 open problem 9, direct https://www.cs.qc.cuny.edu/goswami/Open-Problems-FWCG-2025.pdf, physical page 2, lines70–76. Given a finite metric point set P and cardinality k, maximize the Earth Mover's Distance of two k-subsets. The source says hardness known for general metrics, unknown in Euclidean. The present proof addresses Euclidean dimension supplied as part of the input; fixed dimension ≥2 is not settled. If the problem proposer intended fixed low dimension, this is a restricted advance only. The source does not explicitly specify dimension in the sentence.

Live blakestone-x/math exact searches “Farthest Earth Movers Distance”, “Goswami Earth mover diameter”, and FWCG source terms found zero before work. Current conventional exact title/name/source and biclique EMD geometry searches surfaced source only for this exact problem, plus known EMD and related diversity results. Indexed AI archives alphaXiv/GitHub/Zenodo/LTS searches provisional. Prior general metric hardness is explicitly credited, and the complete bipartite subgraph source is classical: Garey–Johnson, *Computers and Intractability* (1979), GT24, direct https://perso.limos.fr/~palafour/PAPERS/PDF/Garey-Johnson79.pdf physical p104; René Peeters, *The maximum edge biclique problem is NP-complete*, Discrete Applied Math.131 (2003) 651–654, introduction explicitly records NP-completeness of balanced biclique (different from the edge objective of his main result), https://doi.org/10.1016/S0166-218X(03)00333-0. Standard unit-weight EMD equals minimum perfect matching; incidence binary embeddings and elementary metric coding are classical ideas. No novelty claim for arbitrary graph binary embedding alone. Fabila-Monroy, Gómez-Galicia, Pérez-Lantero and Trujillo-Negrete, arXiv:2612.12351v1 (December 8, 2026), §3 Theorem 3.1, already give the balanced-biclique threshold reduction for farthest EMD in a two-distance graph metric, using a universal vertex. In particular the fact that any deficient cross pair may be included in a matching and lowers the optimum is exactly their prior argument. The only distinct contribution of this note is the explicit polynomial-size binary Euclidean realization with two exact integer distances, preserving the prior hardness threshold; the graph-theoretic threshold mechanism itself is not claimed new.

## Theorem
For variable input dimension, maximizing the Euclidean EMD of two equally sized subsets of a common finite point set is strongly NP-hard, even when the points are distinct binary vectors and all pairwise distances are two positive integers. On that restricted integer-distance class the decision version is strongly NP-complete. This remains true with or without a requirement that the subsets be disjoint. It also implies no FPTAS unless P=NP on the restricted class. No claim that the general exact Euclidean decision problem is in NP, since comparing sums of square roots may be involved. No fixed-dimensional hardness claim.

Use unit weight per point and unnormalized cost
EMD(A,B)=min_{bijections σ:A→B} Σ_{a∈A}||a−σ(a)||₂.
This equals ordinary transport on equally weighted atomic sets by integrality of the assignment polytope. With normalized mass 1/k, divide every threshold and objective by k.

### Binary two-integer-distance encoding
Let G be any simple graph on n≥2 vertices, in particular a bipartite graph as in balanced-biclique decision. Put D=4n, C=D²/2=8n², and R=2D−2=8n−2. Construct binary row vectors x_v in a common Euclidean space as follows.

For each unordered nonedge {u,v}, allocate R fresh coordinates, with both x_u and x_v equal to one in those coordinates and all other rows zero. For each vertex v allocate a separate block of private coordinates, with one only in row v, of size
C−R⋅(number of nonneighbors of v distinct from v).
This integer is nonnegative, in fact positive, since R(n−1)=(8n−2)(n−1)<8n²=C. Therefore all row vectors have exact squared norm C, and for distinct vertices their scalar product is R if nonadjacent, zero if adjacent. The Euclidean squared distance is
||x_u−x_v||² = 2C −2〈x_u,x_v〉 =
D² if {u,v} is an edge,
D²−2R=(D−2)² if a nonedge.
Thus distances are exactly D and D−2, and points are distinct, even though some graph vertices may be isolated. The dimension is at most R n(n−1)/2+nC=O(n³); explicit binary input of n such rows has polynomial size. No irrational coordinate construction or distance comparison occurs.

### Exact matching threshold
The balanced biclique decision problem asks for disjoint vertex sets U,V each of size k in a bipartite graph such that every cross pair is an edge. It is NP-complete (GT24). For k between 1 and n/2, map to the preceding point set P, same k, threshold t=kD−1.

If a balanced biclique exists, pick its two point sets. Every cross distance is D, so every perfect matching has cost exactly kD. The threshold is met.

Conversely, suppose two k-subsets A,B have any bad cross pair (a,b), either distance D−2 from a nonedge or distance 0 because their labels coincide. In the complete bipartite assignment between A and B, that pair can appear in a perfect matching: match a to b and choose an arbitrary bijection between the remaining k−1 vertices on each side. All other distances are ≤D, so that matching costs at most (k−1)D+(D−2)=kD−2 (for an overlap the bound is at least as strong). Therefore EMD(A,B)<t. If the threshold is met, every cross pair is at distance D, hence the subsets are disjoint and correspond to a balanced complete bipartite subgraph of G. In a bipartite graph every such biclique lies between the two color classes (up to swapping), so this is exactly the decision source.

Consequently the threshold distinguishes yes value kD from no values ≤kD−2. All numerical values, including threshold, are polynomially bounded; coordinates already binary. On this class membership in NP follows by selecting A,B and computing min-cost perfect matching in polynomial time with integer cost matrix (all pair distances can be obtained by counting squared coordinate differences and taking exact integer roots). One may define the restricted class syntactically by requiring binary points with equal norm and all nonzero distances in {D,D−2} for supplied even integer D; check those properties polynomially and reject malformed inputs. Thus strong NP-completeness of the restricted decision language is literal, not merely a promise hardness ambiguity. The reduction establishes strong NP-hardness for the general Euclidean optimization problem, not membership of its unrestricted exact decision version.

If an FPTAS existed, take ε=1/(2kD), polynomially bounded reciprocal. For a yes instance its achieved matching cost ≥(1−ε)kD=kD−1/2, strictly above threshold kD−1. For no instances no solution achieves threshold. Evaluating the returned solution by an integer assignment algorithm decides balanced biclique in polynomial time. Hence no FPTAS unless P=NP. The gap vanishes with n and k, so this is not a constant-factor inapproximability statement.

### One dimension (for comparison; elementary prior)
For ordered points x_1<...<x_n on the line, EMD of size-k point sets sorted a_i,b_i is Σ_i|a_i−b_i|, by the standard uncrossing property of convex distance |·|. Each i-th order statistic lies in [x_i,x_{n−k+i}], so the maximum is exactly Σ_i(x_{n−k+i}−x_i), attained by k leftmost and k rightmost points. With disjointness and k≤n/2 they are disjoint. This is included only to distinguish the easy fixed one-dimensional case, not claimed as new.

## Scope
The proof addresses unrestricted variable-dimensional Euclidean metrics with even binary coordinates and integer distances. The dimension grows polynomially and cannot simply be projected to fixed planar dimension while retaining the gap. Thus fixed d≥2 source interpretation is unresolved by this proof. No claim external verification or priority beyond provisional screening.
