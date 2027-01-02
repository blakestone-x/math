# The exact quadratic entrywise threshold from signed positive semidefinite matrices to completely positive matrices

January 2, 2027. Independent companion to the [rank-three zero-preserver theorem](https://github.com/blakestone-x/math/blob/e7da7b0e79a61a80b12fe4f4a5653bb3fdb00d25/Linear-Algebra/GuillotKhareRajaratnam-Schoenberg-CompletelyPositiveEntrywiseMaps-ZeroPreserverRankThreeRigidity-RationalCircleCertificates-20270102/proof.md); no dependence on that theorem in the mathematical proof. Independent mathematical and scoped prior verification complete.

## Abstract

For all real positive semidefinite matrices with diagonal at most \(R>0\), we completely classify quadratic entrywise maps \(x\mapsto c_0+c_1x+c_2x^2\) whose outputs are completely positive in the real matrix-cone sense. The exact coefficient inequality for \(c_2>0\) is
\[
                 c_0\ \ge\ \frac{R^2c_2}{2}+
                               \frac{Rc_1}{2}+\frac{c_1^2}{8c_2},
\]
in addition to nonnegative coefficients. Unlike ordinary positive semidefiniteness preservation, large enough nonnegative constant coefficient is essential. The sufficiency is an explicit nonnegative quadratic Gaussian feature construction. Necessity follows from finite-dimensional compactness of feature coefficients, a one-constraint trust-region factorization, and sharp isotropic trace estimates as the input rank tends to infinity. We also obtain finite-rank necessary bounds, an exact finite-rank affine classification, an exact rank-two criterion for the pure quadratic plus constant case, and a dimension-free necessary inequality for entrywise quadratic maps from nonnegative PSD matrices to the CP cone. The latter nonnegative-input case with a positive constant is not fully classified.

## 1. Main theorem and setting

For \(R\in(0,\infty)\), let \(\mathcal S_n(R)\) denote all real symmetric PSD \(n\times n\) matrices whose diagonal entries are at most \(R\). Every entry belongs to \([-R,R]\) by the two-by-two PSD condition, so equivalently \(\mathcal S_n(R)\) is the class of PSD matrices all of whose entries are in this interval. Entries may have either sign. The class \(\mathcal D_n(R)=\mathcal S_n(R)\cap\{A\ge0\text{ entrywise}\}\) is the doubly nonnegative subclass. Let \(\mathcal{CP}_n\) denote the real completely positive matrix cone: sums of rank-one outer products of entrywise nonnegative real vectors.

For real coefficients \(c_0,c_1,c_2\), set
\[
                         f(x)=c_0+c_1x+c_2x^2 .
\tag{1}
\]
A constant term is applied to every entry, not just the diagonal.

**Theorem 1 (exact all-order signed PSD-to-CP characterization).** The condition
\[
                  f[A]\in\mathcal{CP}_n\quad
                  \text{for all }n\ge1,\ A\in\mathcal S_n(R)
\tag{2}
\]
holds if and only if one of the following alternatives holds:
* \(c_0\ge0\), \(c_1=c_2=0\);
* \(c_0,c_1,c_2\ge0,\ c_2>0\), and
\[
                      c_0\ge \frac{R^2c_2}{2}
                              +\frac{Rc_1}{2}
                              +\frac{c_1^2}{8c_2}.
\tag{3}
\]

The inequality is attained, not just an infimum, and no coefficient differentiability issue arises since \(f\) is polynomial. The same classification holds if the domain is the open interval \((-R,R)\) instead: continuity and closure extend the property to the boundary, by replacing \(A\) by \((1-\varepsilon)A\).

Here is a finite-rank refinement and a consequence for the weaker DN-input version. Write \(\mathcal S_n^d(R)\) for input rank at most \(d\), all orders \(n\).

**Theorem 2.**
(a) For \(d\ge1\), an affine \(f(x)=c_0+c_1x\) maps every \(\mathcal S_n^d(R)\) to CP if and only if \(c_0,c_1\ge0\) and
\[
                               c_0\ge R d c_1.
\tag{4}
\]
(b) If \(c_1=0,c_2>0\), for every \(d\ge2\) the exact condition on all \(\mathcal S_n^d(R)\) is already \(c_2>0,\ c_0\ge R^2c_2/2\), the same as the all-rank condition (3).
(c) If \(c_2>0\) and the signed rank-\(d\) condition holds for \(d\ge2\), then the following explicit finite-dimension necessary inequality holds:
\[
 c_0\ \ge\ \frac{R^2c_2}{2}+\frac{Rc_1}{2}
    +\frac{c_1^2}{\,8c_2+(8c_2+16c_0/R^2)/d\,}.
\tag{5}
\]
Thus for nonnegative coefficients violating (3), a finite rank \(d\) sufficiently large to violate (5) suffices to force a counterexample. We do not claim a sharp general finite-rank threshold in part (c).

**Corollary 3 (bounded DN input).** If a quadratic \(f\) maps every \(\mathcal D_n(R)\) to CP, then its coefficients are nonnegative. The only affine such maps are the nonnegative constants; if \(c_2>0\) necessarily
\[
                               c_0\ge \frac{R^2c_2}{4}
                                             +\frac{c_1^2}{8c_2}.
\tag{6}
\]
Condition (3) is sufficient for these DN tests, since it is sufficient even for signed PSD inputs. We do not assert that (6) is sufficient in the DN case.

The ordinary PSD-preserver theory of Schoenberg and subsequent refinements requires precisely nonnegative coefficients for polynomials on all orders. Our stronger condition refers to the smaller CP matrix cone, not to the conventional term "completely positive" for entrywise maps preserving PSD at every size, nor to complete positivity of quantum maps. The distinction between signed PSD and DN inputs is essential in the exact theorem. The separate zero-preserver companion establishes full rank-three rigidity for arbitrary functions with \(f(0)=0\) on the DN class; this manuscript adds an exact positive-constant classification for all quadratic degrees in the signed bounded-input setting.

## 2. Nonnegative Gaussian features establish sufficiency

Any \(A\in\mathcal S_n(R)\) is a Gram matrix \(a_{ij}=\langle u_i,u_j\rangle\) with real vectors \(u_i\in\mathbb R^d\), \(\|u_i\|^2\le R\), in some finite dimension \(d\). Let \(g\) be a standard real Gaussian vector of dimension \(d\). If \(c_2>0\), define
\[
                  \alpha=\sqrt{c_2/2},\quad
                  \beta=\sqrt{c_1},\quad
                  a=\sqrt{c_0}.
\]
Under (3), which is equivalent to
\[
                         a\ge R\alpha+\frac{\beta^2}{4\alpha},
\tag{7}
\]
the features
\[
         q_g(u)=a+\beta\langle g,u\rangle
                     +\alpha(\langle g,u\rangle^2-\|u\|^2)
\tag{8}
\]
are nonnegative for every \(g,u\) with \(\|u\|^2\le R\): complete the square in \(\langle g,u\rangle\), and bound \(-\alpha\|u\|^2\ge-\alpha R\). The standard Gaussian second and fourth moments yield
\[
 \begin{split}
 \mathbb E\,q_g(u)q_g(v)
 &=a^2+\beta^2\langle u,v\rangle
               +2\alpha^2\langle u,v\rangle^2\\
 &= f(\langle u,v\rangle).
 \end{split}
\tag{9}
\]
Indeed the centered quadratic terms have mean zero; their covariance is \(2\langle u,v\rangle^2\) by the Wick fourth moment; linear-quadratic covariances vanish by the zero odd moments. Thus \(f[A]\) is an expectation of nonnegative rank-one outer products. This places \(f[A]\) in the CP cone, because the finite-dimensional cone is closed and convex. For example, closure follows by normalizing the trace and applying compactness of the convex hull of the unit nonnegative outer products, as in the standard CP cone argument. The expectation is integrable entrywise by the Gaussian fourth moment and can be approximated by finite positive simple mixtures; alternatively every copositive dual functional is nonnegative on the integral.

For a nonnegative constant the CP output is the constant times the all-ones rank-one matrix.

For the affine finite-rank sufficient condition (4), let \(g\) be uniformly distributed on the \(2d\) vectors \(\{\pm\sqrt d\,e_i:1\le i\le d\}\). The feature \(q_g(u)=\sqrt{c_0}+\sqrt{c_1}\langle g,u\rangle\) is nonnegative on \(\|u\|^2\le R\) if (4) holds. Its covariance calculation gives \(c_0+c_1\langle u,v\rangle\). This proves all the sufficiency assertions of Theorems 1 and 2.

The existence of positive Gaussian features for certain kernels is a classical technique. The substantive issue resolved below is the converse exact coefficient restriction, not the use of Gaussian moments in (9).

## 3. Coefficient covariance and reduction to nonnegative quadratic features

First, each \(c_i\) is nonnegative whenever the universal PSD-to-CP condition of Theorem 1 holds, or its DN version of Corollary 3 holds. This follows from the classical entrywise positivity-preserver theory on strictly positive entries (or directly from rank-one tests with entries \(t x_i x_j\) and a Vandermonde argument). Here is a self-contained verification for this polynomial in every rank-\(d\) class, \(d\ge1\).

Take three distinct strictly positive \(x_1,x_2,x_3\) small enough that \(x_i x_j<R\), and the rank-one PSD matrix \(xx^{\mathsf T}\). Its image equals \(F\operatorname{diag}(c_0,c_1,c_2)F^{\mathsf T}\) where the \(3\times3\) matrix \(F_{ij}=x_i^{j-1}\) is invertible. Since CP implies PSD, congruence by \(F^{-1}\) yields \(c_i\ge0\). The same argument applies to an affine polynomial using two distinct positive inputs. Consequently no additional nonnegative-coefficient theorem needs to be imported for the polynomial at hand.

Let \(d\ge1\) be fixed. Assume the rank-\(d\) signed PSD-to-CP property, in every finite order. We will show one can express the entire kernel \(K(u,v)=f(\langle u,v\rangle)\) on the Euclidean ball \(\|u\|^2\le R\) as a **finite** sum of products of nonnegative quadratic polynomials
\[
            K(u,v)=\sum_{\ell=1}^N
                              q_\ell(u)q_\ell(v),\quad
            q_\ell(u)=a_\ell+b_\ell\cdot u+u^{\mathsf T}C_\ell u,
\tag{10}
\]
with \(C_\ell=C_\ell^{\mathsf T}\), and \(q_\ell\ge0\) on the ball. The feature functions need not be Gaussian. The number \(N\) may depend on \(d\) but is finite. We prove this using only finite-dimensional compactness, and not a general infinite-dimensional CP-kernel realization theorem.

Let
\[
      \mathcal H_d=\mathbb R\oplus\mathbb R^d
                        \oplus\operatorname{Sym}_d(\mathbb R)
\]
with the standard inner products and trace inner product on the last space. Write \(\Phi(u)=(1,u,uu^{\mathsf T})\) and \(D_0=\operatorname{diag}(c_0,c_1 I_d,c_2 I_{\operatorname{Sym}_d})\) as an operator on \(\mathcal H_d\). Then
\[
                   K(u,v)=\langle\Phi(u),D_0\Phi(v)\rangle .
\tag{11}
\]
The vectors \(\Phi(u)\) as \(u\) ranges over the ball span \(\mathcal H_d\): an annihilating vector would give a quadratic polynomial zero on an open ball, hence all coefficients zero. In particular select a finite set of ball points making a full-column-rank evaluation matrix \(F\) with these row features. Enlarge this set to a sequence of finite nested sets whose union is dense in the whole closed ball.

At each such finite point set, the CP hypothesis gives \(F D_0 F^{\mathsf T}=\sum_j v_jv_j^{\mathsf T}\) with \(v_j\ge0\). Every factor column \(v_j\) belongs to the range of the kernel matrix because its projection onto any null vector vanishes (sum-of-squares identity), hence lies in the range of \(F\). Since \(F\) has full column rank there is a unique \(z_j=(a_j,b_j,C_j)\) with \(v_j=Fz_j\). Applying a left inverse of \(F\) on the left and its transpose on the right gives
\[
                           \sum_j z_jz_j^{\mathsf T}=D_0
\tag{12}
\]
as operators on the coefficient space. Each \(z_j\) defines a quadratic nonnegative at every point of this finite set.

Conic Carathéodory in the real vector space of symmetric operators on \(\mathcal H_d\) permits preserving (12) with at most \(N=(\dim\mathcal H_d)(\dim\mathcal H_d+1)/2\) of these coefficient rays. Absorb the nonnegative weights by their square roots into the coefficients, preserving nonnegativity on the sampled finite set, and pad by zero coefficients to reach exactly \(N\). Each coefficient vector has norm at most \(\sqrt{\operatorname{Tr}D_0}\) by (12). Thus these arrays of \(N\) vectors lie in a fixed finite-dimensional compact set. Extract a convergent subsequence as the finite sets exhaust their dense union. Its coefficient vectors satisfy (12) by continuity, and each associated quadratic is nonnegative on every point of the dense union by nestedness, hence nonnegative on the closed ball by continuity. Equations (11)-(12) give (10).

The argument handles zero coefficients in (1) without changes. For example if \(c_2=0\), (12) forces every \(C_j=0\).

The block entries of (12) now provide exact coefficient covariance identities, with ordinary finite sums:
\[
 \begin{gathered}
 \sum_\ell a_\ell^2=c_0,\quad
 \sum_\ell b_\ell b_\ell^{\mathsf T}=c_1 I_d,\quad
 \sum_\ell C_\ell\otimes C_\ell=c_2 I_{\operatorname{Sym}_d},\\
 \sum_\ell a_\ell b_\ell=0,\quad
 \sum_\ell a_\ell C_\ell=0,\quad
 \sum_\ell b_\ell\otimes C_\ell=0 .
 \end{gathered}
\tag{13}
\]
Here \(C\otimes C\) denotes the rank-one operator \(X\mapsto\langle C,X\rangle C\) on the real symmetric matrix space. In particular,
\[
 \begin{split}
 \sum_\ell\|b_\ell\|^2&=c_1 d,\\
 \sum_\ell(\operatorname{Tr}C_\ell)^2&=c_2 d,\\
 \sum_\ell\operatorname{Tr}(C_\ell^2)&=c_2 d(d+1)/2,\qquad
 \sum_\ell a_\ell\operatorname{Tr}C_\ell=0 .
 \end{split}
\tag{14}
\]
The second identity follows by testing the last covariance at the identity matrix of squared Frobenius norm \(d\); the third is its trace as an operator on the \(d(d+1)/2\)-dimensional symmetric space. No stochastic or asymptotic feature-limit assumption enters these identities.

## 4. Exact one-constraint positivity certificate

We will apply the standard trust-region or S-lemma certificate to each quadratic in (10). For completeness the required version has a short constructive proof.

**Lemma.** If \(a+b\cdot u+u^{\mathsf T}Cu\ge0\) for every \(\|u\|^2\le R\), \(C=C^{\mathsf T}\), \(R>0\), there exists a real \(s\ge0\) such that
\[
            D=C+sI\succeq0,\quad t=a-Rs\ge0,\quad
            \begin{pmatrix}D&b/2\\ b^{\mathsf T}/2&t\end{pmatrix}\succeq0.
\tag{15}
\]
Consequently \(tD\succeq bb^{\mathsf T}/4\).

Proof. Put \(s_0=\max(0,-\lambda_{\min}(C))\). For \(s>s_0\), \(C+sI\) is positive definite and \(u(s)=-(C+sI)^{-1}b/2\) has norm nonincreasing in \(s\) and tending to zero. This follows by diagonalizing \(C\). If its limiting norm as \(s\downarrow s_0\) is strictly larger than \(\sqrt R\), continuity gives \(s>s_0\) with \(\|u(s)\|=\sqrt R\). Put \(u_*=u(s)\). If the limiting norm is finite and at most \(\sqrt R\), \(b\) is perpendicular to the kernel of \(C+s_0I\), and the limiting vector \(u_0=-(C+s_0I)^\dagger b/2\) lies in the range of that PSD matrix. Take \(s=s_0\). For \(s_0=0\), put \(u_*=u_0\). For \(s_0>0\), the kernel of \(C+s_0I\) is nonzero and perpendicular to \(u_0\), so one may add a kernel vector to obtain \(u_*\) with norm exactly \(\sqrt R\). This includes the case \(b=0\). In all alternatives,
\[
       D=C+sI\succeq0,\quad Du_*=-b/2,\quad
       \|u_*\|^2\le R,\quad s(\|u_*\|^2-R)=0 .
\]
Completing the square gives for arbitrary \(u\)
\[
 a+b\cdot u+u^{\mathsf T}Cu
       =(u-u_*)^{\mathsf T}D(u-u_*)+
                    a-u_*^{\mathsf T}Du_*-s\|u\|^2.
\]
At \(u_*\), the assumed nonnegativity gives \(a-Rs-u_*^{\mathsf T}Du_*\ge0\). This is equivalent to \(t\ge b^{\mathsf T}D^\dagger b/4\), since \(b\) is in the range of \(D\). Hence the block in (15) is PSD by the generalized Schur complement, or by completing its square with \(D\). If \(t>0\), use the ordinary Schur complement in the scalar block to get \(tD\succeq bb^{\mathsf T}/4\); if \(t=0\), PSD forces \(b=0\), yielding the same statement. \(\square\)

This is the familiar lossless one-constraint S-lemma; the proof is given to make the precise signed ball condition explicit. It is applied to each of finitely many deterministic coefficient triples, so no measurable selection of multipliers is required.

Apply (15) to each \(q_\ell\) in (10) and write \(s_\ell,t_\ell,D_\ell\) as there. Since \(a_\ell\ge0\) by evaluating \(q_\ell(0)\), one has
\[
            a_\ell=t_\ell+Rs_\ell,\qquad t_\ell,s_\ell\ge0.
\tag{16}
\]
Set
\[
 S=\sum_\ell s_\ell^2,\quad T=\sum_\ell t_\ell^2,\quad
 B=\sum_\ell s_\ell t_\ell,\quad
 H=\frac1d\sum_\ell s_\ell\operatorname{Tr}C_\ell,\quad X=S+2H.
\tag{17}
\]
All depend on the particular finite-rank realization, but the bounds derived from them will not. By (13) and (16),
\[
           c_0=T+2RB+R^2 S,\qquad
           S\le c_0/R^2,\quad T\le c_0.
\tag{18}
\]
Using the last identity in (14),
\[
           \sum_\ell t_\ell\operatorname{Tr}C_\ell
                  =-R\sum_\ell s_\ell\operatorname{Tr}C_\ell
                  =-Rd H .
\tag{19}
\]

## 5. Sharp trace inequalities and necessity

Suppose first \(d\ge2\) and \(c_2>0\). Since every \(D_\ell\succeq0\), its nonnegative eigenvalues satisfy
\((\operatorname{Tr}D_\ell)^2\ge \operatorname{Tr}(D_\ell^2)\). Sum over \(\ell\) and expand \(D_\ell=C_\ell+s_\ell I\). Using (14) and (17) gives exactly
\[
 \begin{split}
 \sum_\ell[(\operatorname{Tr}D_\ell)^2-\operatorname{Tr}(D_\ell^2)]
  &=c_2 d-c_2 d(d+1)/2\\
  &\quad +2(d-1)\sum_\ell s_\ell\operatorname{Tr}C_\ell
                             +d(d-1) S\\
  &=d(d-1)(X-c_2/2)\ge0 .
 \end{split}
\]
Thus
\[
                                  X\ge c_2/2.
\tag{20}
\]

The other block inequality in (15) gives \(t_\ell\operatorname{Tr}D_\ell\ge\|b_\ell\|^2/4\). Sum and use (14), (17), (19):
\[
             d(B-RH)=\sum_\ell t_\ell\operatorname{Tr}D_\ell
                            \ge c_1d/4 .
\]
Therefore
\[
                                 B-RH\ge c_1/4 .
\tag{21}
\]
The exact identity (18) can now be regrouped as
\[
                 c_0=T+R^2X+2R(B-RH).
\tag{22}
\]
Combining (20)-(22) yields
\[
             c_0\ge T+\frac{R^2c_2}{2}+\frac{Rc_1}{2},
             \qquad X\le c_0/R^2 .
\tag{23}
\]
The upper bound on \(X\) uses \(T\ge0\) and \(B-RH\ge c_1/4\ge0\). These sharp algebraic cancellations hold in every \(d\ge2\), not only asymptotically.

We obtain the remaining \(c_1^2\) term using the Frobenius version of (15). For PSD matrices \(U\succeq V\succeq0\) one has \(\|U\|_F^2-\|V\|_F^2=\operatorname{Tr}[(U-V)(U+V)]\ge0\), since the trace product of two PSD matrices is nonnegative. Hence
\[
                    t_\ell \|D_\ell\|_F\ge\|b_\ell\|^2/4.
\]
Summing and using Cauchy–Schwarz and (14) gives
\[
                (c_1 d/4)^2
                 \le T\sum_\ell\|D_\ell\|_F^2 .
\tag{24}
\]
The exact isotropic expansion is
\[
 \begin{split}
 \sum_\ell\|D_\ell\|_F^2
  &=\sum_\ell\operatorname{Tr}(C_\ell^2)
     +2\sum_\ell s_\ell\operatorname{Tr}C_\ell+dS\\
  &=c_2 d(d+1)/2+dX .
 \end{split}
\tag{25}
\]
Apply \(X\le c_0/R^2\) from (23), then rearrange (24):
\[
                    T\ge\frac{c_1^2}
                             {8c_2+(8c_2+16c_0/R^2)/d}.
\tag{26}
\]
All denominators here are positive since \(c_2>0\). Combining (23) and (26) proves (5).

If the CP property holds for all ranks \(d\), let \(d\to\infty\) in (5). Coefficients and \(R\) are fixed, while (5) has eliminated the feature and multiplier choices entirely. We obtain (3) exactly, without needing a subsequential limit of coefficient arrays or any dimension-dependent normalization in this last step. Conversely (3) was already proved sufficient by (7)-(9). This establishes the nonconstant quadratic branch of Theorem 1.

If \(c_1=0,c_2>0\), (23) alone gives \(c_0\ge R^2c_2/2\) in every \(d\ge2\), with sufficiency again (7)-(9). This proves Theorem 2(b), including its exact rank-two assertion.

For the affine case \(c_2=0\), all \(C_\ell=0\) by (13). Nonnegativity of \(a_\ell+b_\ell\cdot u\) on the ball is equivalent to \(a_\ell\ge\sqrt R\|b_\ell\|\). Summing squares gives \(c_0=\sum_\ell a_\ell^2\ge R \sum_\ell\|b_\ell\|^2=Rd c_1\). This proves the necessary side of (4); all-rank validity forces \(c_1=0\). Together with Section 2, Theorems 1 and 2 are proved.

In particular the proof is also a finite-dimensional counterexample argument if (3) fails. If \(c_2>0\), choose \(d\) sufficiently large that (5) fails (if its first two terms alone already exceed \(c_0\), any \(d\ge2\) works). The assumption that every finite Gram sample in this ball were CP would yield the finite nonnegative feature family (10) and thus (5), a contradiction. If \(c_2=0,c_1>0\), choose \(d>c_0/(Rc_1)\). We do not quantify the required number of sample points beyond this compactness proof, and do not claim that all sufficiently large finite samples are counterexamples.

## 6. Bounded DN inputs: necessary constant and exact affine obstruction

Suppose \(f\) sends every \(\mathcal D_n(R)\) to CP. Nonnegative coefficients follow from the rank-one positive-entry test in Section 3. Put \(h=R/2>0\). For arbitrary signed PSD \(B\in\mathcal S_n(h)\), the shifted matrix
\[
                         A=h\mathbf1\mathbf1^{\mathsf T}+B
\]
has nonnegative entries (each \(B_{ij}\ge-h\)), is PSD, and has diagonal at most \(2h=R\). Thus \(A\in\mathcal D_n(R)\). The quadratic \(g(x)=f(h+x)\) must send every \(\mathcal S_n(h)\) to CP. Its coefficients are
\[
         g_0=c_0+h c_1+h^2 c_2,\qquad
         g_1=c_1+2h c_2,\qquad g_2=c_2.
\]
If \(c_2=0\), Theorem 1 forces \(g_1=c_1=0\), so the only affine universal DN-to-CP maps are nonnegative constants, even on the bounded domain.

If \(c_2>0\), apply Theorem 1 with radius bound \(h\):
\[
 c_0+h c_1+h^2 c_2
        \ \ge\ \frac{h^2c_2}{2}+\frac{h(c_1+2h c_2)}2
                      +\frac{(c_1+2h c_2)^2}{8c_2}
        =2h^2c_2+h c_1+\frac{c_1^2}{8c_2}.
\]
Cancel common terms to get \(c_0\ge h^2c_2+c_1^2/(8c_2)\), exactly (6). The same proof works for the open diagonal bound \(R\) by continuity (or by letting \(h\uparrow R/2\)).

This reduction is strictly one-way. The signed-ball test comes from the specially shifted subset of DN matrices, and does not provide a sufficiency result for (6). We leave the exact DN quadratic threshold between (6) and (3) open here. No assertion is made about higher-degree polynomials or arbitrary positive-constant functions.

## 7. References and exact prior scope

* I. J. Schoenberg, *Positive definite functions on spheres*, Duke Math. J. 9 (1942), 96–108, and subsequent arbitrary-size entrywise positivity preservers; background distinction of PSD versus real CP. 
* D. Guillot, A. Khare and B. Rajaratnam, *Preserving positivity for rank-constrained matrices*, Trans. Amer. Math. Soc. 369 (2017), 6105–6145, [DOI 10.1090/tran/6826](https://doi.org/10.1090/tran/6826), arXiv:1406.0042. Existing positivity-preserver classification; in the present polynomial setting the necessary coefficient sign argument was given directly.
* A. Berman and N. Shaked-Monderer, *Completely Positive Matrices*, World Scientific, 2003. Real CP cone and its closure are classical.
* E. DeCorte, F. M. de Oliveira Filho and F. Vallentin, *Complete positivity and distance-avoiding sets*, Math. Programming, [DOI 10.1007/s10107-020-01562-6](https://doi.org/10.1007/s10107-020-01562-6). General CP kernel framework credited. Our specialized finite feature extraction in Section 3 is a direct compactness argument, and does not assert priority for that general connection.
* The one-constraint S-lemma/trust-region optimality condition in Section 4 is classical; its spectral proof is included for completeness. Gaussian Wick covariance and conic Carathéodory are also standard.

The candidate new result is the sharp coefficient condition (3) for **quadratic** entrywise maps from all signed PSD bounded-diagonal matrices to the real CP cone; finite-rank refinements (4)-(5) and the DN necessary/affine statements are explicit deductions. This is a distinct preserver problem from the classical PSD positivity characterization, from linear transformations on whole matrix cones, and from complete positivity of quantum maps. It does not claim a complete characterization of all analytic CP-valued entrywise preservers, a full nonnegative-input positive-constant quadratic classification, or a named source conjecture without its primary text. The separate rank-three zero-preserver theorem is antecedent context and not needed for the proofs. Fresh direct current searches for signed PSD-to-CP quadratic preservers, copositive isotropic/trust-region and Gaussian feature coefficient bounds, and rank-based CP-valued scalar preservers found only classical positivity-preserver, generic CP factorization, and quantum-map complete positivity literature distinct from this result. Fresh WRS 14,045 and AIRR 5,387 broad normalized title and abstract aliases likewise found no exact result. Root, prior and comb independently reconstructed the complete proof, including the compact finite feature extraction, singular trust-region case, finite-dimensional covariance cancellations and exact limiting inequality (cold HARD on January 2, 2027). The precise scoped result is independently audited but not externally peer reviewed.
