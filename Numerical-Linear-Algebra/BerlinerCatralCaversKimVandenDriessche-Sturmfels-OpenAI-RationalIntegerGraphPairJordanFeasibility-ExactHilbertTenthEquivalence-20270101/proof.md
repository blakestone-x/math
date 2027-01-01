# Rational and integral graph-pair Jordan feasibility is polynomial-time equivalent to Hilbert's tenth problem over \(\mathbb Q\)

## Abstract

The graph-pair inverse eigenvalue problem concerns the companion \(C(A,B)=\left(\begin{smallmatrix}A&B\\I&0\end{smallmatrix}\right)\) of two real symmetric matrices with prescribed exact off-diagonal graphs. We show that imposing a nilpotent Jordan type changes the arithmetic problem radically. Already for any fixed \(r\ge3\), deciding rational or integral realizability of the nilpotent type \(4^r2^{n-2r}\) for \(G=K_{r,b}\), \(n=r+b\), and an arbitrary graph \(H\) supported on the \(b\)-side, with no isolated vertices on that side, is polynomial-time many-one equivalent to Hilbert's tenth problem over \(\mathbb Q\). The same holds if this Jordan type is replaced by nilpotence and geometric multiplicity at least \(n-r\). Thus an algorithm for any of these problems would contradict the negative answer to Hilbert's tenth problem over \(\mathbb Q\) reported in the October 2026 OpenAI manuscript and in the later Bhargava–Burungale manuscript. This is an arithmetic consequence conditional on that input, not an independent proof of its arithmetic theorem. The reductions are unconditional, using the previously established rank-three minimum-graph-rank universality theorem of Grace, Hall, Jensen and Lawrence (Lawrence's 2023 thesis, Chapter 4). An independent finite-list route through Sturmfels's 1987 matroid theorem also gives the exact Turing equivalence. The results also include an exact field-transfer theorem for rank-three matroids and an explicit nine-point matroid example separating real feasibility from rational and integral feasibility.

## 1. Definitions and scope

For a simple graph \(G\) with \(n\) labeled vertices and a subfield \(F\subseteq\mathbb R\), write \(\mathcal S_F(G)\) for the symmetric matrices in \(F^{n\times n}\) whose off-diagonal entries are nonzero exactly on the edges of \(G\). Diagonal entries are unrestricted. We also use \(\mathcal S_\mathbb Z(G)\) with the same convention. Put
\[
C(A,B)=\begin{pmatrix}A&B\\I_n&0\end{pmatrix}.
\]
Fix \(r\ge3\), let \(b\ge r\), \(n=b+r\), and restrict the input graphs to
\[
G=K_{r,b},\qquad H=\overline K_r\sqcup H_0,
\]
where \(H_0\) is a simple graph on \(b\) vertices without isolated vertices. Consider either of the two decisions:

(i) Are there \(A\in\mathcal S_F(G)\), \(B\in\mathcal S_F(H)\) such that \(C(A,B)\) is nilpotent with geometric multiplicity at least \(n-r\)?

(ii) Are there such matrices with nilpotent Jordan type \(4^r2^{n-2r}\)?

In (i), the geometric multiplicity is the dimension of the entire zero eigenspace. In (ii), the exponent denotes the number of copies, not a power of a matrix. Both have matrix size \(2n\). All graphs here are finite and the field is fixed.

**Theorem 1.** For each fixed \(r\ge3\), both decisions (i) and (ii) with \(F=\mathbb Q\), and their integer-entry versions, are polynomial-time many-one equivalent to the decision problem \(H_{10}(\mathbb Q)\): given a polynomial with integer coefficients, does it have a rational zero? The reductions and equivalence require no undecidability assumption. The polynomial-time refinement uses the exact prior rank-three graph construction [8], under the usual polynomial encoding with binary integer coefficients and exponents. In particular, if \(H_{10}(\mathbb Q)\) is undecidable, so are all four fixed-\(r\) decisions.

**Theorem 2 (exact field transfer).** For any finite simple rank-three matroid \(M\), one can effectively construct \(H_0\) of the stated kind so that, for every subfield \(F\subseteq\mathbb R\), (i) and (ii) both hold over \(F\) precisely when \(M\) is representable over \(F\).

The real counterparts and the more general nilpotent Gram characterization are developed in the companion manuscript [3]. We prove the required bridge here from scratch because a real positive semidefinite factor need not have a rational Euclidean square root. That issue is essential in this arithmetic question.

The original graph-pair inverse eigenvalue setting of Berliner, Catral, Cavers, Kim and van den Driessche [1] permits unrestricted real matrices and asks about spectra, not arithmetic Jordan strata. Our earlier quadratic graph-pair manuscript [2] gives arbitrary complex-conjugate-closed spectra under arbitrary prescribed tree-union graph pairs; this does not imply the Jordan constraints here. Nilpotence of arbitrary prescribed off-diagonal input graphs over the reals is not itself claimed undecidable.

## 2. Nilpotence and the Gram obstruction

For symmetric \(A,B\), write \(Q(z)=z^2I-zA-B\); then \(\det(zI_{2n}-C(A,B))=\det Q(z)\). This follows by a block Schur complement for nonzero \(z\), hence polynomially for all \(z\). Nilpotence therefore implies \(\det Q(z)=z^{2n}\). For each real \(z>0\), \(Q(z)\) is nonsingular and is positive definite for all sufficiently large \(z\). Continuity along the connected positive real half-line forces it to remain positive definite. Taking \(z\downarrow0\) gives
\[
-B\succeq0.
\]
Moreover \(\ker C(A,B)=\{(0,v):Bv=0\}\), so condition (i) implies
\[
\operatorname{rank}(-B)\le r. \tag{1}
\]
Condition (ii) implies (i), since its block count is \(r+n-2r=n-r\).

Conversely suppose an \(r\times b\) matrix \(X\) over \(F\) has full row rank, every entry nonzero, and \(X^TX\) has exact off-diagonal graph \(H_0\). Put
\[
N=\begin{pmatrix}0_{r\times r}&X\\0&0_{b\times b}\end{pmatrix},
\quad A=N+N^T,\quad B=-N^TN.
\]
These matrices have exactly the required graphs and lie in \(F\). The companion is similar over \(F\) to
\[
T=\begin{pmatrix}N^T&0\\I_n&N\end{pmatrix}
\]
via the invertible coordinate change \((x,y)\mapsto(x-Ny,y)\). Indeed, under companion action \(x'=Ax+By\), \(y'=x\), the first transformed coordinate is \(x'-Ny'=N^T(x-Ny)\), and the second is \(x=(x-Ny)+Ny\).

Since \(N^2=0\), one computes \(T^2=\left(\begin{smallmatrix}0&0\\N+N^T&0\end{smallmatrix}\right)\), \(T^3=\left(\begin{smallmatrix}0&0\\NN^T&0\end{smallmatrix}\right)\), \(T^4=0\). The ranks of \(T,T^2,T^3,T^4\) are \(n+r,2r,r,0\). For the first, use the companion kernel and \(\operatorname{rank}B=r\); for the others, use full rank \(X\) and the positive definite matrix \(XX^T\). Rank is invariant under extension of fields, so the nilpotent Jordan type over \(F\) itself is exactly \(4^r2^{n-2r}\).

## 3. Encoding rank-three projective incidence over the actual coefficient field

Let \(M\) be simple of rank three, with point set \(P\) and rank-two flats \(L\). Form a graph \(J(M)\) on the disjoint union \(P\sqcup L\), joining every distinct pair within each class, and joining point \(p\) to flat \(\ell\) exactly when \(p\notin\ell\). Both classes have at least three members: a rank-three basis has three distinct rank-two closures. Thus \(J(M)\) has no isolated vertices.

**Lemma 3.** For any subfield \(F\subseteq\mathbb R\):
(a) \(M\) is \(F\)-representable if and only if there is an \(F\)-entry real PSD matrix of rank at most three with exact graph \(J(M)\);
(b) when such a matrix exists, one can realize the graph by \(X^TX\) with \(X\in F^{3\times |P\sqcup L|}\) of row rank three and with all entries nonzero.

**Forward.** Take nonzero column representatives \(p_i\in F^3\) for the matroid. For each flat \(\ell\), choose a nonzero normal \(q_\ell\in F^3\), using the ordinary cross product of independent representatives spanning its two-dimensional subspace. Then \(p_i^Tq_\ell=0\) exactly for the prescribed incidences.

The dot products of distinct representatives within either class can all be made nonzero without changing any cross incidence. Indeed use an invertible \(S\in GL_3(F)\) and replace points by \(S p_i\), normals by \(S^{-T}q_\ell\). Each within-class forbidden zero condition is the zero set of a nonzero polynomial after clearing determinant denominators. To see nontriviality for any nonzero real vectors \(a,b\), if \(a^Tb=0\), the SPD matrix \(I+\epsilon(ab^T+ba^T)\) has \(a^T(I+\epsilon(ab^T+ba^T))b\ne0\) for sufficiently small nonzero \(\epsilon\). It admits a real square root. Thus \(a^TS^TSb\) is not identically zero over real invertible matrices. The same statement with \(S^{-T}\) follows by invertible substitution. If \(a^Tb\ne0\), \(S=I\) suffices to establish nontriviality. The finite product of all these forbidden polynomials and \(\det S\) is nonzero. Since \(F\) contains \(\mathbb Q\) and is dense in \(\mathbb R\), there is an \(S\in GL_3(F)\) avoiding all zeros. The resulting \(F\)-entry vectors give an exact Gram representation of rank three.

Finally apply an orthogonal change of coordinates with entries in \(F\) so that every entry is nonzero. For any finite list of nonzero vectors, the rotations with some fixed column coordinate zero form a finite union of proper closed sets with empty interior in \(SO(d,\mathbb R)\), for \(d\ge2\): the individual coordinate function is analytic and not identically zero, since rotations can take any nonzero unit vector to any other. The group is connected. Rational rotations are dense: the Cayley transform \((I-U)(I+U)^{-1}\) for skew-symmetric \(U\) has rational entries for rational \(U\), and its real image consists of the rotations with no eigenvalue \(-1\), a dense subset (perturb each rotation block with angle \(\pi\)). Thus one can choose a rational rotation avoiding all zeros. This observation applies in any dimension at least two, not just three.

**Reverse.** Let \(M_0\in F^{d\times d}\) be a real PSD matrix of rank \(t\le3\) with exact off-diagonal graph \(J(M)\). Every diagonal entry is positive: a zero diagonal entry in a PSD matrix forces the whole row zero, whereas the graph has no isolates. Take an invertible principal \(t\times t\) submatrix \(K=M_0[J,J]\), which exists by selecting \(t\) independent columns of a real Gram representation. Write \(z_i=M_0[J,i]\in F^t\). Since the Schur complement is zero,
\[
(M_0)_{ij}=z_i^TK^{-1}z_j.
\]
All \(z_i\) are nonzero by the diagonal positivity. Embed \(F^t\) into \(F^3\) with trailing zeros. Interpret the \(z_i\) for point vertices as projective point vectors, and \(K^{-1}z_j\) for flat vertices as plane normals (using the same embedding). These are actual \(F\)-coordinates, not irrational Cholesky factors. Point vectors lie in the prescribed planes exactly on incidences.

Any two distinct matroid points are nonparallel in these coordinates: extend the independent pair \(i,j\) to a basis \(i,j,k\); the flat through \(i,k\) contains \(i\), not \(j\), so its linear functional distinguishes them and precludes proportional vectors. Their span is a plane, equal to the kernel of the normal for their rank-two closure. Every triple containing these two is therefore linearly dependent exactly when it belongs to that closure. Hence all triples have precisely the prescribed dependence, and the given rank-three basis maps to independent vectors. This proves \(t=3\) and yields the desired faithful \(F\)-representation, establishing both directions without a rational square root.

## 4. Padding to any fixed rank and proof of the field-transfer theorem

Let
\[
H_0=J(M)\sqcup (r-3)K_2.
\]
The graph is nonisolated, has \(b\ge r\), and is computable from the finite matroid basis table. If \(M\) is \(F\)-representable, use Lemma 3 in the first three coordinates of \(F^r\), and for each remaining coordinate use two identical standard unit vectors for its separate \(K_2\). This is a full-row-rank Gram representation of \(H_0\) in \(F^r\). The rational rotation argument in the lemma eliminates all coordinate zeros, giving \(X\). Section 2 then proves (ii), and hence (i).

Conversely, either desired nilpotent condition yields (1), and \(-B\) is block diagonal over components of \(H\). Each separate \(K_2\) component has a nonzero off-diagonal entry and contributes rank at least one. The \(J(M)\) principal block therefore has rank at most \(r-(r-3)=3\). It is real PSD, has entries over \(F\), and its graph is exactly \(J(M)\); Lemma 3 recovers an \(F\)-representation. This proves Theorem 2.

## 5. The arithmetic decisions

Sturmfels [4, pp. 122–123] establishes an effective reduction from an arbitrary input polynomial with integer coefficients to a computable finite list of rank-three matroids such that the polynomial has a rational zero exactly when at least one matroid is representable over \(\mathbb Q\). We use precisely this finite-disjunction form, not a stronger many-one or polynomial-time assertion about the reduction. If a rank-three matroid on the list is not simple, delete loops and retain one representative per parallel class. This is effective from the matroid structure, preserves rank three, and preserves representability over every field: a representation extends by zero vectors for loops and copies of the class representatives for parallel elements.

Theorem 2 converts each of these finitely many simplified matroids to an input graph pair for any fixed \(r\ge3\). Thus an oracle for either rational graph-pair decision solves \(H_{10}(\mathbb Q)\).

In the other direction, every rational graph-pair feasibility query is effectively a finite system of polynomial equations with integer coefficients. Introduce one variable for each upper-triangular matrix entry, reflecting it to impose symmetry; require zero for forbidden edges and impose \(a u=1\) with a new inverse-witness variable for each required nonzero entry \(a\). Nilpotence means \(C^{2n}=0\), a polynomial equation per entry. Condition (i) adds \(\operatorname{rank}C\le n+r\), expressible by a rectangular factorization \(C=UV\) with inner dimension \(n+r\) (or by vanishing minors). Condition (ii) adds exact ranks
\[
\operatorname{rank}C=n+r,\quad
\operatorname{rank}C^2=2r,\quad
\operatorname{rank}C^3=r,\quad C^4=0.
\]
For a rational matrix \(D\), rank exactly \(k\) is expressed by \(D=UV\), \(LU=I_k\), \(VR=I_k\), for the appropriate sizes. The witnesses exist over the same field by ordinary Gaussian elimination. Every system can be converted to one integer-coefficient equation by summing the squares of its left sides, since the target field \(\mathbb Q\) is ordered. This is a computable many-one reduction to \(H_{10}(\mathbb Q)\), and in particular a Turing reduction.

For the integer versions there is no further obstruction. If \(A,B\) are rational witnesses, choose a positive integer \(R\) clearing the denominators of both and set \(A'=RA,\ B'=R^2B\). Then
\[
C(A',B')=\operatorname{diag}(RI_n,I_n)\,[R C(A,B)]\,\operatorname{diag}(R^{-1}I_n,I_n).
\]
Both matrices have integer entries with unchanged exact graphs, and the nilpotent Jordan sizes and geometric multiplicity are unchanged. The reverse implication is immediate. Thus the two rational/integer variants have identical yes-instances, proving the integer-scaling equivalence in Theorem 1, and the two rational problems are Turing-equivalent to \(H_{10}(\mathbb Q)\) by the foregoing finite-list route.

All four yes-sets are recursively enumerable by simply enumerating rational or integer matrices and checking exact finite ranks and graph conditions. These reductions already give computable Turing equivalences, so if the negative answer and Turing-degree conclusion reported in [5] hold, all four have that same degree \(0'\). We now sharpen the reductions using a stronger previous graph universality theorem; no claim of new universality of ordinary graph minimum rank is made.


### 5.1. Polynomial-time many-one refinement via the 2023 graph-rank construction

Grace, Hall, Jensen and Lawrence, *Minimum Rank 3 of Graphs is Complete for the Existential Theory of the Reals*, as given in Lawrence's 2023 thesis [8, Chapter 4, Theorem 4.3 and Sections 4.4–4.5 and 4.7], already established the stronger direct polynomial-time reduction from a system of integer-coefficient polynomial equations to an exact graph minimum-rank-three instance over an arbitrary infinite field. This is an explicit previously established universality theorem for ordinary graph minimum rank. In their construction the resulting graph is the complement of a bipartite graph, its two classes induce cliques, and the rectangular cross pattern is reduced, meaning every cross-pattern row and column has a nonzero position. By the exact reduced-pattern rank theorem [8, Theorem 4.6] and the construction of Sections 4.5.4–4.5.5, the cross pattern has minimum rank exactly three if the input has a solution over the field, and has minimum rank greater than three otherwise. Their base graph has an induced four-vertex path, ruling out rank below three. Section 4.7 explicitly gives polynomial overhead with binary coefficients and exponents.

Specialize their input field to \(\mathbb Q\) and take a single polynomial equation as input. Let \(J\) be the resulting co-bipartite graph, with cross pattern \(D\). On a yes-instance, choose a rational rank-three rectangular realization \(D=RC\), where \(R\) has three columns and \(C\) has three rows, each of full rank. Because the pattern is reduced, no row vector of \(R\) nor column of \(C\) is zero. Interpret the columns of \(C\) as point vectors in \(\mathbb Q^3\) and the transposed rows of \(R\) as covectors. Their cross dot products are exactly the required nonzero pattern. By the generic rational projective transformation of Lemma 3, applying \(S\) to points and \(S^{-T}\) to covectors, all within-class dot products can be made nonzero while preserving the cross matrix. Thus \(J\) has a full-rank three-dimensional rational Euclidean Gram representation. Its complements' two classes are finite cliques, and the reduced cross condition ensures there are no isolated vertices in \(J\).

Pad \(J\) by \(r-3\) disjoint copies of \(K_2\) to form \(H_0\). As in Section 4, the exact Gram rank rises to \(r\), we can apply a rational coordinate rotation to make every entry nonzero, and then construct the graph-pair witness from Section 2. Conversely, any graph-pair witness yields a rational PSD principal block on \(J\) of rank at most three after subtracting the rank of the separate \(K_2\) blocks. Its cross submatrix realizes \(D\) with rank at most three, forcing the original polynomial to have a rational solution by the prior exact cross-pattern rank theorem. This yields one graph-pair instance per polynomial. The graph transformation, including fixed-rank padding, is polynomial time; the existence proof does not need to compute a rational solution or Gram matrix.

The reverse reductions given earlier are polynomial time as well. To avoid exponential symbolic expansion of \(C^{2n}\), introduce matrices of auxiliary variables \(D_0=I_{2n},D_{j+1}=D_j C\) for \(0\le j<2n\) and require \(D_{2n}=0\). The fixed Jordan rank equations can use the same construction through \(j=4\). The rank-factorization and inverse witnesses are polynomial-size bilinear or linear equations. Combining all equations by a sum of their squares has polynomial encoding size and degree at most four, since each individual equation is at most quadratic and has polynomially many terms. This gives an explicit polynomial-time many-one reduction to a single integer-coefficient polynomial equation over \(\mathbb Q\). In view of rational/integer scaling, the same holds for the integer graph-pair problems. This proves Theorem 1 in its sharpened form.

The stronger polynomial reduction in this subsection is expressly an application of the earlier [8] graph universality theorem to the new Jordan-constrained graph-pair model. The finite-list Sturmfels proof above is retained as an alternative field-sensitive derivation of the Turing equivalence, not a claim to supersede the prior polynomial graph-rank theorem.

## 6. Explicit unconditional real-versus-rational example

Consider the rank-three nine-point Perles configuration [7], defined by the columns of
\[
P(t)=
\begin{pmatrix}
1&1&1&0&0&0&1&1&1+t\\
t&0&-1&1&0&1&1+t&0&1\\
0&0&0&0&1&1&1&1&1
\end{pmatrix},
\qquad t^2+t-1=0.
\]
The dependent triples are, indexed from one,
\[
123,\ 124,\ 134,\ 159,\ 167,\ 234,\ 258,\ 269,\ 368,\ 379,\ 456,\ 478.
\]
These are checked by expanding the 84 three-column determinants in the field \(\mathbb Q[t]/(t^2+t-1)\); alternatively the following argument needs only the indicated collinearities and the defining simple matroid. The rank-two flats are their maximal closures, along with all pairs not contained in one of these larger flats. Thus the graph construction is fully finite and explicit.

In any faithful representation over a subfield \(F\subseteq\mathbb R\), normalize the basis points \(p_2,p_4,p_5\) to the coordinate axes \(e_1,e_2,e_3\), and use remaining diagonal projective scaling to arrange \(p_6=(0,1,1)\), \(p_8=(1,0,1)\). Both have the two indicated nonzero coordinates by simplicity. From incidences \(234\) and \(368\) obtain \(p_3=(1,-1,0)\). From \(124\) obtain \(p_1=(1,u,0)\), \(u\ne0\). From \(478\) and \(167\) obtain \(p_7=(1,1+u,1)\). From \(269\) and \(159\) obtain \(p_9=(1/u,1,1)\). The incidence \(379\) then forces \(1/u=1+u\), so \(u^2+u-1=0\). This is impossible over \(\mathbb Q\). Conversely the displayed matrix is a faithful representation over \(\mathbb Q(\sqrt5)\); its two choices of \(t\) give the same zero/nonzero determinant table by field conjugation. Therefore the associated graph pairs from Section 4 are feasible over \(F\) for either Jordan condition if and only if \(F\) contains \(\mathbb Q(\sqrt5)\). In particular they are real feasible but rationally and integrally infeasible. No number-theoretic undecidability theorem is needed for this example.

## 7. Provenance and dependency boundary

[1] A. H. Berliner, M. Catral, M. Cavers, S. Kim and P. van den Driessche, *An inverse eigenvalue problem for structured matrices determined by graph pairs*, Linear Algebra and its Applications 699 (2024), 586–603, DOI https://doi.org/10.1016/j.laa.2024.07.007. The original paper studies the quadratic companion associated with two symmetric exact graph patterns. Its publisher abstract and the ILAS May 2026 problem statement (p. 65) directly identify arbitrary prescribed complex-conjugate-closed spectra.

[2] Graph-pair arbitrary-spectrum theorem, immutable companion: https://github.com/blakestone-x/math/blob/db3be27c50234e2e1914ca9b2dc1144528b5ed77/Numerical-Linear-Algebra/BerlinerCatralCaversKimVandenDriessche-GraphPairInverseEigenvalue-FullConjecture-ArbitraryMixedTrees-ScaledCofactorInterpolation-20270101/paper.pdf.

[3] Companion real Jordan feasibility manuscript, “Exact existential-real complexity threshold for prescribed nilpotent graph-pair Jordan forms,” immutable companion https://github.com/blakestone-x/math/blob/b1f05bd7f528f77d59e80167d43becbe9e748636/Numerical-Linear-Algebra/BerlinerCatralCaversKimVandenDriessche-KimDeMesmayMiltzow-Hsu-GraphPairNilpotentJordanFeasibility-ExactExistentialRealComplexityThreshold-20270101/paper.pdf. Its Gram obstruction and real incidence reduction are reproduced here in the field-sensitive form needed for arithmetic feasibility.

[4] B. Sturmfels, *On the decidability of Diophantine problems in combinatorial geometry*, Bulletin of the American Mathematical Society 17 (1987), 121–124, specifically pp. 122–123. DOI https://doi.org/10.1090/S0273-0979-1987-15532-7. Author-uploaded text https://www.researchgate.net/publication/239811628_On_the_decidability_of_Diophantine_problems_in_combinatorial_geometry. Sturmfels gives the finite-list rank-three matroid reduction used here; we expressly credit it and do not derive arithmetic universality of matroids anew.

[5] OpenAI, *Hilbert's tenth problem over the rational numbers*, October 6, 2026, Theorem 1. Immutable primary https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf; exact theorem text in https://raw.githubusercontent.com/openai/math/4eaee87548250b2682affda7d05d947c05554bae/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/build/sections/01-introduction.tex. The manuscript reports that no algorithm decides whether arbitrary integer-coefficient polynomials have rational zeros, and states degree \(0'\). We use this as an external reported theorem, not an independently checked proof.

[6] M. Bhargava and A. Burungale, *A Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\)*, arXiv:2611.16130v2, November 19, 2026, Theorem A, p. 2, https://arxiv.org/pdf/2611.16130v2. This newer manuscript reports a Diophantine definition of the integers in \(\mathbb Q\), hence a negative solution of \(H_{10}(\mathbb Q)\), and explicitly discusses its relationship to [5]. The present reductions apply regardless of which proof of that arithmetic result is used.

[7] Z. Rosen, J. Sidman and L. Theran, *Linearizing Algebraic Matroids*, arXiv:2507.07220v1, Example 3.1, https://arxiv.org/html/2507.07220v1#S3. The Perles matroid displayed there (also citing Pak Example 12.3) is a known nonrationally realizable rank-three example. We use its coordinates to illustrate the exact graph-pair arithmetic transfer, not claim discovery of the matroid.

[8] R. S. Lawrence, *Simplicial Reaction Networks and Dynamics on Graphs*, Ph.D. thesis, University of California, Berkeley (2023), Chapter 4, based on joint work with K. Grace, H. T. Hall, and A. Jensen. Actual PDF https://escholarship.org/content/qt5tb6c0t8/qt5tb6c0t8.pdf?t=s9nygg , printed pp. 69–108, specifically Theorem 4.3, pp. 72–74 (polynomial reduction and infinite-field extension), Theorems 4.6–4.7, pp. 75–76 (reduced rectangular pattern and all inertias), Sections 4.5.4–4.5.5, pp. 84–90 (exact graph construction and converse), Section 4.7, pp. 96–108 (polynomial overhead). See also https://rlaw.me/pages/research.html. Their graph-rank universality theorem, including the rational case, is fully imported and explicitly credited. The new claim is its transfer to exact quadratic companion Jordan feasibility.

The unconditional theorem is the graph-pair reduction and equivalence. The undecidability consequence rests exclusively on the external arithmetic negative answer. Neither the 1987 matroid universality result, nor the 2023 ordinary graph-rank universality theorem, nor either 2026 arithmetic theorem is claimed as new. The graph-pair result concerns exact Jordan feasibility, not spectral feasibility without Jordan constraints, and permits arbitrary integral determinant or matrix entries without bounded height.

## Final scope and verification receipt (January 1, 2027)

The 2023 Lawrence thesis, Chapter 4, was directly checked for the exact existing graph-rank universality, reduced rectangular cross-pattern theorem, inertia theorem, construction and binary input polynomial overhead. The earlier Sturmfels rank-three matroid finite-list theorem and both reported 2026 rational arithmetic primary sources were directly checked. The negative arithmetic answer is used as an explicit external input, not independently verified. Current exact author/source and rational graph-pair Jordan/Diophantine queries found no matching Jordan transfer; fresh WRS 14,045 and AIRR 5,284 entries gave no relevant aliases, and current own tree fd57e551e020e6a16492ad231b950d65136aa696 showed no matching rational/integer graph-pair Jordan result. The original field-sensitive and integer-scaling proof (20,244 bytes; later 20,543 bytes with immutable attribution) passed independent cold verification by two peers and the root. Both peers also independently reconstructed the sharpened polynomial-time transfer and reverse bounded-size polynomial system (26,424 bytes). Subsequent changes are editorial source and receipt updates only. The contribution is the exact quadratic companion Jordan transfer, not the earlier graph-rank universality or arithmetic theorem.

