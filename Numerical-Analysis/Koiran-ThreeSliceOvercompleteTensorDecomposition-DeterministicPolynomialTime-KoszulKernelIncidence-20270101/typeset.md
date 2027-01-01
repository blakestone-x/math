# Three-slice overcomplete tensor decomposition in deterministic polynomial time via a Koszul kernel incidence

Blake Stone — January 1, 2027

## Abstract

We resolve the three-slice question in Koiran's SODA 2025 paper, §1.2(ii), in its stated rank range, and improve the range: for generic real \(n\times n\times3\) tensors presented as sums of \(r\) simple tensors, there is a deterministic polynomial-time exact decomposition algorithm whenever \(n\le r\le\lfloor 6n/5\rfloor\). The rank is certified and the decomposition is unique up to the usual permutation and rescaling, even over the complex numbers. The algorithm uses the kernel of the classical three-slice Koszul flattening and two-variable polynomial elimination by elementary linear algebra and companion-matrix eigenvalues. Its main new ingredient is a reduced finite incidence scheme of the factor directions: an explicit direct-sum witness with one linear relation per block reduces its analysis to six points determining a conic in the projective plane. There is no exponential dependence on the overcompleteness \(r-n\). We do not assert numerical conditioning or a bit-complexity bound for arbitrary real inputs.

## 1. The question and theorem

Write \(A=B=\mathbb F^n\), \(C=\mathbb F^3\), and
\[
 T=\sum_{i=1}^r a_i\otimes b_i\otimes c_i\in A\otimes B\otimes C.
\]
The field is real for the recovery algorithm; our genericity and uniqueness statements use the complexification. All factors in the generic parameter tuple are nonzero. By generic we mean on a nonempty Zariski-open subset of the ordered parameter space, or its real points. The claimed result is uniform in the dimensions and rank in its stated range.

**Theorem 1.** Let \(n\ge1\) and \(n\le r\le\lfloor6n/5\rfloor\). For generic real factors, \(T\) has complex tensor rank exactly \(r\). Its rank-\(r\) decomposition is essentially unique over \(\mathbb C\). There is a deterministic algorithm recovering its \(r\) rank-one tensors using polynomially many exact real arithmetic operations, comparisons and eigenvalue computations of matrices of polynomial size. The input may be the three slices alone; the rank can be obtained from the Koszul flattening. In particular the algorithm applies to \(r=\lfloor1.01n\rfloor\) for every \(n\), answering Koiran's stated three-slice question.

If \(r=n\), the assertion follows from classical simultaneous diagonalization, or Jennrich's algorithm: a suitable invertible slice is scaled to identity and another slice has generically distinct simple eigenvalues. It suffices below to consider \(s=r-n\ge1\), with \(n\ge5s\).

The exact source is Pascal Koiran, *An efficient uniqueness theorem for overcomplete tensor decomposition*, SODA 2025 and arXiv:2404.07801. The actual §1.2(ii), printed p.4 of arXiv PDF, explicitly states that the algorithm applies only to four or more slices, that the three-slice case is open, and gives \(r=1.01n\) as its concrete example. TR-49 in the Open Problems in Numerical Linear Algebra catalogue records the same question with an exact linear algebra model allowing eigendecomposition. We credit the classical Koszul flattening (Strassen's rank bound), as well as the more recent methods of Koiran and of Kothari–Moitra–Wein; the latter use Koszul–Young flattenings and give powerful higher-rank generic decomposition results in other dimensional regimes. The new argument below is specific to three slices.

## 2. The kernel incidence

Define the classical linear flattening
\[
 \mathcal K_T:B^*\otimes C\longrightarrow A\otimes\bigwedge^2 C,\qquad
 \mathcal K_T(f)=\sum_i a_i\otimes(c_i\wedge f(b_i)),
\]
where \(f\) is viewed as a linear map \(B\to C\). Its matrix has size \(3n\times3n\). Every simple tensor contributes a rank-two map. In particular \(\operatorname{rank}\mathcal K_T\le2r\), and thus a rank of \(2r\) certifies that no decomposition with fewer than \(r\) terms exists, even over \(\mathbb C\).

If the rank is \(2r\), the \(2r\)-dimensional direct sum of the individual outputs
\(\bigoplus_i c_i\wedge C\) maps injectively into \(A\otimes\bigwedge^2 C\) under \((v_i)\mapsto\sum_i a_i\otimes v_i\). Indeed \(\mathcal K_T\) factors through this space and attains its full dimension. Its kernel is consequently
\[
 U_B=\ker\mathcal K_T
     =\{f:B\to C:\ f(b_i)\in\langle c_i\rangle\ \forall i\}. \tag{1}
\]
Here and below all projective spans denote one-dimensional vector subspaces, and zero is allowed as the value of \(f\).

For \([c]\in\mathbb P(C)\), take any basis \(f_1,\ldots,f_k\) of \(U_B\), with \(k=3n-2r=n-2s\), and define
\[
 Q_B(c):B\longrightarrow (\bigwedge^2 C)^k,\qquad
 b\longmapsto(c\wedge f_1(b),\ldots,c\wedge f_k(b)).
\]
Its entries are homogeneous linear functions of \(c\), and the condition that its rank be less than \(n\) is independent of the basis. The projective incidence
\[
 Z_B=\{([c],[b])\in\mathbb P^2\times\mathbb P^{n-1}:\ Q_B(c)b=0\} \tag{2}
\]
contains every \(([c_i],[b_i])\). There is an analogous \(U_A,Q_A,Z_A\) obtained by transposing the first two factors of \(T\). The key is that (2), as a scheme, generically consists of exactly those \(r\) distinct reduced points, and likewise for \(Z_A\).

## 3. An explicit witness

Choose a partition \(n=d_1+\cdots+d_s\) with every \(d_\alpha\ge5\); it exists since \(n\ge5s\). Choose complementary coordinate subspaces \(A_\alpha,B_\alpha\) of these dimensions. Inside block \(\alpha\), use \(d_\alpha+1\) factors in each of \(A_\alpha,B_\alpha\): the first \(d_\alpha\) are a coordinate basis and the last is minus their sum. Label the factors within each block in the same order. The only relation in either factor list is the sum of all factors in that block equal to zero. Across blocks the relation spaces are the direct sums of these independent block relations.

Choose pairwise nonproportional rational \(c_i=(1,t_i,t_i^3)\in C\) with distinct positive rational \(t_i\) across all blocks. Any six of these projective points impose independent conditions on homogeneous quadratics. In fact evaluating a quadratic on \((1,t,t^3)\) gives a polynomial in the six distinct exponents \(0,1,2,3,4,6\); a nonzero real polynomial supported on these exponents has at most five distinct positive roots by Descartes' rule of signs. A nontrivial complex linear dependence would give a nontrivial real one by taking real or imaginary parts, so the evaluation is nonsingular also over \(\mathbb C\). In each block the \(c_i\) span \(C\), since otherwise a linear equation times any linear form gives a nonzero conic through six points.

### 3.1 The flattening rank is full in the witness

For this witness the map \(\bigoplus_i(c_i\wedge C)\to A\otimes\bigwedge^2 C\) is injective. A relation \(\sum_i a_i\otimes v_i=0\) with \(v_i\in c_i\wedge C\) requires the \(v_i\) in each block all equal to one vector \(v_\alpha\), by the unique all-ones relation. But the intersection of the spaces \(c_i\wedge C\) in a block is zero: using a volume form, identify a two-vector with a covector, under which \(c_i\wedge C\) is the annihilator of \(c_i\), and the \(c_i\) span \(C\). Thus every \(v_\alpha=0\).

Also \(f\mapsto(c_i\wedge f(b_i))_i\) onto the same direct sum is surjective. To see it, choose arbitrary target two-vectors in each block. First choose arbitrary lifts \(u_i\) under \(c_i\wedge\cdot\). The sole consistency condition for \(f(b_i)=u_i+\lambda_i c_i\) is that their block sum vanish. The \(\lambda_i\) can achieve this because the \(c_i\) span \(C\) in the block. So every target is realized. Hence the flattening has rank \(2r\), and the swapped flattening does too. These ranks remain \(2r\) in a nonempty Zariski-open subset of the parameter space (rank never exceeds \(2r\) here).

### 3.2 Exact incidence set in one block

By (1), in the witness a map in \(U_B\) is encoded uniquely by scalars \(h_i\) such that \(f(b_i)=h_i c_i\). The sole block conditions are
\[
 \sum_{i\in I_\alpha}h_i c_i=0,\qquad \alpha=1,\ldots,s.
\]
The kernel is the direct sum of these independent spaces. Thus \(Q_B(c)b=0\) holds if and only if it holds on each coordinate component \(b^{(\alpha)}\in B_\alpha\) separately.

Fix one block and write \(b^{(\alpha)}=\sum_i x_i b_i\), with \(x\) unique modulo the constant vector. Fix \([c]\) arbitrarily, let \(\pi_c:C\to C/\langle c\rangle\) denote the quotient, and consider
\[
 \sum_i x_i h_i\pi_c(c_i)=0\quad\hbox{whenever}\quad\sum_i h_i c_i=0.
\]
This is equivalent to the existence of a unique linear map \(L:C\to C/\langle c\rangle\) such that
\[
        x_i\pi_c(c_i)=L(c_i)\qquad\hbox{for all block indices }i. \tag{3}
\]
Indeed the linear map from the coordinate space with columns \(x_i\pi_c(c_i)\) annihilates the kernel of the surjective map with columns \(c_i\), hence factors uniquely through it.

For any lift \(\widetilde L:C\to C\), (3) implies that the homogeneous quadratic
\[
               q(z)=\det(c,z,\widetilde Lz)
\]
vanishes on all the block \(c_i\). There are at least six and they determine a conic, so \(q\) is the zero polynomial. This forces
\[
                         L=\lambda\pi_c \tag{4}
\]
for a scalar \(\lambda\). For a direct verification take coordinates with \(c=e_3\), and write \(L\) in coordinates of the quotient as two rows \((a,b,d)\), \((e,f,g)\). Then the polynomial is, up to an overall nonzero factor, \(eX^2+(f-a)XY-bY^2+gXZ-dYZ\). Its identical vanishing gives \(e=b=g=d=0,\ f=a\), proving (4). These statements hold over \(\mathbb C\).

It follows from (3) and (4) that \(x_i=\lambda\) for all \(i\) with \([c_i]\ne[c]\). If there is no equal direction, the constant-vector relation gives \(b^{(\alpha)}=0\). If \(c=c_i\) projectively, the block contribution is an arbitrary multiple of \(b_i\), again by subtracting the constant-vector relation. Since all \(c_i\) are distinct across all blocks, the incidence (2) contains exactly the stated \(r\) projective points. The same proof applies to the swapped factors.

### 3.3 Each witness point is reduced

For rigor it is necessary to control scheme structure, not just count a special finite set. We show that the Zariski tangent space of the incidence at each of its witness points is zero. Fix such a point \(([c_i],[b_i])\) in block \(\alpha\). Near \(c=c_i\) identify the varying quotient with a fixed two-dimensional vector space by choosing an affine chart and a fixed complementary plane. Thus a varying \(\pi_c\) can be chosen as a matrix analytic locally (indeed regular on that chart) with kernel \(\langle c\rangle\). For the first-order calculation write \(\delta c\) for a tangent vector in this complement, and choose representative variations of \(b\) before quotienting out its overall scale.

The linear consistency argument leading to (3) remains valid to first order: the map \(L\) is obtained by a fixed linear right inverse of the matrix with columns \(c_j\), so all of its coordinates are regular linear functions of the columns \(x_j\pi_c(c_j)\). At the chosen point take \(x_i=1,\ x_j=0\) for \(j\ne i\); this gives \(L=0\). Differentiating (3) for \(j\ne i\) gives
\[
            \delta x_j\,\pi_c(c_j)=\delta L(c_j).
\]
The conic \(\det(c,z,\widetilde{\delta L}z)\) vanishes on all those \(c_j\). It vanishes automatically on \(z=c_i\), because \(c\) is proportional to \(c_i\). Hence all the block's at least six points are zeros, and the preceding quadratic argument gives \(\delta L=\lambda'\pi_c\). In particular \(\delta L(c_i)=0\) and \(\delta x_j=\lambda'\) for all \(j\ne i\). Differentiating the \(i\)-th equation of (3) leaves \(\delta\pi_c(c_i)=0\); since \(\pi_c(c)=0\), this implies \(\pi_c(\delta c)=0\), so \(\delta c=0\) in the projective chart. Finally
\[
 \delta b^{(\alpha)}
 =\delta x_i b_i+\lambda'\sum_{j\ne i}b_j
 =(\delta x_i-\lambda')b_i
\]
is just its scaling direction. In all other blocks the representative is initially zero; variations of \(\pi_c\) multiply zero, and the linearized incidence is exactly the unchanged homogeneous block condition. Since none of their directions equals \(c_i\), it forces \(\delta b^{(\beta)}=0\). Thus after passing to both projective tangent spaces no nonzero tangent vector remains. Equivalently the local maximal ideal has zero cotangent space and is zero by Nakayama's lemma. The witness scheme is zero dimensional with each point reduced, hence length \(r\). All arguments apply identically to \(Z_A\).

## 4. Genericity and uniqueness

Over \(\mathbb C\) the ordered factor parameter space is irreducible affine space. Restrict to the nonempty open set on which both flattenings have rank \(2r\), all factors are nonzero and the \(c_i\) are projectively distinct. On this open set the kernels of the polynomial flattening matrices are algebraic vector bundles (one can use local nonvanishing maximal-minor charts). The equations (2) therefore define closed incidence schemes in the product with the two projective spaces and their projection to the parameter space is projective.

The witness fiber just proved is finite and reduced of length \(r\). Upper semicontinuity of projective fiber dimension gives a neighborhood of the witness where all fibers are zero dimensional, and the projection there is proper and quasi-finite, hence finite. For a finite morphism its scheme fiber length is the dimension of the fiber of a coherent finite module (the direct image of the structure sheaf); this dimension is upper semicontinuous. Consequently on a nonempty open neighborhood the lengths are at most \(r\). Every fiber already contains the \(r\) distinct known points from (1); thus exactly these \(r\) points occur, and all are reduced. Apply this reasoning to both incidences and intersect the two nonempty open sets, which share the witness. All the constructions are defined over the reals, so their real genericity follows as well (the real witness itself exists, or equivalently real affine space is Zariski dense).

In particular for every \([c_i]\), the kernel of \(Q_B(c_i)\) is precisely the line \(\langle b_i\rangle\); elsewhere \(Q_B(c)\) has full column rank. Indeed the fiber over each fixed \(c\) in (2) is the projectivization of that linear kernel, and the known points have pairwise distinct \(c\). The analogous statement identifies \(\langle a_i\rangle\) from \(Q_A(c_i)\).

The rank bound proves that tensor rank is exactly \(r\). For any other decomposition of length \(r\) (over \(\mathbb C\)), the rank \(2r\) forces the factorization through its output two-vector direct sum to be full rank exactly as in Section 2. Therefore every term's \(b,c\) and \(a,c\) direction pairs occur in the same observed incidences, so its three factor lines coincide with those of one of our terms. Repeating any one triple would reduce the number of simple tensor terms after summing their scalar coefficients, contradicting rank \(r\). Thus each triple occurs exactly once. The \(r\) simple tensors with arbitrary nonzero representatives of these triples are linearly independent: a linear dependence would allow subtracting a multiple of it from the original coefficient list to eliminate at least one nonzero coefficient, again contradicting tensor rank \(r\). The recovered scalar coefficients are therefore uniquely determined by the original tensor. This proves essential uniqueness without assuming any prior generic identifiability theorem.

## 5. A uniform deterministic polynomial-time recovery algorithm

We spell out deterministic recovery of the finitely many projective \(c_i\) rather than treating an exponentially large collection of minors as an algorithm. The two observed flattenings and their kernels are found by Gaussian elimination on \(3n\times3n\) matrices. The rank gives \(r=\operatorname{rank}\mathcal K_T/2\). If the rank is in the stated range and the input has generic factors, the incidence analysis applies. For each of the three affine charts of \(\mathbb P^2\), set one nonzero coordinate of \(c\) to one and denote the other two by \(x,y\). Write \(Q(x,y)=Q_B(c)\), a real matrix with \(n\) columns and \(3k=O(n)\) rows of affine-linear polynomials.

Form the polynomial
\[
                   F(x,y)=\det(Q(x,y)^{\mathsf T} Q(x,y)).
\]
It has degree at most \(2n\). Over the real numbers the Gram matrix is positive semidefinite and
\[
                 F(x,y)=0 \iff \operatorname{rank}Q(x,y)<n.
\]
Thus the real zero set in each chart consists of finitely many points, exactly the \(c_i\) in this chart. We do not depend on a similar sum-of-squares assertion over \(\mathbb C\), where it would be false. The polynomial is nonzero because its real zero set is finite. It can be computed by evaluating the determinant on a grid of \((2n+1)^2\) integer pairs and interpolating (individual degrees at most \(2n\)); each determinant is a polynomial-size linear algebra problem.

Here is an elementary polynomial-time algorithm to find every real zero of such a bivariate polynomial known to have a finite real zero set. All polynomial degrees and coefficient counts in the procedure below are polynomial in the input degree; polynomial arithmetic is performed exactly over the real field generated by the numerical input and processed constants. If \(F\) is a nonzero constant there are no zeros. Otherwise compute its square-free part
\[
        G=F/\gcd(F,F_x,F_y)
\]
up to a nonzero scalar. In characteristic zero every irreducible factor of \(F\) loses precisely one unit of multiplicity in this gcd whenever it depends on the relevant derivative variable, so \(G\) is square-free and has the same real zeros. Multivariate gcd in two variables uses ordinary univariate subresultants over rational-function coefficients and content gcds (or their polynomial fraction-free implementation). The degrees and arithmetic operation counts are polynomial in the original degree for this fixed number of variables; e.g. all numerator/denominator degrees of subresultants are bounded by their defining determinant sizes times the coefficient degrees.

At an isolated real zero of \(G\), both \(G_x,G_y\) vanish, by the real implicit function theorem. Choose a directional derivative \(D_tG=G_x+t G_y\) with integer \(t\) among \(0,1,\ldots,\deg G\) such that \(\gcd(G,D_tG)=1\). Such a direction always exists for nonconstant square-free \(G\): for an irreducible nonconstant factor \(g\), divisibility of \(D_tG\) by \(g\) is equivalent to divisibility of \(D_tg\) by \(g\), by square-freeness and the product rule. Its degree is smaller than that of \(g\), so this means \(D_tg=0\). At most one scalar \(t\) has this property, because both partial derivatives cannot vanish identically in characteristic zero. At most \(\deg G\) factors exist, leaving at least one good choice; test by gcds. These arguments can be made over any characteristic-zero coefficient field, or over its algebraic closure.

The resultant \(\operatorname{Res}_y(G,D_tG)\) is a nonzero univariate polynomial in \(x\) whenever at least one polynomial has positive \(y\)-degree; both are coprime even after passing to the field of rational functions of \(x\), by the primitive-part lemma. If both are independent of \(y\), there is no isolated real zero (any real zero would give a whole line), so the chart has no desired points. In the general case every isolated real common zero \((x,y)\) gives a real root of that resultant, by the determinant definition/evaluation of the resultant, including possible degree drops. The resultant can be computed by a Sylvester determinant over univariate polynomials or by interpolation, and its degree is \(O((\deg G)^2)\).

Find all real roots \(x_0\) of this nonzero polynomial using the eigenvalues of its companion matrix (a constant resultant gives no candidates). For each root substitute \(x=x_0\) into \(G\) and find all real roots of the resulting univariate polynomial in \(y\), likewise by companion-matrix eigenvalues. This specialized polynomial cannot be identically zero for any real \(x_0\), since otherwise its real line would lie in the real zero set of \(G\), contradicting finiteness. The procedure is thus well defined and enumerates all desired zeros; one may explicitly filter by \(Q\)'s rank. It uses a polynomial number of real eigenvalue computations of polynomial sizes and polynomial scalar work. Duplicate roots and the same projective point obtained from different affine charts are removed by exact comparisons. This extraction does not rely on any ability to factor multivariate polynomials by an oracle. A companion eigenvalue computation supplies precisely the allowed exact univariate-root operation; no floating-point convergence is asserted.

The resulting projective points \([c_i]\) identify one-dimensional kernels of \(Q_B(c_i)\) and \(Q_A(c_i)\); take any nonzero real representatives \(b_i,a_i\) by Gaussian elimination and normalize the \(c_i\) by their chosen chart. Solve the unique linear system
\(T=\sum_i\gamma_i a_i\otimes b_i\otimes c_i\) in the \(r\) coefficients. Its uniqueness and nonzero solutions were proved in Section 4. Return the simple tensors including those weights. All stages have fixed polynomial complexity in \(n\) under the model of the question, even for \(s\) a fixed positive fraction of \(n\). Together with the rank and uniqueness conclusions, this completes Theorem 1.

## 6. Scope and closest antecedents

[K] P. Koiran, *An efficient uniqueness theorem for overcomplete tensor decomposition*, Proceedings SODA 2025, 1909–1932, DOI 10.1137/1.9781611978322.60, arXiv:2404.07801, https://arxiv.org/pdf/2404.07801 . The actual printed §1.2(ii), p.4, explicitly leaves three slices open, with the concrete \(1.01n\) example. Its Theorem 1 uses at least four slices and extends to generic \(r\le4n/3\) for that case. The assertion here is three slices, not an improvement to the four-or-more-slice theorem.

[KMW] P. K. Kothari, A. Moitra and A. S. Wein, *Overcomplete Tensor Decomposition via Koszul–Young Flattenings*, arXiv:2411.14344, https://arxiv.org/pdf/2411.14344 . Their rank-detection and decomposition algorithms using Koszul–Young flattenings achieve a factor approaching two in the balanced growing-mode regimes. We credit their flattening and kernel-based algorithmic landscape, as well as classical Strassen rank detection. The new step here is the exact rank-drop incidence of a fixed three-dimensional mode, its reduced finite witness, and deterministic bounded-variable extraction. We do not claim the general flattening technique or rank detection as new.

[DDL] I. Domanov and L. De Lathauwer, *Canonical polyadic decomposition of third-order tensors: relaxed uniqueness conditions and algebraic algorithm*, arXiv:1501.07251v2, https://arxiv.org/pdf/1501.07251 . More precisely, the actual Section 5.2, Theorem 14 and Algorithm 2 give a computational algebraic CPD method, but the conclusion on printed p.19 states a matrix size \(\binom{K+m+l-1}{m+l}^2\), with \(m=R-K+2\). For the orientation with \(K=n\), \(R=(1+\delta)n\) and fixed positive \(\delta\), this size is already exponential in \(n\), unlike our fixed-variable elimination. Their familiar bound \(R(R-1)\le I(I-1)J(J-1)/2\) applies to the full-column-rank \(K=R\) setting (actual Theorem 2, equation (6)), not the three-slice fixed-fraction overcomplete case. Their algebraic CPD methods are important antecedents; we do not make a first generic identifiability claim.

[NLA] Open Problems in Numerical Linear Algebra, TR-49, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-49/README.md , actual December 30, 2026 entry. Records the exact real \(n\times n\times3\), \(r=\lfloor1.01n\rfloor\) question in the linear algebra model allowing eigendecomposition.

Classical ingredients also include simultaneous diagonalization in the square/undercomplete case, elementary Descartes' sign rule, the standard projective fiber-dimension and finite coherent-module semicontinuity facts, and standard determinant/subresultant elimination. These are credited as tools, not claimed as new.

The primary sources and targeted current searches for Koiran three slices, generic overcomplete \(n\times n\times3\) decomposition, and Koszul-kernel recovery found the cited methods, general commutator-bound applications, and the algorithmic Kruskal theorem (which does not cover this asymptotic rank with three slices). Raw WRS (14,045 entries) exact source IDs, author, Koszul–Young and overcomplete/three-slice tensor terminology found zero hits; AIRR (5,021) found only an unrelated quasinormal-mode paper by broad text match. No competing exact recovery result was located in these searches. Own repository category trees (Algebra, Algebraic Geometry, Linear Algebra, Numerical Analysis, Numerical Linear Algebra, and computer-science and complexity categories, including Kelvin paths) and the official OpenAI math catalogue had no matching Koiran/three-slice/overcomplete tensor scope.

The standalone exact checker `ThreeSliceKoszulKernelIncidenceCertificate.py` reconstructs the explicit direct-sum witness over \(\mathbb F_{31}\) for block sizes \((5),(5,5),(5,6)\), independently computes the flattening kernel, enumerates every one of the 993 projective directions, tests all rank drops and verifies full tangent rank. It reports respectively \(r=6,12,13\), flattening ranks \(12,24,26\), exactly \(6,12,13\) detected projective points and tangent ranks \(6,11,12\). These finite-field checks illustrate the formulas, not the proof of genericity over the complexes.

We do not claim the maximal generically identifiable three-slice rank, numerical robustness, arbitrary nongeneric recovery, or bit-polynomial real algebraic output for rational input. The theorem is an exact arithmetic algorithm allowing eigendecomposition, which is precisely the stated model.
