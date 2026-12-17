# Local entropy stability of the equilateral and four-test sum–difference inequalities

**Abstract.** For two families of proposed sharp entropy inequalities we prove a nonlinear, dimension-free local result. The defect controls relative entropy to the model family, with universal positive constants. The neighborhood requires small relative entropy to a Gaussian times a uniform finite carrier, bounded fourth moments of only two *marginal* likelihood ratios, and in the four-test case a second moment on a parity quotient. It requires no higher integrability on the joint likelihood ratio. Parity can be an exact zero direction even for a nonlinear perturbation. Two examples show why small relative entropy with just one controlled axis, or with both axes but uncontrolled parity, does not suffice for the uniform stability conclusion. This does not settle the global inequalities.

## 1. Configurations and theorem

Let \(G\) be any finite abelian group, possibly trivial, and \(d\ge0\). Variables \(S,T\) take values in \(\mathbb R^d\times G\). Write \(P=S+T,\ N=S-T\). Use entropy \(h\) relative to Lebesgue times counting measure, natural logarithms, and set \(\delta=1-\gamma\). The two configurations of [the fixed-weight criterion, §1][W] are:

* **Three tests** \(L_i=S,T,P\); output \(D=bS+aT\), with \(a,b\) coprime integers and \(ab(a-b)\ne0\). Put
\[
 m=a^2-ab+b^2,\qquad \gamma=\frac{\log m}{\log(4m/3)},\qquad
 (w_S,w_T,w_P)=\tfrac{2\gamma}{3}(1,1,1)+
 \tfrac{\delta}{m}\big(b(b-a),a(a-b),ab\big),\qquad
 Q_0=\begin{pmatrix}1&-1/2\\-1/2&1\end{pmatrix}.
\]
* **Four tests** \(L_i=S,T,P,N\); output \(D=S-2T\). Put
\[
 \gamma=\log_{10}5,\qquad
 (w_S,w_T,w_P,w_N)=\tfrac{\gamma}{2}(1,1,1,1)
 +\tfrac{\delta}{5}(1,4,-2,2),\qquad Q_0=I_2 .
\]

The defect of a joint law \(\rho\) is
\[
 \mathcal D=\sum_i w_i h(L_i)-\gamma h(S,T)-\delta h(D).
\]
In particular these include the weights for [3b][B] (three tests, \(D=S-T\)) and [3c][C] (four tests, using \(S-T,T\) as the original coordinates). By [W, Theorem 1][W] the corresponding *global* sign question on finite groups is equivalent to sharpness of the indicated sum–difference exponents. Here we address a neighborhood, not the unrestricted problem.

A **baseline** is a product of a Gaussian on the real pair, of arbitrary mean and covariance \(Q_0\otimes K\) for any positive definite \(K\), and the uniform law on \(G^2\). When \(d=0\) omit the Gaussian. In the four-test case write
\[
 Q=S_G+T_G\bmod 2G\in G/2G
\]
using the finite components. In the three-test case let \(Q\) be constant. The **model family** consists of baselines reweighted by any nonnegative function \(g(Q)\) of baseline mean one. Thus an arbitrary parity law is allowed, keeping conditional uniformity on every occupied fiber and independence of the Gaussian.

Write \(K\!L\) for relative entropy and \(E_\perp=\inf_\nu K\!L(\rho\Vert\nu)\) over the model family. Subscripts on a law denote pushforwards.

**Theorem.** For every finite \(B\ge1\) there exists \(\varepsilon_0(B)>0\) with the following property. Suppose that for some baseline \(\mu_0\)
\[
 E_0=K\!L(\rho\Vert\mu_0)\le\varepsilon_0(B),\qquad
 \left\|\frac{d\rho_i}{d\mu_{0,i}}\right\|_{L^4(\mu_{0,i})}\le B
 \quad(i=S,T),\qquad
 \left\|\frac{d\rho_Q}{d\mu_{0,Q}}\right\|_{L^2(\mu_{0,Q})}\le B .
 \tag{1}
\]
Then
\[
 \boxed{\quad 10^{-4} E_\perp\ \le\ \mathcal D\ \le\ E_\perp .\quad}
 \tag{2}
\]
The infimum is attained. In this neighborhood, zero defect is equivalent to membership in the model family. The threshold is independent of dimension, group, baseline and the admissible output integers, including unbounded \(m\). There is no separate moment condition on the joint likelihood ratio, the diagonal tests or the output. We do not assert optimality of the exponents in (1) or of the constant in (2).

The upper bound holds without smallness or the moment bounds when \(E_0<\infty\). All model laws have zero defect. This last assertion does not require that the model be close to a baseline.

## 2. Normalization

Finite relative entropy implies finite second moments by testing against a sufficiently small positive multiple of the squared real norm in the entropy variational inequality. Each joint or row entropy is finite: relative entropy to the corresponding baseline law is finite by data processing, and the baseline log density is integrable. All rows, including \(D\), send uniform finite pairs to uniform elements by primitivity.

Translations of the real variables and simultaneous invertible linear changes in their real \(d\)-coordinates leave \(\mathcal D\) unchanged, since \(\sum w_i=1+\gamma=2\gamma+\delta\). First set the baseline Gaussian mean to zero and \(K=I_d\) by these changes. Use whitened real coordinates \(X,Y\) defined by
\[
 S_{\mathbb R}=X,\qquad T_{\mathbb R}=
 \begin{cases}-X/2+\sqrt3\,Y/2&\text{three tests},\\
 Y&\text{four tests}.
 \end{cases}
\]
Under the initial baseline they are independent standard normals. In these coordinates the matching Gaussian has means \(\bar X,\bar Y\) under \(\rho\) and common covariance
\[
 K_*=\tfrac12(\operatorname{Cov}_\rho X+\operatorname{Cov}_\rho Y).
\]
It is nonsingular by absolute continuity. Let \(\mu\) be the resulting baseline, \(g=d\rho_Q/d\mu_Q\), and \(\nu=g(Q)\mu\). Matching gives, for every other model \(\nu'\),
\[
 K\!L(\rho\Vert\nu')=K\!L(\rho\Vert\nu)+K\!L(\nu\Vert\nu').
 \tag{3}
\]
Indeed, the log ratio of the two model densities is a sum of a function of parity, affine real terms and a common quadratic form in the two whitened variables, with matching integrals. If \(\nu'\) misses an occupied fiber both sides are infinite. Thus \(E=K\!L(\rho\Vert\nu)=E_\perp\). In particular
\[
 \tfrac12(|\bar X|^2+|\bar Y|^2)+\operatorname{tr}(K_*-I-\log K_*)+
 K\!L(\rho_Q\Vert\mu_Q)\le E_0 .
 \tag{4}
\]
Recenter and apply \(K_*^{-1/2}\) simultaneously to the whitened variables (equivalently translate and change both real axes). Reuse \(X,Y\) for these new coordinates. Now \(\nu\) has standard independent real coordinates, independent of its finite carrier. Set
\[
 F=\frac{d\rho}{d\nu},\qquad
 \Pi_i=\mathbb E_\nu[\,\cdot\mid L_i],\qquad F_i=\Pi_i F,
 \qquad \Phi(v)=v\log v-v+1 \quad(v\ge0),
\]
using the continuous value at zero and allowing \(i=D\) as well. We have \(\mathbb E_\nu[F\mid Q]=1\), and the integral of \(F-1\) against every linear function of \(X,Y\) and every
\[
 X^\top H X+Y^\top H Y-2\operatorname{tr}H,\qquad H=H^\top,
 \tag{5}
\]
vanishes.

Here are the finite-carrier facts used below. In the three-test case all test pairs are independent under uniform measure. For four tests under uniform measure, each of \(S_G,T_G,D_G\) is independent of \(Q\): for \(D\) use \(Q=D_G+T_G\bmod 2G\) and the uniform pair \(D_G,T_G\). Both \(P_G,N_G\) determine \(Q\). Their joint image is precisely the pairs with matching parity (solve \(2T_G=P_G-N_G\)), with uniform mass there. Thus they are independent conditional on \(Q\). Each axis is independent of each diagonal by unimodularity, so also conditionally independent given \(Q\), with uniform axis law. These conditional facts survive reweighting by \(g\), as do the unconditional uniform laws of the axes and output. In particular \(\|g-1\|_{L^1(\mu_Q)}\le\sqrt{2 E_0}\) by Pinsker.

For every row let \(v_i\in\mathbb R^2\) be its real coefficient vector in \(X,Y\) divided by its length, and write \(u=v_D\). Use the same formal vectors if \(d=0\). With \(P_v=vv^\top\), direct substitution gives
\[
 \sum_i w_i P_{v_i}=\gamma I_2+\delta P_u .
 \tag{6}
\]
For three tests the squared real row lengths are \(1,1,1\), and \(m\) for the output, with \(\det Q_0=3/4\). For four they are \(1,1,2,2\), and \(5\) for the output, with \(\det Q_0=1\). Hence the constants in the weighted log-density relation cancel by the defining formulas for \(\gamma\); the quadratic terms cancel by (6). In the finite factor the uniform constants cancel and the log tilt appears only on the joint and both diagonals, with \(w_P+w_N=\gamma\) in the four-test case. All relations hold on occupied fibers. Integrating the log-density relation gives the exact identity, writing all integrals against \(\nu\),
\[
 \mathcal D=\gamma E+\delta\int\Phi(F_D)-\sum_i w_i\int\Phi(F_i),
 \qquad E=\int\Phi(F).
 \tag{7}
\]
This proves model equality and the upper bound by Jensen, since the weights are positive.

We will need only
\[
 \|F_S\|_p,\|F_T\|_p\le C(B),\qquad p=15/4.
 \tag{8}
\]
To see the transfer from (1), compare the two baseline real axis laws in the original standardized coordinates: the old is standard, the new has covariance \(K_*\) and mean \(z\) with \(|z|^2\le 2E_0\) by (4). The finite axis law stays uniform. Also \(\|K_*-I\|_{\rm F}^2\le C E_0\) for small \(E_0\), by the scalar bound on each eigenvalue in (4). Write \(R\) for the old-to-new axis density ratio. For fixed \(q=44\), Gaussian integration gives
\[
 \log\int R^q\,d\mu_{0,i}
 =\tfrac q2\log\det K_*-\tfrac12\log\det\!\left[I-q(K_*^{-1}-I)\right]+O_q(|z|^2).
\]
Indeed the bracket is the new precision in the integral and remains above \(I/2\); the linear term has norm \(O_q(|z|)\) before completing the square. The first-order eigenvalue terms cancel, giving \(O_q(E_0)\) uniformly. Hölder applied to the integral of \((d\rho_i/d\mu_{0,i})^p R^{p-1}\) under the old law proves (8), since \(4(p-1)/(4-p)=44\). The comparison is unnecessary when \(d=0\).

## 3. Uniform spectral gap

Put
\[
 c_*=\gamma-1/1000,\qquad \lambda_i=w_i/c_* .
\]
We record exact uniform margins (all terminating decimals below are rational). For three tests \(m\ge3\). In fact \(m\) is odd by coprimality, is \(0\) or \(1\bmod3\), and \(m=1\) violates the exclusions, as seen from \(4m=(2a-b)^2+3b^2\). For \(m=3\) the three numerators multiplying \(\delta/m\) are a permutation of \(2,2,-1\), giving \(w_{\max}=2/3\), with \(\gamma>.79\) since \(3^{50}>2^{79}\). Otherwise \(m\ge7\), hence \(\gamma>6/7\) since \(7>(4/3)^6\). Each numerator lies between \(-m/3\) and \(m\), by completing squares (for example \(m+3ab=(a+b)^2\)). Therefore \(0<w_i\le1-\gamma/3\le5/7\) in this latter range. In both ranges \(\lambda_i\le .85\).

For four tests \(16/23<\gamma<7/10\) by \(5^7>2^{16}\), \(5^3<2^7\). All weights are positive, \(w_S\le w_T<.592,\ w_P<w_N\le .47\), and
\[
 (\lambda_S,\lambda_T,\lambda_P,\lambda_N)\le (.60,.86,.34,.68)
 \tag{9}
\]
componentwise. These bounds, not compactness of a set of outputs, give the uniformity in the theorem.

On \(L^2(\nu)\) let \(\mathcal K\) be the orthogonal sum of all functions of \(Q\), the real linear functions and the common trace quadratics (5). Define
\[
 \mathcal A(z)=\gamma\|z\|_2^2+\delta\|\Pi_D z\|_2^2-\sum_i w_i\|\Pi_i z\|_2^2 .
\]
For \(E_0\) sufficiently small, uniformly,
\[
 \mathcal A(z)\ \ge\ .001\|z\|_2^2-C\|\Pi_{\mathcal K}z\|_2^2 .
 \tag{10}
\]

**Finite modes.** The subspace of real-coordinate-only functions reduces each projection by the product structure. The centered functions of \(Q\) also reduce them: the diagonal projections fix such functions in the four-test case, and the other projections kill them. On the remaining complement the projected test signals have zero finite mean at each real row value; they also have zero conditional mean given \(Q\). For three tests their ranges are pairwise orthogonal by finite independence. For four tests the axis-versus-diagonal ranges are orthogonal for the same reason, and the two diagonal ranges are orthogonal by conditional independence given \(Q\) of the full diagonal rows, using orthogonal Gaussian directions. Only the two axes remain. Their correlation in absolute value is bounded by \(\|g-1\|_1\): relative to the independent axes the kernel of the finite correction is \(g(s+t\bmod 2G)-1\), whose absolute row and column averages both equal \(\|g-1\|_1\). Apply Cauchy–Schwarz with the absolute kernel, including the independent real axes. Thus the squared norm of the simultaneous test projections here is at most \(1+\|g-1\|_1\), by bounding the squared norm of the adjoint summation map. Dropping the positive output term and using \(w_{\max}\) proves the required gap on this complement.

**Real modes.** We give the calculation since the low-degree gap is important. In Gaussian degree \(n\), the row projection acts as
\[
 (P_{v_i}\otimes I_d)^{\otimes n}
 \quad\text{on }\operatorname{Sym}^n(\mathbb R^2\otimes\mathbb R^d).
\]
Indeed the homogeneous terms of \(\exp(t\cdot Z-|t|^2/2)\) for \(Z=(X,Y)\) realize the symmetric tensor inner products up to the standard factorial normalization, by multiplying two exponentials and integrating. Conditional expectation projects the parameter \(t\) orthogonally. The terms are complete since a function orthogonal to the polynomials has zero Gaussian-weighted Laplace transform, by Cauchy–Schwarz and its power series, hence vanishes by Fourier uniqueness. Reorder the tensor factors: the row acts on the planar slots by projection onto \(v_i^{\otimes n}\) and is the identity on the spatial slots. We can therefore check the gap on the planar tensor space, where the complement of its symmetric part has operator \(\gamma I\).

Degree one gives zero by (6). In degree two identify planar symmetric tensors with symmetric matrices and the Frobenius norm. The planar trace direction is killed by the defect operator by (6). Its tensor product with spatial factors, restricted to simultaneous symmetry, gives exactly (5): contraction with the identity in the planar slots leaves a symmetric spatial matrix. For a unit traceless symmetric matrix \(H\) in the plane,
\[
 \sum_i(v_i^\top H v_i)^2=3/4\quad\text{or}\quad 1
\]
for three or four tests, respectively, by using the equally spaced unoriented directions. Thus the gap off the trace follows from \(w_{\max}\), even ignoring the output.

For three tests in degrees \(n\ge3\) choose signs giving all planar inner products \(-1/2\) between distinct tests. The Gram matrix of their tensor powers has off-diagonal entries \((-1/2)^n\) and norm at most \(9/8\). Its weighted norm is at most \((9/8) w_{\max}\), strictly below \(c_*\) in each of the two ranges above. For four tests in degrees \(n\ge5\) the axis and diagonal pairs are each orthonormal and their cross-block has norm \(2^{-n/2}\) times \(\sqrt2\) in odd degree or \(2\) in even degree, at most \(1/4\). The weighted Gram norm is at most the larger eigenvalue of
\[
 \begin{pmatrix}.592&\sqrt{.592\cdot .47}/4\\
 \sqrt{.592\cdot .47}/4&.47\end{pmatrix},
\]
which is less than \(.68\).

For four tests in degrees \(n=3,4\), use the planar basis indexed by \(j=0,\dots,n\) consisting of the average of the words with \(j\) second coordinates. The matrix of the defect form minus \(.001\) times the squared norm is
\[
 A_{ij}=\frac{c_*\,1_{i=j}}{\binom ni}
 +\frac{\delta(-2)^{i+j}}{5^n}
 -w_S1_{i=j=0}-w_T1_{i=j=n}
 -\frac{w_P+(-1)^{i+j}w_N}{2^n}.
\]
It is affine in \(\gamma\). Here are the floors of \(10^4\) times the successive exact pivots, reproducible by starting at \(k=0\), recording \(A_{kk}\), replacing \(A_{ij}\) by \(A_{ij}-A_{ik}A_{kj}/A_{kk}\) for all \(i,j>k\), then increasing \(k\) until all pivots are recorded:

| \(n\) | \(\gamma\) | floored scaled pivots |
|---|---|---|
| 3 | \(16/23\) | 2014, 1510, 1510, 1466 |
| 3 | \(7/10\) | 2039, 1519, 1513, 1492 |
| 4 | \(16/23\) | 2429, 1312, 715, 1503, 1618 |
| 4 | \(7/10\) | 2457, 1321, 719, 1506, 1653 |

Positivity at both endpoints proves the gap throughout. Constants are included among functions of \(Q\). This proves (10).

## 4. Crossing estimates for rare large marginal values

The proof must accommodate spikes of the joint density even when its second moment is infinite. In this section fix \(0<\tau\le1/8\), and set
\[
 A_i=\{|F_i-1|>\tau\},\qquad V_i=1+1_{A_i}(F_i-1).
\]
Let \(C_\times\) be the event that at least two tests are in \(A_i\) in the three-test case; in the four-test case require at least two tests, including at least one axis. We claim that for an absolute \(\zeta>0\), say \(1/100\),
\[
 \nu(C_\times)+\int_{C_\times}\prod_i V_i^{\lambda_i}
 \le C(B,\tau) E^{1+\zeta} .
 \tag{11}
\]
Here and below it suffices to assume \(0<E\le E_0\le1\) with the preceding smallness conditions. The case \(E=0\) was settled by (7).

**Product estimates.** We recall a short proof of the Gaussian product inequality used here. For unit directions \(v_i\) and reciprocal exponents \(0<z_i\le1\) with \(\sum z_i P_{v_i}\le I\), the integral of a product of nonnegative functions of the standardized Gaussian rows is at most the product of their \(L^{1/z_i}\) norms. For bounded smooth positive functions \(f_i\) bounded away from zero with bounded derivatives, replace them by
\[
 f_{i,t}=(\mathsf P_t f_i^{1/z_i})^{z_i}
\]
where \(\mathsf P_t\) is the standard Ornstein–Uhlenbeck semigroup (evaluate at \(e^{-t}x+\sqrt{1-e^{-2t}}\,Z\) and average over a standard normal \(Z\)). Their derivatives in time equal the Gaussian generator \(\Delta-x\cdot\nabla\) applied to them plus \((1/z_i-1)|\nabla f_{i,t}|^2/f_{i,t}\). Differentiate the product integral and integrate by parts in the joint Gaussian. With \(b_i=\nabla\log f_{i,t}\) at the corresponding rows, the resulting integrand is the product times
\[
 \sum_i |b_i|^2/z_i-\left|\sum_i v_i\otimes b_i\right|^2\ge0,
\]
since the synthesis map with columns \(\sqrt{z_i}v_i\) is contractive. The limit at infinity gives the inequality, extended by truncation, smooth approximation and Fatou.

We also use the product inequality for finite variables when \((z_i)\) is in the convex hull of indicators of independent subfamilies. This follows by Hölder: apply it with the convex weights to products of \(f_i^{1/z_i}\) over those subfamilies. For pairwise independent variables the constraints \(0\le z_i\le1,\ \sum z_i\le2\) suffice, as their polytope has only integral vertices (a fractional entry can be perturbed unless the sum is tight, in which case there must be two). If the axis pair alone may fail independence, additionally impose \(z_S+z_T\le1\): combine them into one slot and then split each occurrence in that slot in the required proportions. For mixed rows, apply the finite inequality first at each real point, then the Gaussian inequality to the resulting norms. When conditioning on \(Q\) use the finite laws on the given fiber. No uniform lower bound on fiber masses is needed.

**Rare norms.** By Jensen and the pointwise lower bound for \(\Phi\) away from one,
\[
 \int 1_{A_i}(1+F_i)\le C_\tau E .
 \tag{12}
\]
For an axis and any reciprocal exponent below used for it, (8), (12) and interpolation give
\[
 \|1_{A_i}F_i^{\lambda_i}\|_{1/z_i}
 \le C(B,\tau) E^{z_i-(\lambda_i-z_i)_+/(p-1)} .
 \tag{13}
\]
Indeed if \(\lambda_i\le z_i\), bound the power \(\lambda_i/z_i\) by \(1+F_i\) after evaluation at \(F_i\); otherwise interpolate the first and \(p\)-th integrals on \(A_i\), noting \(\lambda_i/z_i\le p\) throughout. In four tests axis bounds are unchanged on conditioning on \(Q\), since the axis row is independent of \(Q\) under \(\nu\). For a diagonal we always choose \(z_i\ge\lambda_i\). In three tests its norm is bounded by \(C_\tau E^{z_i}\); in four tests the conditional bound is
\[
 m_i(Q)^{z_i},\qquad
 m_i(Q)=\mathbb E_\nu[1_{A_i}(1+F_i)\mid Q]\le2,
 \qquad \int m_i\le C_\tau E .
\]
The bound by two uses \(\mathbb E_\nu[F_i\mid Q]=1\) since each diagonal determines parity. Averaging the product of diagonal factors costs at most \(C_\tau E^{\min(1,\sum_{\rm diag} z_i)}\) by Hölder (reduce the exponents proportionally to sum to one if necessary, using \(m_i\le2\)).

**Choice of exponents.** Split a crossing according to the exact active tests \(i\) with \(A_i\) true, then drop constraints on inactive tests. The following choices apply only to the active tests. The probability bound uses the same calculation with powers zero.

* Three tests, two active: use \(z=.85,.40\), assigning the first to the diagonal if present. The Gaussian condition for a pair is \((1-z_1)(1-z_2)\ge |v_1\cdot v_2|^2 z_1z_2\), here with squared correlation \(1/4\). The power of \(E\) is at least \(1.25-.45/2.75\).
* Three tests, all active: use \(z_P=.85,\ z_S=z_T=.30\). The sum of the axis projectors has eigenvalue \(1/2\) along \(v_P\), \(3/2\) perpendicular to it. The power is at least \(1.45-1.10/2.75\).
* Four tests, only the axes active: use \(z_S=z_T=.75\) and integrate under the **untilted** baseline with the extra factor \(g(Q)\), using reciprocal exponent \(.50\) for this factor. The three finite variables \(S_G,T_G,Q\) are pairwise independent there, the real axes independent, and the extra cost at most \(B\) by (1). The power is at least \(1.50-.11/2.75\).
* Four tests, one active diagonal: condition on \(Q\); give the diagonal \(.68\) and a single active axis \(.48\), or two active axes \(.32\) each. For a pair the squared correlation is \(1/2\); with two axes their contribution to the Gaussian matrix is \(.32 I\). The powers are at least \(1.16-.38/2.75\) and \(1.32-.82/2.75\), respectively.
* Four tests, both diagonals active and at least one active axis: condition on \(Q\), use \(z_P=.34,\ z_N=.68\) and \(.32\) per active axis. Orthogonality of the diagonal directions verifies the Gaussian condition. The diagonals contribute power one after averaging, and each axis adds at least \(.32-.54/2.75\).

All the stated finite convex-hull conditions hold, and every resulting power exceeds \(1.01\). This proves (11).

## 5. From the gap to entropy

Unless explicitly subscripted, constants in this section are absolute. Choose \(0<\epsilon,\eta<1/8\) to be fixed small at the end. Use a finite list of more than \(5/\epsilon\) disjoint bands
\[
 (a,b],\qquad b\le1/8,\qquad a=\eta^2 b,
\]
for instance starting at \(b=1/8\) and taking the next upper endpoint equal to \(a/2\). Here \(a,b\) denote cutoffs, not the output integers. Write \(h=F-1,\ h_i=F_i-1\). There is a band with
\[
 \int_{\{a<|h|\le b\}}\Phi(F)
 +\sum_i\int_{\{a<|h_i|\le b\}}\Phi(F_i)\le\epsilon E
 \tag{14}
\]
by Jensen and disjointness. Set \(\tau=\eta b\) and use the events of §4 for this choice. All \(o(E)\) terms below are uniform as \(E_0\to0\) for fixed \(\epsilon,\eta,B\), since there are only finitely many bands and \(E\le E_0\).

Decompose \(h=s+t+\ell\) by restriction to \(|h|\le a,\ a<|h|\le b,\ |h|>b\) respectively. From \(\Phi(1+x)\ge c\min(x^2,|x|)\) for \(x\ge-1\),
\[
 \|s\|_\infty\le a,\quad \|s\|_2^2\le CE,\quad
 \|t\|_2^2\le C\epsilon E,\quad \|\ell\|_1\le CE/b .
 \tag{15}
\]
Put \(E_L=\int_{\{|h|>b\}}\Phi(F)\). Taylor's formula gives
\[
 E=\tfrac12\|s\|_2^2+E_L+O((a+\epsilon)E).
 \tag{16}
\]

**Removing the zero modes.** We claim
\[
 \|\Pi_{\mathcal K}s\|_2^2\le C(\epsilon+\eta^2)E+o(E).
 \tag{17}
\]
Indeed, \(\Pi_Q h=0\) for conditional expectation given \(Q\). Pair with \(\Pi_Qs\) and use (15) to bound \(\|\Pi_Qs\|_2^2\) by \(\|t\|_2\|\Pi_Qs\|_2+a\|\ell\|_1\). For a unit \(L^2\) linear-plus-trace test \(q\), \(\int h q=0\). Uniformly \(\int e^{c|q|}\le C\) for an absolute \(c>0\): diagonalize the centered quadratic part as \(\sum_j \alpha_j(Z_j^2-1)\) with independent standard normals and \(2\sum\alpha_j^2\le1\). The log moment generating function at small \(\pm u\) is bounded by \(C u^2\sum\alpha_j^2\) from the scalar formula \(-u\alpha_j-\tfrac12\log(1-2u\alpha_j)\); combine with the linear term by Cauchy–Schwarz. For \(R=(4/c)\log(1/E)\), splitting at \(|q|=R\) and using
\[
 v x\le\Phi(v)+e^x-1\quad(v\ge0)
 \tag{18}
\]
with \(x=c|q|/2\) above the cutoff yields
\[
 \left|\int\ell q\right|\le R\|\ell\|_1+C E+C e^{-cR/2}=o(\sqrt E).
\]
Here \(|\ell|\le F+1\) on the tail. Taking the supremum and using the \(L^2\) bound on \(t\) proves (17).

**Low marginal values.** For each test,
\[
 \int_{A_i^c}\Phi(F_i)
 \le\tfrac12\|\Pi_i s\|_2^2+C(\eta+\sqrt\epsilon)E .
 \tag{19}
\]
In fact the Taylor remainder costs \(O(\tau E)\) since \(\int_{A_i^c}h_i^2\le CE\). Factor \(h_i^2-(\Pi_i s)^2=(h_i+\Pi_i s)(\Pi_i t+\Pi_i\ell)\). On \(A_i^c\) the first factor has \(L^2\) norm \(O(\sqrt E)\) and supremum at most \(\tau+a\); use the former with \(t\), the latter with \(\ell\), by (15). For the output the convex tangent at \(1+\Pi_D s\) gives
\[
 \int\Phi(F_D)\ge\tfrac12\|\Pi_D s\|_2^2-C(\eta+\sqrt\epsilon)E .
 \tag{20}
\]
Indeed \(|\log(1+\Pi_D s)|\le2|\Pi_D s|\), so the tangent error against the other two components is bounded in the same way.

**High marginal values.** We prove
\[
 \sum_i w_i\int_{A_i}\Phi(F_i)
 \le c_* E_L+C(\epsilon+\eta)E+o(E).
 \tag{21}
\]
The left side is the integral of
\[
 Z=F\sum_i w_i\log V_i-\sum_i w_i(V_i-1).
\]
This uses conditional expectation; where \(V_i=0\) also \(F=0\) almost surely and the log contribution there means zero. The expression vanishes off \(A=\bigcup_i A_i\). On \(C_\times\), (18) gives
\[
 Z\le c_*\Phi(F)+c_*\prod_i V_i^{\lambda_i}+C .
\]
By (11) the last two terms cost \(o(E)\). Off \(C_\times\), if a single test is active, (18) bounds \(Z\) by \(w_i\Phi(F)\le c_*\Phi(F)\). This finishes the pointwise estimates for three tests.

For four tests, whenever only diagonal tests can be active, use (18) with \(\log(V_P V_N)\) at weight \(w_P\) and \(\log V_N\) at weight \(w_N-w_P\). Then
\[
 Z\le w_N\Phi(F)+w_P (V_P-1)(V_N-1).
\]
The product vanishes if either diagonal is inactive. To bound its **signed** integral, conditional independence given \(Q\) allows multiplication of its conditional means. Each mean \(\mathbb E_\nu[V_i-1\mid Q]\) for \(i=P,N\) is bounded in absolute value by \(\tau\) because \(\mathbb E_\nu[F_i\mid Q]=1\) and only values with \(|h_i|\le\tau\) have been removed. Further,
\[
 \int |V_i-1|\le C\epsilon E/\tau+CE/b
\]
by (14) on \(\tau<|h_i|\le b\) and the entropy bound on \(|h_i|>b\). Hence the full signed integral is bounded above by \(C(\epsilon+\eta)E\). Restricting to the complement of \(C_\times\) increases it by at most \(o(E)\). Indeed the negative part is at most \(V_P+V_N\), and for every row, with \(T_0=(\zeta/2)\log(1/E)\), (18) and (11) give
\[
 \int_{C_\times} F_i\le
 \frac{E+(e^{T_0}-1)\nu(C_\times)}{T_0}=o(E).
\]

We have thus bounded the integral by \(c_*\int_A\Phi(F)+C(\epsilon+\eta)E+o(E)\). The medium contribution to that entropy is at most \(\epsilon E\). The small contribution is at most \(Ca^2\nu(A)\le C(a/\tau)^2 E=C\eta^2 E\), using \(\nu(A)\le CE/\tau^2\). This proves (21).

Finally substitute (16), (19)–(21) into (7), then apply (10) and (17):
\[
 \mathcal D
 \ge \tfrac12\mathcal A(s)+(\gamma-c_*)E_L-C(\eta+\sqrt\epsilon)E-o(E)
 \ge .0005\|s\|_2^2+.001 E_L-C'(\eta+\sqrt\epsilon)E-o(E).
\]
Since (16) has absolute constants, first choose \(\epsilon,\eta\) sufficiently small, independently of everything else, and then \(\varepsilon_0(B)\) sufficiently small for the uniform little-oh terms and earlier bounds. This proves (2).

## 6. Two obstructions to dropping hypotheses

These examples concern uniform **coercivity**, not the sign of the unrestricted inequalities.

**A free second axis.** Take \(d=1\), the trivial finite group, and either configuration. In whitened coordinates let \(\rho\) be a mixture of \(N(0,I_2)\) with probability \(1-\theta\) and \(N(Rv,I_2)\) with probability \(\theta\), where \(R=\theta^{-1/4}\), \(\theta\downarrow0\), and \(v\) is a unit vector perpendicular to the row of the chosen controlled axis. That axis has likelihood ratio exactly one. With the untranslated baseline,
\[
 \theta R^2/2-H_{\rm bin}(\theta)\le E_0\le\theta R^2/2
\]
by the relative entropy chain rule, since the mixing bit has entropy \(H_{\rm bin}\). Matching uses mean \(\theta Rv\) and common scalar variance \(k=1+\theta(1-\theta)R^2/2\). The correction in (3) is
\[
 \theta^2 R^2/2+k-1-\log k=o(\theta R^2).
\]
Thus \(E_\perp\sim\theta R^2/2\to0\). Every row and joint entropy increment over baseline lies between zero and \(H_{\rm bin}(\theta)\) by conditioning on the bit. Consequently \(|\mathcal D|=O(H_{\rm bin}(\theta))=o(E_\perp)\).

**Uncontrolled parity.** Take four tests, \(d=0\), \(G=\mathbb F_2^n\), \(M=|G|\to\infty\), and \(U\) uniform on \(G\). Fix any finite \(p_0>1\), choose \(1-1/p_0<\alpha<1\), and let
\[
 \theta=(\log M)^{-2},\qquad \beta=M^{-\alpha},\qquad x=\beta/\theta .
\]
For large \(M\), give \(Q\) mass \(\theta\) at zero, uniform on the other points with total mass \(1-\theta\). Given \(Q\ne0\) let \(S\) be uniform; given \(Q=0\) give \(S\) law \((1-x)U+x\delta_0\). Set \(T=Q-S\). Both axes have law \((1-\beta)U+\beta\delta_0\), with likelihood \(L^{p_0}\) norms tending to one, since \(\beta^{p_0}M^{p_0-1}\to0\). But \(\|g\|_2^2\ge M\theta^2\to\infty\).

Write \(J(y)=K\!L((1-y)U+y\delta_0\Vert U)\). The exact formula
\[
 J(y)=\left(y+\frac{1-y}{M}\right)\log(1+(M-1)y)
 +(1-1/M)(1-y)\log(1-y)
\]
gives \(J(y)\sim y\log(My)\) at \(y=x,\beta\). Matching the parity law gives
\[
 E_\perp=\theta J(x)\sim J(\beta),\qquad
 E_0=E_\perp+\theta\log(M\theta)+(1-\theta)\log\frac{1-\theta}{1-1/M}\to0 .
\]
Here \(P=N=Q,\ D=S\), so the diagonal relative entropies against the fitted model vanish. As \(w_S+w_T=1\), (7) gives
\[
 \mathcal D=\gamma(E_\perp-J(\beta))=o(E_\perp).
\]
Taking \(p_0=4\) already demonstrates the obstruction.

## Context and limits

The normalization, fixed weights and global sharpness interpretation are from [W][W]. The Gaussian product inequality and Hermite decomposition are classical and were included to specify exactly what is used. The local argument is for a signed entropy defect, with simultaneous projection spikes controlled by different exponents on different crossing patterns. The separate roles of the axes and parity are essential to this formulation. See also the current [3b][B] and [3c][C] catalogues for global combinatorial bounds; numerical bounds and conditional-copy certificates there are not inputs to this result. No priority assertion, unrestricted upper bound, or resolution of a combinatorial conjecture is made here.

[W]: https://github.com/blakestone-x/math/blob/b52d2bc2a88a27da3c196faacd7a9640cf49cc1c/Katz-Tao/fixed-weight-sharpness-and-gaussian-lattice-optimizers-3482/theorem.md
[B]: https://teorth.github.io/optimizationproblems/constants/3b.html
[C]: https://teorth.github.io/optimizationproblems/constants/3c.html
