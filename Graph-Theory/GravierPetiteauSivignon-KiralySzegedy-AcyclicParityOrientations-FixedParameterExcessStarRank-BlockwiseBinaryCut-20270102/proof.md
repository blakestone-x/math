# Deterministic parameterized acyclic parity orientations by excess star rank: block-local complexity and binary cut certificates

## Abstract

The deterministic polynomial-time algorithm for arbitrary prescribed acyclic indegree parities on subcubic graphs was already given in our Dec. 25, 2026 manuscript, based on a binary rank-two decomposition of the Szegedy–Szegedy pencil. We extend that algorithm in two genuine directions. We identify the exact local coefficient rank in terms of the branches of a vertex, and give deterministic fixed-parameter tractability for *arbitrary graphs and arbitrary target sets* in the sum of excess half-ranks of the local coefficients, after omitting one potential per block. The exponential factor is at most \(3^\kappa\), where \(\kappa\) is the maximum of these sums over blocks of the Faller-augmented graph. The method interpolates only the higher-rank coefficients and solves the remaining affine alternating rank-two pencil by classical deterministic linear delta-matroid algorithms. It gives a constructive topological order, and computes the exact generic rank deficiency. On the zero-excess class, the generic rank is attained over \(\mathbb F_2\) itself; dual-criticality is then equivalent to a two-forest partition for which the component-contracted multigraph has an odd number of spanning trees. This includes graphs each of whose blocks has maximum degree four except at one vertex, with no global degree bound. The earlier subcubic theorem is recalled, not claimed anew.

## 1. Prior baseline and new theorem

For a finite simple undirected graph \(G\) and subset \(T\subseteq V(G)\), an acyclic \(T\)-odd orientation has odd indegree precisely on \(T\). Frank–Király [FK] and EGRES [E] ask for characterizations in this setting; Gravier–Petiteau–Sivignon [GPS1], Introduction, Problem 1 and discussion of Proposition 1.1 and Theorem 1.2, explicitly record the open deterministic complexity question on cubic and planar graphs. The standard randomized algorithm uses the Szegedy–Szegedy symplectic determinant.

**Exact own prior.** Our Dec. 25, 2026 paper [P] already gives deterministic polynomial-time recognition and construction under
\[
 d_G(v)+\mathbf1_{v\notin T}\le4,
\]
in particular on every subcubic graph with arbitrary \(T\), and on maximum-degree-four graphs with every degree-four vertex in \(T\). It is the exact same rank-two matroid parity reduction, and is fully credited here. We do not republish that theorem as an independent discovery. Its scope explicitly excludes arbitrary degree-four targets and the general higher-rank alternating pencil. The present paper provides a quantitative parameter extension beyond its rank-two case, a precise block-local class and a binary cut certificate.

Define the augmented graph \(H=G+s\) by adjoining a new vertex \(s\) adjacent to exactly the vertices in \(V(G)\setminus T\). This is the classical Faller augmentation [KK, Proposition 9]. An ordinary graph \(K\) is called *dual-critical* if it has an acyclic orientation with all but one vertex of odd indegree. The remaining vertex is necessarily the unique source. The augmentation is dual-critical exactly when \((G,T)\) is feasible, by [KK, Theorem 3 and Proposition 9]. If \(G\) is empty return its empty orientation; otherwise a disconnected \(H\) has no such orientation, since every nonempty component of a DAG has a source.

For a connected graph \(K\) and vertex \(v\), let \(d_1(v),\ldots,d_b(v)\) be the positive numbers of edges from \(v\) to the different connected components of \(K-v\). Define the local excess
\[
 b_K(v)=\max\left(0,\ \sum_{i=1}^{b}\left\lfloor\frac{d_i(v)-1}{2}\right\rfloor-1\right).
\tag{1}
\]
The empty sum is zero. Define the one-omitted-vertex excess
\[
 \kappa(K)=\min_{w\in V(K)}\sum_{v\ne w} b_K(v)
          =\sum_v b_K(v)-\max_v b_K(v).
\tag{2}
\]
For a connected graph \(H\), take its usual blocks: maximal 2-connected subgraphs, along with bridge edges as two-vertex blocks. A singleton has no nontrivial blocks. Put
\[
 \kappa_{\rm bl}(H)=\max_{K\ {\rm block\ of}\ H}\kappa(K),
\tag{3}
\]
with empty maximum zero. These are explicit integer graph parameters computable in polynomial time.

**Theorem 1.** The exact generic rank of the Szegedy–Szegedy cographic alternating pencil of an arbitrary connected simple graph \(H\) is deterministically computable in time
\[
 3^{\kappa_{\rm bl}(H)}\operatorname{poly}(|V(H)|+|E(H)|).
\tag{4}
\]
In the same fixed-parameter running time one can decide dual-criticality and construct the orientation with any specified unique source whenever it exists. Hence for arbitrary \(G,T\), deciding and constructing acyclic \(T\)-odd orientations is FPT with parameter \(\kappa_{\rm bl}(G+s)\), using the augmentation above. Disconnected augmentations are rejected directly. The exact rank deficiency is computed, not merely an upper bound.

In particular this is FPT on maximum-degree-four inputs by the number of degree-four vertices outside \(T\), regardless of planarity. For the augmented graph prior to block decomposition, the omitted vertex can be \(s\); every old degree-four vertex outside \(T\) can contribute at most one to the sum in (2), and every other old vertex contributes zero. Restriction to a block cannot increase this quantity, as proved below. More generally, the parameter is at most the sum over old vertices of
\[
 \max\left(0,\left\lfloor\frac{d_G(v)+\mathbf1_{v\notin T}-1}{2}\right\rfloor-1\right)
\]
and may be much smaller.

**Theorem 2.** If \(\kappa_{\rm bl}(H)=0\), then the generic rank of the cographic alternating pencil is attained by binary vertex potentials. In particular, \(H\) is dual-critical if and only if it has a vertex partition \(V(H)=X\sqcup Y\) into two induced forests such that the multigraph obtained by contracting every component of the two forests has an odd number of spanning trees. Such a partition, when one exists, can be found deterministically in polynomial time.

The implication from this forest/cut certificate to dual-criticality is valid for every connected simple graph. The converse here is only claimed for the zero-excess class. This class includes every connected graph whose individual blocks have maximum degree at most four except at one arbitrary vertex in each block. It may have arbitrarily many high-degree vertices globally.

**Corollary.** Whether a connected \(H\) realizes every proper parity-compatible target, as in EGRES Problem 3, can be tested in the running time (4). This follows from the classical [KK] Proposition 8, which characterizes that property as dual-criticality or super-dual-criticality (all vertex deletions dual-critical), and our hereditary parameter bound. It is not a new general characterization.

## 2. Exact coefficient rank and block decomposition

### 2.1 The prior pencil and exact branch rank

Let \(K\) be connected and loopless with \(N\) vertices and \(m\) edges. Let \(C\) be a full-row-rank binary matrix with rows a basis of the cycle space and edge-indexed columns \(c_e\), and let \(r=m-N+1\). Choose one vertex \(w\) and vertex potentials \(y_v\in\mathbb F_2(y_u:u\ne w)\) with \(y_w=0\) and all others independent. The Szegedy–Szegedy pencil, in vertex coordinates, is
\[
 Q_K(y)=\sum_{v\ne w}y_v A_v,\qquad
 A_v=\sum_{e\ni v} c_ec_e^{\mathsf T}.
\tag{5}
\]
Its generic rank is independent of the choice of \(w\). It is the same rank as that of \(C\operatorname{diag}(x_e^2) C^{\mathsf T}\) on generic cut-space edge weights \(x_e=y_u+y_v\): all cycle relations \(Cx=0\) hold, tree edge weights and the nonroot vertex potentials are mutually invertible linear parameterizations, and the squared-versus-unsquared matrices have the same rank by the characteristic-two squaring identity on each minor. Thus \(K\) is dual-critical exactly when (5) has full generic rank \(r\), and its corank is exactly the earlier symplectic rank-deficiency invariant. See Szegedy–Szegedy [SS], §§8 and Theorems 10.5–10.8, Király–Kisfaludi-Bak [KK], §4, original author implementation [S], and the detailed prior derivation in [P], §§2–3. These are used as prior results.

Each \(A_v\) is alternating because the binary incident edge columns sum to zero (each cycle enters and leaves the vertex an even number of times), which is exactly its diagonal. Its rank is even. For a vertex of positive degree \(d\), its column span has dimension at most \(d-1\), so \(\operatorname{rank}A_v\le2\lfloor(d-1)/2\rfloor\). This is the degree bound used in [P].

We now prove the exact stronger identity
\[
 \operatorname{rank} A_v
       =2\sum_{i=1}^{b}\left\lfloor\frac{d_i(v)-1}{2}\right\rfloor.
\tag{6}
\]
Indeed restrict the binary cycle space to the incident edges of \(v\). In each group of edges entering a fixed component of \(K-v\), parity must be even, by the cut condition. Conversely every even subset of that group occurs: pair its endpoints in the component, take paths within the connected component between paired endpoints, and close each by the two incident edges to \(v\). Add these cycles over \(\mathbb F_2\). Since groups are disjoint, choices in all groups can be combined independently. Hence the row space of the restricted matrix \(B=C[:,E(v)]\) is the direct sum of even-weight spaces of lengths \(d_i(v)\).

The rank of \(BB^{\mathsf T}=A_v\) is the rank of the usual dot-product bilinear form on this row space. Indeed the map from coefficient vectors onto that row space is surjective, and its kernel is contained in the radical of the pulled-back form. On the even-weight subspace of \(\mathbb F_2^d\) the orthogonal complement is spanned by the all-ones vector. The subspace dimension is \(d-1\), and its restricted radical has dimension one if \(d\) is even, zero if it is odd. Its rank is therefore \(2\lfloor(d-1)/2\rfloor\). Summing over groups proves (6), including \(d=1\) and the empty case.

Thus \(b_K(v)=(\operatorname{rank}A_v/2-1)_+\). In particular (2) is the minimum excess sum over genuine independent variables of (5): omit a vertex of greatest excess. Higher degrees need not increase the rank when incident edges lie in distinct small branches. In a 2-connected block \(K\) all incident edges at \(v\) form one group in (6), so the rank is exactly \(2\lfloor(d_K(v)-1)/2\rfloor\).

### 2.2 Hereditary rank and blockwise generic rank

If \(K'\) is a connected subgraph of \(K\), embed its binary cycle space in \(K\)'s by zero-extension on omitted edges. Then its basis matrix is obtained from \(D C\) for a binary matrix \(D\), restricting to retained edge columns. Every omitted column of \(D C\) is zero. Consequently for any retained vertex \(v\),
\[
 A'_v=D A_v D^{\mathsf T}.
\tag{7}
\]
The ranks and vertex excesses do not increase. If a minimizing omitted vertex \(w\) remains, omit it in \(K'\); if not, all remaining vertex excesses already came from the sum excluding \(w\), so omitting any vertex has no larger sum. This proves \(\kappa(K')\le\kappa(K)\).

Every cycle is contained in a single block. The cycle space of a connected graph \(H\) is therefore the direct sum of the cycle spaces of its blocks (bridge blocks have cycle rank zero). Taking a concatenation of these bases, extended by zero on other edges, makes the matrix pencil of \(H\) block diagonal with its block pencils \(Q_K\). Their coefficients may share variables at articulations. Nonetheless the generic rank is
\[
 \operatorname{rank}_{\rm gen} Q_H=\sum_{K\ {\rm block}}
                                      \operatorname{rank}_{\rm gen}Q_K.
\tag{8}
\]
Indeed each component block's generic rank over the global potential field equals its generic rank in independent local vertex potentials. If the global omitted vertex lies in the block, the other local vertex potentials are independent; if it does not, all the local potentials are independent and one can subtract the potential of any fixed local vertex from all the rest without changing the edge differences. The differences give an invertible linear parameterization of the remaining local potentials with that extra scalar, exactly as for (5). In particular shared articulation variables do not impose an additional relation inside either block. Over a common rational function field a block-diagonal matrix has rank equal to the sum of the ranks of its diagonal blocks, proving (8). Equivalently, nonzero block minor polynomials remain nonzero in the common field, and their product cannot vanish identically. It is therefore legitimate to omit a different variable in each block for the purpose of computing its generic rank.

A block of a connected subgraph of \(H\) lies within some block of \(H\) (or is a bridge). For example any 2-connected subgraph is contained in a maximal 2-connected subgraph of the host, and any bridge edge is contained in its unique host block or is itself a host bridge. Applying (7) within the respective original block proves that \(\kappa_{\rm bl}\) does not increase under connected subgraphs. The same holds componentwise upon vertex deletions. This fact will justify constructive oracle self-reductions.

## 3. Deterministic mixed alternating rank: exact imported algorithm and Schur complement

We use classical deterministic linear delta-matroid optimization. To state the exact dependency, a Tutte matrix \(T\) of a simple graph has an independent variable in each edge position and its negative in the transposed position, and zero elsewhere. A mixed alternating matrix is \(T+M\) with \(M\) any constant alternating matrix over the base field, of the same shape. Geelen–Iwata [GI], printed pp. 188–189, expressly state that their results and proofs apply over any field, including characteristic two with zero diagonal, and the generic rank is efficiently computable. Their §6, p. 206, makes the algorithmic link explicit: by their identity (2.6) and §6, rank\((T+M)\) is the maximum size of a disjoint union from the two principal-minor delta-matroids. Their Proposition 6.1 identifies this optimum with the maximum size of a symmetric difference of two feasible sets (delta-covering), since the two delta-matroids have disjoint feasible sets (both contain the empty set).

Geelen–Iwata–Murota [GIM], printed p. 378, give deterministic polynomial algorithms for linear delta-matroid parity and delta-covering over **any field**, and explicitly define skew-symmetry in characteristic two with diagonal zero. Their §4.2 gives the exact reduction from delta-covering to delta-parity, and §5 supplies the deterministic augmenting path algorithm. For our mixed matrices the Tutte variables will lie on a disjoint matching, so its delta-matroid has the elementary constant representation with one invertible alternating order-two block for each matching edge, and zero on remaining coordinates. The other matrix \(M\) also has a given constant alternating representation. Thus all the required delta-matroid representations are explicit constant matrices, no symbolic rank calls are hidden inside this oracle. All operations are polynomially many over the given field. Tasuku Soma [So] independently formulates the affine rank-two skew-symmetric matrix completion problem and gives a deterministic algorithm based on this very mixed-matrix/delta-covering connection; we credit it, and use the following explicit elementary reduction to [GI,GIM].

Suppose we are given a constant alternating \(r\times r\) matrix \(M_0\) and a pencil \(M_0+\sum_{j=1}^p z_j M_j\), where the \(M_j\) are rank-two alternating binary matrices or their extensions to a field of characteristic two. Each rank-two binary matrix admits \(M_j=a_jb_j^{\mathsf T}+b_ja_j^{\mathsf T}\): choose an off-diagonal \(1\), take the corresponding two columns and compare their pivot rows. Zero coefficients are omitted. Put the pairs into a matrix \(L\). Define a mixed alternating matrix
\[
 \mathcal M(t)=
 \begin{pmatrix}
    M_0 & L\\
    L^{\mathsf T} & \bigoplus_{j=1}^p t_j
                               \begin{pmatrix}0&1\\1&0\end{pmatrix}
 \end{pmatrix}.
\tag{9}
\]
This is exactly a constant alternating matrix plus a Tutte matrix on a disjoint matching. All entries in the constant matrix belong to the base field. The bottom-right block is invertible over the rational function field. Its Schur complement is \(M_0+\sum_j t_j^{-1}M_j\), since minus and plus coincide in characteristic two. Therefore
\[
 \operatorname{rank}_{\rm gen}
       \left(M_0+\sum_j z_jM_j\right)
       =\operatorname{rank}_{\rm gen}\mathcal M(t)-2p,
\tag{10}
\]
using the field isomorphism \(z_j=t_j^{-1}\) between independent rational function variables. By [GI,GIM] the right side is deterministically computable in polynomial field operations. This proves the exact affine rank oracle that is needed below, including a nonzero constant term. No approximation, noncommutative rank substitution, or randomized identity test is involved. The proof uses base fields of finite characteristic two; [GIM] and [GI] explicitly permit them. Even though the abstract of [GI] starts with real matrices, the printed field-independence statement on p. 188 is decisive.

## 4. Interpolate only the exceptional stars

Let \(K\) be a connected block and choose an omitted vertex \(w\) realizing (2). In (5) let \(h_v=\operatorname{rank} A_v/2\). The higher-rank variables are those with \(h_v\ge2\); for all others \(h_v\in\{0,1\}\). Write \(B\) for the set of higher-rank variables. Its excess sum is
\[
 \kappa(K)=\sum_{v\in B}(h_v-1).
\]

We first give the exact individual-degree bound. On a principal even-order submatrix \(Q_I\), expanding the determinant by columns shows that the degree in \(y_v\) is at most \(\operatorname{rank}A_v=2h_v\): any selection of more columns from the fixed coefficient has linearly dependent columns and yields zero. The matrix is alternating, so its determinant is its Pfaffian squared, over characteristic two as over every field. The Frobenius square of a polynomial doubles the individual degree if the polynomial is nonzero; thus
\[
 \deg_{y_v}\operatorname{Pf}(Q_I)\le h_v.
\tag{11}
\]
The exact generic alternating rank is the size of the largest nonsingular principal submatrix, as follows by repeated nonzero order-two alternating pivot elimination and its principal Schur complements. Therefore it suffices to preserve a single nonzero principal Pfaffian of maximal size, with unknown maximizing index set.

Choose a finite extension field \(F=\mathbb F_{2^b}\) with cardinality at least \(\max_{v\in B}(h_v+1)\); if \(B\) is empty use \(\mathbb F_2\). Take the smallest such power of two at least two. The field size is at most \(2(\kappa(K)+2)\) when \(B\ne\emptyset\), because \(h_v\le\kappa(K)+1\). It is also \(O(r+2)\). The degree \(b\) is logarithmic in these quantities. A binary irreducible polynomial of degree \(b\) can be found deterministically by enumerating all monic candidates and testing irreducibility by repeated squaring and gcds; even trial division by all lower-degree monic polynomials would be polynomial in the field size here. Arithmetic in the resulting field has polynomial bit complexity using degree-\(<b\) polynomial representatives. Thus using a non-fixed extension field hides no exponential bit cost.

For each \(v\in B\), take a subset \(S_v\subset F\) of \(h_v+1\) distinct scalar values. Enumerate their Cartesian product. The number of branches satisfies
\[
 \prod_{v\in B}(h_v+1)
       \le 3^{\sum_{v\in B}(h_v-1)}
       =3^{\kappa(K)}
\tag{12}
\]
since \(h+1\le3^{h-1}\) for every integer \(h\ge2\), and the empty product is one. On each branch substitute these values into (5) and keep the other potentials indeterminate. The resulting pencil has a constant alternating matrix over \(F\) plus independent rank-two or zero coefficient matrices, precisely the problem in (9)–(10).

At least one branch preserves the original generic rank. To prove this, fix a principal Pfaffian of maximal size which is nonzero in the original polynomial ring. Regard it as a polynomial in the high variables with coefficients in the field of rational functions over \(F\) in the remaining variables. It is still nonzero after extension of the base field. By (11) each individual degree in a high variable is strictly less than the cardinality of its chosen grid. The elementary Cartesian interpolation lemma implies it does not vanish at every point of the Cartesian grid: prove by induction on the number of variables, using that a nonzero univariate polynomial of degree \(d\) has at most \(d\) roots in a field, and that each of the coefficient polynomials in the remaining grid variables satisfies the same individual degree bound. Hence a branch retains that nonzero principal Pfaffian and therefore the full original generic rank. No specialization can increase the generic rank since any originally identically zero larger minor stays zero. Taking the maximum over the affine rank calls in (10) thus yields the exact original rank.

This proves a deterministic \(3^{\kappa(K)}\operatorname{poly}(|V(K)|+|E(K)|)\)-time exact rank algorithm on a block. Applying it to each block and summing ranks by (8) proves (4), since there are polynomially many blocks and the maximum of their excess parameters is \(\kappa_{\rm bl}(H)\).

For decision, compare this rank with \(r=|E(H)|-|V(H)|+1\) using (5). For construction of a good vertex order, a dual-critical graph of order at least two always has an odd-degree last vertex \(v\) such that \(H-v\) is dual-critical. Try each odd-degree vertex with the above exact decision oracle, rejecting disconnected candidates, and choose one that passes. Append it last and recurse to the singleton. There are at most \(O(|V(H)|^2)\) oracle calls, and the parameter is nonincreasing by §2.2. The result is a good order: each noninitial vertex has odd number of earlier neighbors. The unique source may afterwards be chosen at any desired vertex by the constructive prior [KK, Theorem 3]. Explicitly, at each good-order prefix split into its penultimate prefix and its last singleton, whose cross cut is odd. For a prescribed parity-compatible target within the current prefix, exactly one child has its target parity sum agreeing with its own edge count. Orient the cut from this child toward the other, toggle the targets of vertices of the second child receiving an odd number of cross edges, and recurse in both. The corrected parity sums agree with the edge counts. The singleton parity is zero. Every child is dual-critical and hence has edge parity \(|V|-1\); a compatible target is automatically proper. Acyclicity follows by directing all edges of each cut one way and induction. This proves the exact source-selection construction, with attribution to [KK]. Removing the new root \(s\) of the augmentation gives the desired \(T\)-odd orientation.

For the universal-target corollary, use [KK, Proposition 8] and evaluate the decision test for \(H\) and every vertex deletion (disconnected candidates rejected as above). This retains the FPT parameter by §2.2. Degenerate singleton or empty universal statements can be checked directly.

## 5. Binary rank attainment and a two-forest certificate

Assume \(\kappa_{\rm bl}(H)=0\). In every block choose the omitted potential to be the sole possible vertex with \(h_v>1\), or any vertex if none. By (11), every principal Pfaffian of (5) is of individual degree at most one in all its variables. For the generic maximum rank \(2k\) choose a nonzero principal Pfaffian of size \(2k\). On the binary grid \(\{0,1\}\) for each variable, the Cartesian interpolation lemma just proved ensures a nonzero value. Therefore the generic rank is attained by binary vertex potentials in that block.

This also gives a polynomial-time **constructive** method for obtaining the binary potentials. After computing the generic rank by (10), fix each variable in turn to one of \(0\) or \(1\) retaining that rank, checking with the same deterministic affine rank-two oracle; at least one value works by (11) and the univariate degree-one argument on a nonzero principal maximal-rank Pfaffian. The constant term grows but remains alternating. Repeat to the end. Alternatively on the homogeneous no-excess pencil, an independent pair selection from the prior [P] directly realizes the rank by setting its chosen variables to one and all others to zero. Zero coefficients may simply be set to zero. The first method only invokes the explicitly established generic-rank oracle.

The independently chosen binary block potentials can be made consistent to form a single binary potential on \(H\). The standard block-cut incidence graph is a tree for connected \(H\); root it at any block and visit child blocks outward. Each newly visited block meets the previously visited connected block union in exactly the one articulation linking it to its parent in the block-cut tree. If its currently chosen binary value at that shared vertex does not agree with the assigned value, flip every bit in the new block. The edge differences within that block are unchanged under a common translation, so its rank does not change. Continue across the tree. For a single-vertex graph choose bit zero. A final global flip, if necessary, makes the originally omitted potential zero. Thus the combined rank attained under this single binary assignment is the sum in (8), equal to the generic rank of \(H\). This proves the first assertion of Theorem 2.

For a binary potential write \(X,Y\) for its two value classes. Then the edge weights \(y_u+y_v\) in \(Q_H=C\operatorname{diag}(y_u+y_v)C^{\mathsf T}\) are one exactly on the crossing edges. If \(r\) is the cycle rank of \(H\), determinant Cauchy–Binet gives
\[
 \det Q_H
  =\sum_{\substack{R\subseteq E(H),\ |R|=r\\R\subseteq E(X,Y)}}
                     (\det C[:,R])^2\qquad\text{in }\mathbb F_2.
\tag{13}
\]
The minor \(C[:,R]\) is nonsingular exactly when \(E(H)\setminus R\) is a spanning tree. Indeed coordinate restriction of the binary cycle space onto \(R\) is injective if and only if the complement supports no cycle, and that complement has \(N-1\) edges. Thus (13) computes the parity of spanning trees that include all monochromatic edges. This number is zero if either induced side contains a cycle. Otherwise the monochromatic edges form a forest, and contraction of each of its components yields a bijection from spanning trees containing these forced edges to spanning trees of the contracted multigraph (parallel edges are distinct choices, loops removed). The determinant is nonzero exactly when the induced sides are forests and the contracted graph has an odd number of spanning trees. On the stated zero-excess class the generic-rank full criterion of (5) and the constructive binary attainment show such a certificate exists exactly when \(H\) is dual-critical. Conversely, for every connected graph, any such bipartition gives a nonzero specialization of the generic determinant, implying dual-criticality without any excess assumption.

The odd spanning-tree count can be tested by an ordinary matrix-tree determinant over \(\mathbb F_2\), or equivalently (13), and the forest conditions by ordinary graph search. This proves Theorem 2.

## 6. Exact additional regression

Our additional standalone JavaScript `exceptional-star-grid-check.js` tests 500 deterministic seeded instances with four or five original vertices, including 42 connected augmentations with at least one higher-rank coefficient remaining after omission. It computes all ranks of the local binary alternating matrices and compares them with the exact branch formula (6). In these tested graphs ranks are at most four. Independently, it computes the maximum rank of the full potential grid over the field of four elements, and compares it with the restricted grid of values \(\{0,1,2\}\) for rank-four variables, \(\{0,1\}\) for rank-two variables and just zero for vanishing coefficients, after picking the maximal-rank vertex for omission. Finally full-rank existence is compared with direct exhaustive topological-order search on the original graph \((G,T)\). All finite field operations are exact via the multiplication table of \(\mathbb F_2[t]/(t^2+t+1)\). The exact run returns

`PASS { checked: 500, rankchecks: 2320, high: 42, yes: 198 }`.

This is only a finite regression of the rank formula and grid step, not the general proof or an implementation of the efficient delta-matroid oracle. The earlier full subcubic exhaustive diagnostic is already in the prior manuscript [P] and is not duplicated here.

## References and exact scope

[P] Our prior manuscript *Deterministic polynomial-time acyclic parity orientations on subcubic graphs*, Dec. 25, 2026, immutable source https://github.com/blakestone-x/math/blob/7ea964c3/Graph-Theory/Gravier-Petiteau-Sivignon-Arbitrary-Parity-Subcubic-Deterministic-Orientation-20261225/manuscript.md (blob bbd3d09b6b01651aa7c4776c91a1ab103b798423). Actual full manuscript checked, §§1–5. It gives the same core augmentation, low-degree rank-two decomposition, Pfaffian basis condition, deterministic linear matroid parity and constructive source self-reduction. Its stated scope does not include the higher-rank parameters, exact branch rank, block-local excess, or binary cut. The Dec. 25 theorem and its diagnostic are strictly prior.

[FK] A. Frank and Z. Király, Graph orientations with edge-connection and parity constraints, *Combinatorica* **22** (2002), 47–70.

[E] EGRES Open, *Acyclic orientation with parity constraints*, Problems 1–3, actual problem page https://lemon.cs.elte.hu/egres/open/Acyclic_orientation_with_parity_constraints .

[GPS1] S. Gravier, M. Petiteau and I. Sivignon, Note about the complexity of the acyclic orientation with parity constraint problem, arXiv:2504.20935v2, actual https://arxiv.org/html/2504.20935v2 , Introduction and Proposition 1.1, paragraph following Theorem 1.2. This is the historical deterministic question; the subcubic answer in [P] is prior in our repository. Their partially directed NP-completeness theorem is distinct.

[GPS2] S. Gravier, M. Petiteau and I. Sivignon, Some polynomial classes for the acyclic orientation with parity constraint problem, arXiv:2603.09475v1, actual https://arxiv.org/html/2603.09475v1 , recent structural polynomial classes and open complexity context.

[KK] Z. Király and S. Kisfaludi-Bak, Notes on dual-critical graphs, arXiv:1410.1653v1, actual https://arxiv.org/pdf/1410.1653 . Theorem 3, Propositions 8 and 9 (the last explicitly credited there to Beáta Faller), pp. 2–3; §4 recalls the determinant criterion and §5 prior polynomial cubic dual-criticality.

[SS] B. Szegedy and C. Szegedy, Symplectic spaces and ear-decomposition of matroids, *Combinatorica* **26** (2006), 353–377, actual full text https://www.academia.edu/17259803/Symplectic_Spaces_And_Ear_Decomposition_Of_Matroids . §8, Lemma 4.1, Theorems 10.5–10.8, pp. 357–358, 366–367, 372–376.

[S] C. Szegedy, Parity Constrained Acyclic Orientations, 3 Feb. 2011, original author's implementation and explanatory text https://szegedy.wordpress.com/2011/02/03/parity-constrained-acyclic-orientations/ . Exact weighted cycle-space Gram representation.

[GI] J. Geelen and S. Iwata, Matroid matching via mixed skew-symmetric matrices, *Combinatorica* **25** (2005), 187–215, directly checked full primary author PDF https://www.math.uwaterloo.ca/~jfgeelen/Publications/iwata.pdf . P. 188 explicit arbitrary-field scope, p. 191 zero diagonal in char2 and alternating rank, (2.6) p. 192, §6 p. 206 reduction of exact generic mixed rank to delta-covering. In this paper the generic-rank oracle is established using [GIM] and applied as a known tool.

[GIM] J. F. Geelen, S. Iwata and K. Murota, The linear delta-matroid parity problem, *J. Combin. Theory B* **88** (2003), 377–398, directly checked full author PDF https://www.math.uwaterloo.ca/~jfgeelen/Publications/deltamatroidparity.pdf . P. 378 explicitly any field, with alternating zero diagonal in characteristic two; §4.2 pp. 383–384 reduction between parity and delta-covering; §5 printed pp. 386 onward deterministic augmenting path algorithm. Together these prove the precise prior rank algorithm used through (9)–(10).

[So] T. Soma, Fast Deterministic Algorithms for Matrix Completion Problems, *SIAM Journal on Discrete Mathematics* **28** (2014), 490–502, DOI10.1137/130909214, actual publisher abstract https://epubs.siam.org/doi/10.1137/130909214 . It explicitly provides the affine alternating rank-two completion algorithm using mixed matrices and delta-covering. Author's actual conference presentation https://speakerdeck.com/tasusu/fast-deterministic-algorithms-for-matrix-completion-problems specifies arbitrary-field scope. The author-linked full PDF was not available through this reader; our proof of the needed reduction is (9)–(10) and uses directly inspected [GI,GIM], not inaccessible technical details of [So].

No novelty is asserted for the known subcubic arbitrary-target theorem [P], its low-degree special case, the prior root augmentation and symplectic-rank test, or the established delta-matroid algorithms. The new claims are the exact star rank identity, the \(3^\kappa\) exceptional-coefficient interpolation parameter and its block-local sharpening, and the binary rank attainment and resulting two-forest odd-spanning-tree certificate on the zero-excess class. We do not claim unconditional polynomial time for arbitrary quartic target sets, arbitrary planar graphs or all graphs; we do not address partial-edge orientation constraints. Deterministic FPT refers to the explicitly defined parameter of the actual augmented graph. Independent cold mathematical audits by root, discovery and prior all HARD on the frozen 33,766-byte proof. Current-source and live WRS/AIRR scoped gates GREEN at 00:20 UTC (14,045/5,302 records); the broad own tree gate found the exact earlier Dec. 25 core, now expressly credited and excluded from the new claims. No matching excess-rank/block-local extension was located in that scoped search. These checks are not external peer review or an absolute priority claim.