# Optimal ellipsoid centro-section moments for every order and index: anisotropic powers, logarithmic thresholds, and the even Minkowski problem

January 2, 2027. A research manuscript on the outstanding ellipsoid-estimate obstacle in Xiaxing Cai, Gangsong Leng, Yuchi Wu and Dongmeng Xi, *Minkowski problems of centro-section measures*, Advances in Mathematics 486 (2026), 110743. The original paper's accessible introduction explicitly identifies the optimal general ellipsoid estimate as the difficulty in refining its sufficient conditions, and solves the codimension-one case. We determine the power and logarithmic factors uniformly over all semiaxes, then derive the sharp strict subspace-mass thresholds for coercivity of their variational problem. The claim concerns the variational maximization scheme, not necessary conditions for the existence of arbitrary stationary solutions.

## 1. Exact statements

Write \(B^n\) for the Euclidean unit ball, \(\kappa_m=|B^m|_m\), and use probability Haar measure on Grassmannians. Let \(1\le m<n\), \(0<q\le n\), and let \(A=\operatorname{diag}(a_1,\ldots,a_n)\) with \(0<a_1\le\cdots\le a_n\). Put \(K=AB^n\). Define
\[
 \Psi_{m,q}(K)=\int_{G(n,m)}|K\cap E|_m^q\,dE,
 \qquad \Psi_{m,0}(K)=\int_{G(n,m)}\log |K\cap E|_m\,dE .
\]
For positive \(q\), set \(J_{m,q}(A)=\kappa_m^{-q}\Psi_{m,q}(AB^n)\). For \(1\le j<n\) define the feasible integer ranks
\[
 \mathcal I_j=\{\max(0,m+j-n),\ldots,\min(j,m)\},
 \qquad
 g_j(m,q)=\min_{r\in\mathcal I_j}\{qr+(j-r)(m-r)\}.                 \tag{1}
\]
Let \(\mathcal T(m,q)\) be the set of indices \(j\) for which the minimum in (1) has two distinct minimizers. Since the expression is a strictly convex quadratic in the integer variable, there are never more than two, and two are necessarily consecutive. A tie can occur only for integer \(q\).

**Theorem 1 (optimal anisotropic estimates).** There exist positive constants \(c_{n,m,q},C_{n,m,q}\), independent of all semiaxes, such that
\[
 c_{n,m,q}\,H(A)\le J_{m,q}(A)\le C_{n,m,q}\,H(A),
\]
where
\[
 H(A)=a_n^{mq}
 \prod_{j=1}^{n-1}\left(\frac{a_j}{a_{j+1}}\right)^{g_j(m,q)}
 \prod_{j\in\mathcal T(m,q)}
       \left(1+\log\frac{a_{j+1}}{a_j}\right).                    \tag{2}
\]
In particular the logarithmic factors are absent at every noninteger \(q\). At the endpoint \(q=n\), the formula is exact without constants: \(J_{m,n}(A)=(\det A)^m\). At \(q=0\),
\[
 \left|\Psi_{m,0}(AB^n)-\log\kappa_m-\sum_{j=1}^m\log a_j\right|
       \le C_{n,m}.                                               \tag{3}
\]
All the powers and logarithmic factors in (2) are necessary, even when tested on ellipsoids with just two different semiaxes. Formula (2) also determines simultaneous anisotropy with arbitrary, independently divergent semiaxis ratios.

For a nonzero finite even Borel measure \(\mu\) on \(S^{n-1}\), write \(\bar\mu=\mu/|\mu|\). Define the threshold
\[
 b_{m,q}(j)=\frac{g_j(m,q)}{mq}\quad(q>0),
 \qquad b_{m,0}(j)=\frac{\min(j,m)}m.                               \tag{4}
\]
Use the centro-section measures \(\widetilde A_{m,q}(K,\cdot)\) of Cai–Leng–Wu–Xi.

**Theorem 2 (refined sufficient conditions and sharp variational boundary).** Suppose that for each proper nonzero linear subspace \(\xi\subset\mathbb R^n\),
\[
           \bar\mu(S^{n-1}\cap\xi)<b_{m,q}(\dim\xi).                \tag{5}
\]
For \(0<q\le n\) there exists an origin-symmetric convex body \(K\) with interior such that \(\widetilde A_{m,q}(K,\cdot)=\mu\). For \(q=0\), the same conclusion holds if and only if the additional normalization \(|\mu|=m\) holds.

More precisely, consider their scale-invariant functional, written in the equivalent normalization
\[
 F_{m,q}(K)=\frac{\log\Psi_{m,q}(K)}{mq}
            -\int_{S^{n-1}}\log h_K\,d\bar\mu\quad(q>0),
 \qquad
 F_{m,0}(K)=\frac{\Psi_{m,0}(K)}m
            -\int_{S^{n-1}}\log h_K\,d\bar\mu.                     \tag{6}
\]
Condition (5) makes it coercive against degenerating semiaxis ratios and gives a maximizer in the class of origin-symmetric bodies with interior. Conversely, if the mass in some \(\xi\) is strictly larger than the corresponding threshold (4), the supremum of (6) is infinite. If \(q>0\), equality in (5) for a subspace with dimension in \(\mathcal T(m,q)\) also makes the supremum infinite. No complete characterization of the remaining critical-equality cases or of the existence of nonmaximizing stationary bodies is asserted.

For every \(j=1,\ldots,n-1\) and \(0\le q<n\), the threshold in (4) is strictly greater than \(j/n\). For \(q=n\) it is \(j/n\). For \(m=n-1\) and \(0<q<n\) it is exactly
\[
 b_{n-1,q}(j)=\frac{j}{n-1}
               -\frac{(j+q-n)_+}{q(n-1)},                        \tag{7}
\]
the sufficient-condition coefficient of the source's Theorem B. For \(m=1\) it is \(\min(q,j)/q\) for \(q>0\). At \(q=0\), (4) extends the source's Theorem C coefficient to all section dimensions.

## 2. Gaussian determinant and two dualities

For each \(m\)-plane \(E\), \(A^{-2}|E\) denotes compression of the positive definite matrix to an orthonormal basis of \(E\). The ellipsoid section formula is
\[
    |AB^n\cap E|_m=\kappa_m\det(A^{-2}|E)^{-1/2}.                 \tag{8}
\]
The complementary principal-minor identity (or the Schur complement in an orthogonal block basis) gives
\[
 \det(Q|E)=\det Q\,\det(Q^{-1}|E^\perp),\qquad Q=A^{-2}.
\]
Consequently
\[
 J_{m,q}(A)=(\det A)^q J_{n-m,q}(A^{-1}).                          \tag{9}
\]

The Jacobian of the Grassmann transformation \(E\mapsto TE\), for invertible \(T\), is
\[
       |\det T|^m \det(T^*T|E)^{-n/2}.                             \tag{10}
\]
To see this directly, split the domain orthogonally as \(E\oplus E^\perp\) and the range as \(TE\oplus(TE)^\perp\). The matrix of \(T\) is block upper triangular, with diagonal blocks \(B,D\). In tangent graph coordinates \(Z:E\to E^\perp\), its derivative is \(Z\mapsto DZB^{-1}\), whose determinant in absolute value is \(|\det D|^m|\det B|^{-(n-m)}=|\det T|^m|\det B|^{-n}\). The tangent graph coordinates at the basepoint give the invariant Riemannian volume density; \(|\det B|=\det(T^*T|E)^{1/2}\). This proves (10) including its normalization because both sides describe the same probability Haar volume.

In (8) change variables \(E=AF\). The compression determinant of \(A^{-2}\) on \(AF\) is the reciprocal of the compression determinant of \(A^2\) on \(F\), since the restriction of \(A\) from \(F\) onto \(AF\) has inverse \(A^{-1}\). Thus
\[
 J_{m,q}(A)=(\det A)^m J_{m,n-q}(A^{-1}),                          \tag{11}
\]
where for this identity only \(J_{m,0}\) is interpreted as the constant 1 (not the logarithmic integral \(\Psi_{m,0}\)). This proves the positive-power endpoint \(q=n\).

These identities reduce all cases \(0<q<n\) to
\[
               m\le n/2,\qquad q\le n/2,\qquad m+q\le n.         \tag{12}
\]
Indeed use (9) if necessary, then (11) if necessary. Axis inversion reverses the order of axes, and carries the \(j\)-th logarithmic ratio to the \((n-j)\)-th ratio. For a normalized largest axis \(a_n=1\), the largest axis of the inverted ellipsoid is \(a_1^{-1}\), whose logarithm is the sum of the original nonnegative logarithmic gaps.

The rank formula (1) transforms exactly as required by (9) and (11). In (9), set \(m'=n-m,j'=n-j,r'=n-m-j+r\); the feasible rank intervals are in bijection. Then
\[
 qr'+(j'-r')(m'-r')=q(n-m-j)+qr+(j-r)(m-r).
\]
In (11), set \(q'=n-q,j'=n-j,r'=m-r\), another bijection, and compute
\[
 q'r'+(j'-r')(m-r')=m(n-q)-mj+qr+(j-r)(m-r).
\]
Adding the monomial powers of the determinant and the inverted largest axis cancels the respective constant differences exactly. Both rank bijections preserve the number of minimizers, hence carry the log-sensitive index set to the reflected one. Thus (2) in the reduced range suffices in every case.

Let \(X\) be an \(n\times m\) matrix of independent real standard Gaussian variables, with rows \(g_j\), and put \(t_j=a_j^{-2}\). Under (12),
\[
 \mathbb E\det(X^T QX)^{-q/2}=c'_{n,m,q}\,J_{m,q}(A),
 \qquad 0<c'_{n,m,q}<\infty .                                     \tag{13}
\]
Indeed in the Gaussian QR decomposition \(X=UR\), \(U\) is an orthonormal \(m\)-frame with uniform Grassmann span, independent of the upper triangular \(R\) with positive diagonal. This follows by Gram–Schmidt and rotational invariance, or directly from the classical Gaussian QR Jacobian. The diagonal squares of \(R\) are independent chi-square random variables with \(n,n-1,\ldots,n-m+1\) degrees of freedom. Hence \(\mathbb E(\det R)^{-q}<\infty\) precisely when \(q<n-m+1\), which holds in (12); factoring the determinant establishes (13).

## 3. Integer index: exact singular-value product

Assume (12) and integer \(q\ge1\). For any positive definite \(m\times m\) matrix \(M\),
\[
 (\det M)^{-q/2}=(2\pi)^{-mq/2}
       \int_{\mathbb R^{m\times q}}\exp(-\operatorname{tr}(Y^TMY)/2)\,dY .
\]
Tonelli and the \(n\) independent rows of \(X\) reduce (13) to a constant multiple of
\[
             \int_{\mathbb R^{m\times q}}
                \prod_{j=1}^n\det(I_m+t_jYY^T)^{-1/2}\,dY .       \tag{14}
\]
Put \(l=\min(m,q)\). The ordered positive squared singular values \(\lambda_1>\cdots>\lambda_l>0\) of a real \(m\times q\) rectangular matrix have Lebesgue radial density proportional to
\[
 \prod_{i=1}^l\lambda_i^{(|m-q|-1)/2}
 \prod_{i<h}(\lambda_i-\lambda_h).
\]
This is the classical real rectangular singular-value Jacobian: equivalently, in the real Wishart eigenvalue density for an \(l\times l\) covariance with \(\max(m,q)\) degrees of freedom, remove the common Gaussian factor \(\exp(-\sum\lambda_i/2)\). The angular variables integrate to a positive constant. Rank-deficient matrices have Lebesgue measure zero. In (14), each determinant is \(\prod_i(1+t_j\lambda_i)\).

Define
\[
       b_i=m+q-2i+1,\qquad 1\le i\le l.
\]
Under (12) these are decreasing positive integers at most \(n-1\), spaced by two. Since \(\prod_{i<h}(\lambda_i-\lambda_h)\le\prod_i\lambda_i^{l-i}\), dropping the ordering gives the upper bound by the product of these one-dimensional integrals:
\[
        I_b=\int_0^\infty
               \lambda^{b/2-1}\prod_{j=1}^n(1+t_j\lambda)^{-1/2}
                  \,d\lambda .                                  \tag{15}
\]
Let \(s_j=\log a_j\). On putting \(x=\log\lambda\), the integrand relative to \(dx\) is within constants depending only on \(n\) of
\[
        \exp\!\left[\frac b2x-\frac12\sum_{j=1}^n(x-2s_j)_+\right].
\]
The logarithm here is piecewise affine and concave. It has maximum \(\sum_{j=1}^b s_j\) on the entire interval \([2s_b,2s_{b+1}]\), and declines outside that interval at least linearly with slope magnitude \(1/2\). Its slope magnitude is everywhere bounded by \(n\). Integrating the plateau and its two exponential tails, or integrating the plateau enlarged by a unit interval to obtain a lower bound even if its length is zero, proves
\[
        I_b\asymp_n\left(\prod_{j=1}^b a_j\right)
                   \left(1+s_{b+1}-s_b\right).                   \tag{16}
\]

For the matching lower bound in (14), integrate the independent logarithmic variables over the intervals
\[
   [2s_{b_i},2s_{b_i+1}+1]+3(l-i),\qquad 1\le i\le l .
\]
Since \(b_i-b_{i+1}=2\), consecutive intervals are separated in the correct descending order by at least two, regardless of repeated semiaxes. Therefore \(\lambda_i/\lambda_{i+1}\ge e^2\), and the Vandermonde is bounded below by a fixed positive constant times \(\prod_i\lambda_i^{l-i}\) on this rectangle. Each interval has length at least \(1+2(s_{b_i+1}-s_{b_i})\); its distance from the corresponding plateau is at most \(1+3l\), so the integrand in (15) relative to \(dx\) remains bounded below by a constant times its plateau height. This proves, together with the upper bound,
\[
 J_{m,q}(A)\asymp_{n,m,q}
       \prod_{i=1}^l
           \left[
             \left(\prod_{j=1}^{b_i}a_j\right)
             \left(1+\log(a_{b_i+1}/a_{b_i})\right)
           \right].                                              \tag{17}
\]

To translate (17) into (2), we give the elementary rank identities. For any prefix size \(j\), the difference of the rank cost from \(r\) to \(r+1\) is
\[
       q+2r+1-m-j.                                               \tag{18}
\]
The lower constraint \(r\ge m+j-n\), if positive, does not exclude a minimizer because the successive difference at \(r=m+j-n-1\) is \(q+m+j-2n-1<0\) under (12). If \(j\le m-q\) (possible only when \(q<m\)), the minimizer on \(0\le r\le\min(j,m)\) is \(r=j\), giving \(g_j=qj\), and all the \(b_i\) exceed or equal \(j\). In all other cases, put \(k=m-r\). The cost becomes
\[
       mq-\sum_{i=1}^k(m+q-2i+1-j).
\]
Among feasible integers \(k\), a maximum of the sum is obtained by including its positive terms (zero terms may be included or omitted). In detail, if \(m\le q\) then all allowable \(k\) are at most \(l=m\); if \(q<m\) and \(j>m-q\), then all terms with \(i>q=l\) are negative, and the lower bound \(k\ge \max(0,m-j)\) does not force their inclusion. Whenever \(m-j>0\), the \((m-j)\)-th term is \(q-m+j+1>0\) in this case; for \(m\le q\), it is also positive. The upper bound on \(k\) corresponding to the discarded lower rank constraint does not exclude the optimum as noted after (18). Since \(\sum_{i=1}^l b_i=mq\), this proves
\[
          g_j=\sum_{i=1}^l\min(j,b_i).                            \tag{19}
\]
By (18), a tie occurs precisely at \(j=b_i\) for \(1\le i\le l\): the tie is between \(r=m-i\) and \(r+1\), both feasible since \(i\le q\), \(i\le m\), and \(m+q\le n\). Conversely any feasible tie has this form (the feasibility \(r+1\le j\) forces \(i\le q\)). Finally \(a_j=a_n\exp(-\sum_{h=j}^{n-1}(s_{h+1}-s_h))\). Applying this identity to (17) and using (19) proves (2) for all integer indices in (12).

## 4. Noninteger index: greedy Gaussian pivots

We now prove the log-free estimate for every noninteger \(q\) in (12), including the singular range \(0<q<m-1\) where a positive full-rank matrix Laplace representation with determinant parameter \(q\) is not available. Normalize \(a_n=1\), so that \(s_1\le\cdots\le s_n=0\). Write \(z_j=e^{-s_j}g_j\) for the weighted Gaussian rows.

### 4.1 Rank path and matching lower bound

By (18) and nonintegrality there is a unique minimizing rank \(r_j^*\), for \(j=0,\ldots,n\) (include \(r_0^*=0,r_n^*=m\)). Under (12) the lower constraint does not exclude the minimizer, as above. The unconstrained nearest integer to \((m+j-q)/2\), clipped to \([0,\min(j,m)]\), is the minimizer; as \(j\) increases, it is nondecreasing by steps of at most one. It reaches \(m\) at \(n\) because \(m+q\le n\). Thus there are \(m\) increasing pivot indices \(p_1<\cdots<p_m\) such that \(r_j^*=\#\{a:p_a\le j\}\).

Condition the independent **unweighted** pivot rows \(g_{p_a}\) so that their norms are bounded above by a fixed constant and their successive Gram–Schmidt residual norms are bounded below by a fixed positive constant. This event has probability bounded below by a positive constant depending only on \(m\); for example use small fixed neighborhoods of the corresponding coordinate vectors. Complete their Gram–Schmidt directions to the orthonormal basis \(e_1,\ldots,e_m\) in that order. A pivot row \(g_{p_b}\) has zero \(e_a\)-component when \(a>b\). Given all pivot rows, the independent nonpivot rows have independent standard normal coordinates in this random orthonormal basis.

For every nonpivot row \(j\), impose \(|\langle g_j,e_a\rangle|\le1\) for all \(a\), and if \(j<p_a\) impose the smaller bound
\[
             |\langle g_j,e_a\rangle|\le e^{s_j-s_{p_a}} .
\]
A standard normal falls in \([-v,v]\), \(0<v\le1\), with probability at least a fixed constant times \(v\), so the joint event has probability at least
\[
            c_{n,m}\prod_a
                  \prod_{\substack{j<p_a\\j\ {\rm nonpivot}}}
                              e^{s_j-s_{p_a}}.                    \tag{20}
\]
On this event, every weighted column \(a\) of the matrix \(X\) expressed in this basis, with rows \(e^{-s_j}g_j\), has norm bounded by \(C_{n,m}e^{-s_{p_a}}\): earlier pivot rows have zero component, earlier nonpivots are clipped, and all later rows have smaller weights and bounded unweighted components. Hadamard's determinant inequality on the column Gram matrix gives
\[
             \det(X^TQX)\le C_{n,m}\prod_a e^{-2s_{p_a}} .
\]
Multiplying its negative power by (20) yields a lower bound by a fixed constant times
\[
       \exp\left(q\sum_a s_{p_a}
                 +\sum_a\sum_{\substack{j<p_a\\ j\ {\rm nonpivot}}}
                              (s_j-s_{p_a})\right).
\]
For a gap \(s_{j+1}-s_j\), exactly \(r_j^*\) pivots lie in the prefix, and exactly \((j-r_j^*)(m-r_j^*)\) pairs in the double sum straddle this gap. As \(s_n=0\), the last display equals
\[
                    \exp\left(-\sum_{j<n} g_j(s_{j+1}-s_j)\right).
                                                                    \tag{21}
\]
By (13), this is the asserted lower bound.

### 4.2 Greedy pivot integral upper bound

For the upper bound choose the pivot rows of the weighted matrix greedily. At stage \(a\), choose a remaining row whose orthogonal residual to the previous pivot span is largest, call its label \(p_a\), denote its residual length by \(R_a>0\), and extend the orthonormal frame by its residual direction \(e_a\). Resolve ties deterministically. Almost surely the rows span \(\mathbb R^m\); the lengths are positive and nonincreasing:
\[
                  R_1\ge R_2\ge\cdots\ge R_m>0 .
\]
Every row still unselected after stage \(a\) has absolute \(e_a\)-coordinate at most \(R_a\), by the greedy choice. Cauchy–Binet implies
\[
                \det(X^TQX)\ge \prod_a R_a^2,
\]
using the squared determinant of the selected triangular pivot block.

Fix any ordered tuple of \(m\) distinct pivot labels and integrate over its event. Dropping conditions other than the displayed clipping and residual order is an upper bound on the expected negative determinant. Given the previous pivot rows, the next pivot row has independent Gaussian coordinates of variance \(e^{-2s_{p_a}}\) in the old directions and isotropic Gaussian residual in dimension \(k_a=m-a+1\). For residual variable \(u_a=-\log R_a\), the radial density relative to \(du_a\) in absolute value is proportional to
\[
   e^{-k_a(u_a-s_{p_a})}
                 \exp\!\big(-e^{-2(u_a-s_{p_a})}/2\big).
\]
For any fixed positive \(L\), this is bounded by
\[
 C_{n,m,L}\exp[-k_a(u_a-s_{p_a})_+-L(s_{p_a}-u_a)_+].
\]
Each clipped one-dimensional Gaussian coordinate of a still-unselected row \(j\) contributes at most \(\min(1,C e^{s_j-u_a})\le C' e^{-(u_a-s_j)_+}\).

For completeness, the factors multiply without requiring independence of the greedy selection event. For the fixed tuple first integrate the selected rows in their order, using the previous selected rows to define the orthonormal frame; their earlier coordinates are independent of the current residual length and residual direction conditional on those previous rows. Impose the clipping for a selected row at all stages preceding its selection. The remaining unselected rows are independent of the entire selected-row frame, conditional on it, with independent coordinates in that frame; impose each of their coordinate clippings. These are necessary conditions of the greedy event. Angular Gaussian densities integrate to one, and all the bounds on radial and coordinate integrals are independent of every actual angle. Hence the expected value on this event is at most a fixed multiple of the following integral; summing over tuples changes only a dimensional constant:
\[
 \int_{u_1\le\cdots\le u_m}
   \exp\left\{
      q\sum_a u_a
       -\sum_a[k_a(u_a-s_{p_a})_+ + L(s_{p_a}-u_a)_+]
       -\sum_a\sum_{j\notin\{p_1,\ldots,p_a\}}
                                   (u_a-s_j)_+
         \right\}\,du .                                           \tag{22}
\]
The use of the residual determinant bound is pointwise on the greedy event, so dropping the other event restrictions after this replacement preserves the upper-bound direction.

### 4.3 Gap accounting and integration

Let \(x\in\mathbb R\) be outside the finitely many coordinates \(u_a,s_j\). Define
\[
 j(x)=\#\{j:s_j\le x\},\quad r(x)=\#\{a:u_a\le x\},\quad
 N_a(x)=\#\{b\le a:s_{p_b}\le x\}.
\]
Represent each positive part by the length of its intervening interval. The sum of the positive radial and clipping costs at position \(x\), namely the coefficient for the terms with \(a>r(x)\), is exactly
\[
 \sum_{a>r}\{(m-a+1)\mathbf1_{s_{p_a}\le x}+j-N_a\}
                         =(m-r)(j-N_r).                          \tag{23}
\]
Indeed each pivot with \(s_{p_b}\le x\) and \(b>r\) occurs in the first term \(m-b+1\) times by weight, and subtracts that same number through the occurrences of \(N_a\) for \(a\ge b\). The soft radial penalties at \(a\le r\) contribute \(L(r-N_r)\). Meanwhile
\[
 q\sum_a u_a
     =q\int_0^\infty(m-r(x))\,dx
       -q\int_{-\infty}^0 r(x)\,dx .
\]
Thus the negative exponent in (22) is the integral, over \(x<0\), of
\[
             D(x)=qr+(m-r)(j-N_r)+L(r-N_r),                       \tag{24}
\]
and over \(x>0\) of \((m-r)(n-r-q)\) (because every \(s_j\le0\), so \(j=n,N_r=r\)). All these integrals are finite for each fixed \(u\).

If \(0\le r\le\min(j,m)\), then \(N_r\le r\) gives
\[
              D(x)\ge qr+(j-r)(m-r).
\]
Let \(\delta=\min(q,\operatorname{dist}(q,\mathbb Z),n-m+1-q)>0\). By (18), each integer step away from the unique minimizer \(r_j^*\) increases this quadratic by at least \(\operatorname{dist}(q,\mathbb Z)\). This remains true even for ranks below the feasible lower bound, since under (12) that lower bound excludes no minimizer of the quadratic on \(0\le r\le\min(j,m)\). If \(r>j\), then \(j<m\), and (24) is at least \(qr=qj+q(r-j)\), since \(N_r\le j\le r\). The rank \(j\) lies in the feasible interval, so \(qj-g_j\ge\delta(j-r_j^*)\). Consequently, inside every scale gap,
\[
                   D(x)\ge g_j+\delta|r-r_j^*|.                  \tag{25}
\]
For \(x<s_1\), the cost is at least \(q r\ge\delta r\). For \(x>0\), the cost is at least \((n-m+1-q)(m-r)\ge\delta(m-r)\) if \(r<m\), and zero when \(r=m\).

Write \(w_a=s_{p_a^*}\), where the increasing \(p_a^*\) are the minimizing pivot labels of §4.1, not the arbitrary greedy tuple in (22). Then \(\#\{a:w_a\le x\}=r^*_{j(x)}\) for \(x\) in the scale gaps, zero below \(s_1\), and \(m\) above zero. For any sorted vectors \(u,w\), the elementary one-dimensional transport identity is
\[
 \int_{\mathbb R}\left|
        \#\{a:u_a\le x\}-\#\{a:w_a\le x\}
       \right|dx=\sum_a|u_a-w_a|.
\]
Indeed at every \(x\) the two indicator vectors are prefixes of ones, so their coordinatewise absolute differences sum to the absolute difference of their lengths, and integrating a single indicator difference gives the distance of its two thresholds.

Integrating (25) and the two tails therefore bounds the exponent in (22) above by
\[
     -\sum_{j<n}g_j(s_{j+1}-s_j)-\delta\sum_a|u_a-w_a|.
\]
The integral of the last exponential over the ordered region is at most its integral over all \(\mathbb R^m\), namely \((2/\delta)^m\). This constant depends on \(n,m,q\) but not on the scales, pivot tuple, or minimizing pivot labels. By (13) and (21), the noninteger estimate in (2) follows. This argument gives the exact absence of logarithms at noninteger indices, rather than merely a power estimate with interpolation errors.

## 5. Endpoint and exactness

The \(q=0\) estimate can be proved without a limit in (2). For \(X\) as in §2, Cauchy–Binet gives
\[
 \left(\prod_{j=1}^m t_j\right)(\det X_{\{1,\ldots,m\}})^2
  \ \le\ \det(X^TQX)
  \ \le\ \left(\prod_{j=1}^m t_j\right)\det(X^TX).
\]
Here \(X_{\{1,\ldots,m\}}\) is its square top block. The logarithms of the two random determinant factors have finite absolute expectations, by Gaussian QR in dimensions \(m\) and \(n\): each is a sum of logarithms of chi-square variables with strictly positive degrees of freedom. Thus
\[
          \mathbb E\log\det(X^TQX)
              =\sum_{j=1}^m\log t_j+O_{n,m}(1).
\]
Since \(X=UR\), subtract \(\mathbb E\log\det(R^TR)\) to obtain the integral of \(\log\det(Q|E)\) over Grassmannians. Equations (8) and \(t_j=a_j^{-2}\) now give (3).

For the exactness assertion in Theorem 1, choose \(a_1=\cdots=a_d=e^{-T}\), \(a_{d+1}=\cdots=a_n=1\) and take \(T\to\infty\). Formula (2) gives
\[
 \log J_{m,q}=-g_d T+\mathbf1_{d\in\mathcal T(m,q)}\log(1+T)+O(1).
                                                                    \tag{26}
\]
It follows that the exponent at each individual gap, and the log factor if present, cannot be changed while retaining uniform two-sided comparability. The analogous logarithmic section estimate follows from (3). All the previous bounds are simultaneous for all gaps, so no restriction to two-scale families is made in the theorem.

## 6. General even variational Minkowski theorem

We use the centro-section measure normalization and logarithmic Wulff first variation proved by Cai–Leng–Wu–Xi. For an origin-containing convex body \(K\) and continuous \(f\) on the sphere, let \(K_t\) be the intersection of the halfspaces with support bounds \(h_K(u)e^{tf(u)}\). Their variation formulas give
\[
  \left.\frac d{dt}\right|_{0}\Psi_{m,q}(K_t)
       =q\int f\,d\widetilde A_{m,q}(K)\quad(q>0),\qquad
  \left.\frac d{dt}\right|_{0}\Psi_{m,0}(K_t)
       =\int f\,d\widetilde A_{m,0}(K).                            \tag{27}
\]
In particular \(f=1\) and dilation homogeneity show that the respective total masses are \(m\Psi_{m,q}(K)\) and \(m\). The measures are even for symmetric bodies. Scaling \(K\) by \(c>0\) multiplies \(\widetilde A_{m,q}\) by \(c^{mq}\) for \(q>0\); this follows also by scaling (27) for all \(f\). At \(q=0\) the measure is scale-invariant.

### 6.1 Uniform entropy and coercivity

Under (5), compactness of the Grassmannians and upper semicontinuity of subspace mass yield constants \(\epsilon,\eta>0\) such that for every \(j=1,\ldots,n-1\) and every \(j\)-plane \(\xi\),
\[
       \bar\mu\{u:|P_{\xi^\perp}u|\le\epsilon\}
                         \le b_{m,q}(j)-\eta .                   \tag{28}
\]
Here we may take \(0<\epsilon<1\). To justify this uniformly, first note that the function of a plane given by its subspace mass is upper semicontinuous: as planes converge, for every fixed positive neighborhood radius their subspace spheres eventually lie within that closed neighborhood of the limit plane; then decrease the radius to zero. Thus strict inequality (5) has a uniform margin for each \(j\). If neighborhoods of arbitrarily small radius violated half this margin, choose a convergent subsequence of the offending planes; the same containment and decreasing closed neighborhoods contradict the limit margin. Take minima over the finitely many values of \(j\).

Let \(E=AB^n\) with increasing semiaxes in an arbitrary orthonormal frame, normalize \(a_n=1\), and write \(V_j\) for the span of its first \(j\) axes and \(d_j=\log(a_{j+1}/a_j)\ge0\). Its support function is \(h_E(u)=(\sum a_k^2u_k^2)^{1/2}\). For a given unit \(u\), let \(j_0\) be the largest \(j\in\{0,\ldots,n-1\}\) with \(|P_{V_j^\perp}u|>\epsilon\) (where \(V_0=\{0\}\)). Then \(h_E(u)\ge \epsilon a_{j_0+1}\), and since the projections decrease in \(j\),
\[
   -\log h_E(u)\le -\log\epsilon+
          \sum_{j=1}^{n-1}d_j\,\mathbf1_{|P_{V_j^\perp}u|\le\epsilon}.
\]
Integrating and applying (28) shows
\[
 -\int\log h_E\,d\bar\mu
       \le-\log\epsilon+\sum_{j<n}(b_{m,q}(j)-\eta)d_j.            \tag{29}
\]
By (2), the section term in (6) for \(q>0\) is at most
\[
       C_{n,m,q} -\sum_{j<n} b_{m,q}(j)d_j
            +\frac1{mq}\sum_{j\in\mathcal T(m,q)}\log(1+d_j).
\]
For \(q=0\), (3) gives the same bound with no logarithmic remainder. Substituting (29) cancels the exact leading powers, and proves
\[
          F_{m,q}(E)
              \le C-\eta\sum_{j<n}d_j+C'\sum_{j<n}\log(1+d_j),
                                                                    \tag{30}
\]
where \(C,C'\) depend only on the fixed parameters and measure. In particular this tends to minus infinity when \(\sum_j d_j\to\infty\); there are finitely many logarithms and each is sublinear.

For every origin-symmetric convex body \(K\) with interior, its centered John ellipsoid \(E\) satisfies \(E\subset K\subset\sqrt n\, E\). Normalize its largest semiaxis to one by the scale invariance of (6). Section-volume monotonicity and homogeneity bound the section term of (6) for \(K\) above by the corresponding term for \(E\) plus \(\log\sqrt n\), both for positive and zero indices. The negative entropy term for \(K\) is at most the corresponding term for \(E\) by support monotonicity. Thus (30) holds for \(K\) with an added fixed constant.

A maximizing sequence can therefore be placed between \(cB^n\) and \(\sqrt n B^n\) for a common \(c>0\): if its smallest John semiaxis tended to zero, (30) would force its objective to minus infinity, whereas the unit ball has finite value. Blaschke selection yields a subsequence with a symmetric convex limit containing \(cB^n\). On this class support and radial functions converge uniformly under Hausdorff convergence. Hence all section volumes converge uniformly (by the radial volume integral over each plane), remain bounded above and bounded away from zero, and the positive-power or logarithmic section objective converges by dominated convergence. The support logarithms also converge uniformly. This proves attainment of the finite supremum.

### 6.2 From the maximizer to the prescribed measure

Let \(K\) maximize (6), and let \(f\) be even and continuous. For both positive and negative sufficiently small \(t\), the body \(K_t\) in (27) is origin-symmetric with interior and satisfies \(\log h_{K_t}\le\log h_K+tf\). If \(G(K)\) denotes just the section term of (6), maximality gives
\[
            G(K_t)-G(K)-t\int f\,d\bar\mu
                  \le F_{m,q}(K_t)-F_{m,q}(K)\le0.
\]
The left expression is differentiable at zero by (27), so its derivative vanishes. For positive \(q\) this gives
\[
     \frac{\widetilde A_{m,q}(K,\cdot)}{m\Psi_{m,q}(K)}
                       =\bar\mu ;
\]
for zero \(q\), it gives \(\widetilde A_{m,0}(K,\cdot)/m=\bar\mu\). Equality for all even continuous functions determines both even measures (and odd functions integrate to zero). In the positive case dilate \(K\) by \((|\mu|/(m\Psi_{m,q}(K)))^{1/(mq)}\); in the zero case the necessary mass normalization is precisely \(|\mu|=m\). This proves the existence statement.

### 6.3 Sharpness of thresholds for the variational problem

For a fixed \(d\)-plane \(\xi\), let \(K_T\) be the centered ellipsoid with semiaxes \(e^{-T}\) on \(\xi\) and 1 on \(\xi^\perp\). Its support function is
\[
               h_{K_T}(u)^2=e^{-2T}|P_\xi u|^2+|P_{\xi^\perp}u|^2 .
\]
As \(T\to\infty\), \(-T^{-1}\log h_{K_T}(u)\), lying in \([0,1]\), tends pointwise to the indicator of \(u\in\xi\). The normalized entropy therefore tends to \(\bar\mu(\xi\cap S^{n-1})\) by dominated convergence. Equations (26) and (3) show that \(T^{-1}F_{m,q}(K_T)\) tends to this mass minus \(b_{m,q}(d)\). A strictly larger mass forces an infinite supremum.

At equality of the mass with the threshold, the negative entropy is at least \(T\bar\mu(\xi\cap S^{n-1})\), since its integrand equals \(T\) on \(\xi\) and is nonnegative everywhere else. If \(q>0\) and \(d\in\mathcal T(m,q)\), (26) leaves the positive divergence \(\log(1+T)/(mq)+O(1)\). Thus these logarithmic critical equalities also force unboundedness. More generally, even at a nonlogarithmic equality (including zero index), if the integral of \(-\log|P_{\xi^\perp}u|\) over \(S^{n-1}\setminus\xi\) against \(\bar\mu\) is infinite, monotone convergence of the entropy outside \(\xi\) gives an infinite supremum. No necessity claim is made for existence of solutions not obtained by maximizing (6).

Finally, the coefficients strictly improve the original strict \(j/n\) condition for each \(0<q<n\). For a feasible \(r\), subtract \(mqj/n\) from the rank cost. At \(q=0\) the difference is \((j-r)(m-r)\ge0\); at \(q=n\) it is \(r(n-m-j+r)\ge0\). For proper \(j,m\) the two differences cannot both be zero: at zero the first forces \(r=\min(j,m)>0\), and then the second is strictly positive since \(n>\max(j,m)\). Affinity in \(q\) gives the claimed strict improvement. At \(q=n\), the smallest feasible rank makes the difference zero, as required. At zero index, \(\min(j,m)/m>j/n\) directly. For \(m=1\), the rank choices \(r=0,1\) give \(g_j=\min(j,q)\). For \(m=n-1\), the two feasible ranks \(r=j-1,j\) give \(g_j=qj-(j+q-n)_+\), proving (7). This also explicitly identifies the earlier codimension-one threshold as the specialization of the general formula.

## 7. Sources and scope

* X. Cai, G. Leng, Y. Wu and D. Xi, *Minkowski problems of centro-section measures*, Advances in Mathematics 486 (2026), 110743, DOI https://doi.org/10.1016/j.aim.2025.110743 . The publisher's accessible full mathematical introduction at https://www.sciencedirect.com/science/article/abs/pii/S0001870825006413 contains the exact first-variation formulas, the strict \(j/n\) sufficient condition for all \(m,q\in[0,n]\) in Theorem A, the exact refined coefficient for \(m=n-1\) in Theorem B, and Theorem C at zero index. It explicitly identifies the optimal general ellipsoid estimate as the obstacle and says that Section 6 discusses the problem. The indexed Section 6 snippet begins the ellipsoid-semiaxis question but truncates its final wording; the full section is access-restricted in the source available to us. We do not purport to quote the unavailable final sentence. Theorems 1–2 address the exact stated obstacle and improve the accessible sufficient conditions; the logarithmic Wulff first variation (27) and the authors' variational formulation are prior results used expressly here.
* Classical inputs are the Gaussian QR/chi-square diagonal distribution, the real rectangular singular-value/Wishart Jacobian, John ellipsoid normalization, Blaschke selection, and Cauchy–Binet. The exact all-index anisotropic estimate, including the greedy pivot cost telescoping in the noninteger regime, and its refined sharp variational thresholds are proved above.
* The result covers the even setting and the full positive-index range \(q\in(0,n]\), plus logarithmic index zero. It does not assert the complete necessary-and-sufficient subspace condition for existence of general stationary centro-section measures, nor a complete characterization of critical equality cases. The source's exact codimension-one refined condition and its original existence argument are credited.
* Prior gate: direct targeted current literature and fresh full WRS/AIRR record sweeps at 07:28 UTC (January 2, 2027; 14,045 and 5,360 records respectively) found no matching all-index ellipsoid estimate or general refined criterion. Independent canonical repository tree check at 748cdeae found prior Cai–Leng–Wu–Xi projection-based affine first variation, uniqueness and local-range papers, distinct from this central-section estimate. The follow-up deliberately author-independent topic sweep at 07:37 UTC checked WRS (14,045 records), AIRR (5,362 records), and four broader current-source queries under anisotropic Gaussian determinant negative moments, Wishart/Grassmann compression, ellipsoid section moments, matrix hypergeometric functions, and variational subspace thresholds. It identified adjacent matrix-integral and geometric results, not the same all-index estimate or refined sufficient condition. Three independent claim-only reviewers and the director separately cold-reconstructed the entire frozen 35,258-byte mathematical manuscript, all passing the determinant identities, integer and noninteger estimates, and variational step. A separate exact arithmetic sanity test compared (19) and the tie set with direct feasible rank minimization in 9,562,500 integer parameter combinations (n≤100), all passing. These are internal mathematical audits, not external peer review or Lean formalization.
