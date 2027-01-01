# The six similar conics problem: a negative answer by planar Gale duality

## 1. Statement and background

Croft–Falconer–Guy, *Unsolved Problems in Geometry* (Springer, 1991), Problem A33, printed p. 43, asks whether six planar points not all lying on one conic can have the six conics determined by their five-point subsets all similar. The actual problem text is reproduced in the scanned edition at https://www.scribd.com/document/722412493/Unsolved-Problems-in-Geometry-Unsolved-Problems-in-Intuitive-Mathematics-1-Hallard-T-Croft-Kenneth-Falconer-Etc-1991-Z-Library ; see also the publisher's DOI https://doi.org/10.1007/978-1-4612-0963-8 . The source records the known negative answer for the stronger hypothesis of congruence, with separate antecedents for the different conic types; we do not claim those congruence results as new. The question for similarity is strictly weaker because the scale factors are allowed to vary from one conic to another. The second problem in A33, concerning every five-point subset of an infinite set, is distinct and is not addressed here.

We prove the negative answer for all nondegenerate conic types in a uniform way, and also handle the degenerate pair-of-lines case if general position is relaxed enough to admit it.

**Theorem.** Let \(p_1,\dots,p_6\) be six distinct points of the real affine plane, not all contained in the zero set of any nonzero polynomial of degree at most two. For each \(i\), let \(C_i\) be the unique conic through the five points \(p_j\), \(j\ne i\). The six conics \(C_1,\dots,C_6\) cannot be mutually similar, even if arbitrary positive similarity scales and both orientation-preserving and orientation-reversing similarities are permitted.

In the usual general-position reading of A33, the condition that the points do not lie on a single conic is exactly the stated exclusion of a common nonzero quadratic equation. The degree-at-most-two wording covers degenerate equations without an exceptional interpretation; the theorem below includes the possibility of a conic consisting of two real lines.

## 2. Quadratic interpolation and the dual point configuration

Write \(p_i=(x_i,y_i)\), and let \(\mathcal V=\mathbb R[X,Y]_{\le2}\), a six-dimensional real vector space. The evaluation map
\[
 E:\mathcal V\longrightarrow\mathbb R^6,\qquad
 E(f)=(f(p_1),\dots,f(p_6))
\]
is injective by the hypothesis excluding a common conic, hence a linear isomorphism. For each \(i\) define the unique Lagrange polynomial \(f_i=E^{-1}(e_i)\), where \(e_i\) is the \(i\)-th coordinate vector. Thus
\[
 f_i(p_j)=\delta_{ij},\qquad
 f=\sum_{i=1}^6 f(p_i) f_i\quad(f\in\mathcal V).                 \tag{1}
\]
The polynomials vanishing on the five points other than \(p_i\) form the one-dimensional span of \(f_i\); in particular \(C_i\) is its zero set. Since four collinear points would lie with the other two on a union of two lines, no four of the \(p_i\) are collinear. Therefore \(f_i\) is genuinely quadratic: a nonzero affine linear polynomial cannot vanish at five of the points.

Write
\[
 f_i(X,Y)=a_iX^2+2b_iXY+c_iY^2+d_iX+e_iY+g_i,\qquad
 q_i=(a_i,b_i,c_i)^T.
\]
Each \(q_i\ne0\). Let
\[
 P=\begin{pmatrix}
 1&1&1&1&1&1\\
 x_1&x_2&x_3&x_4&x_5&x_6\\
 y_1&y_2&y_3&y_4&y_5&y_6
 \end{pmatrix},
 \qquad Q=(q_1\ q_2\ \cdots\ q_6). 
\]
Taking homogeneous quadratic parts in (1) for the three affine coordinate functions gives
\[
                         P Q^T=0.                              \tag{2}
\]
Both matrices have rank three: for \(P\) this follows from the absence of four collinear points; for \(Q\), take the homogeneous quadratic parts of the reproducing identities for \(X^2,XY,Y^2\) in (1). Hence the row space of \(Q\) is exactly \(\ker P\) and that of \(P\) exactly \(\ker Q\), with kernels understood in \(\mathbb R^6\). The projective points \([q_i]\in\mathbb{RP}^2\) are the classical Gale-dual configuration of the original homogeneous columns of \(P\).

In the case when no three \(p_i\) are collinear, no three columns of \(Q\) are linearly dependent. Indeed, if \(Q_I\) is a singular \(3\times3\) submatrix for a three-subset \(I\) of the indices, there is a nonzero \(v\in\mathbb R^6\) supported in \(I\) with \(Qv=0\). By (2), \(v=P^T w\) for nonzero \(w\in\mathbb R^3\). Its coordinates on the complementary three indices vanish, so these three columns of \(P\) lie on a projective line, contradiction. Consequently the six projective points \([q_i]\) are distinct and no three are collinear.

## 3. The six-point Gale conic lemma

For completeness we give the elementary linear algebra proof of the precise classical Gale-duality fact used here. It is not a new general theorem about Gale transforms.

**Lemma.** Suppose \(P,Q\) are real \(3\times6\) matrices of rank three with \(PQ^T=0\), and all three-column minors of both matrices are nonzero. If the six projective columns of \(Q\) lie on a projective conic, then the same is true of the six projective columns of \(P\).

**Proof.** A nonzero degenerate real homogeneous quadratic in three variables has its real projective zero locus contained in a union of at most two projective lines (or a single point, or empty), as follows by diagonalizing its symmetric matrix. Since no three projective columns of \(Q\) are collinear, a degenerate conic cannot contain all six. The conic in the hypothesis is thus nondegenerate and has real points.

Every nondegenerate real projective conic with real points is projectively equivalent to the usual conic parametrized by \([1:t:t^2]\), with one additional parameter \(t=\infty\). For example, diagonalize the defining indefinite quadratic form, reduce it by a real invertible coordinate transformation to \(Z_0Z_2-Z_1^2=0\), and use the projective parameter \([s:t]\mapsto[s^2:st:t^2]\). The induced invertible projective-parameter changes permit choosing the single infinity point away from the given finite set of six points. Thus an invertible row change in \(Q\) makes its columns
\[
                      c_i(1,t_i,t_i^2)^T,                     \tag{3}
\]
where every \(c_i\ne0\) and the \(t_i\) are distinct finite real numbers. Such a row change preserves the relation (2) and all relevant kernels.

Put
\[
                 w_i=\frac1{\prod_{j\ne i}(t_i-t_j)}.
\]
Ordinary one-variable Lagrange interpolation of \(T^k\) at six points and comparison of the coefficient of \(T^5\) shows that
\[
                       \sum_{i=1}^6 w_i t_i^k=0
                            \quad(0\le k\le4).                 \tag{4}
\]
To see this directly, the \(i\)-th univariate Lagrange polynomial is \(w_i\prod_{j\ne i}(T-t_j)\), with leading coefficient \(w_i\); the left-hand polynomial \(T^k\) has vanishing \(T^5\) coefficient for exactly these five values of \(k\).

Let \(P'\) be the matrix whose \(i\)-th column is
\[
                          (w_i/c_i)(1,t_i,t_i^2)^T .           \tag{5}
\]
It has rank three by the Vandermonde determinant for any three distinct \(t_i\). Equations (3)–(4) give \(P'Q^T=0\): the \((r,s)\)-entry for \(r,s=0,1,2\) is \(\sum_i w_i t_i^{r+s}=0\). Since the annihilator of the row space of \(Q\) is three-dimensional, the row spaces of \(P\) and \(P'\) coincide. Therefore \(P=AP'\) for an invertible real \(3\times3\) matrix \(A\). Its projective columns lie on the projective image under \(A\) of the conic \(Z_0Z_2-Z_1^2=0\). This proves the lemma. \(\square\)

## 4. Similarity forces the forbidden dual conic

Assume first that all six conics are nondegenerate. Then the original six points have no collinear triple: if three points were collinear, choose any omitted index outside that triple. Restricting the corresponding conic's quadratic polynomial to the line gives a polynomial of degree at most two with three distinct zeros, so it vanishes identically on the line, making the conic degenerate. Here we have used the elementary fact that a polynomial of degree at most two vanishing on a whole line is divisible by its affine line equation, and its homogenization is then reducible.

For each \(i\) let
\[
                        A_i=\begin{pmatrix}a_i&b_i\\b_i&c_i\end{pmatrix}.
\]
If the six nondegenerate conics are mutually similar, then their defining polynomials transform into one another up to nonzero scalar factors under invertible Euclidean similarities. One way to justify that scalar assertion without an algebraic-geometric assumption is to use the five prescribed points: a transformed defining polynomial for \(C_j\) that vanishes on \(C_i\) vanishes on the five points defining \(C_i\), so by (1) it is a nonzero scalar multiple of \(f_i\). Taking homogeneous quadratic parts after the ambient translation, orthogonal change and uniform scaling yields
\[
                          A_i=s_{ij} O_{ij}^T A_j O_{ij},
                   \qquad s_{ij}\in\mathbb R\setminus\{0\},\
                          O_{ij}\in O(2).                       \tag{6}
\]
The square of the Euclidean scale has been included in the nonzero scalar \(s_{ij}\).

If one trace \(\operatorname{tr}A_i\) is zero, they are all zero by (6). Then all columns \(q_i\) satisfy \(a_i+c_i=0\), which gives \(\operatorname{rank}Q\le2\), contradiction.

Otherwise all traces are nonzero, and (6) gives the same real number
\[
                      \kappa=\frac{\det A_i}{(\operatorname{tr} A_i)^2}
                                                           \tag{7}
\]
for every \(i\). In other words, every projective point \([a_i:b_i:c_i]\) lies on the real projective conic
\[
                         ac-b^2-\kappa(a+c)^2=0.                \tag{8}
\]
This is a nonzero homogeneous quadratic equation, since its coefficient of \(b^2\) is \(-1\). There is no need to divide by the determinant, so the parabola case (zero determinant of the homogeneous quadratic part) is included. The same argument covers unequal axes of ellipses and hyperbolas, and even the possibility that equation (8) is degenerate: that case is automatically impossible by the no-three-collinear property of Section 2 and the first step of the lemma.

Apply the lemma to the nondegenerate equation (8). It follows that all projective columns \([1:x_i:y_i]\) of \(P\) lie on a projective conic. Restricting its nonzero homogeneous quadratic equation to the affine chart \(Z_0=1\) gives a nonzero polynomial in \(\mathcal V\) vanishing on all six points. (Restriction to that chart cannot make a homogeneous polynomial identically zero.) This contradicts the premise. Thus the six nondegenerate conics cannot be mutually similar.

Notice that the proof uses only the similarity invariant (7), a weaker condition than mutual similarity in certain hyperbola types where the two branches may interchange their axes. The conclusion in particular rules out all six having the same value of this invariant; trace-zero conics are treated separately. No rigid-motion or congruence classification is required.

## 5. Degenerate conic cases

If some five-point conic is degenerate and all six are mutually similar, then all six are degenerate. A real degenerate conic containing five distinct real affine points and no four collinear must be a pair of distinct real affine lines: a double line, a single real line with a component only at infinity, or a lone projective point cannot contain those five points. This follows from the same diagonalization description of reducible or definite semidefinite homogeneous quadratic forms used above.

For each omitted index, the remaining five points then contain a collinear triple by the pigeonhole principle. Let \(\mathcal T\) be the collection of collinear triples among the six points. No four points are collinear, so the intersection of two different triples is at most one point. No two triples can be disjoint, or all six would lie on their two lines. Thus any two distinct triples intersect in exactly one point, and the common intersection of all triples is empty, because for each point there is a triple avoiding it.

Choose two distinct triples \(T_1,T_2\), with common point \(v_{12}\), and then choose \(T_3\) avoiding \(v_{12}\). Their three pairwise intersection points \(v_{12},v_{23},v_{31}\) are distinct. Their union contains \(9-3=6\) points, so consists of exactly the original six points. The three corresponding lines \(L_1,L_2,L_3\) are distinct, meet at those different vertices, and are the side lines of a nondegenerate triangle. Each \(T_i\) contains its two pairwise intersection points and one private point \(r_i\), which is not on either of the other two lines. Indeed any additional such incidence would force two distinct lines to have two intersection points.

Omit \(r_i\). The union of the other two side lines contains all five remaining points, hence is the uniquely determined conic. Mutual similarity of these three line pairs implies that the smaller unoriented angles between each pair of triangle side lines are equal. The triangle must be equilateral: if the common angle is \(\theta\in(0,\pi/2]\), each interior angle is either \(\theta\) or \(\pi-\theta\), and at most one can be obtuse. One obtuse angle gives a sum \(\pi+\theta>\pi\). A right angle with all angles having the same smaller line angle would make all three right angles, also impossible. Thus all three interior angles equal \(\pi/3\).

Now omit the triangle vertex \(v_{12}\). The five remaining points are the three points on \(L_3\), and the two private points \(r_1,r_2\). Their conic is therefore the union of \(L_3\) and the line \(M\) through \(r_1,r_2\), again by uniqueness. For this pair of lines to be similar to the earlier three line pairs, its smaller angle must be \(\pi/3\). Relative to \(L_3\), the only two possible unoriented directions making that angle are the directions of \(L_1,L_2\). If \(M\) is parallel to \(L_1\), it coincides with \(L_1\) because it contains \(r_1\), but then \(r_2\) lies on \(L_1\), contrary to its private status. The other direction gives the identical contradiction with \(L_2\). This rules out all the degenerate cases and completes the proof. \(\square\)

## 6. Scope

This is an answer to the six-similar-conics question in CFG A33, not a new claim about the earlier six-congruent-conics problem or the other, infinite-set question in A33. The key mechanism is the combination of quadratic Lagrange interpolation, the standard Gale-dual conic equivalence for six points in the projective plane, and the homogeneous similarity invariant. We include the Gale lemma explicitly to keep the proof self-contained and do not claim its classical content as new.

### Source and independent-check status (January 1, 2027)

The actual CFG A33 printed p. 43 question for six similar conics was directly inspected. The old congruence-only results recorded in that source and the standard Gale conic equivalence are antecedents, not claimed here as new. The current preprint *Five-Point Hyperbolas on Power Curves and Near Lamé-Oval Vertices*, arXiv:2608.00790, concerns the separate Reznick infinite-set part of A33 and explicitly addresses a proposed Lamé-oval example; it does not supply the six-similar-conics result. Recent exact source searches and broad research-registry screens (WRS 14,045 records, AIRR 5,277 records on January 1) found no matching six-similar-conics resolution. The proof was independently reconstructed by three separate mathematical reviewers, including all degenerate pair-of-lines cases; each found no mathematical objection. This is a scoped documented source search, not an assertion of exhaustive historical priority.

