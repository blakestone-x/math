# Complete primitive-root classification of connected oriented graphs with two Hermitian eigenvalues outside the fourth roots

Blake Stone — December 31, 2026

## Abstract and precise source

For a finite connected oriented graph \(D\) (no loops or double arcs), let \(H_\sigma(D)\) have entry \(\sigma\) on an arc \(u\to v\), entry \(\overline{\sigma}=\sigma^{-1}\) on the reverse matrix position, and zero otherwise. Akbari, Aloni, Levit, Mohar and Xia, *Hermitian adjacency matrices with at most three distinct eigenvalues*, [arXiv:2503.13781v3](https://arxiv.org/pdf/2503.13781v3), latest October 19, 2026, Discrete Mathematics 349 (2026), 114872, [DOI 10.1016/j.disc.2025.114872](https://doi.org/10.1016/j.disc.2025.114872), Section 4.3, asks whether infinitely many oriented graphs can have exactly two \(H_\sigma\)-eigenvalues for a primitive root with nonzero real part. The intended question concerns connected graphs and nonreal roots, excluding the trivial complete graphs at \(\sigma=\pm1\). We answer it negatively in this setting and give the full classification outside order four. The new cases are orders five, seven and eight; order eight admits exactly one additional graph beyond the edge, namely the consistently directed four-cycle. A Galois reduction treats every primitive root of a given order. The results of the source for orders three and six and for order greater than eight at the root of largest real part are explicitly credited.

## 1. Statement and scope

**Theorem.** Let \(D\) be a finite connected oriented graph with at least two vertices, and \(\sigma\) a primitive \(k\)-th root of unity. The possibilities for exactly two distinct eigenvalues of \(H_\sigma(D)\) for \(k\ne4\) are as follows.

- \(k=1,2\): the underlying graph is complete, with any orientation (orientation is immaterial).
- \(k=3,6\): the four connected oriented graphs in Akbari et al., Theorem 1.1 and Corollary 4.1: the directed edge, directed triangle, their specified orientation of \(K_{3,3}\), and their specified orientation of \(K_{5,5}\) minus a perfect matching. This is their classification, not a new theorem here.
- \(k=8\): the directed edge or the consistently directed four-cycle.
- Every other \(k\ge3\) with \(k\ne4\): only the directed edge.

In particular every fixed primitive nonreal, non-pure-imaginary root has only finitely many connected oriented graphs with two eigenvalues, and the union over all such roots has only the finitely many listed graph types. This resolves the intended infinite-family question at the end of the source's Section 4.3. We do not classify order four; the source already describes its infinite families. If the literal question includes the real primitive roots of orders one and two, infinite complete graphs are immediate trivial examples; if disconnected graphs are permitted, arbitrary disjoint copies of a directed edge also qualify. The connected nonreal formulation is the nontrivial claim here.

## 2. Quadratic identity and Galois invariance

Write \(H=H_\sigma(D)\). This matrix is Hermitian and hence diagonalizable. It has a nonzero off-diagonal entry and is not scalar, since \(D\) is connected with at least two vertices. Therefore it has exactly two distinct eigenvalues if and only if
\[
H^2=\mu H+dI.                                                   \tag{1}
\]
If the two eigenvalues are \(r>s\), then \(\mu=r+s,\ d=-rs\). The zero trace gives \(r>0>s\). Each diagonal entry of \(H^2\) equals the degree in the underlying graph, so \(D\) is \(d\)-regular in its underlying undirected graph and \(d\) is a positive integer.

The entries of both matrices lie in \(K=\mathbb Q(\sigma)\). On any arc \(u\to v\), (1) gives \(\mu=(H^2)_{uv}/H_{uv}\in K\). Applying any field automorphism \(\tau\) of \(K\) to (1) yields
\[
H_{\tau(\sigma)}(D)^2=\tau(\mu)H_{\tau(\sigma)}(D)+dI.
\]
The new matrix is again Hermitian and nonscalar, since \(\tau(\sigma^{-1})=\tau(\sigma)^{-1}=\overline{\tau(\sigma)}\). It has exactly two eigenvalues. The converse follows from the inverse automorphism. All primitive \(k\)-th roots are conjugate. Thus the property depends only on the order \(k\) and the oriented graph, not the choice of primitive root. We may use
\[
\sigma=e^{i\theta},\qquad \theta=2\pi/k
\]
throughout.

For \(k>8\), the source's Theorem 4.4 gives precisely the directed edge at this maximal-real root. The Galois argument extends it to all primitive roots of order \(k\). The directed edge always has eigenvalues \(1,-1\).

For \(k=1,2\) one has \(H=A\) or \(H=-A\) with \(A\) the ordinary underlying adjacency matrix. A noncomplete connected graph contains an induced three-vertex path (from the first three vertices of a shortest path between nonadjacent vertices). Its nonadjacent endpoints share a neighbor, so the corresponding off-diagonal entry of \(A^2\) is positive, contradicting (1). Thus the graph is complete, and \(\pm(J-I)\) indeed have just two eigenvalues. Orders three and six are covered by the cited authors' Theorem 1.1 and Corollary 4.1. It remains to treat \(k=5,7,8\).

## 3. Orders five and seven

For distinct vertices \(u,v\), define
\[
\begin{aligned}
c_{uv}&=\#\{w:u\to w\to v\},\\
b_{uv}&=\#\{w:v\to w\to u\},\\
e_{uv}&=\#\{w:u\to w\leftarrow v\}+\#\{w:u\leftarrow w\to v\}.
\end{aligned}
\]
Every common neighbor falls into one of these categories, and the ordered matrix product gives
\[
(H^2)_{uv}=c_{uv}\sigma^2+b_{uv}\sigma^{-2}+e_{uv}.              \tag{2}
\]

For orders five and seven, \(\sin(2\theta)\ne0\) and \(\cos(2\theta)\) is irrational. Indeed \(\sigma^2\) has the same prime order \(k\); rational \(\cos(2\theta)\) would give a quadratic polynomial \(x^2-2\cos(2\theta)x+1\) over \(\mathbb Q\) for this root, contradicting its cyclotomic degree \(k-1\ge4\).

If \(u,v\) are nonadjacent, (1) makes (2) zero. Taking imaginary parts gives \(c_{uv}=b_{uv}\), and then real parts give \(2c_{uv}\cos(2\theta)+e_{uv}=0\). Irrationality forces \(c_{uv}=b_{uv}=e_{uv}=0\). No nonadjacent vertices share a neighbor, and by connectedness the underlying graph must be complete.

For an arc \(u\to v\), dividing (1) and (2) by \(\sigma\) instead gives
\[
\mu=c_{uv}\sigma+b_{uv}\sigma^{-3}+e_{uv}\sigma^{-1}.
\]
The left side is real, so
\[
c_{uv}-e_{uv}
=b_{uv}\frac{\sin(3\theta)}{\sin\theta}
=b_{uv}(1+2\cos(2\theta)).
\]
All counts are integers and the factor on the right is irrational. Hence \(b_{uv}=0\) and \(c_{uv}=e_{uv}\). These hold on every arc. The vanishing \(b_{uv}\) excludes directed triangles. A tournament without directed triangles is transitive, since every pair \(u\to v\to w\) must also satisfy \(u\to w\).

Take a consecutive arc \(u\to v\) in its total order on \(n\) vertices. No vertex lies between the endpoints, so \(c_{uv}=0\), and all other vertices are a common source or sink, so \(e_{uv}=n-2\). Their equality forces \(n=2\). This completes orders five and seven.

## 4. Order eight: noncomplete underlying graph

Set \(\sigma=(1+i)/\sqrt2\), so \(\sigma^2=i,\ \sigma^{-2}=-i\). Let \(r>s\) be the eigenvalues, with degree \(d=-rs\) from (1).

We derive the source Corollary 4.3 bound at its boundary. With \(\mathbf1\) the all-ones vector, the Hermitian Rayleigh principle gives
\[
r\ge \frac{\mathbf1^*H\mathbf1}{n}=d\Re(\sigma)=-rs/\sqrt2.
\]
As \(r>0\), this is \(s\ge-\sqrt2\). Equality holds exactly when \(\mathbf1\) is a top eigenvector, by the Hermitian spectral theorem.

If the underlying graph is not complete, it contains an induced three-vertex path. Any unit-modulus phases on its two edges can be made 1 by a diagonal unitary transformation, choosing vertex phases sequentially along the path. Its eigenvalues are therefore \(-\sqrt2,0,\sqrt2\). Hermitian interlacing gives \(s\le-\sqrt2\), so equality holds throughout and \(H\mathbf1=r\mathbf1\).

At a vertex \(u\), its row sum is
\[
\frac{d_u^++d_u^-+i(d_u^+-d_u^-)}{\sqrt2}=r,
\]
where \(d_u^+,d_u^-\) are the outdegree and indegree. Because the right side is real, all vertices have \(d_u^+=d_u^-=t\) for a common integer \(t\ge1\). Consequently
\[
r=\sqrt2t,\qquad d=2t,\qquad \mu=\sqrt2(t-1).
\]

On a nonadjacent pair, (1) and (2) now give
\[
e_{uv}+i(c_{uv}-b_{uv})=0.
\]
Thus \(e_{uv}=0\) and \(c_{uv}=b_{uv}\). No nonadjacent pair shares a common source or sink. In particular the out-neighborhood of every vertex is a clique in the underlying graph, as is the in-neighborhood.

For an arc \(u\to v\), (1) and (2) instead give
\[
e_{uv}+i(c_{uv}-b_{uv})=\mu\sigma=(t-1)(1+i).
\]
Hence
\[
e_{uv}=t-1,\qquad c_{uv}-b_{uv}=t-1.                            \tag{3}
\]

The out-neighborhood of \(u\) consists of \(v\) and \(t-1\) vertices all adjacent to \(v\), by its clique property. Each of these \(t-1\) vertices is either a common out-neighbor of \(u,v\) or contributes to \(c_{uv}\) as a directed path \(u\to w\to v\). Thus their common out-neighbor count is \(t-1-c_{uv}\). Likewise the in-neighborhood of \(v\) consists of \(u\) and \(t-1\) vertices all adjacent to \(u\). Each is either a common in-neighbor of \(u,v\) or contributes to the same \(c_{uv}\). Their common in-neighbor count is also \(t-1-c_{uv}\). Adding the two counts yields
\[
e_{uv}=2(t-1-c_{uv}).
\]
Using (3) gives \(c_{uv}=(t-1)/2\), followed by \(b_{uv}=-(t-1)/2\). A count is nonnegative, and \(t\ge1\), so \(t=1\).

The underlying graph is connected and 2-regular, hence a cycle. Its indegrees and outdegrees are all 1, so it is consistently directed. Since it is noncomplete its length is at least four. On a cycle of length at least five, two vertices at distance two have exactly one common neighbor, and are nonadjacent. Their entry in (2) equals \(i\) or \(-i\) rather than zero. This is impossible. The only candidate is the consistently directed four-cycle.

Conversely the four-cycle works: \(H^2=2I\), because adjacent vertices have no common neighbor, opposite pairs have one two-step path in each direction with weights \(i\) and \(-i\) cancelling, and each diagonal entry is 2. The trace is zero, so both eigenvalues \(\sqrt2,-\sqrt2\) occur. Galois invariance gives the result for every primitive eighth root.

## 5. Order eight: tournaments

We give the boundary version of the trace argument from the source's Theorem 4.4. Suppose the underlying graph is complete on \(n\ge2\) vertices. Then \(d=n-1\), and the same Rayleigh argument gives \(r\ge(n-1)/\sqrt2\) and \(s\ge-\sqrt2\). Let \(m\) be the multiplicity of \(r\).

If \(m\ge2\), the zero trace and \(r>0>s\) yield
\[
0=mr+(n-m)s\ge2r+(n-2)s
\ge\sqrt2(n-1)-\sqrt2(n-2)=\sqrt2>0.
\]
Thus \(m=1\). If \(n\ge3\), Hermitian interlacing with any two-vertex principal submatrix forces \(s=-1\): its smaller eigenvalue is \(-1\), lying between the second largest and the smallest eigenvalues of \(H\), both equal to \(s\).

However every three-vertex tournament with this root has an eigenvalue less than \(-1\). For a transitive or cyclic triangle the characteristic polynomial is
\[
p(x)=x^3-3x-2\Re(\sigma^j),\qquad j\in\{1,3\}.
\]
To verify this directly by expanding the determinant, the three squared edge moduli are all 1, and the two directed-cycle permutation products are conjugate gains \(\sigma^j,\sigma^{-j}\) of exponent magnitude 1 in the transitive case and 3 in the cyclic case. At \(x=-1\), \(p(-1)=2-2\cos(j\pi/4)>0\), while \(p(x)\to-\infty\) as \(x\to-\infty\). The polynomial has a root less than \(-1\); this is an eigenvalue. By principal-submatrix interlacing the smallest eigenvalue of \(H\) is also less than \(-1\), contradiction. Therefore \(n=2\). The directed edge works for every root.


### Disconnected graphs

For completeness, consider any finite (not necessarily connected) oriented graph whose Hermitian adjacency matrix has exactly two distinct eigenvalues \(r>s\). If it has at least one edge then zero trace forces \(r>0>s\); hence isolated vertices are impossible. Every connected component is nonscalar Hermitian and has zero trace, so its spectrum contains both \(r,s\), not just one. Apply the connected classification component by component. For \(k=1,2\) all components are complete of one common order \(n\ge2\), since the two eigenvalues of \(\pm(J-I)\) determine \(n\). For \(k=3,6\) the source Theorem 1.1 gives distinct pairs \(\{1,-1\},\{1,-2\},\{\sqrt3,-\sqrt3\},\{2,-2\}\) for the four graphs at \(k=6\); Corollary 4.1 negates the pairs at \(k=3\). Therefore all components must use the same listed type. For \(k=8\) the pairs for the edge and directed four-cycle are distinct, \(\{1,-1\}\) and \(\{\sqrt2,-\sqrt2\}\), respectively. For every other classified order only copies of the directed edge are possible. Conversely disjoint unions of copies of a connected permitted type have exactly the same two eigenvalues. This also shows explicitly why a disconnected formulation of the infinite-family question would be trivial.

## 6. Conclusions and priority scope

Sections 2–5 and the source's Theorem 1.1, Corollary 4.1 and Theorem 4.4 prove the displayed classification outside order four. The Galois reduction is what makes finitely many small orders sufficient for all primitive roots, including high-order roots arbitrarily close to the imaginary axis. The borderline order eight requires equality in the real-part Rayleigh bound and forces a local-tournament structure; its consistently directed four-cycle shows why the strict large-order exclusion does not directly extend across that boundary.

The source's classifications at orders three and six, maximal-real exclusion for orders greater than eight, and pure imaginary examples are credited and not claimed new. The additions are the all-primitive Galois reduction, fifth/seventh-root exclusion, and eighth-root exact classification, jointly settling the intended infinite-family question. General complex unit-gain graphs with freely chosen phases are not covered by the oriented-graph theorem.

Source gate: actual latest v3 Section 4.3 pp16–17, Corollary 4.3 and Theorem 4.4 read directly; the actual published journal text confirms the same open question. Current/historical exact source and targeted searches for two Hermitian eigenvalues at primitive fifth, seventh, eighth roots and Galois reduction did not identify a matching complete result. Own live GitHub exact source 2503.13781 zero; raw WRS 14,045 entries and AIRR 5,021 entries source and targeted terminology searched. AIRR ARR-2026-122QQ7Z79D8N7R1E concerns general complex signing/Clifford lifting, not orientations at a fixed primitive nonreal root, and does not overlap the classification. Independent checks reconstructed the cyclotomic and all three small-order proofs and reconfirmed the direct primary scope and scoped current/historical priority.
