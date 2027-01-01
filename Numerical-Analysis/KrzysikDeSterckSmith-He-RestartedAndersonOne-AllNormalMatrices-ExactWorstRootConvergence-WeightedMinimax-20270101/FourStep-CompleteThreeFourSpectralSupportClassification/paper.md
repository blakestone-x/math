# Complete three- and four-mode classification of the four-step restarted Anderson(1) nonlinear eigenproblem

Blake Stone — January 1, 2027

## Abstract

He (2025), immediately after Theorem 21 of *The worst-case root-convergence factor of GMRES(1)*, asks whether the four-step residual map of restarted Anderson(1) can have nonzero nonlinear eigenvectors supported on three or four distinct eigenspaces of a symmetric matrix, and what the resulting eigenvalues are. We answer both questions. For each specified triple or quadruple of distinct eligible eigenvalues, quadratic interpolation gives at most one possible nonzero nonlinear eigenvalue, and an elementary real-root and gap condition is necessary and sufficient. It also describes every associated spectral weight vector. Explicit positive definite strict-contraction examples exhibit three and four modes; examples with unequal consecutive least-squares coefficients show genuinely nonconstant Anderson parameters along a period-two direction cycle. Four-mode supports satisfy an exact rational spectral constraint, whereas three-mode supports occur on open spectral sets. All nonzero four-step eigenvalues, regardless of the support, fill exactly the interval already attained by the best two-mode support. The companion weighted-norm theorem gives the full dynamical worst-case root rate, without assuming convergence of residual directions.

## 1. Setting and statement

Let \(A=A^{\mathsf T}\) be real and nonsingular, \(M=I-A\). On nonzero vectors set
\[
  \alpha(v)=\frac{v^{\mathsf T}Av}{\|Av\|^2},\qquad
  F(v)=M(I-\alpha(v)A)v,\qquad F(0)=0.
\]
The value at zero is the exact-termination convention, not an additional nonzero eigenvector. The questioned nonlinear eigenproblem is
\[
                    F(F(v))=\lambda v,\quad v\ne0,\quad
                    \lambda\ne0.                          \tag{1}
\]
As in [H], Section 2.3, equations (28) and (40), \(F\) advances two restarted AA(1) residual iterations, hence (1) advances four. The original source's theorem bounds the spectral support by two through four distinct eigenspaces and explicitly leaves three and four open. We prove the exact full classification.

Let the support of \(v\) consist of the distinct \(t_i\in\sigma(A)\), \(i=1,\ldots,s\), with nonzero orthogonal projections \(v_i\). Write \(w_i=\|v_i\|^2>0\), and define
\[
       z_i=1/t_i,\qquad c_i=|t_i(1-t_i)|.
\]
A support at eigenvalue \(t=1\) is impossible in (1), since \(M\) kills it on the first step. All \(t_i\ne0\) because \(A\) is nonsingular. Thus the eligible eigenvalues are precisely \(t\notin\{0,1\}\). The parameters
\[
              a=\alpha(v),\qquad b=\alpha(F(v))
\]
are real (well-defined because nonzero \(\lambda\) implies \(F(v)\ne0\)). We say that real \(a,b\) lie in the same open reciprocal gap if both belong to one of the open intervals between consecutive distinct numbers in the increasing list of the \(z_i\).

**Theorem 1 (exact criterion and all weights).** No solution of (1) has negative \(\lambda\), and no nonzero eigenvector has fewer than two or more than four distinct supported eigenvalues. For a specified eligible support of size \(s=3\) or \(4\), form the unique polynomial \(r(t)\) of degree at most two interpolating
\[
                r(t_i)=\frac1{(1-t_i)^2}                    \tag{2}
\]
on any three supported eigenvalues. If \(s=4\), require (2) on the fourth as well. Require \(r(0)>0\), put
\[
 \lambda=\frac1{r(0)},\qquad q(t)=\frac{r(t)}{r(0)}
                           =1-S t+P t^2                   \tag{3}
\]
(allow \(P=0\)). Let \(a,b\) be the two roots, counting multiplicity, of \(x^2-Sx+P=0\). There is a solution with exactly this support **if and only if** these roots are real and lie in the same open reciprocal gap. Failing any of the interpolation, positivity, reality or gap conditions makes the support impossible. When the conditions hold, (3) is its unique possible nonlinear eigenvalue.

For either ordering of the two roots \(a,b\), all vectors with exactly that support and \(\alpha(v)=a\) are precisely those whose positive weights satisfy
\[
       \sum_i w_i t_i^2(z_i-a)=0.                          \tag{4}
\]
Within eigenspaces all directions and real signs of the components are arbitrary. Such positive weights always exist under the gap condition; for example choose any positive probability weights \(p_i\) on the reciprocal points with mean \(a\), and put \(w_i=p_i/t_i^2\), allowing arbitrary common scaling. For \(s\ge3\), this gives a nontrivial positive-dimensional family of normalized spectral weights. Conversely no other vectors with that support solve (1).

For a four-element eligible support there is also an explicit interpolation-free preliminary test:
\[
       \sum_{i=1}^4\frac1{1-t_i}=0,\qquad
       D:=\prod_i t_i-\prod_i(1-t_i)\ne0;                  \tag{5}
\]
both are necessary. If they hold, set
\[
 \lambda=-\frac{\prod_i(1-t_i)}{D},\qquad
 q(t)=\frac{\prod_i(t-t_i)-\prod_i(1-t_i)}
                    {D(1-t)^2}.                          \tag{6}
\]
The quotient is exactly quadratic or lower (indeed quadratic here), with constant term one. Testing \(\lambda>0\) and the same real-root/gap condition on its coefficients gives the equivalent complete four-mode criterion.

**Theorem 2 (existence, size and attainable eigenvalues).** Three- and four-mode solutions exist even for positive definite \(A\) with \(0<t_i<2\), so that \(M\) is a real strict contraction. They need not have \(a=b\). Strictly admissible triples with \(a\ne b\) occur on open sets of ordered spectra, while the admissible quadruples are confined to the hypersurface (5), of Lebesgue measure zero in the unrestricted four-eigenvalue space. Finally define
\[
 R_*=\max_{i\ne j}\frac{c_i c_j |z_i-z_j|}{c_i+c_j},
                                                               \tag{7}
\]
over all eligible distinct spectral pairs, or zero if fewer than two modes are available. The set of nonzero nonlinear eigenvalues (1) of the whole matrix is exactly
\[
                         (0,R_*^2]                          \tag{8}
\]
when \(R_*>0\), and empty otherwise. No higher-support solution can exceed the maximal value attained on a two-mode support. The interval statement reflects the two-mode solutions' continuous weight variation; the higher-mode eigenvalues are finitely many explicitly testable candidates.

## 2. Automatic consistency of the second least-squares coefficient

Since \(A\) is symmetric its distinct eigenspaces are orthogonal. The first-step multiplier on mode \(t_i\) is
\[
                   d_i(a)=(1-t_i)(1-a t_i).
\]
Writing \(v=\sum_i v_i\), equation (1) is equivalent to
\[
           d_i(a)d_i(b)=(1-t_i)^2(1-a t_i)(1-b t_i)
                        =\lambda\qquad(i=1,\ldots,s).       \tag{9}
\]
In particular no participating \(d_i(a)\) or \(d_i(b)\) vanishes. The first parameter relation \(\alpha(v)=a\) is exactly (4):
\[
                  \sum_i w_i t_i(1-a t_i)=0.
\]
The second parameter relation appears to be a further nonlinear constraint on \(w_i\), since the squared weights of \(F(v)\) are \(w'_i=w_i d_i(a)^2\). However (9) makes it automatic:
\[
 \begin{split}
 \sum_i w'_i t_i(1-bt_i)
    &=\sum_i w_i (1-t_i)^2(1-a t_i)^2 t_i(1-b t_i)\\
    &=\lambda\sum_i w_i t_i(1-a t_i)=0.                    \tag{10}
 \end{split}
\]
The denominator \(\sum_i w'_i t_i^2\) is strictly positive. Thus \(\alpha(F(v))=b\) whenever (4) and (9) hold, and conversely any solution must satisfy them. This is the key reduction: there is only one independent positive-weight constraint, not two.

Because \(a\) is a weighted mean of the \(z_i\) with strictly positive normalized weights proportional to \(w_i t_i^2\), for \(s\ge2\) it lies strictly between the least and greatest reciprocal. The same is true of \(b\), using \(w'_i>0\). If \(s=1\) then \(a=z_1\) and \(F(v)=0\), impossible in (1).

Rewrite (9) as
\[
              c_i^2(z_i-a)(z_i-b)=\lambda.                 \tag{11}
\]
If \(\lambda<0\), every \(z_i\) lies strictly between \(a\) and \(b\). This contradicts \(a\) lying strictly inside their range. Therefore \(\lambda>0\). Then every \(z_i\) is strictly outside the closed interval with endpoints \(a,b\); neither root equals any reciprocal. Together with \(a,b\) being inside the reciprocal range this forces the same open gap condition. Conversely if (11) with \(\lambda>0\) and this gap condition hold, choose positive weights satisfying (4) as explained below. Equation (10) establishes the second parameter and (9) gives (1). This proves sufficiency as well.

To see the existence of strictly positive weights of a prescribed mean \(a\) in the interior of a finite reciprocal range, give arbitrarily small equal positive masses to every nonextreme point and distribute the remaining mass between the smallest and greatest points to obtain the mean. For sufficiently small masses both extreme masses are positive, since the original mean lies strictly between the extremes. This construction also gives the claimed family of weight vectors: normalized weights subject to one mean constraint and positivity form an open subset of an \((s-2)\)-dimensional affine space. Sign and direction choices within each orthogonal eigenspace do not change the equations since the operator is scalar there.

Finally \(g(t)=(1-t)^2(1-a t)(1-b t)-\lambda\) is a nonzero polynomial of degree at most four. It is nonzero since evaluating the product at \(t=1\) gives zero while \(\lambda\ne0\). Thus (9) has at most four distinct spectral roots. This argument includes parameter values zero, which can occur for indefinite \(A\); there is no need to divide by \(a b\).

## 3. Quadratic interpolation and the four-point constraint

Assume now \(s\ge3\). In (9) put \(q(t)=(1-a t)(1-b t)\). Then \(q(t_i)/\lambda=(1-t_i)^{-2}\), a quadratic interpolation condition. The polynomial \(r=q/\lambda\) is uniquely determined by any three distinct supported eigenvalues, and \(q(0)=1\) gives \(r(0)=1/\lambda>0\). If there is a fourth, the interpolant must take the same prescribed value there. This is exactly (2)–(3); in particular the choice of interpolating triple cannot alter the answer when the fourth condition holds. Real factorization of \(q\) into \(1-a t,1-b t\) is equivalent to the roots of \(x^2-Sx+P\) being real. Together with Section 2 this proves Theorem 1 for triples and quadruples, including repeated roots and a possible degree drop to one.

For a quadruple the polynomial \(g(t)=(1-t)^2q(t)-\lambda\) has all four distinct roots, so its degree is four and its leading coefficient \(P=ab\) is nonzero. Thus
\[
             g(t)=P\prod_{i=1}^4(t-t_i).
\]
Evaluate at \(t=1\), giving \(-\lambda=P\prod_i(1-t_i)\); differentiate at \(t=1\), giving \(0=P\prod_i(1-t_i)\sum_i(1-t_i)^{-1}\). This yields the first condition (5). Since \(q(0)=1\), evaluating at \(t=0\) gives \(1-\lambda=P\prod_i t_i\). Substitute the value of \(\lambda\) to get \(1=P D\) and hence the second condition (5), with \(\lambda\) and \(q\) exactly (6). Conversely when (5) holds, the numerator in (6) has a root at \(t=1\) with both value and first derivative zero, so division by \((1-t)^2\) is polynomial. Its value at zero after dividing by \(D\) is one and the resulting degree is two. It satisfies (9) by construction. Therefore positivity, real roots and the same-gap condition are the remaining necessary and sufficient tests, by Section 2. This proves the stated interpolation-free criterion.

The spectral relation in (5) is a proper algebraic hypersurface on ordered eligible quadruples after clearing its nonzero denominators. It is not identically zero: for example all four \(t_i<1\) would make the sum strictly positive. Hence its zero set has Lebesgue measure zero and empty interior (elementary polynomial zero-set fact). This is a precise nongenericity statement about four-mode supports, not about three-mode supports.

## 4. Explicit positive definite strict-contraction examples

### 4.1 Common-parameter witnesses with three and four modes

Take the four distinct eigenvalues
\[
            t_i\in\{9/10,\ 6/5,\ 13/10,\ 8/5\}.
\]
All are in \((0,2)\), so a real diagonal matrix with these eigenvalues is positive definite and \(M=I-A\) has spectral radius \(3/5<1\). Set \(a=b=2/3\). The multipliers \((1-t_i)(1-2t_i/3)\) are, in the displayed order,
\[
                  1/25,\ -1/25,\ -1/25,\ 1/25.
\]
Choose corresponding squared modal weights
\[
                         w=(1,\ 1,\ 1,\ 29/4).
\]
The derivative equation (4) holds exactly: \(t_i(1-a t_i)=(27,18,13,-8)/75\), whose weighted sum is zero. Thus \(F^2(v)=v/625\) by (9)–(10); any real signed square roots of these weights give a four-mode vector. Because the multiplier signs are not all the same, the direction after one \(F\) step is not the original direction up to a common scalar. It returns after the second step.

Deleting the \(13/10\) mode and taking squared weights \((1,1,45/8)\) on \(9/10,6/5,8/5\) gives the same identity and eigenvalue \(1/625\) with exactly three modes. This is an explicit affirmative answer for each support size even in the strictly contractive positive definite regime.

### 4.2 Unequal-parameter triples on an open spectral set

Take
\[
                    t\in\{9/10,\ 6/5,\ 17/10\}.
\]
The exact interpolant gives
\[
 \lambda=\frac{49}{29425},\quad
 q(t)=1-\frac{140}{107}t+\frac{500}{1177}t^2,\quad
 \operatorname{disc}(x^2-\tfrac{140}{107}x+\tfrac{500}{1177})
         =\frac{1600}{125939}>0.
\]
Both roots lie strictly between \(10/17\) and \(5/6\), consecutive reciprocals in this triple, as follows from the quadratic formula (they are approximately \(0.59785\) and \(0.71056\)); for an entirely rational verification, the midpoint \(70/107\) lies in that interval and the polynomial's values at both endpoints are positive, while its value at the midpoint is negative. Thus the two simple real roots satisfy the strict same-gap condition, and choosing any weights from (4) for one of them gives a three-mode direction cycle with the two alternating, unequal coefficients. All eigenvalues are in \((0,2)\). Interpolation, discriminant and root positions depend continuously on distinct ordered eigenvalues away from one. The strict inequalities in this example therefore persist on an open neighborhood of its spectral triple. This proves that admissible triples are not restricted to nongeneric equality cases \(a=b\).

### 4.3 Unequal-parameter quadruple

Take the four eigenvalues
\[
                   t\in\{15/16,\ 3/2,\ 4/3,\ 12/11\}.
\]
They are eligible and in \((0,2)\), satisfy (5) since the reciprocals of \(1-t_i\) are \(16,-2,-3,-11\), and the exact formulas give
\[
 \lambda=\frac1{2161},\qquad
 q(t)=1-\frac{3022}{2161}t+\frac{1056}{2161}t^2 .
\]
The two roots of \(x^2-(3022/2161)x+1056/2161=0\) are
\[
                  a,b=\frac{1511\pm\sqrt{1105}}{2161}.
\]
They are distinct and both in the open consecutive reciprocal gap \((2/3,3/4)\): for example \(33<\sqrt{1105}<34\), so both lie between \(1477/2161>2/3\) and \(1545/2161<3/4\). Choose the positive weights with mean \(a\) as in Section 2. This supplies an exact four-mode support with alternating unequal Anderson coefficients and \(\lambda=1/2161\), again for a positive definite, strict-contraction fixed-point map. The weights can be chosen explicitly by the prescription of Section 2; the two distinct coefficients alternate because their computed second coefficient is \(b\) and \(F^2(v)=\lambda v\). The first coefficient at the third \(F\)-step is again \(a\) by homogeneity of \(\alpha\).

## 5. All four-step nonlinear eigenvalues: the pair interval is exact

For any solution choose reciprocal points \(z_i,z_j\) bracketing the gap containing \(a,b\), and put \(\bar a=(a+b)/2\). Equation (11) gives
\[
 \lambda=c_i^2[(z_i-\bar a)^2-(a-b)^2/4]
        =c_j^2[(z_j-\bar a)^2-(a-b)^2/4].
\]
As \(z_i<\bar a<z_j\),
\[
 \sqrt\lambda\le
 \min\{c_i(\bar a-z_i), c_j(z_j-\bar a)\}
 \le\frac{c_i c_j(z_j-z_i)}{c_i+c_j}\le R_* .              \tag{12}
\]
The middle bound is the maximum of the minimum of an increasing and decreasing affine function on the interval, at their crossing. In particular if \(a\ne b\) the first inequality is strict and \(\lambda<R_*^2\). The same upper bound also follows directly from the companion global weighted-norm rate theorem; the above proof is independent of that theorem.

We recall and verify the two-mode attainment mechanism, already given in [KDS], Theorems 5, 7 and Lemma 8 and [H], Theorem 19. For eligible \(z_i<z_j\), let \(p\in(0,1)\) be the normalized \(t_i^2 w_i\) weight on the first mode. Set \(d=z_j-z_i\). Then \(a=p z_i+(1-p)z_j\). The squared multiplier on the first mode is \(c_i^2(1-p)^2d^2\), and on the second is \(c_j^2p^2d^2\). Hence the normalized first weight after \(F\) is
\[
       p'=\frac{c_i^2(1-p)}
                   {c_i^2(1-p)+c_j^2p}.
\]
The transformation is an involution on \(p\in(0,1)\), as is immediate on the odds \(p/(1-p)\), which map to \(c_i^2/c_j^2\) divided by the original odds. Thus \(b=p'z_i+(1-p')z_j\). The two four-step multipliers in (11) coincide and are positive, giving the exact two-mode nonlinear eigenvalue
\[
 \lambda_{ij}(p)=
       \frac{c_i^2c_j^2 p(1-p)d^2}{c_i^2(1-p)+c_j^2p}.
                                                               \tag{13}
\]
It is continuous and strictly positive for \(0<p<1\), extends continuously to zero at \(p=0,1\), and attains its maximum \( [c_i c_j d/(c_i+c_j)]^2\) at
\(p=c_i/(c_i+c_j)\): then \(p=p'\), \(a=b=(c_i z_i+c_j z_j)/(c_i+c_j)\), and the equality follows either by direct substitution or (11). Equation (12) gives the matching upper bound. Its image is therefore the entire positive interval up to this maximum. Taking a maximizing pair in (7) proves that every \(\lambda\in(0,R_*^2]\) is attained; Section 2 and (12) show that none outside can be attained. With fewer than two eligible eigenvalues no nonzero solution is possible, as shown in Section 2. This proves Theorem 2 completely.

## 6. Scope

We answer the exact three- and four-mode nonlinear eigenproblem of [H], and give necessary-and-sufficient tests and all vector weights for each fixed support. The pair interval and pair-max attainment in (13) are credited prior; the extension to arbitrary supports and the higher-support classification are new here. The original stronger Euclidean norm identity criticized by [H] is false and unchanged. Our companion weighted-norm theorem gives the exact all-orbit worst root rate for arbitrary normal fixed-point matrices; the present paper does not rely on an unproved generic convergence of projective residual directions. It neither claims that all initial residual directions eventually become periodic nor characterizes their basins. All results here concern restarted memory-one AA, the actual \(F^2\) nonlinear eigenproblem and real symmetric nonsingular \(A\).

## References

[H] Yunhui He, *The worst-case root-convergence factor of GMRES(1)*, arXiv:2501.10248, https://arxiv.org/html/2501.10248 . Section 2.3, equations (28), (36)–(40); Theorem 21 and the paragraph immediately thereafter explicitly ask whether three/four distinct eigenspaces can occur and what their corresponding nonlinear eigenvalues are. The original two-mode and scalar support-bound facts are credited.

[KDS] Oliver A. Krzysik, Hans De Sterck and Adam Smith, *Asymptotic convergence of restarted Anderson acceleration for certain normal linear systems*, SIAM Journal on Scientific Computing (2025), DOI 10.1137/24M1672262, full preprint arXiv:2312.04776v4, https://arxiv.org/html/2312.04776v4 . Their symmetric two-mode convergence analysis and Lemma 8's exact pair maximum are prior, used to contextualize (13).

[P] Blake Stone, *Exact worst-case root convergence of restarted Anderson(1) for every normal linear map*, January 1, 2027. Immutable source: https://github.com/blakestone-x/math/blob/6a6bd753d87c5162ca1041d900f0963f37780e8e/Numerical-Analysis/KrzysikDeSterckSmith-He-RestartedAndersonOne-AllNormalMatrices-ExactWorstRootConvergence-WeightedMinimax-20270101/paper.md . It gives the exact global dynamical rate and the independent weighted norm upper bound.

Direct current searches of the two source IDs and exact four-step spectral questions found the original papers but no matching three/four-mode theorem. Raw WRS (14,045) and AIRR (5,021) searches gave zero exact source IDs and relevant restarted Anderson/four-step terms; own repository exact sources zero. The proof explicitly credits all existing pairwise and support-bound results, with novelty scoped to the higher-support classification, examples, and global nonlinear eigenvalue interval extension.
