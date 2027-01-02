# Exact zero-error PPT distillation for every qutrit Weyl–Bell support

## Complete affine classification, algebraic values, and heterogeneous tensor multiplicativity

January 2, 2027

## Abstract

Exact PPT entanglement distillation depends only on the input support projector. The additive min-Rains relaxation is not asymptotically tight for general two-qutrit supports, as proved by Zhu and Wang. We give a complete exact classification for the distinct family consisting of spans of arbitrary nonempty subsets of the nine two-qutrit Weyl–Bell vectors. The one-shot optimization equals the min-Rains relaxation on every one of these 511 supports, and hence is exactly multiplicative, including heterogeneous tensor products of such supports. The five cases are: supports containing an affine phase-space line, singletons, pairs, noncollinear triangles, and four-point caps. Their one-shot norm values are respectively \(1,\ 1/3,\ 2/3,\ (c^2-ab)/(c-a),\ 2-2\sqrt3/3\), where \(a<b<c\) are the three roots of \(t^3-t^2+1/9=0\). Thus the regularized rate is the negative base-two logarithm of the corresponding value. The proof uses phase-space affine symmetries, an exact common \(3\times3\) block of the partially transposed Bell-diagonal effect, and short algebraic dual lower certificates. This solves the exact support-family subproblem, not the general efficient regularization question.

## 1. Statement and precise prior

For a nonzero bipartite orthogonal projection \(P\), let \(\Gamma\) denote partial transpose on the second system. The one-shot norm optimization for exact distillation under completely PPT-preserving channels is
\[
 W_0(P)=\min_{P\le E\le I}\|E^\Gamma\|_\infty,
 \tag{1}
\]
and the min-Rains relaxed norm is
\[
 M(P)=\min_{R\ge P}\|R^\Gamma\|_\infty .
 \tag{2}
\]
These are the definitions in [WD16, WD17, ZW26], also recorded in the exact regularized zero-error PPT distillable entanglement problem [Q]. The exact number of maximally entangled Schmidt coefficients which can be distilled with unit fidelity from a state of support \(P\) is \(\lfloor W_0(P)^{-1}\rfloor\). The regularized rate in ebits per copy is
\[
 E^\infty_{0,\mathrm{PPT}}(P)=
     \lim_{k\to\infty}-k^{-1}\log_2 W_0(P^{\otimes k}).
 \tag{3}
\]
Wang and Duan prove the multiplicativity of \(M\), and Zhu and Wang show that \(M\) nevertheless need not equal the regularized value: their explicit two-qutrit rank-three non-Weyl support separates the relaxation from the exact rate [ZW26, Theorem 3.1, Eq. (3.9)]. We do not claim \(W_0=M\) outside the family below.

Let \(\omega=e^{2\pi i/3}\). All phase-space coordinates in this paper are in \(\mathbb F_3^2\), with addition modulo three. Define the nine normalized orthogonal Bell vectors and their projectors by
\[
 |\Phi_{a,b}\rangle=\frac1{\sqrt3}
       \sum_{r\in\mathbb F_3}\omega^{br}|r,r+a\rangle,\qquad
 P_{a,b}=|\Phi_{a,b}\rangle\langle\Phi_{a,b}|.
 \tag{4}
\]
For any nonempty label subset \(S\subset\mathbb F_3^2\), set
\(P_S=\sum_{(a,b)\in S}P_{a,b}\). The input density operator may be *any* state whose support is \(P_S\); it need not itself be Bell-diagonal.

An affine line in \(\mathbb F_3^2\) is a three-point set \(\{u+t v:t\in\mathbb F_3\}\) for \(v\ne0\). A cap is a set containing no full affine line. Let \(a<b<c\) (real scalars, not phase-space coordinates) be the three roots of
\[
 p(t)=t^3-t^2+1/9.
 \tag{5}
\]
Each root is simple, with rational isolating intervals
\[
 -3/10<a<-29/100,\quad
 44/100<b<45/100,\quad
 84/100<c<85/100.
 \tag{6}
\]
The sign changes at these separated interval endpoints give all three roots of the cubic, and the sum of the roots is 1.

**Theorem 1 (complete qutrit Weyl support classification).** For every nonempty \(S\subset\mathbb F_3^2\),
\[
 W_0(P_S)=M(P_S)=v(S),
 \tag{7}
\]
where
\[
\begin{array}{c|c}
\mathrm{type\ of\ }S &v(S)\\ \hline
 S\text{ contains an affine line}&1\\
 |S|=1&1/3\\
 |S|=2&2/3\\
 |S|=3,\ S\text{ contains no line}&(c^2-ab)/(c-a)\\
 |S|=4,\ S\text{ contains no line}&2-2\sqrt3/3 .
\end{array}
\tag{8}
\]
These cases exhaust all 511 nonempty sets. The cubic expression is approximately \(0.7422271989686\), and the four-cap expression is approximately \(0.8452994616207\); these decimals are illustrative, not needed in the proof.

**Corollary 2 (exact rates and one-shot dimensions, including heterogeneous products).** For arbitrary nonempty qutrit Bell supports \(S_1,\ldots,S_k\),
\[
 W_0(P_{S_1}\otimes\cdots\otimes P_{S_k})
   = M(P_{S_1}\otimes\cdots\otimes P_{S_k})
   =\prod_{\ell=1}^k v(S_\ell).
 \tag{9}
\]
In particular
\[
 E^\infty_{0,\mathrm{PPT}}(P_S)=-\log_2 v(S),\qquad
 M_k^{\rm out}=\left\lfloor v(S)^{-k}\right\rfloor
 \tag{10}
\]
for every positive integer blocklength \(k\), where \(M_k^{\rm out}\) is the largest exactly distilled Schmidt rank. The smallest blocklength from which at least one Bell pair can be distilled is \(1,2,3,5\) for singleton, pair, noncollinear-triangle, and four-cap supports, respectively; line-containing supports never allow exact positive entanglement. The formulas are efficiently evaluable on this finite support family from rational isolating intervals for the cubic and ordinary square-root and logarithm computation.

We prove the exact norm values by reducing both SDPs to the same explicit finite optimization with nonnegative outside coefficients and by showing a minimizing effect satisfies the stronger upper bound \(E\le I\). In particular there is no unproved assumption of tensor multiplicativity of \(W_0\) or a numerical SDP certificate in the argument.

## 2. Min-Rains tensorization and the sandwich principle

For completeness the multiplicative relaxation (2) admits the dual formula
\[
 M(P)=\max\{\operatorname{Tr}(P T):\ T\ge0,\ \|T^\Gamma\|_1\le1\}.
 \tag{11}
\]
This is the Wang–Duan min-Rains SDP [WD17] and is displayed in [ZW26, Eqs. (2.8)–(2.9)]. Here is a direct verification of the ingredients we use. The primal is the minimization of \(t\) subject to \(R\ge P\), \(tI\pm R^\Gamma\ge0\) with \(R\) Hermitian. Choosing \(R=2I,t=3\) is strict feasibility, since \(P\le I\). With positive semidefinite Lagrange multipliers \(T,U,V\) for \(R-P,tI-R^\Gamma,tI+R^\Gamma\), optimizing the free variables \(t,R\) gives \(\operatorname{Tr}(U+V)=1\), \(T^\Gamma=U-V\). The dual objective is \(\operatorname{Tr}PT\). Existence of \(U,V\ge0\) with difference \(T^\Gamma\) and sum trace one is equivalent to \(\|T^\Gamma\|_1\le1\): use the positive and negative parts and add a common positive operator with suitable trace to both if necessary. Strong finite-dimensional SDP duality yields (11).

Tensoring feasible primal points gives
\[
 M(P\otimes Q)\le M(P)M(Q)
\]
since \(R_P\otimes R_Q\ge P\otimes Q\) for \(R_P\ge P\ge0,R_Q\ge Q\ge0\) and the operator norm of the partially transposed tensor product is the product of the norms. Tensoring feasible dual points in (11) gives the opposite inequality, because positivity and the trace norm constraint tensorize, and the objective factors. Thus \(M\) is multiplicative. Likewise \(W_0(P\otimes Q)\le W_0(P)W_0(Q)\) by tensoring feasible effects in (1). Since \(M\le W_0\), equality of the two norms on individual supports implies equality and multiplicativity on their product supports, even with different individual projections:
\[
 \prod_\ell M(P_\ell)
  =M\bigl(\bigotimes_\ell P_\ell\bigr)
  \le W_0\bigl(\bigotimes_\ell P_\ell\bigr)
  \le\prod_\ell W_0(P_\ell).
 \tag{12}
\]
This is the only regularization principle needed below.

## 3. Bell dephasing, affine transformations, and the common partial-transpose block

Let \(X|r\rangle=|r+1\rangle\) and \(Z|r\rangle=\omega^r|r\rangle\). The two commuting bipartite unitaries \(X\otimes X\) and \(Z\otimes Z^{-1}\) act on \(\Phi_{a,b}\) by the characters \(\omega^{-b}\) and \(\omega^{-a}\) respectively, as follows directly from (4). Their three powers generate the nine-phase dephasing average
\[
 {\cal D}(E)=\frac19\sum_{j,k=0}^2
    (X\otimes X)^j(Z\otimes Z^{-1})^k
       E (Z\otimes Z^{-1})^{-k}(X\otimes X)^{-j}.
 \tag{13}
\]
Since the pair of characters distinguishes all nine Bell labels, \({\cal D}(E)\) is Bell-diagonal. These are local unitaries fixing each \(P_{a,b}\) under conjugation. They preserve both order constraints in (1) and the order constraint in (2), and preserve \(\|E^\Gamma\|_\infty\) individually since partial transpose conjugates the second-system unitary to its complex conjugate. Convexity of the operator norm shows that the average cannot increase the objective. Thus both optima may be taken among matrices
\[
 E=\sum_{a,b} e_{a,b}P_{a,b},\qquad e_{a,b}\in\mathbb R .
 \tag{14}
\]
For \(W_0\), the constraints are \(e_z=1\) on \(S\), \(0\le e_z\le1\) outside \(S\). For \(M\), they are \(e_z\ge1\) on \(S\), \(e_z\ge0\) outside.

We also use the affine transformations of the label plane. A displacement on the second subsystem provides every translation of \((a,b)\). For any single-qutrit unitary \(U\) we have \((\overline U\otimes U)|\Phi_{0,0}\rangle=|\Phi_{0,0}\rangle\). The relative Weyl operators \(X^aZ^b\) conjugate to one another, up to phase, under the Fourier unitary and the quadratic phase unitary. The Fourier unitary sends the generator labels to the standard symplectic rotation, and the quadratic phase unitary sends one generator to itself and the other to that generator times the first (up to phase). These two label maps generate the elementary shears and \(\mathrm{SL}(2,\mathbb F_3)\); this is also the standard Weyl–Clifford covariance. For clarity, one may choose the Fourier matrix \(F_{r,s}=\omega^{rs}/\sqrt3\), for which \(F X F^\dagger=Z\), \(F Z F^\dagger=X^{-1}\), and choose \(D|r\rangle=\omega^{r(r-1)/2}|r\rangle\), for which \(D X D^\dagger=XZ,D Z D^\dagger=Z\). Conjugating on the second relative Weyl operator therefore implements the listed label maps, and elementary elimination over \(\mathbb F_3\) gives the claimed group generation.

Full entrywise complex conjugation sends \(\Phi_{a,b}\) to \(\Phi_{a,-b}\), implementing the determinant \(-1\) reflection. Conjugation on Hermitian operators is a real-linear order isometry and commutes with partial transpose; it is used here solely as a symmetry of the SDP, not as a physical quantum operation. Every invertible \(2\times2\) matrix over \(\mathbb F_3\) has determinant \(1\) or \(-1\). Hence the full affine group \(\mathrm{AGL}(2,3)\) acts by norm- and order-preserving transformations of the optimization, sending each support to its affine image. In particular affine-equivalent supports have the same values. Averaging over a finite affine subgroup that preserves \(S\) makes the coefficients (14) constant on its orbits without increasing either objective.

We now compute the partially transposed effect explicitly. By (4),
\[
 P_{a,b}^\Gamma=\frac13\sum_{r,s}
      \omega^{b(r-s)}|r,s+a\rangle\langle s,r+a|.
 \tag{15}
\]
The total computational coordinate \(t=r+s+a\in\mathbb F_3\) is preserved by this operator. For each \(t\), identify its invariant three-dimensional subspace with \(\mathbb C^3\) by associating the one-coordinate vector \(|k\rangle\) with the bipartite vector
\[
 |k+t/2,t/2-k\rangle,
\]
where \(1/2=2\) in \(\mathbb F_3\). Acting (15) on this vector sets the summation index \(s=k+t/2\), hence \(r=t/2-a-k\). The outgoing coordinate becomes \(k'=-a-k\), the phase is \(\omega^{b(-a-2k)}\), and the result is in the same total-\(t\) subspace. Write \(q=-a/2\); since the field is \(\mathbb F_3\), \(q=a\). Define the Hermitian involution
\[
 A_{q,b}|k\rangle=\omega^{2b(q-k)}|2q-k\rangle .
 \tag{16}
\]
The same \(3\times3\) matrix \(A_{a,b}/3\) acts in each of the three blocks. Hermiticity and \(A_{q,b}^2=I\) follow by applying the reflection twice, and \(\operatorname{Tr}A_{q,b}=1\) since the only diagonal position is \(k=q\) with phase one.

Consequently for (14)
\[
 \|E^\Gamma\|_\infty=
      \left\|\frac13\sum_{q,b} e_{q,b} A_{q,b}\right\|_\infty.
 \tag{17}
\]
There is no loss of an angular sector, norm scaling, or multiplicity: the other two blocks are identical in these coordinates. Summing (16) first over \(b\) also gives \(\frac13\sum_{q,b}A_{q,b}=I_3\), consistently with the partial transpose of the identity bipartite operator.

## 4. Finite affine support classes

Any support containing an affine line has \(W_0=M=1\). Indeed every affine line is affine-equivalent to \(\{(0,b):b\in\mathbb F_3\}\), whose uniform Bell mixture is
\[
 \frac13\sum_{b}P_{0,b}
    =\frac13\sum_r |r,r\rangle\langle r,r|,
\]
a separable state supported in this line. The affine transformations above preserve separability and map it to a separable state \(\sigma\) on the chosen line. Consequently \(P_S\sigma=\sigma\), \(\sigma^\Gamma\ge0\), \(\|\sigma^\Gamma\|_1=1\), and (11) gives \(M(P_S)\ge1\). The feasible identity effect gives \(W_0(P_S)\le1\), proving equality.

If \(S\) has no line, then \(|S|\le4\). For if it contained a five-point subset with no line, in each of the four affine directions the three parallel lines would partition those five points into occupancies \(2,2,1\), giving exactly two pairs in that direction. Every unordered pair determines a unique direction, but this would give only \(4\cdot2=8<\binom52=10\) pairs, contradiction.

All singleton and pair supports are each one affine orbit. Any noncollinear triangle is mapped to
\[
 S_\triangle=\{(0,0),(1,0),(0,1)\}
 \tag{18}
\]
by translating one vertex to zero and mapping the two independent edge vectors to the standard basis. The affine subgroup permuting the three vertices acts transitively on this triangle. The three third points of its edge lines,
\[
 O_1=\{(0,2),(2,0),(2,2)\},
\]
are another transitive orbit of this subgroup: every such point is the unique third point of one side, and the side permutations are transitive. The remaining three points
\[
 O_2=\{(1,1),(1,2),(2,1)\}
\]
are also a transitive orbit: if the triangle vertices are \(v_0,v_1,v_2\), these points are \(v_0+v_1+v_2+v_j\), \(j=0,1,2\). Under an affine map \(g(v)=L v+w\) this construction is equivariant because \(4w=w\) in characteristic three, and vertex permutations are transitive. These are exactly the possible fourth points that do not complete a line. Hence all four-point caps are affine-equivalent to
\[
 S_\square=\{(0,0),(1,0),(0,1),(1,1)\}.
 \tag{19}
\]
For this square cap the subgroup generated by swapping the two coordinates and the two coordinate reflections \(x_i\mapsto1-x_i\) has the following orbits: the four square vertices, the four cross points
\(O_1'=\{(0,2),(1,2),(2,0),(2,1)\}\),
and the point \(O_2'=\{(2,2)\}\). The reflections fix coordinate 2, so these assertions follow directly, and in particular the subgroup is transitive on the cap. This exhausts every possible support type.

For singleton and pair supports we may choose \(S=\{(0,b):b\in J\}\) with \(|J|=r\in\{1,2\}\) by affine symmetry. The product vector \(|0,0\rangle\) has overlap squared \(1/3\) with each selected Bell vector, so its product density \(\tau\) satisfies \(\operatorname{Tr}P_S\tau=r/3\), \(\|\tau^\Gamma\|_1=1\). Thus (11) gives \(M(P_S)\ge r/3\). On the other hand, each Bell projector has partially transposed norm \(1/3\) by (15)–(17) (or by its swap form), so the feasible projection \(E=P_S\) gives \(W_0(P_S)\le r/3\) by the triangle inequality. With \(M\le W_0\) these are equal. This proves the first three rows of (8).

## 5. Noncollinear triangle: exact three-orbit calculation

Let \(S=S_\triangle\) and use the three orbits (18) and \(O_1,O_2\). By the symmetry argument after (14), all coefficients in an optimizing min-Rains matrix may be taken constant on each of these orbits. The common coefficient on \(S\) is at least 1. Dividing all coefficients by this common value if it exceeds 1 preserves feasibility in (2) and decreases the objective by homogeneity (the objective is positive since the nonzero projection is dominated). Thus the computation of \(M\) can be restricted to common coefficient exactly 1 on \(S\). The outside coefficients are arbitrary \(x,y\ge0\). For \(W_0\) they are additionally at most 1. Define
\[
 B_0=\frac13\sum_{z\in S_\triangle}A_z,\quad
 B_1=\frac13\sum_{z\in O_1}A_z,\quad
 B_2=\frac13\sum_{z\in O_2}A_z .
\]
Then the reduced objective is the norm of \(B_0+x B_1+y B_2\). The block matrices can be evaluated from (16). In basis order \(0,1,2\), with \(\bar\omega=\omega^2\), they are
\[
 B_0=\frac13
 \begin{pmatrix}2&0&1\\0&1&-\omega\\1&-\bar\omega&0\end{pmatrix},\qquad
 B_1=\frac13
 \begin{pmatrix}1&-\bar\omega&0\\-\omega&0&\omega\\0&\bar\omega&2\end{pmatrix},\qquad
 B_2=I-B_0-B_1.
 \tag{20}
\]
Multiplying the two displayed numerators, using \(\omega\bar\omega=1\) and \(1+\omega+\bar\omega=0\), gives zero commutator. Consequently all three block sums commute. The characteristic polynomial of \(B_0\), directly from its determinant expansion, is \(p(t)\) in (5). Each of \(O_1,O_2\) is also a noncollinear triangle, so affine equivalence of these label triangles shows that \(B_1,B_2\) have the same spectrum as \(B_0\): equivalently, the corresponding sums of Bell projectors have equal partially transposed spectrum, whose three blocks are identical by (17). One may instead check the common characteristic polynomial directly in (20).

Thus in a simultaneous orthonormal eigenbasis, each column of the three-orbit eigenvalue array is a permutation of \((a,b,c)\). The row sums are 1 because the three matrices sum to \(I\). Each row must contain the three distinct roots: if a root is used twice and a different root once, the equality to \(a+b+c=1\) forces equality of the repeated root and the omitted root, impossible by (6); if all three are the same, that root would be \(1/3\), not a root of (5). Order the first column as \((a,b,c)\). The remaining two columns are the cyclic permutations of these three values, possibly after exchanging the names of the two outside orbits. This exchange does not change either optimization. We may therefore work with the simultaneous eigenvalues
\[
 \begin{split}
 \lambda_1(x,y)&=a+c x+b y,\\
 \lambda_2(x,y)&=b+a x+c y,\\
 \lambda_3(x,y)&=c+b x+a y .
 \end{split}
 \tag{21}
\]
In other words, use as the \(y\) orbit the one whose eigenvalues in the \(B_0\) eigenbasis are \((b,c,a)\).

Put \(x_0=0,\ y_0=(c-b)/(c-a)\). By (6), \(0<y_0<1\). Then \(\lambda_2=\lambda_3=\mu\), where
\[
 \mu=b+c\frac{c-b}{c-a}=\frac{c^2-ab}{c-a}.
 \tag{22}
\]
The remaining eigenvalue is \(a+b y_0\). The intervals (6) give
\(0.33<y_0<0.37\), hence \(-0.16<a+b y_0<-0.12\), while \(\mu>b>0.44\). Thus its absolute value is strictly smaller than \(\mu\), so the block norm is exactly \(\mu\). The point \((0,y_0)\) satisfies both box constraints, providing \(W_0\le\mu\).

A dual lower estimate valid on the **whole unbounded relaxation** \(x,y\ge0\) follows by taking the convex combination of rows two and three with weights
\[
 w_2=\frac{-a}{c-a},\qquad
 w_3=\frac{c}{c-a},\qquad w_2+w_3=1,\qquad w_2,w_3>0 .
\]
The coefficient of \(y\) in this combination is \(w_2 c+w_3 a=0\). Its constant term is \(\mu\), and its coefficient of \(x\) is
\((bc-a^2)/(c-a)>0\) by (6) (indeed \(bc>0.44\cdot0.84>0.30^2>a^2\)).
Consequently
\[
 \|B_0+xB_1+yB_2\|_\infty
 \ge \max\{\lambda_2,\lambda_3\}
 \ge w_2\lambda_2+w_3\lambda_3
 \ge \mu.
 \tag{23}
\]
This proves \(M\ge\mu\), hence \(W_0=M=\mu\). The lower certificate is exact and does not rely on solving a numerical relaxation.

## 6. Four-point cap: exact three-orbit calculation

For \(S=S_\square\) use the three orbits (19), \(O_1',O_2'\). The same transitivity and scaling argument reduces \(M\) to coefficient 1 on \(S_\square\) and \(x,y\ge0\) on \(O_1',O_2'\) respectively; for \(W_0\) restrict \(x,y\le1\).

Write \(C_0,C_1,C_2\) for the three partial-transpose block sums over these orbits, so that \(C_0+C_1+C_2=I\). From (16),
\[
 C_0=\frac13\begin{pmatrix}
  2&0&-\bar\omega\\0&2&-\omega\\-\omega&-\bar\omega&0
 \end{pmatrix},\qquad
 C_2=\frac13\begin{pmatrix}
 0&\omega&0\\\bar\omega&0&0\\0&0&1
 \end{pmatrix},\qquad
 C_1=I-C_0-C_2.
 \tag{24}
\]
Multiplication gives \([C_0,C_2]=0\). Define the three distinct eigenvalues of \(C_0\)
\[
 a'=\frac{1-\sqrt3}{3},\qquad b'=\frac23,\qquad c'=\frac{1+\sqrt3}{3}.
 \tag{25}
\]
Indeed, the upper two-dimensional diagonal block of \(C_0\) is scalar \(2/3\). Its coupling to the last coordinate has norm \(\sqrt2/3\). The upper-block direction orthogonal to this coupling has eigenvalue \(b'\), and the remaining two-dimensional block has eigenvalues \(a',c'\), by the \(2\times2\) quadratic formula. The direction \((1,-\bar\omega,0)\) of eigenvalue \(b'\) is also the \(-1/3\) eigenvector of \(C_2\) by direct substitution into (24). Since \(C_2\) has eigenvalues \(1/3,1/3,-1/3\), its action on the other two eigendirections of \(C_0\) is \(1/3\). Hence the eigenvalues of \(C_0+x C_1+y C_2\) in the ordered joint eigenbasis are
\[
 \begin{split}
 \lambda_1'(x,y)&=a'+c'x+y/3,\\
 \lambda_2'(x,y)&=b'(1+x)-y/3,\\
 \lambda_3'(x,y)&=c'+a'x+y/3 .
 \end{split}
 \tag{26}
\]
Here the expressions for \(C_1\) follow from the sum identity in (24).

Choose
\[
 x_0=\frac{c'-b'}{b'-a'}=2-\sqrt3,\qquad y_0=0 .
\]
Then \(0<x_0<1\), \(\lambda_2'=\lambda_3'=\mu'\) with
\[
 \mu'=b'(1+x_0)=2-\frac{2\sqrt3}{3},
 \tag{27}
\]
and \(\lambda_1'=0\) (insert (25) and \(2-\sqrt3\)). This is a feasible box effect with norm \(\mu'\).

For the convex lower certificate combine rows two and three with weights
\[
 w_2'=\frac{-a'}{b'-a'}=2-\sqrt3,\qquad
 w_3'=\frac{b'}{b'-a'}=\sqrt3-1 .
\]
Both are positive and sum to one. Their \(x\) derivative is
\(w_2'b'+w_3'a'=0\), their constant term is \(\mu'\), and their \(y\) derivative is \((w_3'-w_2')/3=(2\sqrt3-3)/3>0\). Thus for all \(x,y\ge0\),
\[
 \|C_0+xC_1+yC_2\|_\infty
 \ge w_2'\lambda_2'(x,y)+w_3'\lambda_3'(x,y)
 \ge \mu'.
\]
Again this is an exact dual lower estimate for the whole relaxation, not just for the box. We obtain \(W_0=M=\mu'\), proving the final case of Theorem 1.

## 7. Exact operational values and complexity

By the sandwich (12), the verified equality \(W_0(P_S)=M(P_S)\) in every case implies precisely (9). There is no need to assume that optimizing effects on large tensor powers have the same symmetry or rank as the one-shot effect. The one-shot products provide the upper bounds, and multiplicative min-Rains lower bounds exclude every potentially better correlated multi-copy effect. Therefore the operational exact Schmidt ranks and the regularized rates follow from (1), (3) and (7), giving (10). The same argument includes heterogeneous products, even though their states can have different nonzero eigenvalues within their respective support spaces.

For the first-copy thresholds, the condition for at least one ebit is \(v(S)^k\le1/2\). It holds for \(k=1\) for singleton supports, and first for \(k=2\) for pair supports. From (6) and (22), use \(0.33<y_0<0.37\) and \(\mu=c+a y_0\) to obtain \(\mu>0.84-0.30\cdot0.37>0.72\) and \(\mu<0.85-0.29\cdot0.33<0.76\). Thus \(\mu>1/\sqrt2\) and \(\mu<2^{-1/3}\), so the threshold is exactly \(k=3\). For the cap, \(\mu'\in(0.845,0.846)\) from (27), giving \((\mu')^4>1/2>(\mu')^5\), hence exactly \(k=5\). The line-containing case has \(v=1\) and never permits exact positive distillation.

All numbers in (8) are fixed real algebraic numbers and straightforward to evaluate. For instance the cubic roots are separately isolated in (6); rational bisection on these intervals, with polynomial arithmetic and evaluation of the exact sign, yields any required additive error with only linearly growing precision. The denominator \(c-a>1\) is uniformly separated from zero, and all norm values are at least \(1/3\), so subsequent rational operations and the base-two logarithm are efficiently approximable to prescribed additive error. The five support types themselves are determined by finite affine label tests on a nine-point plane. This establishes a single-letter efficient formula on the stated support family. It is not an algorithm for arbitrary rational projectors of unrestricted dimensions, the broader question asked in [Q].

## References

[WD16] X. Wang and R. Duan, *Improved semidefinite programming upper bound on distillable entanglement*, Phys. Rev. A 94, 050301(R) (2016), https://doi.org/10.1103/PhysRevA.94.050301 . Exact zero-error PPT distillation SDP; see also [ZW26, Eqs. (2.2)–(2.4)].

[WD17] X. Wang and R. Duan, *Nonadditivity of Rains’ bound for distillable entanglement*, Phys. Rev. A 95, 062322 (2017), https://doi.org/10.1103/PhysRevA.95.062322 . Min-Rains support optimization and its exact multiplicativity; see [ZW26, Eqs. (2.8)–(2.11)]. Our §2 rederives the optimization product property.

[ZW26] C. Zhu and X. Wang, *The Min-Rains Relative Entropy Is Not Tight for Exact PPT Entanglement Distillation*, arXiv:2608.12135v1, August 12, 2026, Eqs. (2.2)–(2.11), Theorem 3.1 and its explicit rank-three two-qutrit non-Weyl support, https://arxiv.org/pdf/2608.12135v1 .

[Q] *Regularized zero-error PPT distillable entanglement*, Quantum Information and Quantum Computation Open Problems Zoo, op_75b91a20dd384110, https://qiqc-op.com/problem/op_75b91a20dd384110/ . Exact definitions and remaining general regularization problem.

The standard Weyl–Clifford covariance and qutrit discrete phase-point operators are not claimed as new. Their required transformations and the common partial-transpose block are verified directly in §3. Earlier two-qubit Bell-diagonal support zero-error classification follows because any pair of distinct two-qubit Bell vectors supports a separable mixture; it differs from the qutrit triangle and cap values obtained here.

## Verification and scope record

The Director, independent prior-art reviewer, and discovery reviewer each cold-reconstructed the 25,682-byte mathematical manuscript. All passed the min-Rains dual and heterogeneous tensor sandwich, Bell dephasing and affine covariance, common three-by-three partial-transpose blocks, all finite affine orbits, triangle cubic and dual row weights, cap radical and dual row weights, and exact operational copy thresholds. The supplied exact symbolic diagnostic independently enumerates all 511 nonempty supports and all 432 affine permutations, obtaining 340 line-containing supports and respectively 9, 36, 72, 54 line-free supports of sizes 1, 2, 3, 4; it verifies the 27 direct partial-transpose blocks and the triangle/cap matrix identities in rational algebraic arithmetic. Fresh live prior screening at 08:47 UTC over WRS (14,045 records) and AIRR (5,368 records), and focused current primary-source searches, found no exact affine Weyl-support classification. The nearest AIRR ARR-2026-0AVY100ME29JYSW1 directly inspected actual primary covers heterogeneous nonmultiplicativity and the Zhu–Wang weighted non-Weyl cycle, not the present Weyl support family. The Director independently screened canonical main db9a767e with no matching Weyl zero-error/Bell support work. The claimed scope is exact qutrit Weyl–Bell supports and their heterogeneous products, not general bipartite supports, the vanishing-error entanglement rate, or first min-Rains theory.
