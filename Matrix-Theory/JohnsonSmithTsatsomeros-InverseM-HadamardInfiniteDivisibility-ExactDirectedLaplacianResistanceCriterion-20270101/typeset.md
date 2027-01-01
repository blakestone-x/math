# Exactly which matrices retain inverse-\(M\) structure under every positive Hadamard power?

Blake Stone — January 1, 2027

## Abstract

Johnson, Smith and Tsatsomeros, *Matrix Positivity* (2020), §5.16, explicitly leave open the classification of inverse \(M\)-matrices all of whose positive Hadamard powers are inverse \(M\)-matrices. We give an exact logarithmic classification for every entrywise-positive matrix, with no symmetry assumption. Let \(J\) be orthogonal projection onto the zero-sum subspace. The compressed entrywise logarithm \(B=J(\log^\circ U)J\) must be invertible on that subspace, and its inverse extended by zero on constants must be a balanced directed Laplacian. These conditions are also sufficient. For symmetric positive matrices the criterion states exactly that the negative logarithm of the normalized correlation matrix is one-half an effective resistance metric of a connected conductance network. Our argument identifies the balanced Laplacian as \(\lim_{a\downarrow0}a(U^{\circ a})^{-1}\) after diagonal normalization. A zero-pattern-compatible finite log-moment test furthermore characterizes **all** nonnegative matrices, including arbitrary reducible inverse \(M\)-matrices and zeros, without relying on the positive-matrix criterion. Finally the admissible positive exponents for any inverse \(M\)-matrix form a closed upper ray relative to \((0,\infty)\), and the critical exponent is exactly one whenever its directed graph is not already closed under the directed vertex-separator completion. We use the classical real Hadamard-power closure for exponents at least one and credit earlier sufficient entrywise-logarithm conditions. We do not claim a Turing-effective equality test for arbitrary real logarithmic expressions.

## 1. Problem and statements

Write \(\mathrm{IM}\) for the class of real nonsingular inverse \(M\)-matrices of a given size: \(U\in\mathrm{IM}\) iff \(U\ge0\) entrywise is invertible and \(U^{-1}\) has nonpositive off-diagonals (equivalently \(U^{-1}\) is a nonsingular \(M\)-matrix). For \(a>0\) write \(U^{\circ a}=[U_{ij}^a]\), with \(0^a=0\).

The classical theorem of Dellacherie, Martínez and San Martín [1, Theorem 2.2] and independently Chen [2] is
\[
 U\in\mathrm{IM},\quad a\ge1
         \quad\Rightarrow\quad U^{\circ a}\in\mathrm{IM}.
 \tag{1}
\]
The restriction \(a\ge1\) is essential in dimension at least four. The monograph of Johnson, Smith and Tsatsomeros [3, Chapter 5, §5.16, printed p.128 immediately following Example 5.16.4] identifies as open the classification of \(U\in\mathrm{IM}\) such that \(U^{\circ a}\in\mathrm{IM}\) for every \(a>0\). The following is an exact answer in several forms.

Set \(\mathbf1=(1,\ldots,1)^T\), \(E=\mathbf1\mathbf1^T/n\), \(J=I-E\), and \(V=\mathbf1^\perp\). For an entrywise strictly-positive \(n\times n\) matrix \(U\), define
\[
   B=J(\log^\circ U)J,\qquad \log^\circ U=[\log U_{ij}].
 \tag{2}
\]
This matrix maps \(V\) into itself and annihilates constants on both sides. If its restriction to \(V\) is invertible, let
\[
 L=J(B+E)^{-1}J,
 \tag{3}
\]
i.e. the inverse of \(B\) on \(V\) and zero on \(\mathbb R\mathbf1\).

**Theorem 1 (complete positive-matrix criterion).** For every entrywise-positive real \(n\times n\) matrix \(U\), the following are equivalent:
1. \(U^{\circ a}\in\mathrm{IM}\) for every real \(a>0\).
2. \(U^{\circ a_m}\in\mathrm{IM}\) along some sequence \(a_m\downarrow0\).
3. \(B|_V\) is invertible and \(L\) in (3) has nonpositive off-diagonals.

In condition 3, \(L\mathbf1=L^T\mathbf1=0\) automatically, and \(L\) has rank \(n-1\). Thus \(L\) is exactly a balanced directed graph Laplacian, irreducible for \(n>1\). No preliminary condition \(U\in\mathrm{IM}\) is needed for this equivalence. For \(n=1\) the restriction to the zero-dimensional \(V\) is vacuously invertible, \(L=0\), and the conclusion is immediate.

The criterion is unchanged under arbitrary multiplication of \(U\) on the left and right by positive diagonal matrices, since this adds row/column constants to \(\log^\circ U\). Put \(H_{ij}=U_{ij}/U_{jj}\), so \(H_{ii}=1\). When the equivalent conditions hold,
\[
       a(H^{\circ a})^{-1}\longrightarrow L
                  \qquad(a\downarrow0).
 \tag{4}
\]
The same limit holds with \(U\) in place of \(H\), since the relevant diagonal factors tend to the identity.

**Corollary 1 (exact effective resistance characterization).** Let \(U>0\) be symmetric, and put \(R_{ij}=U_{ij}/\sqrt{U_{ii}U_{jj}}\). Then \(U\) has all its positive Hadamard powers in \(\mathrm{IM}\) if and only if
\[
 -\log R_{ij}=\frac12 \mathcal R_L(i,j)
 \tag{5}
\]
for the effective resistance metric \(\mathcal R_L\) of some connected finite undirected conductance graph on these vertices. The conductance Laplacian \(L\) is unique, given by (3). In contrast with the classical Schoenberg positive-semidefinite infinite-divisibility criterion, which tests conditional positivity of the entrywise logarithm, (3) tests the **inverse** of its compression for the Laplacian sign pattern.

For every entrywise-nonnegative \(U\), including matrices with zeros, we give a complete finite algebraic/logarithmic test as follows. Form the determinant \(F_0(a)=\det U^{\circ a}\) and one signed cofactor \(F_{ij}(a)=\operatorname{adj}(U^{\circ a})_{ij}\) for each \(i\ne j\). Expand each determinant by permutations. Terms with a zero entry are omitted; combine terms with the same strictly positive product \(b\) of entries of \(U\). Each \(F\) is then a finite exponential polynomial
\[
 F(a)=\sum_{r=1}^m c_r b_r^a,\qquad c_r\in\mathbb Z\setminus\{0\},
          \quad b_r>0\text{ distinct},
 \tag{6}
\]
or is identically zero. The number \(m\) is at most \(n!\) for the full determinant and \((n-1)!\) for each cofactor. For \(F\not\equiv0\) define its first nonzero log moment by
\[
 q(F)=\min\Big\{0\le q<m:
                  S_q(F):=\sum_{r=1}^m c_r(\log b_r)^q\ne0\Big\}.
 \tag{7}
\]
The convention for \(q=0\) is \((\log b)^0=1\), including \(b=1\).

**Theorem 2 (complete general finite criterion).** For every real nonnegative matrix \(U\), all its positive Hadamard powers belong to \(\mathrm{IM}\) if and only if:
- \(F_0\not\equiv0\) and \(S_{q(F_0)}(F_0)>0\);
- for every off-diagonal \(i,j\), either \(F_{ij}\equiv0\) or \(S_{q(F_{ij})}(F_{ij})<0\).

This is a finite sign-and-equality criterion for arbitrary exact matrix entries. It contains no quantifier over a continuum of powers; all moments in the test have bounded integer order. It is not asserted to be an unconditional algorithm for comparing arbitrary real logarithmic expressions, nor an efficient implementation for large \(n\). Theorem 1 provides a much simpler matrix criterion for the strictly-positive case.

**Theorem 3 (exact critical-ray structure).** If \(U\in\mathrm{IM}\), let
\[
   \alpha_*(U)=\inf\{a>0:U^{\circ a}\in\mathrm{IM}\}.
\]
Then \(0\le\alpha_*(U)\le1\), and the set of admissible positive powers is exactly
\[
 (0,\infty)\quad\text{if }\alpha_*(U)=0,\qquad
 [\alpha_*(U),\infty)\quad\text{if }\alpha_*(U)>0.
 \tag{8}
\]
In particular the endpoint is never excluded at a strictly positive threshold. If the off-diagonal graph of \(U^{-1}\) is not already equal to its completion by adding all reachable ordered pairs not separated by a single third vertex, then \(\alpha_*(U)=1\). The latter clause uses our preceding all-power support theorem [S]; the positive-matrix and general finite criteria and the closed-ray statement are independent of [S].

## 2. Two finite-dimensional lemmas

We record elementary details needed in the proof. A balanced directed Laplacian is a real matrix \(L\) with nonpositive off-diagonals and zero row and column sums. It is the sum of its block diagonal restrictions to strongly connected components of its off-diagonal graph. Indeed for any set \(S\), total nonnegative edge weight leaving \(S\) equals total weight entering \(S\), by row and column balance. A source component in the finite acyclic condensation graph has no incoming edges, hence no outgoing edges; delete it and repeat. Within a nontrivial strongly connected component the kernel of the restriction is exactly the constant vectors, by the elementary maximum principle for finite Markov chains: if \(Lx=0\), any vertex at a maximum of a real \(x\) forces all its outgoing neighbors to have the same value, and then every vertex in the component has that value. Complex solutions follow by taking real and imaginary parts. The same statement holds for the transpose. In particular, if \(L\ne0\), there is a component with at least two vertices \(i,j\), and
\[
       e_i-e_j\in\operatorname{ran} L\cap\operatorname{ran} L^T.
 \tag{9}
\]

The analogous block property holds for a matrix \(K\) with nonpositive off-diagonals and positive right and left kernel vectors \(h,g\): \(D_h^{-1} K D_h\) has row sum zero and has positive invariant vector \(D_h g\). Summing the invariant flow across a source component proves no cross-component arcs, exactly as above, now with rates weighted by \(g_i h_i>0\).

**Lemma 1 (nonsingular closure with strict pair minors).** Suppose \(A_m\in\mathrm{IM}\) and \(A_m\to A\) entrywise. If
\[
 A_{ii}>0,\qquad A_{ii}A_{jj}>A_{ij}A_{ji}\quad(i\ne j),
 \tag{10}
\]
then \(A\in\mathrm{IM}\).

*Proof.* Suppose \(A\) is singular. Since \(A_m\to A\) and each is invertible, their inverse norms diverge: otherwise a bounded inverse subsequence would have a limit which is an inverse of \(A\). For a subsequence the normalized inverses
\(K_m=A_m^{-1}/\|A_m^{-1}\|\) converge to a nonzero matrix \(K\) of norm one with nonpositive off-diagonals. Passing to the limit in the two inverse identities gives \(KA=AK=0\). Since \(A\ge0\) and its diagonal is positive, \(h=A\mathbf1>0\) and \(g=A^T\mathbf1>0\), so \(Kh=0\) and \(K^Tg=0\). Apply the preceding weighted-block property to \(\widetilde K=D_h^{-1}K D_h\). This nonzero matrix has a nontrivial strongly connected diagonal block. Since \(\widetilde K(D_h^{-1}A)=0\), the maximum principle forces all rows of \(D_h^{-1}A\) in that component to coincide. Hence two rows of \(A\) are proportional and their principal \(2\times2\) minor vanishes, contrary to (10). Thus \(A\) is nonsingular. Inversion is continuous there and its inverse is a \(Z\)-matrix as the limit of \(Z\)-matrices. Nonnegativity of \(A\) proves \(A\in\mathrm{IM}\). \(\square\)

This lemma is a strict-minor special case of the general closure theory of inverse \(M\)-matrices. See Johnson's survey [4] and the closure characterization in [5]. Its short proof here is included to avoid requiring a full description of singular inverse-M limits.

## 3. Necessity of the positive-matrix criterion

Assume condition 2 of Theorem 1. Positive diagonal factors preserve \(\mathrm{IM}\) because they multiply the inverse on the opposite sides by inverse positive factors, preserving every sign. Thus we may replace \(U\) by \(H_{ij}=U_{ij}/U_{jj}\) so that \(H_{ii}=1\). Let \(D=-\log^\circ H\). Then \(D_{ii}=0\), \(B=-JDJ\), and since each \(H^{\circ a_m}\) is an inverse \(M\)-matrix, its principal \(2\times2\) minors are positive. Indeed principal minors of an inverse \(M\)-matrix are positive by the complementary minor identity and positive principal minors of its nonsingular \(M\)-matrix inverse. Hence
\[
 H_{ij}H_{ji}<1,\qquad D_{ij}+D_{ji}>0\quad(i\ne j).
 \tag{11}
\]
The individual \(D_{ij}\) need not be positive, since no diagonal similarity normalization of row sums has been imposed.

Along the given sequence \(a\downarrow0\), write
\[
 A_a=H^{\circ a}=\mathbf1\mathbf1^T-aD+O(a^2),
       \qquad M_a=A_a^{-1}.
 \tag{12}
\]
All norms below are in fixed dimension and matrix Taylor remainders are uniform as \(a\to0\). We show the key scale bound
\[
                         \sup_{a=a_m}\|aM_a\|<\infty .
 \tag{13}
\]
If false, after taking a subsequence \(a\|M_a\|\to\infty\). Let \(s_a=\|M_a\|\) and \(K_a=M_a/s_a\); pass to a subsequence with \(K_a\to K\), \(\|K\|=1\). Since each \(M_a\) is a \(Z\)-matrix, the off-diagonals of \(K\) are nonpositive. The inverse identities give \(K_a A_a=A_a K_a=I/s_a\). By (12),
\[
 K_a\mathbf1=O(a+s_a^{-1})=O(a),\qquad
 \mathbf1^T K_a=O(a).
\]
For example multiply \(K_a A_a=I/s_a\) on the right by \(\mathbf1/n\); the column relation follows similarly. Thus \(K\) is a balanced directed Laplacian. Furthermore \(M_a A_a M_a=M_a\) gives
\[
 K_a A_a K_a=K_a/s_a.
\]
Divide by \(a\) and insert (12). The constant rank-one term
\(K_a\mathbf1\mathbf1^T K_a/a\) is \(O(a)\), the quadratic Taylor remainder is also \(O(a)\), and the right side tends to zero since \(a s_a\to\infty\). We obtain \(KDK=0\). Since \(K\ne0\), there are \(i\ne j\) as in (9). Put \(z=e_i-e_j\), choose \(u,v\) with \(Ku=z\) and \(K^Tv=z\), and conclude
\[
 z^T D z=v^T KDKu=0.
\]
But \(D_{ii}=D_{jj}=0\) and (11) give \(z^T D z=-D_{ij}-D_{ji}<0\), a contradiction. This proves (13), without symmetry or any a priori spectral nondegeneracy of \(B\).

For any convergent subsequence \(aM_a\to L_0\), (12) and the inverse identities imply immediately \(L_0\mathbf1=\mathbf1^TL_0=0\), so \(L_0=JL_0J\). Multiply \(M_a A_a=I\) on the right by \(J\) and use \(A_a J=-a D J+O(a^2)\). Passing to the limit gives
\[
                  L_0(-JDJ)=J.
 \tag{14}
\]
The equality on \(V\) says that \(B|_V\) is invertible and \(L_0\) is its inverse there. Since \(L_0\) vanishes on constants, it is exactly the matrix \(L\) defined in (3). Every convergent subsequence has this same value; boundedness (13) proves convergence along the given sequence. Its off-diagonals are nonpositive as limits of \(aM_a\), proving condition 3.

This scale argument is essential. A mere formal expansion of the inverse near the rank-one limit in (12) would presuppose the invertibility of \(B|_V\), which is precisely a needed part of the result.

## 4. Sufficiency: conservative resolvent regularization

Assume condition 3 of Theorem 1. We may take \(n>1\). The balanced Laplacian \(L\) has rank \(n-1\), hence its graph has one strongly connected component by the block property in Section 2. Its symmetric part is the Laplacian of the corresponding undirected graph obtained by averaging each pair of directed conductances, and this graph is connected. Therefore for any nonzero \(z\in V\), with \(y=(L|_V)^{-1}z\in V\setminus\{0\}\),
\[
 z^T B z=(Ly)^T y=y^T L y>0 .
 \tag{15}
\]
For \(z=e_i-e_j\), positivity of (15) gives exactly (11), independently of having yet proved that \(U\) is an inverse \(M\)-matrix.

Normalize \(H,D\) as above, so \(D_{ii}=0\), \(B=-JDJ\). Let \(G_\varepsilon=(L+\varepsilon I)^{-1}\) for \(\varepsilon>0\). The matrix \(L+\varepsilon I\) is a strictly row-dominant nonsingular \(M\)-matrix, with connected directed support, so \(G_\varepsilon>0\) is an inverse \(M\)-matrix. On constants the resolvent is \(1/\varepsilon\) times the identity and on \(V\) it converges to \(B|_V\), with an \(O(\varepsilon)\) remainder by finite-dimensional inversion. Thus
\[
 G_\varepsilon=\varepsilon^{-1}E+B+O(\varepsilon).
 \tag{16}
\]
Normalize columns by their diagonal entries, defining
\(H_\varepsilon=G_\varepsilon\operatorname{diag}(G_{\varepsilon,jj})^{-1}\in\mathrm{IM}\).
Using \(\varepsilon^{-1}E\) entrywise equal to \(1/(n\varepsilon)\) yields
\[
 H_{\varepsilon,ij}
 =1+n\varepsilon(B_{ij}-B_{jj})+O(\varepsilon^2).
\]
For an arbitrary fixed \(a>0\) let the exponent \(b_\varepsilon=a/(n\varepsilon)\). For all sufficiently small \(\varepsilon\), this is at least one. By (1),
\[
 H_\varepsilon^{\circ b_\varepsilon}\in\mathrm{IM},\qquad
 H_\varepsilon^{\circ b_\varepsilon}\longrightarrow
       K_a=[\exp(-a D'_{ij})],\qquad
 D'_{ij}=B_{jj}-B_{ij}.
 \tag{17}
\]
The limit follows by entrywise logarithm and the preceding uniform Taylor expansion.

By construction \(D'_{ii}=0\) and \(JD'J=-B=JDJ\). Any matrix \(C\) with \(JCJ=0\) has the form \(C=f\mathbf1^T+\mathbf1 g^T\): expand \(C=(E+J)C(E+J)\) and group the three surviving terms. If also \(C_{ii}=0\), then \(g=-f\). Applying this to \(C=D-D'\) gives \(D_{ij}=D'_{ij}+f_i-f_j\). Consequently
\[
 H^{\circ a}=\operatorname{diag}(e^{-a f_i})\,
                 K_a\,\operatorname{diag}(e^{a f_i}) .
 \tag{18}
\]
By (11), each principal pair minor of \(H^{\circ a}\), and therefore of the diagonally similar \(K_a\), is strictly positive:
\(1-\exp[-a(D_{ij}+D_{ji})]>0\).
Its diagonal entries equal one. Lemma 1, applied to (17), proves that the limit \(K_a\) is nonsingular and is itself an inverse \(M\)-matrix. This addresses a possible singular-limit obstruction in the resolvent construction. Positive diagonal factors in (18) preserve \(\mathrm{IM}\), giving \(H^{\circ a}\in\mathrm{IM}\) and hence \(U^{\circ a}\in\mathrm{IM}\) for every \(a>0\).

Condition 1 trivially implies 2, and Sections 3--4 prove the equivalence. Applying Section 3's scale argument to arbitrary sequences \(a_m\downarrow0\) under condition 1 proves the full limit in (4), not merely subsequential convergence. Undoing a positive diagonal normalization multiplies the matrices in that limit on either side by diagonal factors tending to the identity, so the limit for \(U\) itself is the same.

Theorem 1 is a necessary and sufficient centered-logarithm characterization. Earlier sufficient conditions involving an uncompressed entrywise logarithm which is an inverse \(M\)-matrix or a bipotential appear in Dellacherie, Martínez and San Martín [6]; we expressly credit that connection. The present criterion is different: the logarithm is compressed modulo constants, its inverse on the centered subspace is a *singular conservative* balanced Laplacian, and necessity follows from the scale argument above. The result also covers matrices with \(\log^\circ U\) itself negative or not invertible, since positive diagonal factors cannot change (2).

## 5. Symmetric resistance metrics, and a strict distinction from positive definiteness

If \(U>0\) is symmetric, take its normalized correlation \(R_{ij}=U_{ij}/\sqrt{U_{ii}U_{jj}}\), and let \(D=-\log^\circ R\). Then \(D\) is symmetric with diagonal zero and \(B=-JDJ\) is unchanged. Under the criterion of Theorem 1, \(L\) is a symmetric connected conductance Laplacian with Moore–Penrose inverse \(B=L^\dagger\), the inverse on \(V\) extended by zero on constants. Its effective resistance is
\[
 \mathcal R_L(i,j)=(e_i-e_j)^T B(e_i-e_j)
       =-(e_i-e_j)^T D(e_i-e_j)=2D_{ij}.
\]
The resistance identity follows either from solving the zero-sum Kirchhoff system \(Lv=e_i-e_j\) or the standard electrical network formula. Conversely, if \(D_{ij}=\mathcal R_L(i,j)/2\) for a connected symmetric Laplacian \(L\), then writing the resistance in terms of \(L^\dagger\) and centering gives \(-JDJ=L^\dagger\), which satisfies Theorem 1. This proves (5) and uniqueness.

Thus exponentials of negative one-half effective resistance are inverse \(M\)-matrices at every positive scale, and these exhaust the positive symmetric class after positive diagonal congruence. The usual Schoenberg theorem for infinite divisibility as **positive semidefinite matrices** needs only conditional positivity of \(\log^\circ U\), not the sign condition on its centered inverse. They are not the same classification.

For an explicit separation, let \(M=3I-A(C_4)\), where \(A(C_4)\) is the undirected cycle adjacency matrix. This is a strictly row-dominant symmetric \(M\)-matrix, and
\[
 U=M^{-1}=\tfrac1{15}
  \begin{pmatrix}
 7&3&2&3\\3&7&3&2\\2&3&7&3\\3&2&3&7
  \end{pmatrix}.
\]
The normalized \(R\) has nearest-neighbor correlation \(3/7\) and opposite correlation \(2/7\). Put \(a_0=\log(7/3)\), \(b_0=\log(7/2)\). The nonconstant Fourier eigenvalues of \(B=-JDJ\) are \(b_0,b_0,2a_0-b_0\), all positive since \(2a_0-b_0=\log(14/9)>0\). Thus every positive Hadamard power of \(R\) is positive definite (by the classical logarithmic conditional positivity criterion with strict pair distances). However the opposite-vertex entry of the extended inverse \(L\) is
\[
 L_{13}=\frac14\left(\frac1{2a_0-b_0}-\frac2{b_0}\right)>0,
\]
since \(3b_0>4a_0\), equivalently \((7/2)^3>(7/3)^4\). Theorem 1 fails; the inverse \(M\)-matrix property is not retained at arbitrarily small scales. In fact \(\alpha_*=1\) by the graph clause of Theorem 3, since the original four-cycle graph is not block-complete. This example uses only fixed explicitly compared integers for the failure test. It shows that the exact logarithmic criterion is strictly stronger than the Schoenberg condition.

## 6. Finite criterion for arbitrary zero patterns

Take any nonnegative \(U\). Each determinant expansion for \(F_0\) and \(F_{ij}\) in Theorem 2 yields a sum of signed terms
\((U_{1,\pi(1)}\cdots U_{n,\pi(n)})^a\), or the corresponding minor products with their cofactor signs. Zero products contribute exactly zero for every \(a>0\); with those terms removed, the remaining exponential polynomial (6) extends real analytically to \(a=0\). This is the intended extension: it is **not** the choice \(0^0=1\). After combining equal positive products, if there are \(m>0\) terms, their distinct logarithms \(\log b_r\) make the \(m\times m\) Vandermonde matrix \(((\log b_r)^q)_{0\le q<m,1\le r\le m}\) nonsingular. Hence the coefficient vector \(c\ne0\) cannot have all the moments in (7) zero. Taylor's formula shows that for all sufficiently small positive \(a\), the sign of \(F(a)\) is exactly the sign of \(S_{q(F)}(F)\). If no terms remain, \(F\) is identically zero.

The determinant of any nonsingular inverse \(M\)-matrix is positive (all principal minors are positive). If all \(U^{\circ a}\) are inverse \(M\)-matrices, their determinants are positive and their off-diagonal inverse entries are nonpositive at arbitrarily small positive powers. Since the inverse entries are \(F_{ij}/F_0\), the finite moment conditions of Theorem 2 follow. Conversely the finite test gives, simultaneously for all the finitely many polynomials, a common \(\delta>0\) such that for \(0<a<\delta\) the determinant is positive and all off-diagonal inverse entries are nonpositive. Thus \(U^{\circ a}\in\mathrm{IM}\) on this interval. Now for any arbitrarily specified \(b>0\), select \(0<a<\min(\delta,b)\) and apply (1) to \(U^{\circ a}\) with the power \(b/a>1\). It follows that \(U^{\circ b}\in\mathrm{IM}\) for every \(b>0\).

The classical reduction of Hadamard powering of minors to exponential polynomials is used in Johnson–Walch [7, §2 and §4.2] for critical exponents and earlier work. We credit that standard mechanism. The exact finite zero-endpoint log-moment criterion here combines it with the upper-power closure to eliminate the universal positive-exponent quantifier, including zero entries and all cancellations. It does not invoke a new generalized Descartes rule, nor claim an oracle deciding arbitrary polynomial equalities among logarithms of algebraic numbers.

## 7. The exact admissible interval and graph obstruction

For \(U\in\mathrm{IM}\), the admissible set contains \([1,\infty)\) by (1). Whenever \(a>0\) is admissible, every larger \(b\) is admissible by applying (1) with exponent \(b/a\). Therefore this set is an upper ray with infimum \(\alpha_*\in[0,1]\), and if \(\alpha_*=0\) all positive exponents are admissible. For \(\alpha_*>0\), take a sequence of admissible \(a_m\downarrow\alpha_*\). Each diagonal entry of \(U\) is positive and each pair principal minor is strictly positive, so these properties persist under **every positive entrywise power**, not just admissible ones. In particular \(U^{\circ\alpha_*}\) satisfies (10). Applying Lemma 1 to the sequence \(U^{\circ a_m}\) proves its membership in \(\mathrm{IM}\); thus the endpoint is included and (8) follows.

Let \(\mathcal G(U)\) denote the graph of negative off-diagonal entries of its inverse, and \(\mathcal C(\mathcal G)\) the directed completion defined in [S] by adding exactly the reachable ordered pairs not separated by any single third vertex. That completion is idempotent: \(\mathcal C(\mathcal C(\mathcal G))=\mathcal C(\mathcal G)\). If \(a<1\) is admissible, apply the exact all-power support theorem [S] to the inverse \(M\)-matrix \(U^{\circ a}\) with exponent \(1/a>1\). Then
\(\mathcal G(U)=\mathcal C(\mathcal G(U^{\circ a}))\), and hence \(\mathcal C(\mathcal G(U))=\mathcal G(U)\) by idempotence. Taking the contrapositive proves the graph obstruction in Theorem 3. The obstruction is sufficient to force threshold one, but graph completion alone is **not** asserted to characterize threshold zero; the logarithmic criterion contains genuine quantitative data in graphs already complete.

## 8. Exact diagnostic

The standalone file `InverseMAllPowerLogCriterionDiagnostic.js` takes entries $2^e$ for integer $e$, so each logarithm contains the same factor $\log 2$. The first nonzero log moments in (7) are therefore exactly integer moments of the exponents, with their signs determined by BigInt arithmetic. The centered criterion is also tested exactly: with $E_{ij}=e_{ij}$, multiply $JEJ$ by $n^2$, add the all-ones matrix, and compute its integer adjugate. Removing the known rank-one inverse term tests the centered inverse off-diagonal signs by integer comparisons. It checks the two characterizations against one another on 2,500 positive matrices, including 1,242 accepted cases, and constructs 480 balanced directed Laplacians by adding directed cycles, deriving integer-scaled logarithms from their regularized inverse adjugates. The resulting kernels pass 2,400 exact inverse-sign tests at five exponents after common exponent scaling. A further 399 exact power tests are on matrices with zeros accepted by the finite moment criterion. These finite diagnostics supplement, but do not establish, the all-dimension classification.

## References and precise priority scope

[1] Claude Dellacherie, Servet Martínez, Jaime San Martín, *Hadamard functions of inverse M-matrices*, arXiv:math/0601688v1 (2006), https://arxiv.org/pdf/math/0601688 ; SIAM Journal on Matrix Analysis and Applications 31(2), 289–315 (2009), DOI 10.1137/060651082. Actual arXiv p.6 Theorem 2.2 is (1). Fully credited closure antecedent.

[2] Shencan Chen, *Proof of a conjecture concerning the Hadamard powers of inverse M-matrices*, Linear Algebra and its Applications 422, 477–481 (2007), DOI 10.1016/j.laa.2006.11.005. Independently proves real-power closure for exponents greater than one.

[3] Charles R. Johnson, Ronald L. Smith, Michael J. Tsatsomeros, *Matrix Positivity*, Cambridge University Press (2020), Chapter 5, §5.16, DOI 10.1017/9781108778619.006, https://www.cambridge.org/core/books/abs/matrix-positivity/inverse-mmatrices/43BDD22F5B60FBA92D3BB464E8C9C892 . The searchable chapter text, printed p.128 after Example 5.16.4, explicitly states the all-positive-power characterization as open. The official chapter landing page confirms the bibliographic details; access to the full official chapter PDF was not available in the present search. Our contribution is the classification stated in Theorems 1–2, not the universal critical exponent of the entire class, which was solved in [1–2].

[4] Charles R. Johnson, *Inverse M-matrices*, Linear Algebra and its Applications 47, 195–216 (1982). Classical structure and inverse/sign criteria.

[5] Miroslav Fiedler, Charles R. Johnson, Thomas L. Markham, *Notes on inverse M-matrices*, Linear Algebra and its Applications 91, 75–81 (1987), DOI 10.1016/0024-3795(87)90061-9, https://www.sciencedirect.com/science/article/pii/0024379587900619 . Their actual abstract states an exact closure characterization using addition of positive diagonal matrices. See also Fiedler and Markham, *A characterization of the closure of inverse M-matrices*, LAA 105, 209–223 (1988), for the explicit general structural characterization of the closure. Lemma 1 is a self-contained strict-pair-minor consequence; no novelty claim for inverse-M closure theory is made.

[6] Claude Dellacherie, Servet Martínez, Jaime San Martín, *Hadamard Functions that Preserve Inverse M-Matrices*, SIAM Journal on Matrix Analysis and Applications 33(2), 501–522 (2012), DOI 10.1137/11082275X, https://epubs.siam.org/doi/abs/10.1137/11082275X . The primary abstract explicitly concerns sufficient fractional-power and exponential preservation conditions. The indexed mathematical review (MaRDI zbMATH record, https://portal.mardi4nfdi.de/wiki/Hadamard_functions_that_preserve_inverse_M-matrices ) describes the sufficient condition that an entrywise logarithm is a bipotential, and related inverse-M sufficient conditions with an invertibility assumption. The full publisher paper was not available to inspect; no more specific theorem number or broader priority claim is made. This is the closest direct logarithm antecedent, not generic positive-semidefinite infinite divisibility.

[7] Charles R. Johnson and Olivia Walch, *Critical Exponents: Old and New*, Electronic Journal of Linear Algebra 25, 72–83 (2012), https://www.emis.de/ft/34031 . Actual §§2 and 4.2 use exponential polynomials and minors in Hadamard power critical exponent problems. We use their standard exponential-polynomial framework.

[S] Blake Stone, *Exact transition-graph completion and Green-bridge entropy dynamics under Hadamard powers*, January 1, 2027, Immutable https://github.com/blakestone-x/math/blob/eb2936d706a41754bd4ebf7ecf13292a39cafae3/Matrix-Theory/DellacherieMartinezSanMartin-HadamardGreenPowers-ExactAllPowerGraphCompletion-BridgeMutualInformation-20270101/paper.md . Its Theorem 1 and Section 4.1 concern every real power greater than one and prove the exact directed graph completion and its idempotence. Only the graph obstruction clause of Theorem 3 uses it.

The scoped current and historical search, including the exact source and related logarithm-preserver, resistance and critical-exponent terminology, found the cited antecedents but no matching necessary-and-sufficient centered-logarithm criterion or arbitrary-zero finite moment classification.
