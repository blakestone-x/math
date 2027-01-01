# Exact eventual periodicity of quantum-channel root orders: a finite phase-character model for every nonderogatory channel

Blake Stone — 1 January 2027

## Abstract

For every finite-dimensional nonderogatory quantum channel we prove that the set of orders of its channel roots is eventually periodic, without an arithmetic hypothesis on its entries. For nonsingular channels the periodic core has a finite description: a compact group of simultaneous spectral phases that are unitary automorphisms is determined by a finite integral character lattice read directly from matrix multiplication on the primary eigenspaces. The exponent of its finite component group is a period, and the core is closed under divisors and gives genuine roots at every included order, not just sufficiently large orders. The key quantitative step is that any channel whose absolute determinant approaches one is at distance at most a constant times the determinant deficit from a unitary channel. For roots of large order this makes every phase-character defect (O(1/n)); an integral lattice basis corrects these defects exactly, leaving finitely many bounded logarithmic lifts. Positivity near time zero selects precisely the GKSL generators among these lifts. Singular nonderogatory channels have only finitely many root orders. For algebraic inputs we give an exact algorithm for the periodic core and all finite exceptions conditional on Schanuel, unconditional for a specified rational-modulus/finite-phase simple-spectrum class and for every singular nonderogatory channel. No full result for derogatory channels is claimed.

## 1. Statement and scope

Let \(\Phi:M_d(\mathbb C)\to M_d(\mathbb C)\) be a complex-linear completely positive trace-preserving (CPTP) map. Define its exact **root-order set**
\[
 \mathcal R(\Phi)=\{n\in\mathbb Z_{\ge1}:\exists\ R\text{ CPTP on }M_d(\mathbb C),\ R^n=\Phi\}.
 \tag{1}
\]
Powers are compositions. No unitality, invertibility or full Choi rank condition on a root is imposed; invertibility is forced when \(\Phi\) is invertible. The input channel is called nonderogatory when its minimal polynomial equals the characteristic polynomial, equivalently each distinct complex eigenvalue has a single Jordan block. Simple-spectrum channels are a special case. Qualitative results below hold for arbitrary complex entries satisfying the CPTP and nonderogatory requirements, not just algebraic entries.

**Theorem 1.** For every nonderogatory quantum channel, \(\mathcal R(\Phi)\) is eventually periodic. If \(\Phi\) is singular, \(\mathcal R(\Phi)\) is finite. If \(\Phi\) is invertible, there is a finite explicitly defined phase-character group F, whose exponent \(p\ge1\) satisfies \(p\le3^{r}\) where r is the number of distinct eigenvalues of \(\Phi\), and a divisor-closed union \(\mathcal P\) of residue classes modulo p such that
\[
   \mathcal P\subseteq\mathcal R(\Phi),\qquad
   \mathcal R(\Phi)\setminus\mathcal P\text{ is finite}.
   \tag{2}
\]
The core may be empty; if nonempty it contains every n coprime to p. We describe the exact included residue classes and the roots realizing them by a finite family of generator tests.

Here "divisor-closed" means whenever n is included, every positive divisor of n is included. This is automatic for the original root set, but our finite core also has it.

**Theorem 2.** For algebraic input entries, under Schanuel's conjecture there is an exact terminating algorithm for the full eventually periodic set in Theorem 1, including the period, its included residue classes, an explicit threshold beyond which no finite exceptions remain, and the complete finite exception list. The exact algorithm is unconditional in the singular nonderogatory case. It is also unconditional for diagonalizable nonderogatory channels whose eigenvalues all have the form
\[
       \lambda=a^{q_\lambda}\zeta_\lambda
       \quad(q_\lambda\in\mathbb Q,\quad \zeta_\lambda\text{ a root of unity})
       \tag{3}
\]
with a common positive algebraic \(a\ne1\), including separately the case where all eigenvalues have modulus one and the phases are arbitrary algebraic units on the circle (the channel is then unitary). These conditions and representations are effectively recognizable.

The exact set (1) differs from whether a channel factors into n not necessarily equal factors, from the existence of time-dependent dynamical paths, and from asymptotic divisibility of continuous semigroups. Wolf–Cirac [WC08] and Bausch–Cubitt [BC16] are direct antecedents on the theory and complexity of channel divisibility; the former explicitly discusses infinite divisibility and determinants (their Theorem 7 compares determinant and Choi purity and obtains a square-root near-unitarity estimate), the latter proves fixed-order root decision hardness. Our result concerns the numerical **set of root orders for one input**, not the first root decision algorithm or first infinite-divisibility theorem. Davalos–Ziman [DZ23] address strict divisibility into unequal channel factors, a different question. The previously known theorem of Denisov [Den88] on infinitely divisible quantum channels is explicitly credited, including its invertible time-homogeneous Markovian consequence; here we classify every sufficiently large root order, not only the condition of possessing all orders. Our exact generalized-zero argument is specific to the nonderogatory case.

Our closest own papers are the earlier nonderogatory exact Lindblad embedding theorem [S27Q], which provides the conditional effective field over algebraic logarithms, and the stochastic matrix root-order theorem [S27St], where finite permutation groups replace the continuous phase-character analysis. The Dec.25 fixed-order quantum root complexity result [S26] allows large singular derogatory generalized-zero spaces, so does not give eventual root-order structure in the present domain. We use the prior algebraic logarithm field when stating effective results, and give the entire qualitative root-order proof here. No general Schanuel-dependent assertion is represented as unconditional.

## 2. The unique primary-block root formula

Fix an orthonormal Hermitian basis of \(M_d(\mathbb C)\), so Hermiticity-preserving maps are real matrices of size \(D_*=d^2\) in this basis. We take the Frobenius and operator norms in these coordinates (or on the underlying complex Hilbert–Schmidt space, which gives the same norms). When the entries are algebraic, the basis can be chosen algebraic.

First suppose \(\Phi\) invertible and nonderogatory. Let \(\lambda_1,\ldots,\lambda_r\) be the distinct complex eigenvalues, \(V_i\) their primary spaces, \(P_i\) the primary projections, \(N_i=(\Phi-\lambda_i I)P_i\) the nilpotent parts, and m_i the block sizes. In particular the complexification is understood even if the original matrix of the map is real. Conjugation in the Hermitian basis gives an involution \(i\mapsto\bar i\), with \(\lambda_{\bar i}=\overline{\lambda_i}\), and pairs the corresponding projections and nilpotent parts. Conjugation of the coordinate column corresponds to taking the adjoint of the matrix it represents.

Define the real operator
\[
  D=\sum_{i=1}^r\left[(\log|\lambda_i|)P_i+
    \sum_{j=1}^{m_i-1}\frac{(-1)^{j+1}}{j\lambda_i^j} N_i^j\right].
  \tag{4}
\]
The primary nilpotent logarithm polynomial is finite. For a phase tuple \(s\in(S^1)^r\), write
\[
 T(s)=\sum_{i=1}^r s_i P_i,\quad
 s_0=(\lambda_i/|\lambda_i|)_{i=1}^r.
 \tag{5}
\]
The compact real phase group consists of tuples
\[
 \mathcal T=\{s\in(S^1)^r:s_i s_{\bar i}=1\text{ for every }i\}.
 \tag{6}
\]
For a real eigenvalue this condition is \(s_i^2=1\), allowing both signs. Every \(T(s)\) is Hermiticity-preserving when \(s\in\mathcal T\); it is invertible and commutes with D. The map \(s\mapsto T(s)\) is a faithful group homomorphism by the orthogonality of primary projections. We have \(s_0\in\mathcal T\) and
\[
                         \Phi=T(s_0)e^D.
                         \tag{7}
\]

Every Hermiticity-preserving n-th matrix root of \(\Phi\) has exactly the form
\[
           R=T(s)e^{D/n},\quad s\in\mathcal T,\quad s^n=s_0 ,
           \tag{8}
\]
where powers on tuples are coordinatewise. To prove completeness, R commutes with \(R^n=\Phi\), so preserves each primary space. Each has one Jordan block, and the commutant of that block consists of polynomials in its nilpotent Jordan shift, as follows by direct comparison of entries. The scalar term \(\eta_i\) of R on that block satisfies \(\eta_i^n=\lambda_i\); after dividing it out there is a unipotent polynomial in the nilpotent part, whose unique unipotent n-th root of \(I+N_i/\lambda_i\) is the finite exponential of the nilpotent logarithm divided by n. This also follows by applying the inverse formal power series for exponential/logarithm modulo the nilpotence index. Thus \(\eta_i=|\lambda_i|^{1/n}s_i\) and (8) holds. Reality forces exactly the conjugation constraints in (6), since the nilpotent terms are already conjugation-paired; conversely those constraints give reality. Taking powers in the commuting product shows that every tuple satisfying (8) does give a matrix root. The equation does **not** yet assert complete positivity of the root.

The operator D is trace-annihilating. If \(\ell\) denotes the trace row, \(\ell\Phi=\ell\). Thus \(\ell P_i=0\) when \(\lambda_i\ne1\) and \(\ell P_i=\ell\) for the unique eigenvalue 1, and \(\ell N_i=0\) at that eigenvalue. Its scalar coefficient in (4) is zero. This proves \(\ell D=0\). Also for every real phase-angle vector \(a\in\mathbb R^r\) with
\[
                   a_i+a_{\bar i}=0 \quad\text{for all }i ,
                   \tag{9}
\]
the operator
\[
                     H(a)=i\sum_i a_i P_i
                     \tag{10}
\]
is Hermiticity-preserving and trace-annihilating (the angle on every real eigenvalue, including 1, is zero). It commutes with D and with every \(T(s)\). We use tuple notation \(e^{ia}=(e^{ia_i})_i\); then \(T(e^{ia})=e^{H(a)}\).

## 3. The unitary phase subgroup is an exact integral-character model

Let \(\mathcal U\subseteq\mathcal T\) consist of phases s for which \(T(s)\) is a unitary conjugation channel \(X\mapsto U X U^*\). This is a subgroup, not merely a semialgebraic set of good phases; here we compute it directly.

For every triple (i,j,k) of primary spaces, consider the complex bilinear map
\[
                   V_i\times V_j\longrightarrow V_k,
                     \quad (X,Y)\longmapsto P_k(XY).
                   \tag{11}
\]
The multiplication is ordinary matrix multiplication in \(M_d(\mathbb C)\), not multiplication of superoperators. Let \(\mathcal G\) be the finite list of integer row vectors in \(\mathbb Z^r\) containing:
- \(e_i+e_{\bar i}\) for each i (including \(2e_i\) on real eigenvalues);
- \(e_i+e_j-e_k\) whenever (11) is not the zero bilinear map.
One may include or omit duplicate rows. Here \(e_i\) are the standard coordinate vectors, and the tuple character for row m is \(s^m=\prod_i s_i^{m_i}\).

**Lemma 3.1.** Exactly
\[
                    \mathcal U=\{s\in(S^1)^r:
                                 s^m=1\text{ for all }m\in\mathcal G\}.
                    \tag{12}
\]

**Proof.** The first list enforces membership in \(\mathcal T\). For X in \(V_i\) and Y in \(V_j\),
\[
 P_k(T(s)(XY))=s_k P_k(XY),\qquad
 P_k(T(s)(X)T(s)(Y))=s_i s_j P_k(XY).
\]
Thus equality on all such pairs and every k is equivalent to the second list, since a nonzero bilinear map has some pair with nonzero image. By bilinearity and the primary direct sum this is exactly multiplicativity on all matrices. The map is also complex-linear, invertible and adjoint-preserving by (6). An invertible multiplicative map is unital: \(T(s)(I)\) is a two-sided identity on its entire image, which is the full algebra. Thus it is a *-automorphism of \(M_d(\mathbb C)\), necessarily unitary conjugation. For completeness, the images of standard matrix units form matrix units under a *-automorphism: the d diagonal minimal projections give an orthonormal basis of rank-one ranges, and the off-diagonal units connect them with consistent phases, so their common identification is conjugation by a unitary. Conversely unitary conjugation is multiplicative and adjoint-preserving and must satisfy all the stated identities. \(\square\)

Let \(\Lambda\) be the integral row lattice spanned by \(\mathcal G\) (no saturation is taken; torsion is important). Let M be an integral row basis of \(\Lambda\), of rank m, computable by Hermite normal form. Each row of M is an explicit integral combination of \(\mathcal G\), and its rows are linearly independent over the reals. The Lie algebra in phase-angle coordinates of the connected component of \(\mathcal U\) is
\[
                         W=\ker_{\mathbb R}M.
                         \tag{13}
\]
More explicitly, put M into Smith normal form, so an integral unimodular change of phase coordinates turns (12) into \(x_j^{h_j}=1\) for j=1,...,m, with \(h_j\ge1\), \(h_j\mid h_{j+1}\), and the remaining phase coordinates free. This is exactly obtained by performing integer row operations on equations s^m=1, and a unimodular integer column operation corresponding to a monomial torus automorphism. Consequently
\[
 \mathcal U\cong (S^1)^{r-m}\times\prod_{j=1}^m C_{h_j},\qquad
 F=\mathcal U/\mathcal U^\circ\cong\prod_j C_{h_j}.
 \tag{14}
\]
The subgroup \(\mathcal U^\circ\) is the connected identity component and consists exactly of phase exponentials \(e^{iw}\) for \(w\in W\); this follows from the same Smith normal form. Since \(\mathcal U\subseteq\mathcal T\), every w in W satisfies (9). Let p be the exponent of F, i.e. \(p=h_m\) if m>0, otherwise p=1. This is a dimension-dependent period candidate. The product of the nonzero Smith invariants equals the greatest common divisor of all nonzero maximal-rank minors of the original integer matrix of rows \(\mathcal G\). Every row there has Euclidean norm at most 3 (even if indices coincide), so Hadamard's bound yields
\[
                         p\le\prod_{j=1}^m h_j\le3^m\le3^r.
                         \tag{15}
\]
The degenerate rank-zero interpretation gives p=1.

This construction computes U as a finite character lattice with **no Lie subgroup intersection theorem**. If \(\Phi\) has algebraic entries, all primary projections and bases are algebraic. Checking (11) nonzero requires finitely many exact matrix products of basis elements followed by projections; at least one nonzero output is equivalent to the map being nonzero. Therefore the complete integer relation list, lattice, Smith factors and component labels are effective.

## 4. Determinant deficit forces linear near-unitarity

We need a quantitative estimate stronger than just compactness. Wolf–Cirac [WC08, Theorem 7, Eq. (17)–(18)] use the same determinant/purity comparison and prove a square-root upper estimate in their indicated norm. We give a direct linear estimate via the largest Choi-Kraus term.

**Lemma 4.1.** For a CPTP map R on \(M_d(\mathbb C)\), if \(|\det R|\) is sufficiently close to 1, then there is a unitary conjugation K with
\[
                  \|R-K\|_F\le C_d(1-|\det R|^{2/d^2}).
                  \tag{16}
\]
In particular for any invertible fixed CPTP \(\Phi\), if \(R^n=\Phi\), then such K exists for every sufficiently large n, with \(\|R-K\|_F\le C_\Phi/n\). Constants may be explicitly bounded from d and \(|\det\Phi|>0\).

**Proof.** The unnormalized Choi matrix
\[
                      J(R)=\sum_{i,j=1}^d E_{ij}\otimes R(E_{ij})
\]
is positive semidefinite and has trace d; its Frobenius norm equals \(\|R\|_F\) by coordinate reshuffling in the matrix-unit orthonormal basis. AM–GM on the squared singular values gives
\[
            \operatorname{tr}J(R)^2=\|R\|_F^2
                    \ge d^2|\det R|^{2/d^2}.
                    \tag{17}
\]
Since J is positive semidefinite of trace d, its largest eigenvalue \(\lambda_{\max}\) is at least \(\operatorname{tr}J^2/d\), hence the sum \(\epsilon\) of the other eigenvalues is at most
\[
                     \epsilon\le d(1-|\det R|^{2/d^2}).
                     \tag{18}
\]
The same purity upper bound \(\|R\|_F^2\le d^2\) shows \(|\det R|\le1\) always.

Factor J along its eigenvectors into Kraus operators, writing
\(R(X)=A X A^*+\sum_j B_j X B_j^*\), where the leading Kraus matrix A corresponds to the maximal eigenvalue and \(\sum\|B_j\|_F^2=\epsilon\). Trace preservation means
\[
                       A^*A=I-C,\quad C=\sum_jB_j^*B_j\succeq0,
                       \quad \|C\|_{op}\le\epsilon.
\]
For \(\epsilon<1\) the polar factor U of A is unitary, with
\(A=U(I-C)^{1/2}\). On \([0,1]\) the scalar inequality \(1-\sqrt{1-x}\le x\) yields \(\|A-U\|_F\le\sqrt d\,\epsilon\). The difference between the superoperators \(A\otimes\bar A\) and \(U\otimes\bar U\) is at most \(\|A-U\|_F(\|A\|_F+\|U\|_F)\le2d\epsilon\), by the tensor product Frobenius norm and the telescoping difference. The Frobenius norm of the sum of the remaining Kraus superoperators is at most \(\sum_j\|B_j\|_F^2=\epsilon\). With \(K(X)=UXU^*\), this proves (16) using (18). For the root assertion put \(c=-\log|\det\Phi|\ge0\). Then the deficit in (18) is \(1-e^{-2c/(d^2n)}\le2c/(d^2n)\). For all n large enough to make \(\epsilon<1\), the required linear bound follows. \(\square\)

The case c=0 even forces J of rank one and the map unitary by the same proof. This estimate makes no nonsingularity assumption on an individual Kraus operator before the small-deficit argument. The root has invertible superoperator because \(\Phi\) does.

## 5. Every sufficiently fine root has one of finitely many canonical logarithmic lifts

Suppose R is a CPTP n-th root of invertible nonderogatory \(\Phi\). By (8) write \(R=T(s)e^{D/n}\) with \(s\in\mathcal T\) and \(s^n=s_0\). The uniform norm bound \(\|T(s)\|_F\le\sum_i\|P_i\|_F\), and the elementary power-series estimate \(\|e^{D/n}-I\|_{op}\le \|D\|_{op}e^{\|D\|_{op}}/n\) imply
\[
                         \|R-T(s)\|_F=O_\Phi(1/n).
                         \tag{19}
\]
By Lemma 4.1, some unitary conjugation K then has \(\|T(s)-K\|_F=O_\Phi(1/n)\). We will not assume K commutes with \(\Phi\). Instead we correct the commuting phases directly.

For each row \(e_i+e_j-e_k\) listed in \(\mathcal G\), choose once and for all a pair \(X\in V_i,Y\in V_j\) witnessing \(P_k(XY)\ne0\). Since K is multiplicative, and T(s) is uniformly norm bounded, its multiplicativity defect on this fixed pair satisfies
\[
  \|T(s)(X)T(s)(Y)-T(s)(XY)\|_F=O_\Phi(1/n).
\]
Indeed add and subtract \(K(X)K(Y)=K(XY)\), and bound product differences by \(\|AB\|_F\le\|A\|_F\|B\|_F\) and the preceding superoperator difference bound. Projecting to \(V_k\) evaluates that defect as
\((s_i s_j-s_k)P_k(XY)\). Dividing by the fixed nonzero norm of \(P_k(XY)\) gives \(|s_i s_j-s_k|=O_\Phi(1/n)\). Thus each multiplicative row m in \(\mathcal G\) obeys \(|s^m-1|=O_\Phi(1/n)\); the conjugation rows obey it with zero defect. Passing to the integral row basis M preserves the bound: for unit-circle numbers \(z_l\) and integers c_l, \(|\prod z_l^{c_l}-1|\le\sum |c_l||z_l-1|\) by telescoping (negative powers have the same distance to one). All lists are finite and depend on \(\Phi\).

Let \(M_1,\ldots,M_m\) be the rows of M. For every sufficiently large n the principal angles
\[
                     \theta_j=\operatorname{Arg}(s^{M_j})
                     \tag{20}
\]
satisfy \(\|\theta\|=O_\Phi(1/n)\); for instance \(|\operatorname{Arg}z|\le (\pi/2)|z-1|\) for unit z. Form the exact real vector
\[
                       b=M^T(MM^T)^{-1}\theta
                       \tag{21}
\]
when m>0; use b=0 when m=0. Since the rows are independent, this is the unique solution of \(Mb=\theta\) in \(W^\perp\), and \(\|b\|=O_\Phi(1/n)\). Set \(u=s e^{-ib}\). Equations (20)–(21) give \(u^M=1\) coordinatewise, hence by (12) \(u\in\mathcal U\). In particular \(s^m=u^m=1\) on the original conjugation rows, so \(m\cdot b\in2\pi\mathbb Z\) for each such row. For all sufficiently large n, \(\|b\|\) is small enough that all these dot products have absolute value less than \(2\pi\). They must therefore be zero. Consequently b satisfies (9). This is the exact phase correction; no choice of a near-commuting unitary outside the character subgroup enters the factorization.

Put \(a=nb\). We have proved the existence of constants \(N_1\) and B depending only on \(\Phi\) such that every n-th channel root with \(n\ge N_1\) can be expressed as
\[
    R=T(u)\exp((D+H(a))/n),\quad
    u\in\mathcal U,\quad a\in W^\perp\text{ satisfying (9)},\quad
    \|a\|\le B,
    \quad u^n e^{ia}=s_0 .
    \tag{22}
\]
The condition \(u^n e^{ia}=s_0\) follows by raising \(s=u e^{ib}\) to its n-th power. Since T(u) is unitary conjugation, the root is CPTP exactly when \(\exp((D+H(a))/n)\) is CPTP. The factors commute by their common primary decomposition. The upper bound B and threshold \(N_1\) can be chosen explicitly by combining (16)–(21). For algebraic \(\Phi\), all the witnessing pairs in (11), norms, row combinations and matrix (21) are effective algebraic data; finite positive lower rational bounds for the nonzero output norms and finite upper rational bounds for the other norms (including D from computable logarithms) are obtained by approximation. Thus **these constants are effectively obtainable unconditionally**, even before using Schanuel. No sharp optimization of their sizes is needed.

The last constraint in (22) implies, using the lattice basis rows,
\[
                   e^{iMa}=s_0^M.
                   \tag{23}
\]
Define a finite set \(\mathcal A_B\) to contain all a satisfying (23), \(a\in W^\perp\), (9), and \(\|a\|\le B\). To see finiteness, set \(\omega_j=\operatorname{Arg}(s_0^{M_j})\), fix any consistent principal branch, and write
\[
       Ma=\omega+2\pi k,\quad k\in\mathbb Z^m,\qquad
       a=M^T(MM^T)^{-1}(\omega+2\pi k).
       \tag{24}
\]
The norm bound forces only finitely many k since each coordinate \(|M_j a|\le \|M_j\|B\); the formula gives at most one a per k. For exact effective enumeration we may replace the norm cutoff by a larger integral box \(|k_j|\le K_0\) chosen from the displayed bound, and include every a from that finite box satisfying (9), even if its norm exceeds B. This avoids having to decide equality at the arbitrary real norm bound; enlarging the candidate set cannot harm the sufficiency argument below. We use this finite enlarged set \(\mathcal A\) henceforth. For any a in it put
\[
                 g_a=s_0 e^{-ia}\in\mathcal U,qquad
                 L_a=D+H(a).
                 \tag{25}
\]
The assertion about g follows from (23) and the kernel character description, and (9) ensures real phase geometry. The L_a are real Hermiticity-preserving and trace-annihilating, by §2. The formulas are meaningful for non-algebraic inputs as well: choose the finite constants and argument values mathematically, not necessarily algorithmically.

## 6. The exact periodic core

For \(a\in\mathcal A\), label it good if \(L_a\) is a GKSL generator, equivalently its compressed Choi form
\[
       \Pi J(L_a)\Pi\succeq0,\quad
       \Pi=I-\frac{|\Omega\rangle\langle\Omega|}{d},\quad
       |\Omega\rangle=\sum_{i=1}^d e_i\otimes e_i
       \tag{26}
\]
is positive semidefinite. The required Hermiticity preservation and trace annihilation were already proved. This is the standard GKS–Lindblad and conditional complete positivity criterion [GKS76,L76,CEW12].

A good a gives a CPTP semigroup \(e^{tL_a}\) for every \(t\ge0\). A bad a cannot give CPTP \(e^{tL_a}\) at arbitrarily small positive t. To prove this directly, take a unit vector v orthogonal to \(\Omega\) with \(v^*J(L_a)v<0\). The matrix expansion \(J(e^{tL_a})=J(I)+tJ(L_a)+O(t^2)\) in norm has \(J(I)=|\Omega\rangle\langle\Omega|\), whose quadratic form at v is zero. Thus the quadratic form of \(J(e^{tL_a})\) at v is negative for every sufficiently small positive t. This contradicts complete positivity. The finite family \(\mathcal A\) gives a common threshold \(N_2\) such that for n\(\ge N_2\), the CPTP condition on \(e^{L_a/n}\) is equivalent to goodness of a, simultaneously for every a in that family. If all are good, take any \(N_2\ge1\).

For any positive integer n define
\[
        \mathcal P=\{n:\text{some good }a\in\mathcal A
                          \text{ satisfies }[g_a]\in F^n\}.
                          \tag{27}
\]
Here \([g_a]\) is the class in the finite component group F and \(F^n=\{f^n:f\in F\}\). If n is included, the condition is equivalent to \(g_a\in\mathcal U^n\). The nontrivial implication follows because the n-th power map is surjective on the connected torus \(\mathcal U^\circ\): choose a representative v of a component with \([v]^n=[g_a]\); then \(g_a v^{-n}\in\mathcal U^\circ\) and has an n-th root there, so multiplying it by v gives u in \(\mathcal U\) with \(u^n=g_a\). Choose such u and construct the root
\[
                             R=T(u)e^{L_a/n}.
                             \tag{28}
\]
It is CPTP because the two factors are a unitary channel and a time-homogeneous CPTP channel, respectively. They commute, and its n-th power equals \(T(g_a)e^{D+H(a)}=T(s_0)e^D=\Phi\), by (25). Thus every n in \(\mathcal P\) really has a root, without any lower bound on n.

Conversely if \(n\ge\max(N_1,N_2)\) and there is a CPTP root, (22) yields a candidate a in \(\mathcal A\) and \(u^n=g_a\); its positivity condition forces a good. Therefore n belongs to \(\mathcal P\). This proves (2). Since F is finite of exponent p, the image \(F^n\) depends only on n modulo p (indeed only on \(\gcd(n,p)\)). Formula (27) proves eventual periodicity with that period. If m divides n, \(F^n\subseteq F^m\), proving divisor closure. If \(\mathcal P\) is nonempty some good a exists and, for every n coprime to p, \(F^n=F\), so n is included. If no a is good the root-order set is finite. The dimension bound (15) applies to the period, with no numerical dependence on the coefficients of \(\Phi\).

This also gives a characterization of arbitrarily fine divisibility in this domain:
\[
 \mathcal R(\Phi)\text{ unbounded}
 \quad\Longleftrightarrow\quad
 \Phi=T(u)e^L\text{ for a unitary phase }u\in\mathcal U
        \text{ and GKSL }L\text{ commuting with }\Phi .
 \tag{29}
\]
In one direction choose a good a and take u=g_a, L=L_a. In the other direction nonderogatoriness makes every commuting operator a polynomial on the primary blocks; in particular L commutes with the phase operators, and for every n coprime to p one can take an n-th root of u in \(\mathcal U\). The formula \(T(v)e^{L/n}\) is CPTP and its n-th power is \(\Phi\). In fact if \(\Phi=T(u)e^L\) and this equality with unitary u is assumed, then commutation with \(\Phi\) follows already from L commuting with u; we have stated the required condition explicitly. Formula (29) is a weaker factorization condition than ordinary Markovianity when F is nontrivial.

If every positive integer is a root order, take a sufficiently large multiple n of p in (27). Then \(F^n\) is trivial, so some good a has \(g_a\in\mathcal U^\circ\). Choose Hamiltonian phase angle \(w\in W\) with \(e^{iw}=g_a\) using (14). The one-parameter group \(T(e^{itw})\) consists entirely of unitary conjugations; its derivative \(H(w)\) is a Hamiltonian generator (both signs of t preserve CPTP). The commuting sum \(L_a+H(w)\) is GKSL, either by the linear cone criterion or by exponentiating the commuting channels for each t. Its exponential at one is \(\Phi\). Conversely a GKSL exponential has every order. This recovers the classical invertible infinite-divisibility consequence of Denisov [Den88], credited as prior. It is not a new all-order theorem; our result is the more detailed set of orders, including channels with infinitely many but not all orders.

## 7. Exact decidability of the whole order set for algebraic inputs

Let now the entries of \(\Phi\) be algebraic, still invertible and nonderogatory. The phase-character lists, lattice, projections, primary decomposition and Smith invariants are effective over the algebraic numbers. The earlier phase-defect bounds give finite explicit \(N_1,K_0\), unconditionally, as already checked. We explain the remaining exact arithmetic carefully.

In (24), \(\omega_j\) is the specified argument of the algebraic unit complex number \(s_0^{M_j}\). These values and \(\pi\) are exactly represented as real/imaginary parts of fixed algebraic logarithms, with computable approximations and explicit branch conventions. The entries of M and of its right inverse in (24) are rational, so every a is a rational linear combination of these arguments and integer multiples of \(\pi\). Under Schanuel, the effective real closure of the field generated by the real and imaginary parts of finitely many algebraic logarithms and arguments is as constructed in our previous theorem [S27Q, §2]. In brief, effective algebraic-number multiplicative relations and winding computations give the full rational additive relation lattice among the chosen complex logarithms. Choosing a rational basis and applying Schanuel gives algebraic independence, and conjugation-symmetric/antisymmetric parts give real independent coordinates. Formal function-field arithmetic decides equality; approximations decide nonzero signs; exact algebraic extensions and real closed field quantifier elimination are then effective. Thus (9) can be tested exactly and the positivity of (26) can be decided by principal minors. This is the only place Schanuel is needed in the invertible general algorithm (apart from exact comparisons involving these same logarithmic values in producing witnesses).

The phases \(g_a=s_0 e^{-ia}\) are algebraic and can be represented effectively without Schanuel. Indeed after multiplying each (24) coordinate by a common positive integer denominator, its exponential becomes a finite integral product of the algebraic phases \(s_0^{M_j}\), roots of unity, and signs. Taking the appropriate root is an algebraic operation, with the intended branch specified by the computable argument \(a_i\). Among finitely many distinct algebraic roots, choose the one matching the approximation to \(e^{ia_i}\) using disjoint isolating neighborhoods. This choice terminates without any unknown equality test. The formula (25) then provides exact algebraic g_a. In the Smith monomial coordinates from §3, its first m coordinates have finite orders dividing the h_j, and its other coordinates lie in the connected torus. Enumerate the finite component coordinates or solve the modular equations to decide whether \([g_a]\in F^n\) for each residue n mod p. Thus the exact periodic core (27) is effective.

The threshold \(N_2\) can likewise be made explicit after classifying the finite candidates. For bad a, the Hermitian compressed form has a negative vector. A witness v perpendicular to \(\Omega\) can be chosen with algebraic-over-logarithmic-field coordinates by semialgebraic sampling. Its normalization is algebraic over that field; choose a positive rational number \(\eta\) with \(v^*J(L_a)v\le-\eta\) and \(\|v\|=1\) by exact sign and approximation. Alternatively a rational complex vector in the rational hyperplane perpendicular to \(\Omega\) sufficiently close to a negative vector certifies negativity, followed by normalization. Take a rational M_a bounding \(\|L_a\|_F\). The exponential series for \(0<t\le1\) yields
\[
       \|J(e^{tL_a})-J(I)-tJ(L_a)\|_F
               \le \tfrac12 t^2 M_a^2 e^{M_a}.
               \tag{30}
\]
This uses norm-preserving Choi reshuffling and submultiplicativity of Frobenius norm on superoperators. A rational upper bound for the displayed coefficient is computable, and the Choi quadratic form at v is at most \(-t\eta+C t^2\). Choose a positive rational \(\tau_a\) small enough to make this negative for \(0<t\le\tau_a\). Taking \(N_2\) with \(1/N_2\le\min_{a\text{ bad}}\tau_a\) proves an effective common cutoff. We never replace zero Choi eigenvalues by a positive tolerance. All good candidates work for all positive t by GKSL.

For each positive integer n below \(N=\max(N_1,N_2)\), exact root existence is decidable over the algebraic numbers by real quantifier elimination: introduce real matrix entries in the Hermitian basis, impose linear trace preservation and semialgebraic Choi positivity, and the finitely many polynomial equations \(R^n=\Phi\). Repeated squaring may be used, but no complexity bound is asserted. For a feasible algebraic input one can obtain algebraic root entries by semialgebraic sampling (the algorithm searches witnesses over the reals, then uses real-closed-field elementary equivalence). The root-order core already applies for n\(\ge N\). This gives the complete finite exceptions exactly, and concludes the conditional general invertible algorithm.

### 7.1. Unconditional common-modulus/finite-phase class

Suppose \(\Phi\) is diagonalizable, nonderogatory, and satisfies (3). Its phase tuple \(s_0\) consists of roots of unity (real signs included). Therefore every \(\omega_j/\pi\) and every angle coordinate \(a_i/\pi\) in (24) is rational, computed by identifying the finite phases and the chosen branches. The nilpotent terms in (4) vanish and \(D=(\log a)D_0\) with algebraic real D_0. In a notation distinguishing the common scalar a in (3) from an angle vector, the conditional-positivity test for L divided by \(\pi>0\) has coefficients in
\[
                     F_0=(\overline{\mathbb Q}\cap\mathbb R)(t),
                     \qquad t=\log a/\pi.
\]
By Gelfond–Schneider, t is transcendental: if it were algebraic, the algebraic irrational exponent \(-it\) of -1 with logarithm \(i\pi\) would give the algebraic number a, contradiction. It is nonzero, so \(-it\) really is irrational. Formal polynomial equality and approximation of nonzero values decide the exact order of F_0, as in [S27Q, §2.2]. Hence the finite goodness and witness tests are unconditional, and the rest of §7 is already unconditional or uses precisely that same effective field. Recognizability of (3) follows by computing algebraic moduli, checking phases for finite root-of-unity order, and if some modulus is not one choosing it as a and computing the multiplicative relation lattice with every other positive modulus. A rational-power representation holds exactly when there is a relation with a nonzero exponent on that other modulus. All phases are fixed by exact algebraic data.

If all eigenvalues have modulus one, then \(|\det\Phi|=1\) and Lemma 4.1 itself shows \(\Phi\) is unitary conjugation. Every unitary matrix has ordinary unitary n-th roots, giving channel roots by conjugation for all n. Thus no rational-angle assumption is needed in this case. The algorithm returns every order immediately after the algebraic modulus test.

The unconditional class does not cover general multiple Jordan blocks and does not make an unproved unconditional algebraic-independence claim about several distinct logarithm ratios.

## 8. Singular nonderogatory channels: finite root orders

Now suppose \(\Phi\) is singular nonderogatory, so the eigenvalue zero has exactly one Jordan block, of size m_0\(\ge1\). For any root R, commutation with \(\Phi\) preserves the generalized-zero primary space \(V_0\). Its restriction there is nilpotent, since any nonzero eigenvalue would have a nonzero n-th power, contrary to the nilpotent target. A nilpotent map in dimension m_0 has m_0-th power zero. Thus if m_0>1, the nonzero nilpotent block of \(\Phi\) on \(V_0\) cannot be the n-th power of any such map for n\(\ge m_0\). This yields an explicit finite cutoff in that case, irrespective of positivity.

The remaining case is m_0=1, zero is simple and semisimple. Every root vanishes on this one-dimensional primary space. Let E be the primary projection onto the direct sum of all **nonzero** primary spaces, along \(V_0\). Its rank is \(d^2-1\). On the nonzero blocks the exact argument of §2 holds, with D and phases restricted to those spaces, and each allowable real root has the form
\[
                      R=T_E(s)e^{D_E/n},
                      \tag{31}
\]
where \(T_E(s)=\sum_{\lambda_i\ne0}s_iP_i\) is zero on \(V_0\), unit-modulus scalar on each nonzero primary, and conjugation-paired; D_E is the corresponding formula (4) on those blocks and zero on \(V_0\). (The exponential acts as identity on \(V_0\), so the product remains zero there.) This compact phase family \(\mathcal T_E\) is independent of n. It contains no CPTP map:

If \(T_E(s)\) were CPTP, all its positive powers would be CPTP. There is a sequence of positive integers l with all \(s_i^l\to1\) simultaneously. This follows from elementary compact-torus recurrence, e.g. partition the finite product of circles into finitely many small boxes, compare two powers in the same box and use their positive difference. If the differences do not tend to infinity, then some fixed positive difference gives exact identity phases, which yields an unbounded sequence of multiples instead. Thus \(T_E(s)^l\to E\). Closedness of the CPTP set would imply that E is CPTP.

But a CPTP idempotent on \(M_d(\mathbb C)\) of rank \(d^2-1\) does not exist. The fixed-point structure theorem of Blume-Kohout–Ng–Poulin–Viola [BNPV10, actual Theorem 5 and Appendix Lemmas 5.4–5.5] says that for an arbitrary CPTP map its fixed matrix space, on the support of its fixed points, is a direct sum \(\bigoplus_j M_{a_j}(\mathbb C)\otimes\tau_j\) with fixed density factors \(\tau_j\) on Hilbert spaces of dimensions \(b_j\ge1\), and \(\sum_j a_j b_j\le d\); the remaining transient support contributes no fixed vectors. In particular the complex dimension of the fixed space is \(\sum_j a_j^2\), with \(\sum_j a_j\le d\). For an idempotent this dimension equals its linear rank. If any a_j=d then there is only that block, b_j=1, and the rank is d²; the idempotent of full rank is identity. Otherwise every a_j\(\le d-1\), and
\[
                   \sum_j a_j^2\le(d-1)^2+1\le d^2-2
                   \quad(d\ge2).
                   \tag{32}
\]
To verify the first bound, add unit parts until the sum of parts is d (which can only increase the sum of squares), then transfer one unit from a smaller positive part to a larger part until one part reaches d−1; such a transfer increases the sum of squares. The extremal list is d−1,1. This also covers d=2. The case d=1 has only the scalar identity CPTP and cannot be singular. Thus rank d²−1 is impossible, proving the assertion about \(\mathcal T_E\).

If there were arbitrarily large root orders, (31) and compactness would give a convergent subsequence of roots with limit \(T_E(s)\), because \(e^{D_E/n}\to I\) uniformly and the tuple phase family is compact. The limit would be CPTP, contradiction. Equivalently the distance of the compact phase family from the compact CPTP set is positive, whereas any allowed root (31) is within O(1/n) of that family. This proves finiteness for the simple-zero case, and hence every singular nonderogatory input.

For algebraic inputs, the phase matrices in \(\mathcal T_E\) and the CPTP matrices both form compact semialgebraic sets over the algebraic numbers. The former use only circle constraints, conjugation pairing and algebraic projections. By the disjointness just proved, exact real quantifier elimination can find a positive rational \(\epsilon\) such that every pair of matrices from the two sets has Frobenius distance at least \(\epsilon\): enumerate decreasing positive rational candidates and test each closed separation condition, which eventually succeeds. Independently (31) gives an effective bound \(\|R-T_E(s)\|_F\le C/n\), with rational C obtained by approximations to the finite D_E and projections. For n\(>C/\epsilon\) no CPTP roots exist. This cutoff needs no Schanuel assumption. Finite-order tests use algebraic real quantifier elimination as in §7. For m_0>1 there was already the cutoff n\(<m_0\). Therefore the complete finite order set in the singular nonderogatory domain is unconditionally computable.

## 9. Exact examples and implications

The periodic core can genuinely omit infinitely many orders, even for particularly simple channels. Consider the qubit Pauli channel with distinct Pauli eigenvalues
\[
                       1,\quad \tfrac12,\quad-\tfrac14,\quad-\tfrac18 .
                       \tag{33}
\]
It is CPTP: it is the unitary conjugation by \(\sigma_1\) composed with the Pauli channel of positive multipliers \(1/2,1/4,1/8\), whose mixture weights \((1+\lambda_1+\lambda_2+\lambda_3,1+\lambda_1-\lambda_2-\lambda_3,1-\lambda_1+\lambda_2-\lambda_3,1-\lambda_1-\lambda_2+\lambda_3)/4\) are positive. The positive channel is a GKSL exponential: the rates for \(L(X)=\sum_i\gamma_i(\sigma_i X\sigma_i-X)\) are \(\gamma_i=(\log\lambda_i-\log\lambda_j-\log\lambda_k)/4\), giving \((\log2,\tfrac12\log2,0)\). This computation is also an independent check of positivity on a generator boundary. Both factors commute. The positive multiplier channel has every order; for odd n, the unitary phase \(\operatorname{Ad}_{\sigma_1}\), of order two, has itself as an n-th root. Multiplying by the n-th semigroup root yields a CPTP n-th root of (33). Conversely for any even n the two negative real primary eigenvalues are single blocks, and a real root must have a real scalar there, whose even power cannot be negative. Thus
\[
                     \mathcal R(\Phi)=\{1,3,5,\ldots\}
\]
exactly. It is nonembeddable as a GKSL exponential but has unbounded root orders. In the phase-character model the real Pauli phases form a finite sign group; preserving \(\sigma_i\sigma_j=i\sigma_k\) requires the corresponding sign product, and the identity sign is +1. The unitary subgroup is precisely the four Pauli sign channels, with exponent two. There is no connected angle direction in this example, so D alone is the candidate generator for the good unitary component, and (27) gives precisely the odd-order set.

For contrast, the channel with Pauli eigenvalues \(1,1/2,1/4,1/16\) is still CPTP by the same positive mixture formulas, but its real primary signs are all positive and its sole D has negative third rate \((\log(1/16)-\log(1/2)-\log(1/4))/4<0\). Since all eigenvalues are real and simple, condition (9) only permits a=0 and no good candidate exists. The channel has at least order 1, but its root-order set is finite by the theorem. Directly each possible root differs from \(e^{D/n}\) by a sign vector, near-unitarity restricts large-n good signs to Pauli sign automorphisms, and the negative Choi derivative excludes complete positivity for all sufficiently large n. Thus the finite-exception alternative is nonvacuous. The examples do not claim a new classification of all qubit channels.

The group calculation (12)–(15) is also independently useful: the unitary conjugations acting as scalar phases on a given primary decomposition are computed by an integer lattice using the product structure of matrices, rather than by a nonconstructive symmetry group argument. The period bound is purely dimensional. All effective general results explicitly require Schanuel when multiple independent logarithmic coefficients arise. No hypothesis of bounded generator norm is needed in the nonderogatory theorem, since the near-unitary correction supplies a bounded set of canonical lifts modulo the unitary phase subgroup.

## References

[WC08] M. M. Wolf and J. I. Cirac, *Dividing Quantum Channels*, Communications in Mathematical Physics 279 (2008), 147–168, DOI 10.1007/s00220-008-0411-y, preprint https://arxiv.org/pdf/math-ph/0611057 . Actual Theorem 7 (17)–(18) gives determinant–Choi-purity and a square-root norm-distance bound near unitarity. This is the direct quantitative antecedent of §4. Their notions of divisibility, infinitesimal divisibility, and infinite divisibility are established prior.

[Den88] L. V. Denisov, Theory of Probability and Its Applications 33 (1988), 392, infinite divisibility of quantum channels and embedding form, as cited by [WC08] and the modern channel-asymptotics literature. The all-order invertible embedding result is prior.

[BC16] J. Bausch and T. S. Cubitt, *The complexity of divisibility*, Linear Algebra and its Applications 504 (2016), 64–107, actual full text https://pmc.ncbi.nlm.nih.gov/articles/PMC5465997/ . Fixed-order stochastic/CPTP root hardness and related factorization questions are established prior.

[DZ23] D. Davalos and M. Ziman, *Quantum Dynamics is Not Strictly Bidivisible*, Physical Review Letters 130 (2023), 080801, DOI 10.1103/PhysRevLett.130.080801; actual PDF https://quantum.physics.sk/rcqi/research/publications/2023/rcqi2023davalos_PhysRevLett.130.080801.pdf . Their strict n-divisibility concerns products of nonunitary not necessarily identical channel factors and is not the order set (1).

[BNPV10] R. Blume-Kohout, H. K. Ng, D. Poulin and L. Viola, *Information-preserving structures: A general framework for quantum zero-error information*, Physical Review A 82 (2010), 062306, DOI 10.1103/PhysRevA.82.062306, actual PDF https://bpfoundations.org/qw2/2010_Blume-Kohout_Information_Preserving_Structures.pdf . Actual Theorem 5 on arbitrary CPTP fixed spaces, including their support restriction and distortion of matrix algebras; Appendix Lemmas 5.4–5.5 explicitly identify the tensor factors and dimension sum.

[GKS76] V. Gorini, A. Kossakowski and E. C. G. Sudarshan, *Completely positive dynamical semigroups of N-level systems*, Journal of Mathematical Physics 17 (1976), 821–825, DOI 10.1063/1.522979.

[L76] G. Lindblad, *On the generators of quantum dynamical semigroups*, Communications in Mathematical Physics 48 (1976), 119–130, DOI 10.1007/BF01608499.

[CEW12] T. S. Cubitt, J. Eisert and M. M. Wolf, *The Complexity of Relating Quantum Channels to Master Equations*, Communications in Mathematical Physics 310 (2012), 383–418, actual preprint https://arxiv.org/pdf/0908.2128 . Logarithm branches and conditional complete positivity for the embedding problem, including the precision-sensitive integer SDP algorithms.

[S27Q] Blake Stone, *Exact integer feasibility over algebraic logarithms and the exact nonderogatory quantum-channel embedding problem*, January 1, 2027. Previous companion field representation theorem and exact Lindblad decision theorem, https://github.com/blakestone-x/math/blob/d9b519ba3ac7b6bffb05876e46ce959a5db8dab2/Mathematical-Physics/CubittEisertWolf-ExactNonderogatoryQuantumEmbedding-ConvexIntegerFeasibilityOverAlgebraicLogarithms-20270101/paper.md .

[S27St] Blake Stone, *Exact eventually periodic root orders of stochastic matrices at arbitrary rank*, January 1, 2027. Separate stochastic root-order theorem with finite permutation normalization, https://github.com/blakestone-x/math/blob/5d607c0293ad08f1de13ffcd887dfefa5a499b51/Probability/JoshiSmigoc-StochasticMatrixRoots-ExactEventuallyPeriodicRootOrders-ArbitraryRank-20270101/paper.md .

[S26] Blake Stone, *Exact unital quantum channel divisibility is complete for the existential theory of the reals, even for entanglement-breaking inputs with positive definite Choi matrix*, Dec.25, 2026, https://github.com/blakestone-x/math/blob/main/Computer-Science/Bausch-Cubitt-All-Order-Doubly-Stochastic-Unital-Quantum-Divisibility-20261225/unital.md . The input hardness family has singular superoperator with derogatory zero and coherence sectors, so does not resolve (1) in the present domain.

Current direct primary and broad own searches found no matching exact nonderogatory quantum-channel order-set theorem. Independent cold mathematical audits reconstructed the proof, and direct raw WRS (14,045 entries) and AIRR (5,181 entries) catalog searches found no matching exact result. Scope is restricted to the stated nonderogatory domain; the exact effective finite description and sharp phase-character period are distinct from the prior all-order existence and fixed-order hardness theorems.