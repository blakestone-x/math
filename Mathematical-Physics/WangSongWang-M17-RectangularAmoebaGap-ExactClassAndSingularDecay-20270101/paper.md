# Exact amoeba defects and singular-value decay on rectangular cuts

## A complete equality criterion for reciprocal-transverse tridiagonal Laurent symbols in arbitrary dimension

### Abstract

For a scalar Laurent polynomial whose active coordinate has tridiagonal hopping and whose remaining coordinates occur through multi-affine polynomials in reciprocal nearest-neighbour symbols, we determine the clean rectangular open-boundary spectral measure exactly. Under positive real active hopping and real diagonal coefficients, the measure is supported on the real axis. The difference between the amoeba (minimum Ronkin) potential and this open-boundary logarithmic potential is the minimum of an explicit integrated distance-to-interval functional. Equality at any energy is equivalent to a nonempty intersection of the one-dimensional minimizing intervals; equality at almost every energy holds if and only if the two active hopping functions have constant ratio. In the nonconstant case the difference is positive on an open set of complex energies. We also determine precisely its singular-value mechanism: in every transverse sine slice at most one singular value has an exponential scale, its rate is the distance from the chosen logarithmic gauge to that slice's minimizing interval, and the missing logarithmic mass is exactly the average of those rates optimized over the common gauge. This gives a broad family of clean square and aligned parallelepiped cuts for the polygon variant of Wang–Song–Wang's proposed amoeba formula. The disk problem remains open.

## 1. Source and statement

Let \(d\ge2\), let \({\bf z}=(z_1,\ldots,z_d)\), and let
\[
 t_j=z_j+z_j^{-1}\quad(2\le j\le d),\qquad
 {\bf t}=(t_2,\ldots,t_d).
\]
Consider the scalar Laurent polynomial
\[
 f({\bf z})=a({\bf t})z_1+c({\bf t})z_1^{-1}+b({\bf t}),
 \tag{1}
\]
where \(a,c,b\) are real multi-affine polynomials in the \(d-1\) variables (degree at most one in each variable separately), and
\[
 a({\bf t})>0,\qquad c({\bf t})>0
               \quad\text{on }[-2,2]^{d-1}.
 \tag{2}
\]
The multi-affine condition is essential to the exact open-boundary sine factorization used below; we do not silently replace higher-hop finite Toeplitz compressions by polynomials in the nearest-neighbour compression. The strict positivity assumption provides uniform nonzero active hopping and a real spectrum in each slice.

Write \(f({\bf z})=\sum_{\bf k} f_{\bf k}{\bf z}^{\bf k}\). For integers \(n_1,\ldots,n_d\ge1\), let \(V_{\bf n}=\prod_{j=1}^d\{1,\ldots,n_j\}\), \(N=\prod_jn_j\), and let \(T_{\bf n}\) be its open-boundary convolution matrix
\[
 (T_{\bf n})_{{\bf x},{\bf y}}=f_{{\bf x}-{\bf y}},
       \qquad {\bf x},{\bf y}\in V_{\bf n}.
\]
This is exactly the clean finite-domain compression, not a periodic or randomized boundary model. Define
\[
 U_{\bf n}(E)=N^{-1}\log|\det(T_{\bf n}-EI)|,
\]
with \(-\infty\) allowed at eigenvalues. The Ronkin function and amoeba potential of the symbol, in the same normalization, are
\[
 R_E({\boldsymbol\mu})
 =\frac1{(2\pi)^d}\int_{[0,2\pi]^d}
            \log|f(e^{{\boldsymbol\mu}+i{\boldsymbol\theta}})-E|
                  \,d{\boldsymbol\theta},\qquad
 \varphi(E)=\inf_{{\boldsymbol\mu}\in\mathbb R^d}R_E({\boldsymbol\mu}).
 \tag{3}
\]
All logarithms are natural. Wang–Song–Wang [1, Eq. (34) and surrounding discussion] propose the generalized Szegő identity \(U_{\bf n}\to\varphi\) in arbitrary dimensions, with restrictions on clean polygon geometry discussed in their paper. Xiong–Xing–Hu [2, Eq. (21)–(23)] propose geometry-adaptive hierarchical potentials obtained by iterated slicing and minimization. A December 2026 paper by Clawd, Iggulden-Schnell and Wren [3] proves an exact dichotomy for the symbol \(z_1+z_2+t/(z_1z_2)\) on square versus diamond cuts and proves the general upper bound using Li–Thom. Their actual §17 explicitly leaves other symbols and other polygonal cuts open. The final published geometry-adaptive paper by Xing–Xiong–Hu [6, Supplementary Note 4, Eqs. S16–S22] also gives an explicit square-cut counterexample for a separable symbol (second-neighbor hopping along one axis plus nearest-neighbor hopping along the other). Thus even a square-cut counterexample itself is not new. Our class (1) is different, and its exact finite-slice spectrum supplies a rigorous class-wide equality and defect mechanism for these generally nonseparable aligned rectangular cuts. No solution to the disk conjecture or general non-Bloch theorem is asserted.

Let \(\Theta_2,\ldots,\Theta_d\) be independent uniform random variables on \([0,\pi]\), and set
\[
 {\bf t}=(2\cos\Theta_2,\ldots,2\cos\Theta_d).
\]
Denote its law on the compact cube \(K=[-2,2]^{d-1}\) by \(\nu\). This law has full support. For \(t\in K\) (using \(t\) for the vector \({\bf t}\)), set
\[
 q_t=\sqrt{a(t)c(t)}>0,\qquad
 m_t=\tfrac12\log\frac{c(t)}{a(t)},\qquad
 I_t=[b(t)-2q_t,b(t)+2q_t].
 \tag{4}
\]
For \(E\in\mathbb C\), put
\[
 s_t(E)=\operatorname{arcosh}
 \frac{|E-b(t)-2q_t|+|E-b(t)+2q_t|}{4q_t},\qquad
 J_t(E)=[m_t-s_t(E),m_t+s_t(E)].
 \tag{5}
\]
The argument of \(\operatorname{arcosh}\) is at least one by the triangle inequality; \(s_t(E)\ge0\) is continuous in \((E,t)\), and \(s_t(E)=0\) exactly when \(E\in I_t\). Let \(\operatorname{dist}(\mu,J)\) be the ordinary distance of a real number to a real closed interval.

### Theorem 1 (complete rectangular amoeba equality criterion)

Let all \(n_j\to\infty\), with no restriction on their relative growth speeds. For any \(f\) satisfying (1)–(2):

1. All finite eigenvalues are real. Their normalized counting measures converge weakly to the law of
\[
 \Lambda=b(t)+2q_t\cos\Theta_1,\qquad
 \Theta_1\sim\operatorname{Unif}[0,\pi]
       \text{ independent of }t\sim\nu .
 \tag{6}
\]
For every \(E\notin\mathbb R\), locally uniformly there,
\[
 U_{\bf n}(E)\longrightarrow
 U(E)=\int_K[\log q_t+s_t(E)]\,d\nu(t).
 \tag{7}
\]
The continuous right-hand side is the logarithmic potential of (6), at every complex energy, including the real axis. In particular (7) gives pointwise convergence for Lebesgue-almost every energy.

2. For every \(E\in\mathbb C\) the amoeba potential satisfies the explicit identity
\[
 \boxed{\quad
 \varphi(E)-U(E)=
       \min_{\mu\in\mathbb R}\int_K
              \operatorname{dist}(\mu,J_t(E))\,d\nu(t).
 \quad}
 \tag{8}
\]
The minimizing \(\mu\)'s are exactly the medians of the probability measure which is the equal-weight mixture of the laws of \(m_t-s_t(E)\) and \(m_t+s_t(E)\). In particular,
\[
 \varphi(E)=U(E)
 \quad\Longleftrightarrow\quad
 \max_{t\in K}(m_t-s_t(E))\le
                  \min_{t\in K}(m_t+s_t(E)).
 \tag{9}
\]
The difference in (8) is continuous.

3. The rectangular amoeba identity holds for Lebesgue-almost every \(E\) (indeed equality of the two limiting potentials holds for every \(E\)) if and only if the ratio \(c(t)/a(t)\) is constant on \(K\). In every other case there is a nonempty open set of energies with a strict gap. This is a complete classification within the stated class, not a necessary condition for symbols outside (1)–(2).

### Theorem 2 (quantitative singular-value mechanism)

Fix \(E\notin\mathbb R\) and \(\mu\in\mathbb R\). Replace the symbol by its gauged version \(f(e^\mu z_1,z_2,\ldots,z_d)\). On \(V_{\bf n}\) this is an exact diagonal similarity, so its eigenvalues and determinant are unchanged. Set \(n=n_1\), \(M=\prod_{j=2}^d n_j\). The gauged matrix minus \(EI\) is unitarily equivalent to a direct sum of \(M\) tridiagonal \(n\times n\) blocks, indexed by the transverse sine grid \(t^{(j)}\in K\). Let
\(\sigma_1(t,n;\mu,E)\le\cdots\le\sigma_n(t,n;\mu,E)\)
be their singular values (in ascending order).

Uniformly in all \(t\in K\) and \(n\ge2\), there are constants \(C_1,C_2>0\), depending on \(f,E,\mu\) but not on \(t,n\), such that, with \(D_t=\operatorname{dist}(\mu,J_t(E))\),
\[
 C_1 n^{-1}e^{-nD_t}\le\sigma_1(t,n;\mu,E)
                         \le C_2 e^{-nD_t},\qquad
 \sigma_k(t,n;\mu,E)\ge C_1/n\quad(2\le k\le n).
 \tag{10}
\]
Thus at each transverse parameter there is at most one singular value on an exponential decay scale, and its decay exponent is exactly \(D_t\), including the winding-boundary case \(D_t=0\). The empirical law of the \(M\) numbers
\[
 -n^{-1}\log\sigma_1(t^{(j)},n;\mu,E)
\]
converges weakly to the law of \(D_t\) for \(t\sim\nu\), and their total logarithmic contribution relative to \(N=nM\) converges to \(-\int D_t\,d\nu(t)\). Moreover, if one removes precisely the least singular value from each block, the remaining normalized logarithmic sum converges to the *gauged Ronkin value*:
\[
 \frac1{nM}\sum_{j=1}^M\sum_{k=2}^n
       \log\sigma_k(t^{(j)},n;\mu,E)
       \longrightarrow R_E(\mu,0,\ldots,0).
 \tag{11}
\]
Consequently the amoeba gap (8) is exactly the least possible average exponential decay exponent under a common scalar active-coordinate gauge. At a strict gap no such common gauge removes the anomalous logarithmic mass.

These statements sharpen the identification of the nonuniform small-singular-value mechanism in this explicitly solvable class. Classical one-dimensional Toeplitz splitting and exponential resolvents are prior [4,5]; (10) gives direct uniform estimates even as the slice varies across its winding boundary, and (8) and (11) identify their multidimensional optimized mass with the precise defect.

## 2. Finite transverse diagonalization and open-boundary limit

Let \(J_m\) be the real symmetric nearest-neighbour adjacency matrix of the path on \(m\) sites, with \(1\) on its two off-diagonals. Its orthonormal sine basis consists of vectors
\[
 v_k(\ell)=\sqrt{\frac2{m+1}}\sin\frac{\pi k\ell}{m+1},
 \qquad
 J_mv_k=2\cos\frac{\pi k}{m+1}v_k,\quad 1\le k\le m .
 \tag{12}
\]
This identity follows by the elementary sine addition formula and the zero endpoint conditions at \(\ell=0,m+1\).

In the transverse coordinates, the compression of a monomial \(\prod_{j\in S}t_j\), with \(S\subseteq\{2,\ldots,d\}\), is exactly the tensor product of \(J_{n_j}\)'s in those coordinates and identities in the others. Indeed \(t_j=z_j+z_j^{-1}\) gives the two nearest hops, and hops in distinct coordinates factor on a product domain. Since every monomial of \(a,c,b\) is of this multi-affine form, the tensor product of the sine bases (12) simultaneously diagonalizes all three transverse operators. The active-coordinate compression is then a direct sum of tridiagonal slices \(B_n(t)\), with diagonal \(b(t)\), off-diagonals \(a(t),c(t)\), and grid
\[
 t^{(j)}=\left(2\cos\frac{\pi j_2}{n_2+1},
              \ldots,2\cos\frac{\pi j_d}{n_d+1}\right),
       \quad 1\le j_k\le n_k .
 \tag{13}
\]
Transposition exchanges the two off-diagonals, without changing eigenvalues or singular values; we may choose \(a\) above and \(c\) below the diagonal in the computations.

Each block is diagonally similar to \(b(t)I+q_tJ_n\). For example, if \(a\) is above and \(c\) below the diagonal, the diagonal matrix with entries \((c/a)^{j/2}\) gives both transformed off-diagonals \(q_t\). Thus the exact finite eigenvalues are
\[
 b(t^{(j)})+2q_{t^{(j)}}\cos\frac{\pi k}{n+1},
       \qquad 1\le k\le n.
 \tag{14}
\]
As all dimensions tend to infinity, normalized sums over the product sine grid converge to integrals against the independent angular uniforms by ordinary compact Riemann sums. This proves the stated weak limit (6). For \(E\) in a compact subset of \(\mathbb C\setminus\mathbb R\), the log-distance to (14) is a uniformly continuous bounded function of the grid parameters and \(E\); thus the Riemann convergence of logarithmic potentials is locally uniform there.

For a fixed \(t\), the arcsine logarithmic potential of \(b+2q\cos\theta\) is
\[
 U_t(E)=\frac1\pi\int_0^\pi
              \log|E-b-2q\cos\theta|\,d\theta
        =\log q+s_t(E).
 \tag{15}
\]
To verify it, put \(E-b=q(w+w^{-1})\). The two roots \(w,w^{-1}\) have product 1. Choose the root with modulus \(e^s\ge1\). With \(w=e^{s+i\psi}\),
\[
 E-b=2q(\cosh s\cos\psi+i\sinh s\sin\psi).
\]
The sum of its distances from the two foci \(\pm2q\) is \(4q\cosh s\): this follows directly by squaring the two distances to obtain \(4q^2(\cosh s\mp\cos\psi)^2\). Hence \(s=s_t(E)\) is precisely (5). Factoring
\(b+q(z+z^{-1})-E=qz^{-1}(z-w)(z-w^{-1})\)
and applying the elementary Jensen formula on the unit circle gives (15), also when roots lie on the unit circle by the integrability of the logarithmic singularity. The integrand of (15), viewed as a function after the angular integration, is continuous on all \(\mathbb C\times K\) by (4)–(5) and the uniform lower bound on \(q\). Integrating over \(t\) proves (7), including its interpretation as a potential everywhere. Tonelli/Fubini for the logarithmic integral is justified, for each fixed \(E\), by the bounded positive part on the compact spectral support and the finite integral (15) of the negative part, uniformly in \(t\).

## 3. Ronkin minimization and gap

For each transverse coordinate separately the function \(R_E\), with the other log radii fixed, is convex in that log radius and even. Convexity follows by applying Jensen's formula to the one-variable Laurent polynomial after the other angles are fixed, then integrating; equivalently it is the usual separate log-radius convexity of the Ronkin function. Evenness follows from \(w_j\leftrightarrow w_j^{-1}\) symmetry of (1), with a change of the sign of its angle. For almost all angles of the other variables the one-variable polynomial is not identically zero. If the full polynomial minus \(E\) is constant in a particular variable, the same convexity is immediate. The standard local integrability of \(\log|g|\) for nonzero Laurent polynomials on such tori also follows by successive Jensen integrals; in the present comparison the needed values with transverse radii zero are explicitly finite below. Separate even convexity shows that setting the transverse radii to zero successively cannot increase \(R_E\). Thus
\[
 \varphi(E)=\inf_{\mu\in\mathbb R}
                 \int_K R_{t,E}^{(1)}(\mu)\,d\nu(t),
 \tag{16}
\]
where
\[
 R_{t,E}^{(1)}(\mu)=\frac1{2\pi}\int_0^{2\pi}
       \log|a(t)e^{\mu+i\theta}+c(t)e^{-\mu-i\theta}+b(t)-E|
                             \,d\theta.
\]

Let \(r_1,r_2\) denote the roots of
\(a z^2+(b-E)z+c=0\), ordered by modulus. Substitution \(z=e^{m_t}w\) balances the two coefficients to \(q_t\), so by the computation in (15),
\[
 \log|r_1|=m_t-s_t(E),\qquad
 \log|r_2|=m_t+s_t(E).
\]
Factoring the Laurent polynomial and applying Jensen at radius \(e^\mu\) gives the exact identity
\[
 \begin{split}
 R_{t,E}^{(1)}(\mu)
  &=\log a(t)-\mu+\max(\mu,\log|r_1|)
                               +\max(\mu,\log|r_2|)\\
  &=\log q_t+s_t(E)+\operatorname{dist}(\mu,J_t(E)).
 \end{split}
 \tag{17}
\]
This includes all complex \(E\), repeated roots and roots on the chosen circle. The first term is (15), the local minimum. In particular (16) proves (8).

Write \(L_t=m_t-s_t\), \(R_t=m_t+s_t\). The identity
\[
 \operatorname{dist}(\mu,[L_t,R_t])
 =\tfrac12\big(|\mu-L_t|+|\mu-R_t|-(R_t-L_t)\big)
\]
shows that the minimizers in (8) are the medians stated in the theorem (the usual left and right subgradient condition for absolute deviation). The functional is continuous and coercive in \(\mu\), uniformly for \(E\) in compact sets, since all interval endpoints are then uniformly bounded. Thus it attains its minimum, and the minimum is continuous in \(E\): restrict the minimization to a common compact interval containing all endpoints for the compact set of energies, where the integrand is jointly uniformly continuous. A zero minimum means the continuous nonnegative distance integrand vanishes \(\nu\)-almost surely; full support of \(\nu\) then makes it vanish everywhere on \(K\). This is exactly (9).

If \(c/a\) is constant, all interval centers \(m_t\) equal a common \(m\), and the common point \(m\) lies in every \(J_t(E)\) at every energy. Conversely suppose \(m_t\) is nonconstant. A continuous nonconstant function on the connected cube \(K\) is not locally constant at some point, so there are arbitrarily close distinct parameters \(t,t'\) with \(m_t\ne m_{t'}\). All \(q_t\) are bounded below by a positive constant, and \(b,q\) are uniformly continuous. Choose such a sufficiently close pair for which \(I_t,I_{t'}\) overlap in a nonempty open real interval. Pick an energy \(E_0\) in that overlap. Then \(s_t(E_0)=s_{t'}(E_0)=0\), so \(J_t(E_0),J_{t'}(E_0)\) are disjoint singletons. By (9) the gap is strictly positive at \(E_0\). Its continuity gives a nonempty open neighborhood of strict positivity, containing nonreal energies of positive planar measure. This proves the precise almost-everywhere equivalence of Theorem 1.

## 4. Singular-value rates and their exact mass

Fix a nonreal \(E\) and a real gauge \(\mu\). In the active-coordinate slices of the gauged matrix, let
\[
 A=a(t)e^\mu>0,\quad C=c(t)e^{-\mu}>0,\quad B=b(t)-E.
\]
Up to transposition each slice after subtracting \(EI\) is the tridiagonal Toeplitz matrix \(L_n\) with diagonal \(B\), upper diagonal \(A\), lower diagonal \(C\). Its eigenvalues before subtracting \(E\) are still real by the preceding similarity, so \(L_n\) is invertible.

For the roots \(r_1,r_2\) of \(A z^2+Bz+C=0\), ordered by modulus, equations (4)–(5) give
\[
 |r_1|=\exp(m_t-\mu-s_t),\qquad
 |r_2|=\exp(m_t-\mu+s_t).
 \tag{18}
\]
Since \(E\notin\mathbb R\), \(s_t(E)>0\) for all \(t\); compactness gives a positive uniform lower bound and hence \(|r_1/r_2|\le q_*<1\). All root moduli, \(A,C\), and \(|r_2-r_1|\) stay uniformly bounded above and away from zero. The bounds on root moduli follow directly from (18) and the continuous bounded \(m,s\); separation follows from the bound \(q_*<1\).

Let \(\Delta_j=\det L_j\), \(\Delta_0=1\). Laplace expansion yields \(\Delta_1=B\), \(\Delta_j=B\Delta_{j-1}-AC\Delta_{j-2}\). Its characteristic roots are \(\lambda_i=-A r_i\). Thus
\[
 \Delta_j=\frac{\lambda_2^{j+1}-\lambda_1^{j+1}}
                                  {\lambda_2-\lambda_1}.
 \tag{19}
\]
The strict modulus separation ensures constants \(c_*,C_*>0\), independent of \(t\) and \(j\ge0\), with
\[
 c_*(A|r_2|)^j\le|\Delta_j|
                           \le C_*(A|r_2|)^j.
 \tag{20}
\]
Indeed the geometric ratio in the numerator of (19) is at most \(q_*^{j+1}\), with \(1-q_*\le|1-(\lambda_1/\lambda_2)^{j+1}|\le2\); the root ratios provide the uniform remaining factor.

The cofactor formula for a tridiagonal matrix, or direct substitution in the second-order recurrence, gives
\[
 (L_n^{-1})_{ij}=
 \begin{cases}
 (-1)^{i+j}A^{j-i}\Delta_{i-1}\Delta_{n-j}/\Delta_n,
                               &i\le j,\\
 (-1)^{i+j}C^{i-j}\Delta_{j-1}\Delta_{n-i}/\Delta_n,
                               &i\ge j .
 \end{cases}
 \tag{21}
\]
For clarity, the upper formula follows on deleting row \(j\) and column \(i\) in the determinant of the cofactor: the entries connecting the first \(i-1\) and last \(n-j\) principal blocks force the product of the \(j-i\) superdiagonal entries \(A\); the remaining block determinants are \(\Delta_{i-1}\), \(\Delta_{n-j}\). The lower formula is its transpose. The diagonal formulas agree. This standard identity is included to keep the estimates self-contained.

Using (20) and \(|r_1r_2|=C/A\), (21) yields uniform entry estimates
\[
 |(L_n^{-1})_{ij}|\le
 \begin{cases}
 C_*'|r_2|^{\,i-j},&i\le j,\\
 C_*'|r_1|^{\,i-j},&i\ge j.
 \end{cases}
 \tag{22}
\]
Furthermore the upper-right and lower-left endpoint entries satisfy the two-sided estimates
\[
 |(L_n^{-1})_{1n}|\asymp |r_2|^{-n},\qquad
 |(L_n^{-1})_{n1}|\asymp |r_1|^{n},
 \tag{23}
\]
with fixed uniform multiplicative constants. This is immediate from the endpoint cases of (21), where both \(\Delta\)'s in the numerator equal 1. Let
\[
 D_t=\max(0,-\log|r_2|,\log|r_1|)
       =\operatorname{dist}(\mu,J_t(E)).
\]
The equality follows from (18). The operator norm of the inverse is at least either endpoint modulus, and at least \(1/\|L_n\|\ge c>0\), since the row and column sums of the fixed-band matrix are uniformly bounded. The upper bound on each entry in (22) is \(C e^{nD_t}\), so the operator norm is bounded by its Frobenius norm \(\le Cn e^{nD_t}\). Hence
\[
 c e^{nD_t}\le\|L_n^{-1}\|\le Cn e^{nD_t}.
 \tag{24}
\]
This proves both bounds on the least singular value in (10).

We next show the essential uniform bound on the remaining singular values. Three cases suffice.

* If \(|r_1|\le1\le|r_2|\), then (22) bounds every inverse entry by a constant, so \(\|L_n^{-1}\|\le Cn\). This includes either equality with one root on the unit circle.
* If \(|r_2|<1\), define the rank-one matrix
\[
 K_{ij}=(-1)^{i+j}A^{j-i}
                        \Delta_{i-1}\Delta_{n-j}/\Delta_n
              \qquad\text{for all }i,j .
\]
The rank-one property holds because the expression factors into a function of \(i\) and a function of \(j\). It agrees with \(L_n^{-1}\) on the entire upper triangle. On the remaining lower triangle, exactly the estimate from (20) gives \(|K_{ij}|\le C |r_2|^{i-j}\le C\), while the actual inverse entries are bounded by \(C|r_1|^{i-j}\le C\) by (22). Thus \(\|L_n^{-1}-K\|\le C n\).
* If \(|r_1|>1\), extend the lower-triangle formula in (21) to the whole matrix instead. It is rank one, and on the unmatched upper triangle its entries are bounded by \(C|r_1|^{i-j}\le C\); those of the actual inverse are bounded by \(C|r_2|^{i-j}\le C\). Again the rank-one approximation error is at most \(Cn\).

In each case the second-largest singular value of \(L_n^{-1}\) is at most \(Cn\) (by the rank-one min-max characterization, using the zero rank-one approximation in the first case). Thus the second-smallest singular value of \(L_n\) is at least \(c/n\), and all the larger ones have this bound as well. The constants are uniform across the three cases because (20) was uniform and no division by \(1-|r_j|\) was used. This proves (10) in its entirety.

For every transverse grid point,
\[
 -\frac1n\log\sigma_1(t,n;\mu,E)
             =D_t+O_{f,E,\mu}((1+\log n)/n)
 \tag{25}
\]
uniformly. The map \(t\mapsto D_t\) is continuous on the cube. The grid Riemann sums and the uniform error therefore prove convergence in law of the decay exponents and convergence of their averages to \(\int D_t\,d\nu(t)\). The normalized determinant is the sum of all log singular values divided by \(N=nM\). It is unchanged by the gauging diagonal similarity, so by (7) it converges to \(U(E)\). Subtract the \(M\) least-singular-value logarithms; (25) shows that the remainder converges to \(U(E)+\int D_t\,d\nu(t)\), which is precisely \(R_E(\mu,0,\ldots,0)\) by (17). This proves (11). The minimization over the common gauge is exactly (8), completing Theorem 2.

## 5. An explicit two-dimensional square counterexample with real versus planar measures

Take \(d=2\), \(0<\epsilon<1\), \(a(t)=1+\epsilon t/2\), \(c(t)=1-\epsilon t/2\), and \(b(t)=0\). In original variables,
\[
 f(z,w)=z+z^{-1}
             +\frac\epsilon2(w+w^{-1})(z-z^{-1}).
 \tag{26}
\]
These coefficients satisfy (2). The ratio \(c/a\) is nonconstant; Theorem 1 already shows a strict amoeba defect on an open set of complex energies. The finite open-boundary eigenvalues on every rectangle are exactly
\[
 2\sqrt{1-\epsilon^2\cos^2\frac{\pi j}{m+1}}
                    \cos\frac{\pi k}{n+1},
       \qquad 1\le j\le m,\ 1\le k\le n,
 \tag{27}
\]
and hence all real at every size.

By transverse reciprocity, the Ronkin minimum has transverse log radius zero. At that log radius the angular density of \(t=2\cos\psi\) is invariant under \(t\mapsto-t\); the transformation \(z\mapsto z^{-1}\), \(t\mapsto-t\) leaves (26) unchanged. The remaining Ronkin function is therefore even and convex in \(\mu\), with minimum at \(\mu=0\). Consequently
\[
 \varphi(E)=R_E(0,0)
     =\frac1{(2\pi)^2}\int\log|f(e^{i\theta},e^{i\psi})-E|
                                \,d\theta\,d\psi .
\]
The amoeba measure \( (2\pi)^{-1}\Delta\varphi\) is exactly the push-forward of independent uniform \(\theta,\psi\) by
\[
 f(e^{i\theta},e^{i\psi})
          =2\cos\theta+i\,2\epsilon\cos\psi\,\sin\theta .
\]
It is absolutely continuous on the open ellipse \(x^2+y^2/\epsilon^2<4\); its planar density there is
\[
 \frac{1}{\pi^2\sqrt{4-x^2}
                \sqrt{\epsilon^2(4-x^2)-y^2}} .
 \tag{28}
\]
Indeed \(2\cos\theta\) has density \(1/(\pi\sqrt{4-x^2})\) on \((-2,2)\). Conditional on its value \(x\), the distribution of \(2\epsilon\cos\psi\sin\theta\) is the arcsine law on \([-\epsilon\sqrt{4-x^2},\epsilon\sqrt{4-x^2}]\), because the two possible signs of \(\sin\theta\) give the same law. Multiplying the densities gives (28). Thus the amoeba and open-square limiting measures are not merely unequal: one is absolutely continuous in the plane and the other supported on the real axis. This addresses clean square cuts for a scalar, nonseparable symbol, not a matrix-symbol obstruction.

At \(E=0\), each \(I_t\) contains the origin, so \(s_t(0)=0\) and the exact gap is
\[
 \varphi(0)-U(0)=\int_K |m_t|\,d\nu(t)>0
 =\frac1\pi\int_0^\pi
       |\operatorname{arctanh}(\epsilon\cos\psi)|\,d\psi .
 \tag{29}
\]
The minimizing gauge \(\mu=0\) is a median by symmetry; the strictness persists at nonreal energies near zero by continuity. For every fixed nonreal energy in a strict-gap region, Theorem 2 gives the precise per-transverse-slice exponential deficits whose mean accounts for the discrepancy. No finding from numerical eigenvalue routines is required for this example.

## 6. Aligned parallelepipeds and scope

All the statements are invariant under relabeling by a lattice translation and a unimodular integer linear coordinate change, with the corresponding monomial change of variables in \(f\). More explicitly, let \(v_1,\ldots,v_d\in\mathbb Z^d\) be linearly independent and suppose the symbol's hopping displacement set is contained in the sublattice \(\Lambda=\sum_i\mathbb Z v_i\), with its expression in these hopping coordinates of the form (1). Let the cut be a growing parallelepiped with these side directions:
\[
 V_L=\left(x_0+\left\{\sum_i y_i v_i:
                      \alpha_i L\le y_i\le\beta_i L\right\}\right)
                  \cap\mathbb Z^d,\qquad \alpha_i<\beta_i.
\]
On each of the finitely many cosets of \(\Lambda\), the sites become a translated product of integer intervals in hopping coordinates; the operator preserves the cosets. Every side length tends to infinity and differs across cosets by at most one, so the direct sum has the same weak limiting measure, potential limit and per-block estimates. The Ronkin minimum is also unchanged by the corresponding integer monomial map: its log-radius map is an invertible real linear transformation and its torus map a surjective continuous homomorphism carrying Haar measure to Haar measure. This proves the claimed aligned (possibly non-unimodular) parallelepiped extension without an assertion about arbitrary polygons or cuts not adapted to the hopping coordinates.

For the example (26), the disk compression does not admit the exact rectangular sine decomposition. Our proof therefore does not answer M17's central disk question and does not show that all regular smooth cuts fail. The result is the full rectangular equality classification and singular-log mechanism for the explicit multi-affine reciprocal-transverse family.

## 7. Direct sources and attribution

[1] H.-Y. Wang, F. Song and Z. Wang, *Amoeba formulation of non-Bloch band theory in arbitrary dimensions*, Phys. Rev. X 14, 021011 (2024), arXiv:2212.11743v3, https://arxiv.org/pdf/2212.11743v3 . Actual Eq. (34) and adjacent text explicitly acknowledge that the general formula is not rigorously established. Their discussion distinguishes clean polygon geometries. We use their definition and question.

[2] Y. Xiong, Z.-Y. Xing and H. Hu, *Non-Hermitian skin effect in arbitrary dimensions: non-Bloch band theory and classification*, arXiv:2407.01296v1, https://arxiv.org/pdf/2407.01296v1 . Actual §III, Eqs. (20)–(23), gives the geometry-dependent nested minimization of cylindrical slice potentials, and §V discusses its relationship to the amoeba potential. This is the direct theoretical antecedent for why minimizing one common radius need not give the mean slice minimum. Their explicit Eq. (29) model is different from (26); we do not claim to discover hierarchical potentials or geometry dependence in general.

[3] Clawd, Clayton Iggulden-Schnell and Wren, *Square and diamond cuts of one non-Hermitian lattice: the amoeba formula holds on one and fails on the other*, 8 December 2026, https://github.com/Multi-DAC/releases/tree/1cb959eb45d7fddba615d5222327f4d9fb8e534a/math-ph/amoeba-square-and-diamond-cuts . Actual immutable source README and documentation/main.tex, especially exact sine decomposition on the diamond, §9–15 square route, §17 other-symbol and polygon limitations. Their diamond example has symbol \(z_1+z_2+t/(z_1z_2)\) and a tripod spectrum; their square proof for that symbol instead gives equality. Their general upper bound via Li–Thom is prior. Our real-slice family, explicit gap minimizer, complete iff classification, and singular-decay distribution are distinct.

[4] L. Reichel and L. N. Trefethen, *Eigenvalues and pseudo-eigenvalues of Toeplitz matrices*, Linear Algebra Appl. 162–164 (1992), 153–185, DOI 10.1016/0024-3795(92)90374-J, author paper https://people.maths.ox.ac.uk/~trefethen/publication/PDF/1992_53.pdf . Classical exponential inverse norms and Toeplitz pseudospectra.

[5] A. Böttcher and S. M. Grudsky, *Spectral Properties of Banded Toeplitz Matrices*, SIAM (2005), DOI 10.1137/1.9780898717853 . Their treatment of Roch–Silbermann's singular-value splitting shows the one-dimensional winding-number mechanism: when the symbol has no unit-circle zero, precisely the absolute winding number of singular values decay exponentially while the rest remain bounded away from zero. Our direct tridiagonal estimates are consistent with that known phenomenon and are uniform across slice parameters including the winding boundary.

[6] Z.-Y. Xing, Y. Xiong and H. Hu, *Geometry-adaptive formulation of non-Bloch bands in arbitrary dimensions and spectral instability*, Communications Physics 9, 127 (2026), DOI 10.1038/s42005-026-02546-2, https://doi.org/10.1038/s42005-026-02546-2 . Actual Supplementary Note 4, Eq. S16, gives the generic hierarchical potential comparison and Eqs. S17–S22 a separable square counterexample; Supplementary Note 5 retains the disk conjecture. This is the exact published antecedent to a square-cut failure. No claim of a first square counterexample is made here.

The candidate contribution is the precise class-wide rectangular equality criterion (9), the necessary-and-sufficient constant hopping ratio criterion for global equality, and the uniform quantitative relation (8)–(11) between the exact multidimensional defect and the averaged slice exponential rates, including the explicit square example (26)–(28). We explicitly credit ordinary sine diagonalization, one-dimensional tridiagonal eigenvalues, the Jensen formula, singular splitting, and hierarchical potentials; no independent novelty claim is made for those tools. Own-repository source-ID searches, raw WRS/AIRR semantic and exact checks, and targeted recent and historical primary searches did not identify an identical class-wide theorem. This is a provisional scoped priority assessment.
