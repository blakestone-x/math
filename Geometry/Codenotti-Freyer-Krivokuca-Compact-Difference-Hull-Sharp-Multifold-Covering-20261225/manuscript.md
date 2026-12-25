# The lattice difference hull of a compact covering set is a (d+1)-fold covering

**Mathematical manuscript, independently internally audited.** This note determines the sharp intended minimum in Codenotti–Freyer–Krivokuća, *Minimal covering bodies and Brunn-Minkowski type inequalities for the covering radius*, arXiv:2606.14442v1 §3.1, and extends their Proposition 3.6 beyond quadratic Voronoi cells to arbitrary compact covering sets. The literal displayed maximum in that source is \(2^d\), not \(d+1\); its surrounding lower-bound argument and Proposition 3.6 concern the minimum instead. Both extrema for lattice convex tiles are determined here. Xue's arXiv:2611.40050v2 Theorem 1.1 general co-covering chain criterion is explicitly credited; it already implies the convex-body case by the simple geometric observation below. We also give a direct application of Xue's normalized distance-label construction (arXiv:2611.40050v2, §2.4, lines 151–160), valid without convexity of the original covering set. The degree map itself is prior; the new focus is the sharp difference-hull conclusion. Direct WRS catalog screens (12,447 papers at check) for exact sources 2606.14442 and 2611.40050 and the phrases `difference hull lattice covering d+1`, `Codenotti Freyer Krivokuca difference lattice points`, and `multifold covering lattice difference hull` returned zero. Indexed conventional searches found the cited adjacent 2026 source, without a matching all-compact theorem. Historical priority is provisional.

## 1. Statements

Let \(L\subset\mathbb R^d\) be any full-rank lattice, \(d\ge1\), with covolume \(D=\det L\). Let \(K\subset\mathbb R^d\) be a compact set such that \(K+L=\mathbb R^d\), and define the lattice difference hull
\[
 P_K=\operatorname{conv}((K-K)\cap L).
\]
Then, for **every** \(y\in\mathbb R^d\), there are at least \(d+1\) distinct lattice points \(v\in L\) for which \(y-v\in P_K\). In particular
\[
 \operatorname{vol}_d(P_K)\ge(d+1)D .
\]
No convexity or symmetry of \(K\) is required. The constant is sharp: for every dimension and lattice there exists a centrally symmetric convex lattice tile attaining equality. Equivalently, restricting to convex lattice tiles \(Q\) normalized to cover by \(\mathbb Z^d\) with disjoint interiors,
\[
 \min_Q\operatorname{vol}_d(P_Q)=d+1,\qquad
 \max_Q\operatorname{vol}_d(P_Q)=2^d .
\]
This gives the sharp all-dimensional lower bound sought in the discussion surrounding (3.4) of the cited 2026 source. For origin-centered convex lattice tiles \(Q_1,Q_2\) and fixed lattice, if
\[
 (Q_1-Q_1)\cap L\subseteq (Q_2-Q_2)\cap L,
\]
their lattice covering radii satisfy
\[
 \mu(Q_1+Q_2;L)^{-1}\ge1+(1+1/d)2^{-d}.
\]
The last bound is the proposed improvement of the inverse-radius inequality in the source, not a claim it is sharp as a Minkowski-sum bound.

## 2. Multiple coverage, direct proof

The lattice difference set \(S=(K-K)\cap L\) is finite and nonempty. Because \(K-K\) is compact and \(L\) is discrete and locally finite, there is an \(\epsilon>0\) such that
\[
 \big((K-K)+2\epsilon B_2^d\big)\cap L = S .
 \tag{1}
\]
For example within the bounded enlargement \((K-K)+B_2^d\), there are finitely many lattice points outside the closed set \(K-K\), each at positive distance; choose \(2\epsilon\) smaller than all these distances and below 1. If there are none only the latter restriction is needed.

For each lattice label \(v\), define
\[
 w_v(x)=\max(0,\epsilon-\operatorname{dist}(x,K+v)).
\]
Weights are nonnegative continuous, locally only finitely many are nonzero (compactness and lattice discreteness), and at least one equals \(\epsilon\) for every \(x\), by the actual covering property. Define the continuous normalized lattice-label average
\[
 F(x)=\frac{\sum_{v\in L}w_v(x)v}{\sum_{v\in L}w_v(x)} .
\]
For \(v\) with positive weight there exists \(k\in K\) with \(\|x-v-k\|<\epsilon\). Hence if \(R=\max_{k\in K}\|k\|+\epsilon\), then \(\|x-v\|\le R\) and \(\|F(x)-x\|\le R\). Also, if two labels \(u,v\) both have positive weights at \(x\), then \(u-v\in(K-K)+2\epsilon B_2^d\), and consequently \(u-v\in S\) by (1).

The map \(F\) is onto. For fixed \(y\), the continuous map \(x\mapsto y+x-F(x)\) carries the closed ball \(\overline B(y,R)\) into itself. Brouwer's fixed point theorem gives \(x\) in that ball with \(F(x)=y\).

For such an \(x\), let \(A(x)\subset L\) be its finite set of labels with positive weights. Then \(y\) is a convex combination of these labels, with positive weights. For each \(v\in A(x)\) it follows that
\[
 y-v\in\operatorname{conv}\{u-v:u\in A(x)\}\subseteq P_K.
 \tag{2}
\]
To count how many distinct labels occur, let \(\mathcal H\) be the union of the affine hulls of all subsets of \(L\) of size at most \(d\). This is a countable union of proper affine subspaces, each of Lebesgue measure zero. Its complement is dense and of full measure. If \(y\notin\mathcal H\), every representation of \(y\) as a convex combination of lattice labels has at least \(d+1\) distinct labels. Thus (2) proves the claimed pointwise multiple covering outside \(\mathcal H\).

For an arbitrary \(y\), take a sequence \(y_n\notin\mathcal H\) with \(y_n\to y\). Each \(y_n\) has at least \(d+1\) distinct representatives \(v\) with \(y_n-v\in P_K\). Since \(P_K\) is compact and the sequence is bounded, only finitely many lattice labels can occur in any of these representations. Choose a \(d+1\)-element subset of labels for each \(y_n\) and pass to a subsequence where the subset is constant. Closedness of \(P_K\) gives the same \(d+1\) distinct representatives for \(y\). This proves the multiple covering at every point, including boundaries.

Integrate the associated multiplicity over a half-open fundamental parallelepiped \(\Omega\) of \(L\). Unfolding the integral (finite locally, all summands nonnegative) gives
\[
 \operatorname{vol}_d(P_K)=\int_{\Omega}\sum_{v\in L}\mathbf1_{P_K}(y-v)\,dy
 \ge(d+1)\operatorname{vol}(\Omega)=(d+1)D .
\]

### Relation to prior chain proofs

For compact convex \(K\), Xue's arXiv:2611.40050v2 Theorem 1.1 gives a closed periodic chain of admissible \(d\)-simplices among the lattice labels, with nonzero signed degree. Realizing the geometric simplex chain on the torus, its volume pairing forces the union of nondegenerate simplices to cover up to a null set, and by local finiteness and closedness the coverage is pointwise. Every pair of vertices of an admissible simplex differs by a lattice vector of \(K-K\). Each point of that simplex therefore belongs to \(P_K+v\) for each of its \(d+1\) distinct vertices. This gives the same lower bound immediately. The direct argument above uses exactly the normalized distance labels and affine label map of Xue's §2.4, whose necessity construction only needs compactness and the finite-gap argument, not convexity. It avoids building the chain. The degree/partition-of-unity framework is explicitly prior; the observation identifying a multiple covering by the integer hull of differences and the sharp extremal determination are the conclusions being investigated.

## 3. Sharp lower example in every dimension

Work first in the \(d\)-dimensional Euclidean hyperplane \(H=\{x\in\mathbb R^{d+1}:\sum_i x_i=0\}\), identifying it with \(\mathbb R^d\) by an isometry. Let
\[
 b_i=e_i-\frac{1}{d+1}\mathbf1,\qquad 0\le i\le d,\qquad
 L_*=\mathbb Z b_1+\cdots+\mathbb Z b_d.
\]
We have \(\sum_{i=0}^d b_i=0\), and deleting any one \(b_i\) leaves a lattice basis of \(L_*\). This is the standard projected lattice \(A_d^*\). Take its origin-centered Euclidean Voronoi cell \(Q\), a centrally symmetric convex lattice tile.

For any \(x\in L_*\),
\[
 x\in Q-Q=2Q
 \quad\Longleftrightarrow\quad
 x\cdot v\le\|v\|^2\quad\text{for all }v\in L_*
 \quad\Longleftrightarrow\quad
 \|x\|\le\|x-2v\|\quad\text{for all }v\in L_*.
 \tag{3}
\]
This follows directly by writing the Euclidean Voronoi inequalities for \(x/2\) and expanding the square. Thus the lattice points in \(2Q\) are exactly the minimum-norm representatives of their \(L_*/2L_*\) parity classes, ties included.

Write \(x=\sum_{i=0}^d m_i b_i\), \(m_i\in\mathbb Z\); the coefficient tuple is unique modulo addition of a common integer. Projection onto \(H\) gives the elementary norm identity
\[
 \|x\|^2=\sum_{i=0}^d (m_i-\overline m)^2
       =\frac1{d+1}\sum_{0\le i<j\le d}(m_i-m_j)^2 .
 \tag{4}
\]
Replacing the coefficients by bits \(\eta_i\in\{0,1\}\) of the prescribed parities gives another representative in the same \(L_*/2L_*\) class. Each pairwise squared difference of the bits is the minimum nonnegative squared difference allowed by the corresponding parity (0 for equal parity and 1 for unequal). Therefore the norm (4) is minimized by the bit representative; equality holds for a coefficient tuple exactly when every equal-parity pair of coefficients is equal and every unequal-parity pair differs by \(\pm1\). This is equivalent to all the coefficients belonging to a set of two consecutive integers (possibly just one). After subtracting their common minimum these are precisely bit tuples. Combined with (3), this gives the exact lattice-point set
\[
 (Q-Q)\cap L_*=\{\sum_{i\in I}b_i : I\subseteq\{0,\dots,d\}\}.
\]
Consequently its convex hull is the zonotope
\[
 P_Q=\sum_{i=0}^d [0,b_i].
\]

Its volume is \((d+1)\det L_*\). Indeed any point of this zonotope has a coefficient vector in \([0,1]^{d+1}\), and subtracting its minimum from all coordinates leaves the represented point unchanged. There is a unique resulting tuple of coefficients with minimum 0 because the only linear relation among the \(d+1\) generators is their sum vanishing. Conversely every such normalized tuple lies in the cube. According to which one of its \(d+1\) coordinates is zero, the point belongs to the parallelotope generated by the other \(d\) vectors. The interiors of these parallelotopes are mutually disjoint: a tuple with just one coordinate zero is unique and the common subsets, having two or more zero coordinates, map into lower-dimensional faces. Each parallelotope has volume \(\det L_*\) because its \(d\) generators form a lattice basis. Their union is the zonotope. Therefore
\[
 \operatorname{vol}_d(P_Q)=(d+1)\det L_*.
\]
An invertible linear map carrying \(L_*\) to any fixed full-rank lattice \(L\) transports this tile and scales all volumes by the corresponding determinant, preserving both the lattice difference hull and normalized volume. This proves equality is attained for all dimensions and full-rank lattices, including \(\mathbb Z^d\).

## 4. Literal maximum and the intended minimum in the source

The source arXiv:2606.14442v1 §3.1 writes \(\nu_d=\max_Q\operatorname{vol}(P_Q)\) for convex tiles \(Q\) but subsequently uses it as a universal lower bound and proposes \(\nu_d=d+1\), before proving only the Voronoi lower bound in Proposition 3.6. The surrounding argument therefore concerns the minimum, not the displayed maximum. To distinguish these formulations rigorously, solve both.

By the preceding sections, the minimum of \(\operatorname{vol}(P_Q)\) among convex \(\mathbb Z^d\)-tiles equals \(d+1\). For the literal maximum, a convex lattice tile has volume \(D\) and is centrally symmetric up to translation (classical theorem on convex translative tiles, e.g. McMullen 1980). Hence \(Q-Q\) is twice the centered tile and has volume \(2^dD\); since \(P_Q\subseteq Q-Q\) its volume is at most \(2^dD\). Alternatively, the Minkowski convex body theorem gives the same upper bound directly using the packing property that \(\operatorname{int}(Q-Q)\) contains no nonzero lattice point. On the unit cube \(Q=[-1/2,1/2]^d\) for \(\mathbb Z^d\), we have \(Q-Q=[-1,1]^d=P_Q\), so the upper bound is attained. Thus the literal maximum equals \(2^d\). In \(d=1\) both equal 2, while for \(d\ge2\) they differ.

## 5. Consequence for the sum covering estimate

Let \(Q_1,Q_2\) be origin-centered convex \(L\)-tiles. Suppose \((Q_1-Q_1)\cap L\subseteq (Q_2-Q_2)\cap L\). Then
\[
 \frac12 P_{Q_1}\subseteq Q_1\cap Q_2
\]
by convexity and symmetry. In particular \(\operatorname{vol}(Q_1\cap Q_2)\ge2^{-d}(d+1)D\).

Codenotti–Freyer–Krivokuća Lemma 3.5 gives, for centered symmetric convex bodies \(A\subset B\) with nonempty interior,
\[
 B\subset \frac{d\operatorname{vol}(B)}{\operatorname{vol}(A)} A.
\]
Apply it to \(A=Q_1\cap Q_2\), \(B=Q_2\), which have positive volume and \(\operatorname{vol}Q_2=D\). Thus
\[
 cQ_2\subset Q_1\cap Q_2,\qquad
 c=\frac{\operatorname{vol}(Q_1\cap Q_2)}{dD}\ge(1+1/d)2^{-d}.
\]
Therefore \(Q_1+Q_2\supset(1+c)Q_2\). Since \(Q_2+L\) covers, \(\mu(Q_1+Q_2;L)\le(1+c)^{-1}\), proving the refined inverse-radius inequality stated in Section 1, with the normalization and inequality direction explicit.

## References and novelty scope

- G. Codenotti, A. Freyer, K. Krivokuća, *Minimal covering bodies and Brunn-Minkowski type inequalities for the covering radius*, arXiv:2606.14442v1 (submitted 12 June 2026, no later version listed at check), §3.1, equations (3.4) and following discussion, Lemma 3.5, Proposition 3.6. https://arxiv.org/abs/2606.14442v1.
- F. Xue, *A criterion for lattice coverings and the lattice covering density of a tetrahedron*, arXiv:2611.40050v2 (6 December 2026), Theorem 1.1 and §2.4 (lines 151–160). The normalized distance-label map and chain necessity are prior; this is an application to integer difference hulls, holding for all compact covering sets. https://arxiv.org/abs/2611.40050v2.
- P. McMullen, *Convex bodies which tile space by translation*, Mathematika 27 (1980), 113–121.

The primary source explicitly gives the Voronoi-cell lower bound, so that restricted result must not be presented as new. The literal maximum is elementary; the significant mathematical statement here is the pointwise \(d+1\)-fold covering for general compact lattice coverings, with the exact sharp minimum in all dimensions and the refined source inequality. No full general Brunn–Minkowski covering-radius classification or stronger equality-case characterization is asserted. Two independent internal mathematical audits passed (Predual3 and research director). This is not a peer-reviewed or machine-formalized result; historical priority remains provisional.
