# Exact distance completion is W[1]-hard near chordal graphs: a unique star-shaped optimal fill

January 1, 2027. Candidate for independent review.

## Abstract

Fomin, Golovach, Ramanujan and Saurabh asked in SoCG 2026 whether exact \(d\)-dimensional Euclidean distance matrix completion is fixed-parameter tractable in the target dimension and minimum chordal fill-in together. We give a W[1]-hardness proof, with an ETH lower bound ruling out sublinear-in-fill-in exponents in the input size. The hardness holds even when a unique optimal chordal fill is given, consists of edges all incident with a single vertex, has size \(k\), and the target dimension is \(d=k+2\). The completed graph consists of a central clique with private single-vertex extensions and one two-vertex extension. The same construction resolves negatively, subject to the standard complexity assumption, the full-version questions for vertex-cover number and for tree-depth jointly with dimension, with vertex-cover number exactly \(k+3\) and tree-depth at most \(k+4\). Every specified squared distance is a strictly positive rational number, and common rescaling makes them positive integers. The core reduction realizes a rational sphere-polytope feasibility problem with one variable vertex. Two private anchor vertices fix its residual components while leaving its projection on a prescribed sphere; one more private vertex encodes an arbitrary supporting halfspace by a circle-intersection condition. All unknown fill distances occur at the single variable vertex. We credit and specialize the earlier W[1]-hardness of norm maximization by Knauer–König–Werner and give a direct rational planar-polygon construction for its exact Euclidean case. The result leaves the unbounded-target-dimension distance completion problem outside its scope.

## 1. Source and precise statements

Let \(G=(V,E)\) be a finite simple graph, and let \(d_{uv}\in\mathbb Q_{>0}\) for each \(uv\in E\) specify a *squared* distance. The exact \(D\)-Euclidean Distance Matrix Completion problem, abbreviated \(D\)-EDMC, asks if points \(p_v\in\mathbb R^D\) exist with
\[
                  \|p_u-p_v\|_2^2=d_{uv}\quad(uv\in E).
\]
We use \(D\) temporarily for the target dimension to distinguish it from squared-distance data. Unspecified pairs are unrestricted; coincident points on them are permitted in the usual EDM formulation. We explicitly ensure even the exhibited yes witnesses can be chosen with distinct points, so that no conclusion depends on permitting specified zero distances.

The fill-in number \(\operatorname{fill}(G)\) is the minimum size of a set of nonedges whose addition makes \(G\) chordal (no induced cycle of length at least four). The vertex-cover number \(\operatorname{vc}(G)\) is the minimum number of vertices meeting every edge, and the tree-depth \(\operatorname{td}(G)\) is the least height of a rooted forest whose ancestor closure contains \(G\).

The exact problem and the corresponding parameterization are taken from F.V. Fomin, P.A. Golovach, M.S. Ramanujan, S. Saurabh [1], *Algorithms for Euclidean Distance Matrix Completion: Exploiting Proximity to Triviality*, SoCG 2026, LIPIcs 367, 49:1–49:15, DOI10.4230/LIPIcs.SoCG.2026.49. In the published §5 following Theorem 13, they explicitly ask whether the problem is FPT in \(D\) and \(k=\operatorname{fill}(G)\) jointly. The full version, arXiv:2603.19447v1, §5, additionally asks whether the problem is FPT or W[1]-hard for vertex-cover number and raises the joint tree-depth/dimension parameterization. The existing Theorem 13 gives a runtime whose exponent depends on the fill-in parameter. We use their stated squared-distance and dimension-bounded formulation, not the different question of embeddability in an arbitrary sufficiently large dimension. The main joint-fill question is also Townsend's NLA open problem RA-65 [2].

**Theorem 1.** Exact \(D\)-EDMC is W[1]-hard parameterized by \(D+\operatorname{fill}(G)\). This remains true on instances satisfying all of the following:

* \(k=\operatorname{fill}(G)\), \(D=k+2\);
* a unique optimal chordal fill set of size \(k\) is given with the input, all its edges incident with one vertex;
* after adding this fill, there is a clique of \(k+2\) vertices to which all other vertices are adjacent, and the remaining graph consists of an independent set and a single additional disjoint edge;
* \(\operatorname{vc}(G)=k+3\), \(\operatorname{td}(G)\le k+4\);
* all specified squared distances are positive rational numbers; equivalently the hardness persists for positive integer squared distances of polynomial binary input length.

Therefore the first two parameterized questions in [1, full version §5] have negative answers unless FPT=W[1], and \(D\)-EDMC is W[1]-hard parameterized by \(D+\operatorname{td}(G)\) as well. These assertions hold even when supplied optimal fill and vertex-cover sets are part of the input.

**Theorem 2 (matching exponent obstruction).** Under ETH, there is no exact algorithm for the stated subclass in time \(f(D,k)N^{o(k)}\), where \(N\) is binary input length and \(f\) is any computable function. Since \(D=k+2\) here, this also excludes \(f(D,k)N^{o(D)}\), including in the presence of the supplied unique optimal fill. In particular the polynomial exponent in the known XP bound cannot generally be replaced by a constant independent of both parameters under FPT\(\ne\)W[1]. The ETH assertion concerns asymptotic order of the exponent and does not identify its best numerical constant.

We next prove both theorems by a small, explicit distance gadget for rational sphere-polytope feasibility, then supply the standard hardness source and the size analysis.

## 2. A general rational sphere-polytope-to-distance reduction

Let
\[
 \mathcal P=\{x\in\mathbb R^m:c_j\cdot x\le b_j,\ j\in[J]\}
\]
be a rational halfspace-presented polytope, and let \(\gamma\in\mathbb Q_{>0}\). We build an instance in dimension \(D=m+2\) that is realizable if and only if
\[
                     \exists x\in\mathcal P:\quad\|x\|_2^2=\gamma.
                                                               \tag{1}
\]
The construction itself works for any finite rational inequality system, whether bounded or not. When \(0\in\mathcal P\) and \(\mathcal P\) is compact, (1) is exactly the question \(\max_{x\in\mathcal P}\|x\|_2^2\ge\gamma\), by homothetic contraction of a maximizer towards zero.

We refer to the first \(m\) coordinates in \(\mathbb R^{m+2}\) as the base coordinates and the remaining two as the residual plane. All edges and squared lengths below are part of the input; all pairs not named are unspecified. Vertex labels \(A_i\) are distinct, regardless of the notation for their intended positions.

### 2.1. Base simplex and one variable point

Take \(m+1\) anchor vertices \(A_0,A_1,\ldots,A_m\). Make them a clique with specified distances from the standard simplex
\[
 A_0=(0,0,0),\qquad A_i=(e_i,0,0)\quad(1\le i\le m).
                                                               \tag{2}
\]
That is, \(d_{A_0 A_i}=1\), and \(d_{A_i A_h}=2\) for \(1\le i<h\le m\). In any realization in dimension \(m+2\), we can assume (2) by a single Euclidean isometry. Indeed the \(m\) vectors from \(A_0\) have inner products given by the distance polarization identity, which are zero off diagonal and one on diagonal. Thus their ordered orthonormal frame extends to an orthonormal basis of the target space.

Add a variable vertex \(V\), specify just its squared distance to the base origin,
\[
                         d_{VA_0}=\gamma+1,                    \tag{3}
\]
and leave every \(VA_i\) with \(i\ge1\) unspecified. We will subsequently specify edges from \(V\) to added private vertices, but none of these \(m\) base edges.

### 2.2. Fix the two residual components exactly

Add two private vertices \(T_1,T_2\). Both are connected by specified edges to every \(A_i\) and to one another. Use the lengths of the positions
\[
                  T_1=(0,1,0),\qquad T_2=(0,0,1).
\]
Thus each has squared norm one from \(A_0\), squared distance two from every other \(A_i\), and \(d_{T_1T_2}=2\). In any realization after (2), their projections onto the first \(m\) coordinates vanish and their residual components are orthonormal. This follows from the same polarization identity and their norms. A common rotation or reflection in the residual plane, leaving (2) fixed, puts them at precisely the displayed two positions. Thus all the anchor and private-\(T\) data are consistent, without fixing any base coordinate of \(V\).

Specify two more edges
\[
                         d_{VT_1}=\gamma,\qquad
                         d_{VT_2}=\gamma+2.                   \tag{4}
\]
Using (3) and the known squared norms and positions of the \(T\)'s, polarization forces the last coordinates of \(V\) to be \(1\) and \(0\), respectively. Indeed
\[
 2 V\cdot T_1=(\gamma+1)+1-\gamma=2,\quad
 2 V\cdot T_2=(\gamma+1)+1-(\gamma+2)=0.
\]
Consequently in every realization the variable point must have exactly the form
\[
                  V=(x,1,0),\qquad \|x\|_2^2=\gamma.           \tag{5}
\]
There is no extra residual coordinate in dimension \(m+2\), so the norm condition here is an equality, not merely an upper bound.

Conversely for every base coordinate vector \(x\) on the sphere of squared radius \(\gamma\), formulas (2), (5) and the chosen \(T\) positions realize all specified distances so far. This proves the precise sphere constraint independent of the polytope inequalities.

### 2.3. One independent private point encodes one halfspace

For each \(j\), choose a positive rational number \(R_j\) such that
\[
 R_j\ge 1+|b_j|+(1+\gamma)\sum_{\ell=1}^m|c_{j,\ell}|.           \tag{6}
\]
All these choices can be made deterministically using rational arithmetic. We may, and will, choose the \(R_j\)'s distinct and strictly greater than one, by successively adding nonnegative amounts no larger than \(J\) if necessary. Their bit sizes remain polynomial in the input length. Introduce a private vertex \(Q_j\) connected to every base anchor \(A_i\) and to \(V\), but to neither \(T_1,T_2\) nor any other private \(Q\)-vertex.

Specify its anchor distances so that
\[
 d_{Q_j A_0}=\|c_j\|_2^2+R_j^2,\qquad
 d_{Q_j A_i}=\|c_j-e_i\|_2^2+R_j^2\quad(1\le i\le m).          \tag{7}
\]
These are rational squared distances. By subtracting the first equation of (7) from the others and using (2), any realizing point has base projection precisely \(c_j\), and (7) fixes the squared residual norm to \(R_j^2\). Thus its possible positions before the \(V\)-edge condition are exactly
\[
                      Q_j=(c_j,u_j,v_j),\qquad
                         u_j^2+v_j^2=R_j^2.                   \tag{8}
\]
Finally specify the squared distance to \(V\) as
\[
 d_{Q_j V}=\gamma+1+\|c_j\|_2^2+R_j^2-2(b_j-R_j).             \tag{9}
\]
On substituting (5) and (8), equality in (9) is equivalent to
\[
                              c_j\cdot x+u_j=b_j-R_j .
                                                               \tag{10}
\]
The attainable values of \(u_j\) on the circle in (8) are the entire interval \([-R_j,R_j]\), with a corresponding real second coordinate even at its endpoints. Thus for a fixed \(x\) in (5), this private vertex has a realization exactly when
\[
                         b_j-2R_j\le c_j\cdot x\le b_j.         \tag{11}
\]
The lower inequality is automatic on the sphere: by Cauchy–Schwarz
\[
 c_j\cdot x\ge -\sqrt\gamma\,\|c_j\|_2
 \ge -(1+\gamma)\sum_{\ell=1}^m |c_{j,\ell}|,
\]
and the choice (6) is stronger than the needed \(b_j-2R_j\le -(1+\gamma)\sum_\ell |c_{j,\ell}|\). Therefore (11) is equivalent to precisely the original halfspace \(c_j\cdot x\le b_j\). No approximation of the boundary and no strict inequality are involved.

There are no specified edges between different \(Q_j\)'s, or between the \(Q\)'s and the \(T\)'s. Thus their residual circle choices in (8) can be made independently in the same two-dimensional residual plane, after one single \(x\) satisfying the full inequality system has been chosen. This is not a claim that they need independent orthogonal dimensions. All use exactly the same two coordinates with no cross-constraints. Conversely in every full realization each edge condition forces its corresponding halfspace separately. Together with (5), the equivalence to (1) follows.

### 2.4. Strict positivity and binary input size

All specified distances in (2)–(4) are strictly positive since \(\gamma>0\). Those in (7) are strictly positive since \(R_j>1\). In (9) we have
\[
 d_{Q_j V}=\gamma+1+\|c_j\|^2+R_j^2+2R_j-2b_j
 \ge \gamma+1+\|c_j\|^2+R_j^2+2(R_j-|b_j|)>0
\]
by (6). Hence the input satisfies even the stricter convention of positive specified off-diagonal distances.

The base vertices in (2) are distinct; the \(T\)'s are distinct and have residual norm one in different directions. The point \(V\) in (5) has residual norm one but nonzero base projection since \(\gamma>0\), so is distinct from all anchors and the two \(T\)'s. Each \(Q_j\) has residual norm \(R_j>1\), and the choices may be distinct across the \(Q\)'s, so the exhibited yes realization has distinct labelled points even on all unspecified pairs. The construction does not rely on collapsing vertices.

All squared distances are obtained from the halfspace coefficients by a polynomial number of exact rational additions, multiplications and squares, with polynomially bounded binary length. The number of vertices is \(m+4+J\) before padding. The size of a dense or sparse partial matrix representation is polynomial in the original halfspace encoding size, with one universal polynomial exponent; allowing parameter dependence only makes the conclusion weaker. If positive integer squared distances are desired, take a common positive integer multiple of the rational denominators. Its binary length is at most the sum of the denominator binary lengths, and multiplication of all specified squared distances by this constant preserves exact realizability by common scaling of positions by its real square root. There is no requirement that the underlying Euclidean distances themselves be rational, which is not the squared-distance problem of [1]. We do not assert such a stronger requirement.

## 3. Graph structure: exact fill-in and vertex cover

We describe the exact specified-entry graph even when \(\mathcal P\) and its inequality list are very small. Add \(m+4\) further private \(Q\)-vertices for the vacuous halfspaces \(0\cdot x\le0\) (with the same recipe (6)–(9)). Choose their radii positive, greater than one, and distinct from each other and all previous radii; for example take consecutive integers larger than the previous radii. In every realization (5), these dummy constraints are feasible by taking their residual vectors to be \((-R_j,0)\). All their specified lengths remain strictly positive, and their distinct norms ensure they can all be distinct. Thus they impose no new constraint on the sphere.

The graph now consists of the base anchors \(A=\{A_0,\ldots,A_m\}\), the variable point \(V\), the two \(T\)-vertices, and all original and dummy \(Q\)-vertices. Its edges are exactly:

* all pairs within \(A\);
* \(VA_0\);
* all \(AT\), all \(AQ\), and all \(VT,VQ\) pairs;
* the single pair \(T_1T_2\).

There are no \(TQ\) edges or \(QQ\) edges. In particular the \(m\) pairs \(VA_i\) for \(i\ge1\) are nonedges.

Add precisely those \(m\) nonedges. Then \(A\cup\{V\}\) is a clique on \(m+2\) vertices, each remaining vertex is adjacent to the entire clique, and the remaining graph has only the edge \(T_1T_2\). This supergraph is chordal: delete all \(Q\)-vertices first (each has a clique as its neighborhood), then either \(T_1,T_2\) (each time its remaining neighborhood is a clique), then the remaining central clique. This is a perfect elimination order. Hence \(\operatorname{fill}(G)\le m\).

Conversely suppose any chordal supergraph is obtained by adding at most \(m\) edges, and suppose some original nonedge \(VA_i\), \(i\ge1\), is not added. For any distinct dummy vertices \(Q_s,Q_t\), the cyclic ordering
\[
                         V,\ Q_s,\ A_i,\ Q_t
\]
has all four consecutive edges in the original graph. Its only two possible chords are \(VA_i\) and \(Q_sQ_t\). If \(VA_i\) is still absent, chordality requires \(Q_sQ_t\) to be added. This argument applies to every dummy pair, so their entire clique would require at least \(\binom{m+4}{2}>m\) new edges, impossible. Thus every fill of size at most \(m\) must contain every one of the \(m\) missing base-to-\(V\) edges. Since adding exactly these works, the optimal fill is unique and its size is exactly \(m\). The entire optimal fill set is known at construction time and can be supplied with the instance.

A vertex cover of size \(m+3\) is \(A\cup\{V,T_1\}\); all original edges meet it. In any vertex cover missing even one of the \(m+2\) central vertices in \(A\cup\{V\}\), every dummy \(Q\)-vertex must be present, because each is adjacent to that omitted central vertex. There are \(m+4>m+3\) dummies. Therefore every minimum vertex cover must contain all \(m+2\) central vertices and at least one of \(T_1,T_2\) to cover their mutual edge. This proves the exact equality \(\operatorname{vc}(G)=m+3\). A rooted tree whose first \(m+3\) vertices form the chain \(A_0,\ldots,A_m,V,T_1\) and whose leaves are \(T_2\) and all \(Q\)'s attached to \(T_1\) has closure containing every graph edge. Its height is \(m+4\), proving \(\operatorname{td}(G)\le m+4\). Both parameter bounds depend only on \(m\).

The unique supplied fill-in result is about the *observation graph*, not about the uniqueness of the geometric realization or its filled distances. Feasibility is still the exact completion question. This distinction ensures that the hardness persists even when there is no combinatorial search for a chordal completion left to perform.

## 4. The credited Euclidean norm-max hardness and a rational polygon proof

Knauer, König and Werner [3], *Fixed Parameter Complexity and Approximability of Norm Maximization*, arXiv:1307.6414, actual Theorem 1.2 and Lemma 2.10, prove W[1]-hardness and an ETH exponent lower bound for maximizing the squared Euclidean norm over rational halfspace-presented polytopes, parameterized by dimension. Their proof uses the product of planar narrow polygon blocks and excludes nonclique tuples by halfspaces; their Corollary 4.3 gives the same hardness for the centrally symmetric case. The norm-max hardness is fully prior. For transparency of binary encodings, positive threshold and the containment of zero, we record here an elementary direct rational version for the Euclidean case, following that credited geometric construction. This also provides the exact linear relation to the Clique parameter needed for Theorem 2 without any general claim about approximation or irrational input.

Let \(H\) be an \(n\)-vertex finite simple graph with labelled vertices \(1,\ldots,n\), and let \(t\) be the requested clique size. We may assume \(2\le t\le n\) and \(n\ge2\), as the omitted cases are decided directly. Denote by \(\mathcal U\) the following \(2n\) distinct rational unit vectors:
\[
 s_j=j/(n+1),\quad
 v_j=\left(\frac{1-s_j^2}{1+s_j^2},\frac{2s_j}{1+s_j^2}\right),
 \qquad
 \mathcal U=\{v_j,-v_j:1\le j\le n\}.
                                                               \tag{12}
\]
Their coordinate bit lengths are \(O(\log n)\), and the elementary identity \((1-s^2)^2+(2s)^2=(1+s^2)^2\) gives norm one. The vectors \(v_j\) lie in the first quadrant and have mutually distinct directions since the stereographic parameter \(s\) is strictly increasing; no one is the negative of another. Each \(\pm v_j\) therefore determines the original vertex label \(j\).

Let \(P_0=\operatorname{conv}\mathcal U\subset\mathbb R^2\). It is compact, centrally symmetric, contains zero, and lies in the unit disk. Its intersection with the unit circle is exactly \(\mathcal U\), since any nontrivial convex combination of distinct unit vectors has norm strictly less than one (by strict convexity of the Euclidean disk). A rational halfspace presentation can be computed in polynomial time: enumerate the lines through each pair of distinct listed points, test their two orientations, retain every halfspace containing all the points. This yields the exact convex hull, because a polygon is the intersection of its edge supporting halfspaces, each generated by a pair. The polygon is full-dimensional for \(n\ge2\), since there are two distinct nonparallel vectors and their negatives. Rational line coefficients are obtained by the two-dimensional determinant formula and have polynomial binary length.

In dimension
\[
                                m=2t
\]
take \(x=(x_1,\ldots,x_t)\) in \(P_0^t\), with \(x_i\in\mathbb R^2\). Then \(\|x\|_2^2\le t\), and equality holds if and only if each \(x_i\) belongs to \(\mathcal U\). Choose the positive rational number
\[
 \eta=\frac12\min_{\substack{u,v\in\mathcal U\\u\ne v}}(1-u\cdot v).
\]
This is positive by Cauchy–Schwarz equality and distinctness, and at most one. The minimum is taken over a finite set; each numerator/denominator has \(O(\log n)\) bit length, so it can be computed in polynomial time exactly.

Impose the following additional halfspaces, for every pair of positions \(i<h\) and every pair of signed vertex vectors \(u,v\in\mathcal U\) whose underlying labels coincide or are nonadjacent in \(H\):
\[
                          u\cdot x_i+v\cdot x_h\le 2-\eta.       \tag{13}
\]
The resulting \(\mathcal P\subseteq P_0^t\) is a compact rational halfspace-presented polytope containing zero, since \(2-\eta>0\); it is also centrally symmetric, because (13) occurs along with the corresponding pair for \(-u,-v\). The exact number of inequalities is polynomial in \(n,t\), with at most \(O(t^2n^2)\) additional ones. Their coefficients have polynomial binary length. We do not require symmetry for the subsequent distance gadget, but it emphasizes the restricted norm-max source.

At any tuple of unit vertices of \(P_0\), a forbidden pair at the indicated positions violates its own constraint in (13) by giving exactly \(2>2-\eta\). Conversely if a constraint's pair is not precisely the chosen signed pair of unit vectors, at least one of its two dot products is at most \(1-2\eta\), and the other is at most one, so it is satisfied strictly. Therefore at norm squared \(t\), precisely the tuples whose original labels form a \(t\)-clique survive all inequalities. Such a tuple exists if and only if \(H\) has a \(t\)-clique. We have shown the exact equivalence
\[
 \omega(H)\ge t
 \ \Longleftrightarrow\
 \exists x\in\mathcal P,\ \|x\|_2^2=t
 \ \Longleftrightarrow\
 \max_{x\in\mathcal P}\|x\|_2^2\ge t.                          \tag{14}
\]
Both directions hold with rational data and the integral positive threshold \(\gamma=t\). This is the credited polygon norm-max reduction specialized to the simple rational parametrization of the Euclidean unit circle; no novelty claim is made about W[1]-hardness of norm maximization itself.

## 5. Parameterized and ETH consequences, and adjacent formulations

Apply the distance construction of §§2–3 to the rational system \(\mathcal P\) in (14), with \(\gamma=t\). The resulting graph has minimum fill \(k=m=2t\) and dimension \(D=m+2=2t+2\), exact vertex-cover number \(m+3=2t+3\), and tree-depth at most \(m+4=2t+4\). It is realizable exactly when the original Clique instance is positive. Since the construction uses a polynomial number of vertices, inequality labels, rational operations and bits, it runs in polynomial time in the original encoding (or in FPT time with respect to \(t\), which would suffice). This is a parameter-preserving FPT many-one reduction from the W[1]-complete parameterized Clique problem. It proves W[1]-hardness in all three stated parameterizations.

The classical ETH lower bound for Clique is that no algorithm of time \(g(t)n^{o(t)}\) exists for arbitrary computable \(g\), where \(n\) counts vertices. This is the lower bound also used in the norm-max source; see [3, Theorem 1.2 and its hardness discussion] and [4]. In the construction (12)–(14) and §§2–3 the binary EDMC encoding length \(N\) is polynomial in \(n,t\) with a universal exponent. As \(t\le n\), this is a fixed polynomial in \(n\); a common denominator scaling for integer distances still leaves polynomial bit lengths. Thus an algorithm of running time \(f(D,k)N^{o(k)}\) on our exact subclass would solve Clique in \(g(t)n^{o(t)}\) because \(D=2t+2, k=2t\). This contradicts ETH. The supplied fill, cover, or explicit decomposition orders all have polynomial size and are part of the reduction, so they cannot circumvent the bound. This proves Theorem 2. The analogous \(o(\operatorname{vc}(G))\) and \(o(D+\operatorname{td}(G))\) exponent statements follow in the same way if desired: all parameters involved are at most a fixed multiple of \(t\), and a one-variable or multivariable parameter factor can be bounded by a computable maximum over the corresponding finite parameter box. For the named RA-65 result the exact equality \(k=2t\) avoids any issue about the interpretation of the exponent.

We have made no claim about a disproof of FPT=W[1] itself. W[1]-hardness is an unconditional reduction theorem; impossibility of an FPT algorithm follows under the standard complexity separation, and the more quantitative exponent impossibility follows under ETH. This is the accepted meaning of the negative complexity answers. It is fully consistent with the original fixed-fill XP algorithm and with exact chordal case tractability. It also does not contradict the source's FPT result parameterized by the number of missing entries per row: the private leaf set contains arbitrary many vertices with unspecified cross distances, and their missing-entry degrees are unbounded. Nor is the source's parameterization by the number of fully specified principal cliques covering all specified edges addressed; the private extensions can have numerous distinct maximal cliques.

As a direct optional reformulation, the same construction gives W[1]-hardness of positive semidefinite matrix completion with a prescribed rank upper bound in the corresponding near-chordal pattern: every vertex in our graph is adjacent to the anchor \(A_0\), so the complete diagonal of the Gram matrix relative to that anchor is fixed by the specified squared norms. Set \(g_{uv}=(d_{A_0u}+d_{A_0v}-d_{uv})/2\) for known off-diagonal distances. Existence of a PSD completion of rank at most \(D\) for this rational partial Gram matrix is equivalent to existence of the distance realization, in both directions by factoring the PSD matrix or forming the Gram matrix from coordinates. Removing the origin leaves the analogous graph with the same unique fill argument and vertex-cover upper bound reduced by one. This is a simple consequence of the rank-restricted EDM construction, not a claim of novelty for the classical distance-to-Gram equivalence or for general unrestricted-rank PSD completion.

## 6. Sources and scope checks

[1] Fedor V. Fomin, Petr A. Golovach, M. S. Ramanujan, Saket Saurabh, *Algorithms for Euclidean Distance Matrix Completion: Exploiting Proximity to Triviality*, 42nd SoCG, LIPIcs 367 (2026), 49:1–49:15, https://doi.org/10.4230/LIPIcs.SoCG.2026.49 ; actual published §5 after Theorem 13 at https://drops.dagstuhl.de/storage/00lipics/lipics-vol367-socg2026/html/LIPIcs.SoCG.2026.49/LIPIcs.SoCG.2026.49.html . The full version https://arxiv.org/html/2603.19447v1#S5 explicitly adds vertex cover and tree-depth questions; its §1 defines distances as squared Euclidean distances. The XP algorithm, chordal gluing theorem and prior tractable parameterizations are credited, not re-proved as novelty. The published paper shortens §5 to the joint fill/dimension question; the extra questions are in the actual arXiv full version.

[2] Alex Townsend, *Open Problems in Numerical Linear Algebra*, RA-65, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-65/README.md . Canonical statement specifies rational squared distances, target dimension, minimum chordal fill and binary input length; last literature check December 30, 2026. These hypotheses are exactly respected.

[3] Christian Knauer, Stefan König, Daniel Werner, *Fixed Parameter Complexity and Approximability of Norm Maximization*, arXiv:1307.6414, actual Theorem 1.2 (printed p.3), §2.1 Lemma 2.10 (printed pp.12–13), and Corollary 4.3 (printed p.17), https://arxiv.org/pdf/1307.6414 . The W[1]-hardness of dimension-parameterized Euclidean norm maximization, the polygon-product technique, the exact rationality issue and ETH exponent lower bounds are expressly prior. Section 4 is merely a transparent rational specialization permitting integral threshold.

[4] J. Chen, B. Chor, M. Fellows, X. Huang, D. Juedes, I. A. Kanj, and G. Xia, *Tight lower bounds for certain parameterized NP-hard problems*, Information and Computation 201 (2005), 216–231. Standard ETH parameterized Clique exponent lower bound as used and cited in [3]. See also M. Cygan et al., *Parameterized Algorithms*, Springer 2015, DOI10.1007/978-3-319-21275-3, standard W[1]-completeness of Clique and ETH lower bounds.

[5] M. Laurent, *Polynomial instances of the positive semidefinite and Euclidean distance matrix completion problems*, SIAM J. Matrix Anal. Appl. 22 (2000), 874–894, https://doi.org/10.1137/S0895479899352689 . The prior unbounded-dimension exact completion complexity with bounded fill is a different problem; we retain the explicit target rank/dimension restriction. Classical chordal completion theory is not a new result of this paper.

The actual published [1] and full version, the exact source of the older norm-max hardness [3], and the current RA-65 entry [2] have been directly inspected. Three independent internal cold reviews reconstructed the entire reduction, including the exact anchor and two private residual directions, sphere–halfspace equivalence with strictly positive squared lengths, distinct witnesses, dummy induced four-cycles and unique minimum fill, vertex-cover and tree-depth bounds, rational polygon normalization, and the parameter and ETH estimates. Targeted current searches and the raw WRS 14,045 and AIRR 5,212 full-record checks found the primary source and adjacent editing and norm-max results but no exact hardness theorem for these combined parameters. The fresh untruncated own-repository tree at 99de79b3, 87,440 paths, gave no exact match under punctuation-normalized Fomin–Golovach, RA65 and near-chordal EDMC aliases. No universal absolute priority claim or unbounded-dimension hardness claim is made.
