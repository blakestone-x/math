# The exact trace-deficit inequality for PSD permanents

Blake Stone — January 1, 2027

## 1. The sharp result

For a complex Hermitian contraction \(0\preceq A\preceq I_n\), define its trace deficit to be \(\operatorname{tr}(I_n-A)\). Ebrahimnejad, Nagda and Oveis Gharan [1, §1.4] asked for a linear exponential decay in this deficit. Kripner, Rozhoň, Šámal, Šindelář and Zámečník [2, Theorem 1.3] established such a decay with constant \(1/68\), using Gaussian density estimates. Their Example 6.2 gives a sharpness obstruction: the rank-one two-by-two projection with all entries \(1/2\) has permanent \(1/2\) and trace deficit one, so no universal constant can exceed \(\log 2\). The numerical linear algebra catalogue [3, MI-54, checked December 30, 2026] asks whether the optimal constant is exactly \(\log 2\). We prove that it is, and classify all equality cases.

**Theorem.** For every \(n\ge1\) and every complex Hermitian \(0\preceq A\preceq I_n\),
\[
 \boxed{\operatorname{per}(A)\le 2^{-\operatorname{tr}(I_n-A)}.} \qquad \text{(1)}
\]
Equality holds if and only if, after a simultaneous permutation of rows and columns and conjugation by a diagonal unitary, \(A\) is the direct sum of scalar identity blocks and some number of copies of
\[
 \frac12\begin{pmatrix}1&1\\1&1\end{pmatrix}. \qquad \text{(2)}
\]
In particular the optimal dimension-independent exponent is \(\log 2\).

The proof has two complementary parts. If every diagonal deficit is at most \(1/2\), expand the permanent in deficits and use a Gaussian geometric Brascamp–Lieb inequality together with a sharp one-variable integral. If a coordinate has deficit greater than \(1/2\), eliminate it by a positive Schur complement, and bound its effect on the permanent by a scalar geometric-distribution maximum. This decreases the trace deficit by at most one while reducing the permanent by more than a factor two. The two parts fit exactly at deficit \(1/2\). Neither a projection hypothesis nor a dimension-dependent perturbative assumption is necessary.

No first positive linear-deficit estimate is claimed: the original question's positivity and the sharp-constant obstruction are explicitly credited to [2]. The new conclusions are the exact optimal exponent and the full equality classification.

## 2. Gaussian identities and a geometric Hölder inequality

We work with a standard complex Gaussian scalar \(\xi\) having density \(\pi^{-1}e^{-|z|^2}\) on \(\mathbb C\). Thus \(|\xi|^2\) is exponential of mean one, and
\[
 \mathbb E[\xi^j\overline{\xi}^{\,k}]
   =\mathbf1_{j=k}\,k!\qquad(j,k\ge0).
 \qquad \text{(3)}
\]
A standard complex Gaussian vector has independent such coordinates. For any positive Hermitian covariance \(C\), possibly singular, a centered circular complex Gaussian vector with covariance \(C\) is obtained as \(C^{1/2}z\). The complex Wick formula gives
\[
 \operatorname{per}(C)
 =\mathbb E\prod_{i}|(C^{1/2}z)_i|^2 .
 \qquad \text{(4)}
\]
This can also be proved by expanding each coordinate in the independent \(z_j\)'s and using (3): the matching of conjugated and unconjugated factors is exactly the permanent sum. In particular PSD permanents and all principal PSD permanents are nonnegative. We use the empty permanent equal to one.

Let \(D=I_n-A\), so \(0\preceq D\preceq I_n\). Expanding the permanent of \(I-D\) by choosing the row positions at which an entry of \(-D\) rather than of the identity is used gives
\[
 \operatorname{per}(I-D)
 =\sum_{S\subseteq[n]}(-1)^{|S|}\operatorname{per}(D[S]).
\]
Indeed all rows outside \(S\) are fixed by the permutation, and the remaining permutation preserves \(S\). Formula (4) on each principal covariance gives the exact complementary Gaussian identity
\[
 \operatorname{per}(I-D)
   =\mathbb E\prod_{i=1}^n(1-|g_i|^2),
 \qquad g=D^{1/2}z.                                         \qquad \text{(5)}
\]
No density change or nonsingularity is needed for (5). The integrand can have either sign, a fact which will be important for equality.

We record a standard geometric Gaussian Brascamp–Lieb inequality, with an elementary semigroup proof to keep our subsequent application explicit.

**Lemma 1 (Gaussian geometric Hölder).** Let \(L_i:\mathbb R^N\to\mathbb R^{d_i}\) be real linear coisometries, \(L_iL_i^{\mathsf T}=I_{d_i}\), and \(w_i>0\). Suppose \(\sum_iw_i L_i^{\mathsf T}L_i\preceq I_N\). For nonnegative measurable \(f_i\), with finite integrals against the respective standard Gaussian probability measures,
\[
 \int_{\mathbb R^N}\prod_i f_i(L_i x)^{w_i}\,d\gamma_N(x)
 \le \prod_i\left(\int_{\mathbb R^{d_i}}f_i\,d\gamma_{d_i}\right)^{w_i}. \qquad \text{(6)}
\]
The assertion also holds when each Gaussian has covariance \(\frac12 I\).

**Proof.** We first prove it for bounded smooth functions bounded away from zero, with bounded derivatives. Let \(P_t\) be the Ornstein–Uhlenbeck semigroup with invariant standard Gaussian probability measure, and generator \(\mathcal L=\Delta-x\cdot\nabla\). Write \(u_i(t,y)=P_t f_i(y)\), and \(F(t,x)=\prod_i u_i(t,L_i x)^{w_i}\). The coisometry property ensures \(u_i(t,L_i x)\) solves the corresponding equation in \(\mathbb R^N\); this follows immediately from the usual Gaussian convolution formula for \(P_t\). Using the logarithmic chain rule,
\[
 (\partial_t-\mathcal L)F
 =F\left[\sum_i w_i \|\nabla\log u_i(t,L_i x)\|^2
        -\left\|\sum_i w_i L_i^{\mathsf T}
                        \nabla\log u_i(t,L_i x)\right\|^2\right].
\]
The bracket is nonnegative: the linear map \(T:x\mapsto(\sqrt{w_i}L_i x)_i\) is a contraction by the frame hypothesis, hence so is its adjoint. Inserting the vectors \((\sqrt{w_i}\nabla\log u_i)_i\) gives the required squared-norm inequality. Gaussian integration of \(\mathcal L F\) is zero, so \(t\mapsto\int F\,d\gamma_N\) is nondecreasing. As \(t\to\infty\), the convolution formula yields \(u_i(t,y)\to\int f_i\,d\gamma_{d_i}\) pointwise and bounded convergence applies. Comparing with \(t=0\) proves (6).

For bounded nonnegative continuous functions, apply the preceding argument to \(P_\eta f_i+\delta\), which are smooth and bounded with positive lower bound; then let \(\eta\downarrow0\) and \(\delta\downarrow0\), using the bounded convolution formula. For general bounded measurable functions, approximate each by bounded continuous functions in Gaussian \(L^1\), pass along a common subsequence with almost-everywhere convergence, and note that \(L_i\) maps Gaussian measure to the corresponding marginal Gaussian; bounded convergence finishes this step. Finally truncate unbounded nonnegative functions at height \(M\) and use monotone convergence on both sides. Scaling all variables by \(1/\sqrt2\) proves the last assertion. \(\square\)

The inequality (6) is the classical geometric Gaussian Brascamp–Lieb inequality; the above semigroup argument is included only for self-contained use and is not asserted as new.

## 3. The exact one-dimensional integral

For \(0<q\le1/2\) and a mean-one exponential random variable \(E\), set
\[
 I(q)=\mathbb E |1-qE|^{1/q}
      =\int_0^\infty e^{-x}|1-qx|^{1/q}\,dx.
\]

**Lemma 2.** For \(0<q\le1/2\), \(I(q)\le1/2\), with equality exactly at \(q=1/2\).

**Proof.** Put \(r=1/q\ge2\), and split the integral at \(x=r\):
\[
 J(r)=\int_0^r e^{-x}(1-x/r)^r\,dx,\qquad
 T(r)=\int_r^\infty e^{-x}(x/r-1)^r\,dx
       =e^{-r}\Gamma(r+1)/r^r.
 \qquad \text{(7)}
\]
Integration by parts in \(J\), using the derivative
\(\frac{d}{dx}(1-x/r)^r=-(1-x/r)^{r-1}\), gives
\[
 1-J(r)=\int_0^r e^{-x}(1-x/r)^{r-1}\,dx .
\]
Subtract \(J\) itself to get
\[
 1-2J(r)=\frac1r\int_0^r x e^{-x}(1-x/r)^{r-1}\,dx.
 \qquad \text{(8)}
\]
Consequently \(J(r)+T(r)\le1/2\) is equivalent, after substituting \(x=r(1-t)\) in (8), to
\[
 L(r):=\int_0^1(1-t)e^{rt}t^{r-1}\,dt
 \ \ge\ 
 R(r):=\frac{2\Gamma(r)}{r^r}.                               \qquad \text{(9)}
\]
At \(r=2\), direct integration gives \(L(2)=1/2=R(2)\): for the left side integrate \(t e^{2t}-t^2e^{2t}\), whose antiderivative can be taken as \(e^{2t}(-t^2/2+t-1/2)\); its values at one and zero differ by \(1/2\).

We show the ratio \(L/R\) strictly increases on \([2,\infty)\). Differentiation under the integral is justified locally uniformly by integrability of \(t^{r-1}|\log t|\) at zero. Its logarithmic derivative is
\[
 \frac{L'(r)}{L(r)}
     =\mathbb E_r[t+\log t],
\]
where \(\mathbb E_r\) is expectation under probability density proportional to \((1-t)t^{r-1}e^{rt}\) on \((0,1)\). The factor \(e^{rt}\) is increasing in \(t\), and \(\log t\) is increasing. Therefore this tilt cannot decrease the expectation of \(\log t\) compared with the untilted beta density proportional to \((1-t)t^{r-1}\). Explicitly the covariance of any two integrable increasing functions under one probability law is nonnegative by writing it as half the expectation of the product of their differences at two independent samples; this applies to the bounded tilt and the integrable logarithm. The beta normalization is \(1/(r(r+1))\); its logarithmic derivative is \(-1/r-1/(r+1)\), which equals its expectation of \(\log t\) when differentiated under the integral. Since \(t\ge0\),
\[
 \frac{L'(r)}{L(r)}
 \ge -\frac1r-\frac1{r+1}\ge-\frac56 .
 \qquad \text{(10)}
\]
On the other hand,
\[
 \frac{R'(r)}{R(r)}
   =\psi(r)-\log r-1<-1 ,                                   \qquad \text{(11)}
\]
where \(\psi=\Gamma'/\Gamma\). The strict inequality follows by Jensen: if \(X\) has gamma distribution of shape \(r\) and unit scale, then \(\mathbb EX=r\), while strict concavity of log gives \(\psi(r)=\mathbb E\log X<\log r\). Hence (10),(11) show the logarithmic derivative of \(L/R\) is strictly positive. Equality at two and strict inequality for every \(r>2\) prove (9) and Lemma 2. \(\square\)

The estimate is exactly tight for the absolute-value integral at \(q=1/2\), not just in an asymptotic limit. For comparison its limit as \(q\downarrow0\) is also \(1/2\), but the bound is strict at every intermediate \(q\). We will need that strictness for classifying equality. The zero-coefficient case in the next section does not use an integral with \(q=0\).

## 4. The low-diagonal-deficit theorem

Suppose first that all \(q_i=D_{ii}\le1/2\). If \(q_i=0\), positivity of \(D\) implies \(D^{1/2}e_i=0\), and coordinate \(g_i\) in (5) vanishes identically. Omit these coordinates in products and indices below. For every positive \(q_i\), write
\[
 v_i=D^{1/2}e_i/\sqrt{q_i},\qquad
 |g_i|^2=q_i\,|v_i^* z|^2 .
\]
Then each \(v_i\) is a unit complex vector, and
\[
 \sum_{i:q_i>0}q_i v_iv_i^*=D\preceq I_n.                    \qquad \text{(12)}
\]
In real coordinates the complex linear functional \(z\mapsto v_i^* z\) is a real coisometry from \(\mathbb R^{2n}\) to \(\mathbb R^2\), and its adjoint product is the real form of the Hermitian rank-one projection \(v_iv_i^*\). Thus the frame inequality in Lemma 1 is exactly (12) with weights \(q_i\). Standard complex Gaussian measure on \(\mathbb C^n\) is real Gaussian measure with covariance \(\frac12 I_{2n}\), covered by that lemma.

Use (5), take the absolute value of its integrand, and apply (6) with functions
\[
 f_i(\zeta)=|1-q_i|\zeta|^2|^{1/q_i},
\]
which are nonnegative continuous with finite Gaussian integrals \(I(q_i)\) by (7). We obtain
\[
 \begin{split}
 \operatorname{per}(A)
   &\le\mathbb E\prod_{i:q_i>0}|1-q_i|v_i^*z|^2|\\
   &\le\prod_{i:q_i>0} I(q_i)^{q_i}
    \le\prod_{i:q_i>0}(1/2)^{q_i}
     =2^{-\operatorname{tr}D}.
 \end{split}                                                 \qquad \text{(13)}
\]
Absolute values in the first and second lines are of the entire scalar \(1-q_i|v_i^*z|^2\). This proves the theorem whenever all diagonal deficits are at most \(1/2\).

This argument is dual to applying Gaussian Hölder to the permanent directly. Applying it directly to covariance \(A\) and powers of \(|\zeta|^2\) generally gives a different, weaker scalar bound. The complementary expansion (5), and the absolute integral of its sign-changing factors in Lemma 2, are the decisive features here.

## 5. Removing a high-diagonal-deficit coordinate

Suppose \(q=D_{ii}>1/2\). Reorder it as the first coordinate, and block-decompose
\[
 D=\begin{pmatrix}q&b^*\\ b&D_0\end{pmatrix},\qquad
 A=\begin{pmatrix}p&-b^*\\-b&A_0\end{pmatrix},
 \qquad p=1-q,\quad A_0=I_{n-1}-D_0 .
 \qquad \text{(14)}
\]
If \(p=0\), the PSD matrix \(A\) has a zero row and column and hence zero permanent. The desired upper bound is strict, including \(n=1\). We may assume \(0<p<1/2\). Define the Schur complement
\[
 D'=D_0-bb^*/q,\qquad A'=I_{n-1}-D'.
\]
Since \(D\succeq0\) and \(q>0\), \(D'\succeq0\). Also \(D'\preceq D_0\preceq I\), so \(A'\) is a PSD contraction of one smaller dimension. Its trace-deficit loss on elimination is
\[
 \operatorname{tr}D-\operatorname{tr}D'
      =q+\|b\|^2/q\le1.                                     \qquad \text{(15)}
\]
The inequality follows from \(D^2\preceq D\): its first diagonal entry gives \(q^2+\|b\|^2\le q\). The loss is positive but may be nonintegral; the method does not assume a projection.

We prove the stronger permanent bound
\[
 \operatorname{per}(A)<\tfrac12\operatorname{per}(A')
       \quad\text{if }\operatorname{per}(A')>0,
 \qquad
 \operatorname{per}(A)=0\quad\text{if }\operatorname{per}(A')=0.
 \qquad \text{(16)}
\]
The Schur complement \(W_0=A_0-bb^*/p\) is PSD by \(A\succeq0\). Let \(w\) be a centered circular complex Gaussian vector with covariance \(W_0\), and independently let \(\xi\) be standard complex Gaussian. Put \(v=b/\sqrt{pq}\). Then
\[
 \begin{pmatrix}\sqrt p\,\xi\\w-\sqrt q\,v\xi\end{pmatrix}
  \quad\text{has covariance } A,\qquad
  w+v\xi\quad\text{has covariance } A'.
 \qquad \text{(17)}
\]
To verify it, the cross covariance of the first and lower coordinates is \(-\sqrt{pq}\,v=-b\); the lower covariance in the first expression is \(W_0+qvv^*=A_0\). The second covariance is \(W_0+vv^*=A_0+bb^*/q=A'\), using \(p+q=1\). Both constructions are valid also when \(W_0\) is singular.

For each \(w\) expand the scalar polynomial
\[
 \prod_{j=1}^{n-1}(w_j+v_j z)
       =\sum_{k=0}^{n-1}c_k(w) z^k,\qquad d_k=\mathbb E|c_k(w)|^2\ge0 .
\]
All these expectations are finite Gaussian moments. Formula (3) and independence give, by (4),(17),
\[
 \operatorname{per}(A')=\sum_{k=0}^{n-1} k!d_k,\qquad
 \operatorname{per}(A)=p\sum_{k=0}^{n-1} (k+1)! q^k d_k .
 \qquad \text{(18)}
\]
The sign from \(-\sqrt q\) disappears after orthogonality of different powers, and the extra factor \(|\xi|^2\) in the first coordinate replaces \(k!\) by \((k+1)!\). This positive-coefficient comparison is the key elimination identity.

For \(1/2<q<1\), the multiplier \((1-q)(k+1)q^k\) is strictly less than \(1/2\) for each integer \(k\ge0\). For \(k=0\) this is \(1-q<1/2\). For \(k\ge1\) its maximum on \(0\le q\le1\) occurs at \(q=k/(k+1)\), and the maximum value is
\[
  \left(\frac{k}{k+1}\right)^k
      =(1+1/k)^{-k}\le1/2.
\]
The last inequality follows from the binomial expansion \((1+1/k)^k\ge2\), with equality only at \(k=1\); for \(k=1\) the maximizing \(q=1/2\) is excluded. This proves the claimed strictness for all admitted \(q\). Equation (18) now gives (16). For \(n=1\) the polynomial is the empty product equal to one, so the same formula and strict conclusion apply.

By (15), \(1/2\le 2^{-\left(\operatorname{tr}D-\operatorname{tr}D'\right)}\). Induct on \(n\), using the empty-matrix convention as base. Whenever a diagonal deficit exceeds \(1/2\), apply (16) and the inductive theorem to \(A'\), giving
\[
 \operatorname{per}(A)
 \le \tfrac12\,2^{-\operatorname{tr}D'}
 \le2^{-\operatorname{tr}D}.
\]
The bound is strict in this branch, either because its permanent is zero or by (16). If no such coordinate exists, §4 proves the inequality directly. This completes (1) for all finite PSD contractions. Notice that the trace lost per high-diagonal elimination is at most one, regardless of the offdiagonal couplings. The proof thus does not require a block decomposition of the original matrix or its spectral deficit.

## 6. Equality and the optimal constant

The argument in §5 proves strict inequality as soon as any original \(q_i>1/2\). If all \(q_i\le1/2\), (13) and the strict part of Lemma 2 show that equality requires every diagonal deficit \(q_i\) to be either zero or \(1/2\); any positive \(q_i<1/2\) forces strict inequality. If all are zero then \(D=0\) by positivity, and \(A=I\) clearly attains equality.

Consider the positive coordinates, now all having \(q_i=1/2\), with normalized vectors \(v_i\) as in §4. Equality in (13) also requires equality in its first, absolute-value step. The real continuous random variable
\[
 Z(z)=\prod_{i:q_i=1/2}(1-|v_i^*z|^2/2)
\]
must therefore be nonnegative almost surely under standard complex Gaussian \(z\): its negative part has expectation zero because equality says \(\mathbb E Z=\mathbb E|Z|\). This implication does not rely on characterizing equality in Brascamp–Lieb.

Group the unit vectors \(v_i\) by proportionality over complex scalars of modulus one. Each group corresponds to the same factor \(1-|v^*z|^2/2\). We claim every group size is even. Suppose a group represented by \(v\) had odd size. On the affine complex hyperplane \(v^*z=\sqrt2\), any different group's threshold equation \(|w^*z|^2=2\) is not identically satisfied: \(w\) not proportional to \(v\) means the affine functional \(w^*z\) varies on this hyperplane, so its squared modulus is a nonconstant real polynomial. The zero sets of finitely many such nonzero real polynomials on an affine real space have empty interior; one can choose a point on the hyperplane avoiding all other group thresholds. If there are no other groups there is nothing to avoid. Vary \(z\) a small real amount in the \(v\) direction at that point. The factor of this chosen group changes sign, while all other factors retain nonzero fixed signs in a sufficiently small neighborhood. With an odd group size the entire product changes sign. Thus there is a nonempty open subset of \(\mathbb C^n\) where it is negative. Standard Gaussian measure has positive density everywhere, contradicting the necessary almost-sure nonnegativity. Hence every group is even.

By (12) with \(q_i=1/2\), a proportionality group can have at most two members: evaluating the frame inequality on its unit representative \(v\) gives at most one, while each member contributes \(1/2\). Therefore every group contains exactly two vectors. Their contribution already saturates the frame inequality on their common line, so all remaining groups must be orthogonal to that line, again by evaluating (12) on \(v\) and using nonnegativity of the summands. Consequently the distinct group lines are mutually orthogonal.

The \(D_{ij}\)'s are precisely the inner products of \(D^{1/2}e_i=\sqrt{q_i}v_i\). Coordinates of deficit zero have zero row and column. Each two-element group of proportional unit vectors gives a two-by-two diagonal-\(1/2\) block with offdiagonal of magnitude \(1/2\); blocks from different groups are orthogonal and have zero cross entries. Up to permutation and diagonal unitary conjugation, \(D\) is thus a direct sum of zero scalar blocks and rank-one balanced two-by-two projections. The complementary \(A=I-D\) has identity scalar blocks and the complementary rank-one balanced two-by-two projections. The sign and phase of each offdiagonal can be changed by a diagonal unitary conjugation, so these are exactly (2).

Conversely permutation or diagonal unitary conjugation preserves the permanent: the phase factors cancel in every permutation product. A direct sum's permanent is the product of the block permanents. Each block (2) contributes \(1/2\) and trace deficit one, and each identity scalar contributes one and deficit zero. Thus all listed matrices attain equality in (1), proving the classification.

Finally the nontrivial equality block (2), already exhibited in [2, Example 6.2], forces any dimension-independent \(c\) in \(\operatorname{per}(A)\le e^{-c\operatorname{tr}(I-A)}\) to satisfy \(c\le\log 2\). Equation (1) attains it, so the optimal exponent is exactly \(\log2\). This resolves the literal sharpened question MI-54.

## 7. The original normalized-linear-base question has its own exact constant

The exponential coefficient and the coefficient of a linear base are different optimization problems. We determine the latter as well, precisely as formulated in [1, §1.4] and [2, Conjectural target 1.2].

**Corollary.** For every \(0\le\varepsilon\le1\) and \(0\preceq A\preceq I_n\) with \(\operatorname{tr}A\le(1-\varepsilon)n\),
\[
 \boxed{\ \operatorname{per}(A)\le
       (1-(2-\sqrt2)\varepsilon)^n.\ }                     \qquad \text{(19)}
\]
The coefficient \(2-\sqrt2\) is optimal. Equality holds precisely at \(\varepsilon=0,A=I_n\), or at \(\varepsilon=1/2\) when \(n\) is even and \(A\), up to the conjugations of the theorem, is composed entirely of the two-by-two blocks (2), with no identity scalar blocks.

For \(0\le\varepsilon\le1/2\), the theorem gives \(\operatorname{per}(A)^{1/n}\le 2^{-\varepsilon}\). The graph of the strictly convex exponential lies below the chord joining its values \(1\) at zero and \(1/\sqrt2\) at \(1/2\). That chord is exactly \(1-(2-\sqrt2)\varepsilon\). This proves (19) in the first half-range and is strict in its open interior.

For \(1/2\le\varepsilon\le1\), use a direct, rather than complementary, Gaussian Brascamp–Lieb estimate. Put \(p_i=A_{ii}\); if one \(p_i=0\) then the PSD row and column vanish, so the permanent is zero and (19) is strict. Otherwise normalized row vectors \(a_i=A^{1/2}e_i/\sqrt{p_i}\) satisfy \(\sum_i p_i a_i a_i^*=A\preceq I_n\). As in §4, apply Lemma 1, now to (4) directly with functions \(|\zeta|^{2/p_i}\). Since the squared modulus of a standard complex Gaussian is mean-one exponential, this gives
\[
 \operatorname{per}(A)
 \le\prod_i p_i\,\Gamma(1+1/p_i)^{p_i}.
 \qquad \text{(20)}
\]
Define \(f(p)=p\,\Gamma(1+1/p)^p\) on \(0<p\le1\). Its logarithmic second derivative, writing \(x=1/p\), is
\[
 (\log f)''(p)=x^2\big[x\psi'(x+1)-1\big]<0.
 \qquad \text{(21)}
\]
Here \(\psi'\) is the classical trigamma function, with convergent series
\(\psi'(x+1)=\sum_{k\ge1}(x+k)^{-2}\). This identity follows, for example, by differentiating the Euler product for the gamma function twice; the derivative series converges locally uniformly for \(x>0\). The strict upper bound \(\psi'(x+1)<1/x\) also follows by comparison with \(\int_0^\infty(x+t)^{-2}dt\). Consequently (21) proves logarithmic concavity, and Jensen applied in (20) gives
\[
 \operatorname{per}(A)^{1/n}\le f(\bar p),\qquad
    \bar p=\frac1n\sum_i p_i .
 \qquad \text{(22)}
\]

For \(0<p\le1/2\) we prove the following precise scalar bound:
\[
 f(p)\le l(p):=\sqrt2-1+(2-\sqrt2)p ,
 \qquad \text{(23)}
\]
strictly unless \(p=1/2\). Put \(H(p)=\log l(p)-\log f(p)\). At \(p=1/2\), \(f(p)=\sqrt2/2=l(p)\) and \(H(p)=0\). We will prove \(H''\ge0\) on \((0,1/2]\) and \(H'(1/2)<0\).

A convenient stronger trigamma estimate comes from convexity of \(t\mapsto(x+t)^{-2}\): its integral over \([k-1/2,k+1/2]\) is at least its midpoint value, so
\[
 \psi'(x+1)\le\int_{1/2}^\infty (x+t)^{-2}\,dt=\frac1{x+1/2}.
\]
Combine this with (21), expressing \(l(p)=(\sqrt2-1)(1+\sqrt2 p)\). For \(x=1/p\ge2\),
\[
 -(\log f)''(p)\ge\frac{x^2}{2x+1}
                 \ge\frac{2x^2}{(x+\sqrt2)^2}
                 =\left(\frac{l'(p)}{l(p)}\right)^2 .
 \qquad \text{(24)}
\]
The middle inequality is exactly \((x+\sqrt2)^2\ge4x+2\), which holds for \(x\ge2\) because it reduces to \(x(x+2\sqrt2-4)\ge0\). Since \(l\) is positive affine, (24) gives \(H''\ge0\).

For the derivative at \(1/2\), the gamma identities \(\Gamma(3)=2\), \(\psi(3)=3/2-\gamma_{\rm E}\) give
\[
 (\log f)'(1/2)=\log2-1+2\gamma_{\rm E},\qquad
 (\log l)'(1/2)=2\sqrt2-2 ,
\]
where \(\gamma_{\rm E}\) is Euler's constant. The first quantity strictly exceeds the second. Here are explicit rigorous elementary constants sufficient for that comparison. The series for the inverse hyperbolic tangent gives \(\log2>2(1/3+1/81)>69/100\). The harmonic sum integral comparison gives \(\gamma_{\rm E}>H_{10}^{\rm harm}-\log10-1/20>23/40=0.575\), where \(H_{10}^{\rm harm}=7381/2520\). For the first inequality, write
\[
 H_n^{\rm harm}-\log n-\gamma_{\rm E}
   =\sum_{k=n}^\infty\left(\log(1+1/k)-\frac1{k+1}\right)
   <\sum_{k=n}^\infty\frac1{2k(k+1)}=\frac1{2n}.
\]
The summand inequality follows by integrating the strictly convex function \(1/t-1/(k+1)\) on \([k,k+1]\) below its chord. For the second inequality use \(\log10<2303/1000\), verified directly by \(\sum_{u=0}^{12}(2303/1000)^u/u!>10\) (finite rational arithmetic). Thus the first derivative above is \(>0.69-1+1.15=0.84\), while the second is \(<0.83\), using \(\sqrt2<1.415\) by squaring. This proves \(H'(1/2)<0\). Convexity now gives \(H'(p)\le H'(1/2)<0\) for \(0<p\le1/2\). Thus \(H(p)\ge H(1/2)=0\), strictly for smaller \(p\), proving (23).

When \(\varepsilon\ge1/2\) we have \(\bar p\le1-\varepsilon\le1/2\) and, if all \(p_i>0\), equations (22),(23) give
\[
 \operatorname{per}(A)^{1/n}
 \le l(\bar p)\le l(1-\varepsilon)=1-(2-\sqrt2)\varepsilon .
\]
This proves the second half-range of (19), and is strict if \(\varepsilon>1/2\). The case \(\bar p=0\) necessarily has \(A=0\) and was already covered by a zero diagonal coordinate.

For sharpness, use any one block (2) at \(\varepsilon=1/2\). Its permanent \(1/2\) forces \(1-c/2\ge1/\sqrt2\), i.e. \(c\le2-\sqrt2\). Equality at \(\varepsilon=0\) follows from the exponential theorem only for trace deficit zero, i.e. \(A=I\). At \(\varepsilon=1/2\) the exponential and linear bounds coincide, and equality requires actual trace deficit \(n/2\). The equality classification in §6 then permits only a direct sum of those pair blocks, since each contributes deficit one and dimension two while a scalar identity contributes no deficit. Conversely these matrices attain (19). This completes the exact normalized-base result as well as the exponential one.

## References and scope

[1] F. Ebrahimnejad, A. Nagda and S. Oveis Gharan, *On approximability of the permanent of PSD matrices*, STOC 2025, pp.625–630, arXiv:2404.10959v1, https://arxiv.org/abs/2404.10959. The original linear trace-deficit question is in §1.4.

[2] M. Kripner, V. Rozhoň, R. Šámal, M. Šindelář and A. Zámečník, *Linear Trace-Deficit Decay for Permanents of Positive Semidefinite Contractions*, Hexagon 2610.00270v1, October 2026, https://hexagonmath.org/pdf/2610.00270v1. Direct Theorem 1.3 (constant \(1/68\)), Corollary 1.4, Example 6.2 (sharpness obstruction \(\log2\)) and §6 remarks. We credit the earlier resolution of positivity and the example.

[3] A. Townsend, *Open Problems in Numerical Linear Algebra*, MI-54, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-54/README.md. Directly consulted January 1, 2027. The exact sharpening asks for the largest \(c\) and specifically whether it is \(\log2\); the last status check is December 30, 2026.

The complex Wick identity and geometric Brascamp–Lieb inequality are classical; the latter is proved in a self-contained Gaussian-semigroup form in §2. The exact scalar estimate (9), the PSD Schur-complement elimination (18) and their combination are the mechanism of the sharp theorem. The equality argument does not require any new classification of extremizers for geometric Brascamp–Lieb. The result concerns PSD contractions only, not arbitrary matrices or general permanental dominance. The separate sharp normalized-linear-base coefficient and its equality cases are explicitly determined in §7. Direct primary searches checked [1] actual §1.4 and Lemma 1.3, [2] Theorem 1.3 and Example 6.2, and Anari–Ebrahimnejad's 2026 approximation work (arXiv:2605.21946), with no matching exact coefficient theorem. Current targeted searches through January 1, 2027 for permanent trace deficit, the logarithmic and normalized-base coefficients and Gaussian Brascamp–Lieb bounds found the cited October result and adjacent approximation papers only. Fresh raw WRS (14,045) and AIRR (5,212) title/abstract/author scans and the user's complete untruncated repository tree at f98e37e8 contained no exact result. Two independent cold mathematical reconstructions verified the full Gaussian frame inequality, scalar integral comparison, conditional Schur elimination, sign-crossing equality and normalized-base scalar trigamma proof. No discrepancies found. Internal audits only; root review pending.
