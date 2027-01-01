# Polyanskii’s Tverberg-graph density conjecture is false: explicit nearly equilateral configurations with subquadratic depth

Blake Stone — January 1, 2027

## Abstract

In Open Problem 19 of his 2025 survey on no-dimensional Tverberg-type problems, Alexander Polyanskii asks for the largest number \(m(n)\) of edges that can always be attained by a Tverberg graph on \(n\) points in Hilbert space, and conjectures quadratic asymptotics. We disprove the quadratic conjecture. There exist explicit \(n\)-point sets in real Euclidean space, even with pairwise distances asymptotically equal, for which no point lies in more than \(20 n^{5/3}\) of the pairwise diametral balls. Thus
\[
m(n)=O(n^{5/3})=o(n^2).
\]
The construction uses projective orthogonality over \(\mathbb F_q^4\): its centered adjacency matrix has operator norm exactly \(q\), allowing a positive definite Gram matrix whose overwhelming majority of off-diagonal inner products are small but strictly positive. A Bessel estimate then bounds the number of endpoints that can contribute to diametral balls covering an arbitrary center. On the other hand, in every fixed dimension the usual centerpoint theorem gives quadratic lower growth; the counterexample is genuinely no-dimensional. We disprove the specific growth conjecture, without determining the true optimal order of \(m(n)\).

## 1. Source and notation

We use the definition in A. Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1 (June 18, 2025), https://arxiv.org/pdf/2506.13451, Section 4.3, Open Problem 19, printed page 10. For two points \(x,y\) in a real Hilbert space, their diametral ball is the closed ball
\[
B(xy)=B\!\left(\frac{x+y}{2},\,\frac{\|x-y\|}{2}\right).
\]
A geometric graph on a finite point set is a Tverberg graph when the diametral balls of all its edges have a common intersection. The explicit question in the source asks, for each \(n\), for the largest guaranteed number \(m=m(n)\) of edges in such a graph on any \(n\)-point set in \(\ell_2\). It then conjectures that \(m(n)\) has quadratic asymptotics, with the leading coefficient to be determined. Our result gives a strict subquadratic upper bound on that maximal guarantee.

Given a finite set \(X=\{x_1,\ldots,x_n\}\) of distinct points, define its diametral depth
\[
D(X)=\sup_{z}\#\{\{i,j\}:1\le i<j\le n,\ z\in B(x_ix_j)\},
\tag{1}
\]
the supremum over the real ambient Hilbert space. The set inside the count is precisely the largest edge set compatible with the proposed common point \(z\). All counts are integers in a finite range, so the supremum is a maximum. Thus
\[
m(n)=\inf_{|X|=n}D(X)
\]
with \(X\) in \(\ell_2\). Every finite-dimensional real Euclidean configuration is admissible here, by its isometric inclusion in \(\ell_2\). The distinct-point condition is part of our construction, not a relaxation.

We use the elementary identity
\[
z\in B(x_ix_j)
\quad\Longleftrightarrow\quad
\langle x_i-z,x_j-z\rangle\le0.
\tag{2}
\]
Indeed the left minus right squared-radius inequality is exactly this inner product. In particular equality is allowed, consistent with the closed-ball formulation in the source.

## 2. A Gram-pattern bound

The following general observation isolates the mechanism.

**Lemma 1.** Let \(G=(\langle x_i,x_j\rangle)_{i,j=1}^n\) be a Gram matrix of vectors in a real Hilbert space satisfying \(\|G\|_{\rm op}\le L\). Suppose there are at most \(M\) unordered pairs \(\{i,j\}\) for which \(G_{ij}<\epsilon\), where \(\epsilon>0\). Then
\[
D(\{x_1,\ldots,x_n\})\le M+\frac{Ln}{\epsilon}.
\tag{3}
\]
This bound is meaningful even when the ambient Hilbert dimension exceeds the Gram rank.

*Proof.* Fix any point \(z\) in the ambient Hilbert space, let \(t=\|z\|^2\) and \(s_i=\langle x_i,z\rangle\). The linear map \(T:\mathbb R^n\to\mathcal H\) defined by \(T e_i=x_i\) has \(T^*T=G\), so
\[
\sum_{i=1}^n s_i^2=\|T^*z\|^2\le L\|z\|^2=Lt.
\tag{4}
\]
For every counted pair with \(G_{ij}\ge\epsilon\), (2) yields
\[
s_i+s_j\ge t+G_{ij}\ge t+\epsilon.
\]
At least one endpoint is in the set \(S_z=\{i:s_i\ge(t+\epsilon)/2\}\). From (4),
\[
|S_z|\le \frac{4Lt}{(t+\epsilon)^2}\le \frac L\epsilon,
\tag{5}
\]
where the last inequality is \((t+\epsilon)^2\ge4t\epsilon\). At most \(n|S_z|\) unordered pairs have an endpoint in \(S_z\). Allowing all \(M\) exceptions, we obtain (3) uniformly over every \(z\), and hence also for the maximum in (1). For \(z=0\), \(S_z\) is empty and the same inequality applies. \(\square\)

The point of the lemma is that positive off-diagonal inner products can be very small, and nevertheless a common center cannot move sufficiently toward very many endpoints if the Gram operator norm is uniformly bounded. Neither a dimension bound nor an approximate-angle argument is used.

## 3. Explicit projective Gram matrices

Fix a prime power \(q\ge2\). In this section all vector-space operations over \(\mathbb F_q\) are purely combinatorial. The resulting Gram matrix and Euclidean embedding will be real.

Let \(\mathcal P_q\) be the projective points (one-dimensional vector subspaces) of \(\mathbb F_q^4\). Their number is
\[
N_q=\frac{q^4-1}{q-1}=q^3+q^2+q+1.
\]
On \(\mathbb F_q^4\) take the nondegenerate symmetric bilinear form \(b(u,v)=\sum_{\ell=1}^{4}u_\ell v_\ell\), using arithmetic in the finite field. Define a real symmetric \(N_q\times N_q\) matrix \(A\), with entries in \(\{0,1\}\), by
\[
A_{uv}=\mathbf1\{b(\widehat u,\widehat v)=0\}
\quad(u,v\in\mathcal P_q),
\tag{6}
\]
where any nonzero representatives \(\widehat u,\widehat v\) may be chosen. Changing representatives by nonzero scalars leaves the zero condition unchanged. We retain diagonal entries, hence loops for self-orthogonal projective points, solely to simplify the exact matrix identity. They will never be graph edges in (1).

For each \(u\), its orthogonal complement in \(\mathbb F_q^4\) is three-dimensional by nondegeneracy; its projective points number
\[
k_q=\frac{q^3-1}{q-1}=q^2+q+1.
\]
Thus \(A\mathbf1=k_q\mathbf1\). For two distinct projective points \(u,v\), their representatives are linearly independent, so the two linear forms \(b(\widehat u,\cdot)\) and \(b(\widehat v,\cdot)\) are linearly independent. The common orthogonal complement is two-dimensional and has exactly \((q^2-1)/(q-1)=q+1\) projective points. By symmetry of \(A\), the off-diagonal entries of \(A^2\) count these common orthogonal points, and the diagonal entries are \(k_q\). Consequently, denoting by \(J\) the all-ones matrix,
\[
\boxed{\ A^2=q^2 I+(q+1)J,\qquad A\mathbf1=k_q\mathbf1.\ }
\tag{7}
\]
This argument holds also in characteristic two: the form is nondegenerate, and no assertion that every point is nonisotropic is required.

Let
\[
p_q=\frac{k_q}{N_q},\qquad B=A-p_qJ.
\]
The real vector \(\mathbf1\) is in the kernel of \(B\). On its real orthogonal complement \(B=A\), by (7) symmetric with square \(q^2 I\). Therefore its operator norm is exactly \(q\) (the complement has positive dimension), and all its eigenvalues there belong to \(\{-q,q\}\). Define the real symmetric matrix
\[
\boxed{\ G_q=I-\frac{1}{2q}(A-p_q J).\ }
\tag{8}
\]
Its eigenvalues lie in \([1/2,3/2]\), indeed they are among \(1/2,1,3/2\). Hence \(G_q\) is positive definite, and is the Gram matrix of a family of \(N_q\) real vectors in \(\mathbb R^{N_q}\), for example the columns of its real positive square root. In fact any principal submatrix has the same eigenvalue bounds as quadratic forms, either by compression or by restriction of that realization.

For distinct projective indices with \(A_{uv}=0\), the Gram inner product is exactly
\[
(G_q)_{uv}=\epsilon_q=\frac{p_q}{2q}>0.
\tag{9}
\]
For \(u\ne v\) with \(A_{uv}=1\), it is negative, namely \(-(1-p_q)/(2q)\). There are at most \(N_q k_q/2\) such unordered pairs in the whole projective index set; on any \(n\)-element subset there are at most \(n k_q/2\), since the total degree on each index is at most \(k_q\). The presence of loops only reduces the off-diagonal degree.

For geometric clarity, for distinct indices the pairwise squared distances satisfy
\[
\|x_u-x_v\|^2=(e_u-e_v)^T G_q(e_u-e_v)
=2-\frac{A_{uu}+A_{vv}-2A_{uv}}{2q}.
\tag{10}
\]
The \(J\) term cancels. Since all \(A\) entries are zero or one, this implies
\[
2-\frac1q\le\|x_u-x_v\|^2\le 2+\frac1q.
\tag{11}
\]
In particular all vectors are distinct, and the ratio of the maximum to the minimum pairwise distance tends to one as \(q\to\infty\). This is a family of increasingly nearly equilateral sets, not a hierarchical construction involving widely separated distance scales.

## 4. Subquadratic counterexample for every \(n\)

**Theorem 2.** For every integer \(n\ge2\), there is a set of \(n\) distinct Euclidean points such that
\[
D(X)\le20n^{5/3}.
\tag{12}
\]
The set can be realized in \(\mathbb R^n\). It can be chosen such that the ratio of the largest to smallest mutual distance tends to one as \(n\to\infty\).

*Proof.* Take the least power of two \(q\ge2\) for which \(N_q\ge n\). There exists a finite field at every power of two. Restrict \(G_q\) to any \(n\) distinct projective indices, or take the corresponding \(n\) vectors of the realization. The principal submatrix is positive definite of dimension \(n\), so it also has a realization in \(\mathbb R^n\), preserving every Gram entry, and has operator norm at most \(3/2\).

By (9), at most \(nk_q/2\) unordered pairs have Gram entry below \(\epsilon_q\); use Lemma 1 with \(L=3/2\). Hence
\[
D(X)\le \frac{nk_q}{2} + \frac{3n}{2\epsilon_q}.
\tag{13}
\]
The exact identities \(N_q=qk_q+1\) and \(\epsilon_q=k_q/(2qN_q)\) yield
\[
\frac{1}{\epsilon_q}=2q^2+\frac{2q}{k_q}.
\tag{14}
\]
For \(q\ge2\), \(k_q\le2q^2\) and \(3q/k_q\le q^2\). Substituting (14) in (13) gives
\[
D(X)\le n(q^2+3q^2+3q/k_q)\le5nq^2.
\tag{15}
\]
If the minimal \(q\) is greater than two, then \(N_{q/2}<n\), so \((q/2)^3<n\) and \(q^2<4n^{2/3}\). If \(q=2\), then \(q^2=4\le4n^{2/3}\) as well. Therefore (15) proves (12). The near-equilateral assertion follows from (11) and \(q\to\infty\) as \(n\to\infty\). \(\square\)

**Corollary 3 (negative answer to the quadratic conjecture).** The maximal guaranteed Tverberg-graph edge count in Polyanskii's Open Problem 19 satisfies
\[
n-1\le m(n)\le20n^{5/3},\qquad
\lim_{n\to\infty}\frac{m(n)}{n^2}=0.
\tag{16}
\]
The lower bound is trivial but unconditional: at any point \(x_i\), the \(n-1\) diametral balls on its incident edges contain \(x_i\), because endpoints belong to their closed diametral balls. Alternatively the general existence of a Tverberg spanning tree is already known. The upper bound is Theorem 2. The resulting limit disproves quadratic asymptotics with any positive leading coefficient; it also disproves a uniform dimension-free \(\Omega(n^2)\) bound. The exact order of \(m(n)\) is not determined here.

## 5. Why fixed dimension behaves differently

For comparison, in a fixed real dimension \(d\), the classical centerpoint theorem (Rado) provides a point \(z\) such that every closed halfspace whose boundary contains \(z\) contains at least \(n/(d+1)\) points of an arbitrary \(n\)-point set in \(\mathbb R^d\). For each \(x_i\ne z\), take the halfspace
\[
H_i=\{x:\langle x_i-z,x-z\rangle\le0\}.
\]
Its boundary contains \(z\), so it includes at least \(\lceil n/(d+1)\rceil\) points. It does not contain \(x_i\), since \(\|x_i-z\|^2>0\); every point it contains thus supplies a distinct edge incident to \(i\) satisfying (2). If \(x_i=z\), all its \(n-1\) incident edges satisfy (2); for \(n\ge2,d\ge1\) this is also at least \(\lceil n/(d+1)\rceil\). Summing degrees and dividing by two yields
\[
D(X)\ge \frac n2\left\lceil\frac n{d+1}\right\rceil .
\tag{17}
\]
Together with the trivial \(\binom n2\) upper bound this gives quadratic growth in every fixed dimension. This centerpoint consequence is classical in ingredients and not claimed as a first planar or fixed-dimensional Tverberg bound. It emphasizes precisely why the dimension-uniform formulation differs from the question for planar point sets. The finite-field construction of Theorem 2 takes growing real Euclidean dimension, as is allowed by the actual \(\ell_2\) source question.

## 6. References and scope

- Alexander Polyanskii, *No-dimensional Tverberg-type problems*, arXiv:2506.13451v1, Section 4.3, Open Problem 19. https://arxiv.org/pdf/2506.13451. The explicit conjecture there is the quadratic growth claim. 
- O. Pirahmad, A. Polyanskii and A. Vasilevskii, *Intersecting diametral balls induced by a geometric graph*, arXiv:2108.09795, Discrete & Computational Geometry 71 (2024), 480–497 (consult the published edition for exact pagination), https://arxiv.org/abs/2108.09795. They prove several matching and planar Hamiltonian-cycle intersection theorems and develop the Tverberg graph question.
- P. Barabanshchikova and A. Polyanskii, *Intersecting diametral balls induced by a geometric graph II*, Discrete Mathematics 347 (2024), 113694, DOI 10.1016/j.disc.2023.113694, https://arxiv.org/abs/2303.10706. Their maximal spanning-tree result gives a general linear-sized family of intersecting diametral balls. We make no novelty claim for the linear lower bound.
- Projective point counts and orthogonality incidence identities are elementary finite geometry. We give the full derivation (6)–(7) rather than assuming a graph spectral result or an existence theorem for random graphs. Real Gram realization and the operator Bessel bound (4) are standard linear algebra. Rado's centerpoint theorem is classical and is used only for the dimension-dependent comparison.

The construction supplies a subquadratic obstruction to the source conjecture in the usual Euclidean norm, for closed balls, and without coincident points. It does not settle the exact extremal function or the source questions on Hamiltonian Tverberg graphs and matchings.
