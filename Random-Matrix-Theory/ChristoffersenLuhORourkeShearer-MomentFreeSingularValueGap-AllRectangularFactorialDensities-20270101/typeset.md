# Moment-free singular-value separation and all-order intensities for rectangular sample covariance models

Blake Stone — January 1, 2027.

## Abstract

We prove uniform bounds on singular-value gaps and all-order local spectral intensities for rectangular matrices with independent real entries of bounded density, with no assumptions on moments, identical distributions, centering, aspect ratio, or matrix norm. Arbitrary deterministic invertible left and right preconditioners are allowed, including positive covariance factors. The same results hold for complex matrices whose real and imaginary coordinates are independently distributed with bounded one-dimensional densities. The mechanism adapts the spectral Jacobian and algebraic-fiber argument of the preceding complex and real eigenvalue-gap theorems to the singular-value map: its derivative rows before preconditioning are orthonormal, while a single scalar entry direction changes the Hermitian dilation by rank at most two. We obtain global bounded factorial densities for the positive singular values and their differences, including a polynomial minimum-gap bound, without any moment-based norm cutoff. The source result of Christoffersen–Luh–O'Rourke–Shearer (2025) resolves Vu's simple-singular-spectrum conjecture even for discrete input laws and has sharper size-dependent estimates under its hypotheses; the present theorem neither reclaims that result nor covers discrete distributions. Arbitrary bounded *planar* entry densities alone are insufficient for a uniform absolute singular-value intensity, as an explicit annulus counterexample shows.

## 1. Statement and source scope

Let \(M\) be \(n\) by \(p\) with \(n,p\ge1\), and let \(\mathbb F=\mathbb R\) or \(\mathbb C\). If \(\mathbb F=\mathbb R\), assume all \(np\) real scalar entries are independent, with densities bounded by \(K_\ell\), where \(\ell\) ranges over the coordinate positions. If \(\mathbb F=\mathbb C\), assume all \(2np\) real scalar coordinates \(\Re M_{ij},\Im M_{ij}\) are independent, again with one-dimensional densities bounded by \(K_\ell\). There is no independence assumption on singular values or singular vectors themselves. We allow arbitrary mixtures of scalar laws, unbounded supports, and lack of all positive moments.

Let \(L\in\mathbb F^{n\times n}\), \(R\in\mathbb F^{p\times p}\) be deterministic invertible matrices, put
\[
 A=LMR,\qquad m=\min(n,p),\qquad
 \sigma_* = s_{\min}(L)\,s_{\min}(R)>0,
\]
and let \(s_1,\ldots,s_m\) be the positive singular values of \(A\), counted with multiplicity (they are almost surely all positive and distinct, as shown below). No upper norm bound on either preconditioner is imposed. The sample covariance example is \(A=\Sigma^{1/2}M\) for arbitrary positive definite \(\Sigma\), with \(R=I\), so \(\sigma_*=\sqrt{\lambda_{\min}(\Sigma)}\). We use positive singular values rather than the structural zero eigenvalues of the larger Gram matrix when \(p\ne n\).

Let \(N=np\) in the real case and \(N=2np\) in the complex case. Define \(e_k(K)=\sum_{|\mathcal J|=k}\prod_{\ell\in\mathcal J}K_\ell\), where the subsets range over these \(N\) scalar coordinates. If the bounds are all at most \(K\), then \(k!e_k(K)\le(NK)^k\).

For \(1\le k\le m\), define the mean ordered factorial intensity \(\rho_k\) of the positive singular values by
\[
 \rho_k(D)=\mathbb E\sum_{{\bf i}\ {\rm distinct}}
   1_{\{(s_{i_1},\ldots,s_{i_k})\in D\}},\quad D\subset\mathbb R^k.
\]
For \(2\le k\le m\), define also the mean difference intensity
\[
 \Delta_k(D)=\mathbb E\sum_{{\bf i}\ {\rm distinct}}
    1_{\{(s_{i_2}-s_{i_1},\ldots,s_{i_k}-s_{i_1})\in D\}},
 \quad D\subset\mathbb R^{k-1}.
\]
All subsets here and below are Borel, and \(|D|\) is real Lebesgue measure in its indicated dimension. Targets can be anywhere on their respective real coordinate spaces; the bounds do not presume locations of the spectrum.

**Theorem.** Under these assumptions the positive singular-value factorial intensity and factorial difference intensity have bounded densities:
\[
 \boxed{\begin{aligned}
        \rho_k(D)&\le \frac{2^k k!}{\sigma_*^k}e_k(K)|D|,
                       &&1\le k\le m,\\
        \Delta_k(D)&\le
          \frac{2^k m k!}{\sqrt k\,\sigma_*^{k-1}}\,
                   e_{k-1}(K)|D|,
                       &&2\le k\le m.
 \end{aligned}}                                                      \tag{1}
\]
If all coordinate bounds are at most \(K\), these imply
\[
 \rho_k(D)\le(2NK/\sigma_*)^k |D|,\qquad
 \Delta_k(D)\le 2^k m\sqrt{k}\,
                    (NK/\sigma_*)^{k-1}|D| .
\]
In particular, for \(m\ge2\) and \(r>0\),
\[
 \boxed{\quad
   \mathbb P\Big\{\min_{i\ne j}|s_i-s_j|<r\Big\}
          \le \min\left(1,\frac{4\sqrt2\,m e_1(K)}{\sigma_*}\,r\right).
       \quad}                                                        \tag{2}
\]
The expected number of unordered pairs at distance less than \(r\) obeys the same bound before taking the minimum with one. Also
\[
 \mathbb P\{s_{\min}(A)<r\}\le
                \min\left(1,\frac{2e_1(K)}{\sigma_*}\,r\right).
                                                                         \tag{3}
\]
Equation (3) is an elementary consequence of the one-point intensity; it is not claimed to supersede sharper smallest-singular-value results under other specialized assumptions. In the case \(m=1\) there is no distinct-pair event, and only the first intensity and (3) are asserted.

For every Borel interval \(I\subset\mathbb R\) of finite length the falling-factorial moment of its singular-value count is bounded by \(2^k k!e_k(K)|I|^k/\sigma_*^k\). For a \(k\)-member cluster all within radius \(r\) of one member, choose the product of \(k-1\) intervals \((-r,r)\) in the second line of (1). This gives a polynomial small-cluster bound without localizing the cluster center. For the sample covariance \(M^*\Sigma M\) these theorems bound its positive square-root eigenvalues; we do not count multiplicities of forced zeros when the Gram matrix has larger dimension than the rank.

The main source [CLÖS] (Christoffersen–Luh–O'Rourke–Shearer 2502.15002v2, *Gaps between Singular Values of Sample Covariance Matrices*) considers the real model with \(p/n\) bounded above and away from zero, iid centered unit-variance entries and bounded fourth moment, and upper/lower norm conditions on \(\Sigma\) (actual Assumptions 1.1–1.2). Its Theorem 1.3 and Corollary 1.7 give substantially sharper high-dimensional gap results, including a lower order \(n^{-3/2-o(1)}\) with high probability, and resolve Vu's conjecture even for discrete distributions. The discussion immediately following Theorem 1.3 explicitly identifies the fourth-moment/norm-cutoff dependence in their proof. The result above obtains a moment-free, heterogeneous, uncentered, unrestricted rectangular-size and global continuous-law estimate; it does not reproduce their sharper dimension normalization or solve the discrete case. We do not assume or claim Vu's conjecture was unresolved after their paper.

## 2. Simple positive singular values, differential formulas and Gram bounds

Regard the independent scalar coordinates of \(M\) as a real vector in \(\mathbb R^N\), with absolutely continuous joint distribution. The set on which \(A\) has deficient rank or repeated positive singular values is contained in the zero set of a nonzero real polynomial in these coordinates: use the determinant and characteristic discriminant of the smaller Gram matrix \(A^*A\) or \(AA^*\), of size \(m\). The polynomial is not identically zero since \(LMR\) is an invertible linear map of the full matrix space, and one may prescribe \(A\) to be a full-rank diagonal rectangle with strictly distinct positive diagonal singular values. Thus this set has probability zero. This also proves almost sure simple positive singular spectrum for every finite size in the indicated continuous input model. We use the function \(s_{\min}(A)\) as the least of these \(m\) values, not a forced zero of a larger Gram matrix.

At a full-rank matrix with distinct positive singular values, take orthonormal systems of left and right vectors \(u_i\in\mathbb F^n,\ v_i\in\mathbb F^p\) such that
\[
           Av_i=s_i u_i,\qquad A^*u_i=s_i v_i .
\]
The standard differential in a real variation \(\dot A\) is
\[
             ds_i(\dot A)=\Re(u_i^*\dot A v_i).                    \tag{4}
\]
For example apply the simple eigenvalue derivative to the Hermitian dilation \(\left(\begin{smallmatrix}0&A\\A^*&0\end{smallmatrix}\right)\) and normalized eigenvector \((u_i,v_i)/\sqrt2\) at its simple positive eigenvalue \(s_i\). The singular values are smooth and locally real analytic there; (4) does not depend on the phases chosen for the vectors.

Use the real Hilbert–Schmidt inner product on the matrix space, \(\langle X,Y\rangle=\Re\operatorname{tr}(X^*Y)\), which corresponds exactly to the Euclidean metric on the \(N\) real scalar coordinates indicated above in either field. In the \(A\) variable the row gradient of \(s_i\) is \(u_i v_i^*\); these matrices are an orthonormal family for that inner product:
\[
 \langle u_i v_i^*,u_j v_j^*\rangle
   =\Re[(u_i^*u_j)(v_j^*v_i)]=1_{\{i=j\}} .
\]
The gradient in the \(M\) variable is \(L^*u_i v_i^*R^*\). For every matrix \(X\), the basic Frobenius inequality for the fixed preconditioners gives
\[
      \|L^* X R^*\|_F
                   \ge s_{\min}(L) s_{\min}(R)\|X\|_F
                   =\sigma_*\|X\|_F .
\]
One may prove it by applying each minimum singular value bound successively to columns and to adjoint columns. Thus for every real combination \(c_j\),
\[
 \left\|\sum_{j=1}^k c_j\nabla_M s_{i_j}\right\|^2
       \ge \sigma_*^2\sum_{j=1}^k c_j^2 .
\]
This is the full Gram lower bound for each ordered distinct \(k\)-tuple's derivative matrix \(J_{\bf i}\) of size \(k\) by \(N\):
\[
 J_{\bf i}J_{\bf i}^T\succeq\sigma_*^2I_k,\qquad
 \sum_{|\mathcal J|=k}|\det J_{{\bf i},\mathcal J}|
     \ge\sqrt{\det(J_{\bf i}J_{\bf i}^T)}
     \ge\sigma_*^k.                                                \tag{5}
\]
Here \(\mathcal J\) selects \(k\) real scalar entry positions and Cauchy–Binet gives the equality between the sum of squared minors and Gram determinant; the sum of absolute minors is at least its Euclidean norm.

For the difference-map derivative matrix \(G_{\bf i}\) of size \(k-1\) by \(N\), a real combination of its rows before preconditioning has coefficients \(c_2,\ldots,c_k,-\sum_{j=2}^k c_j\) in the corresponding orthonormal matrix basis. Hence
\[
 \begin{aligned}
 G_{\bf i}G_{\bf i}^T &\succeq \sigma_*^2(I_{k-1}+\mathbf1\mathbf1^T),\\
 \sum_{|\mathcal J|=k-1}|\det G_{{\bf i},\mathcal J}|
       &\ge \sqrt{k}\,\sigma_*^{k-1}.                              
 \end{aligned}\tag{6}
\]
The comparison matrix has determinant \(k\,\sigma_*^{2(k-1)}\), as its unscaled eigenvalues are \(k,1,\ldots,1\). This uses no upper bound on \(L,R\) and applies to arbitrary sizes \(n,p\).

## 3. Polynomial fiber counting via the Hermitian dilation

For arbitrary fixed entries and a selected collection of varying real scalar coordinates \(z=(z_\ell)\), consider
\[
 {\cal D}(z)=
 \begin{pmatrix}0&A(z)\\ A(z)^*&0\end{pmatrix},
          \qquad A(z)=LM(z)R .
\]
For real \(z\), \({\cal D}(z)\) is Hermitian, and its characteristic polynomial is
\[
    \det(s I_{n+p}-{\cal D}(z))
       =s^{|n-p|}\,Q(s,z),\qquad
    Q(s,z)=\prod_{j=1}^{m}(s^2-s_j(A(z))^2).                       \tag{7}
\]
The expression on the left, and also \(Q\), extend as polynomials in the complexification of the real variables \(z\). We spell this out because in the complex matrix case using complex variables directly with their conjugates would not be holomorphic. Fix the original complex coefficient matrices: a varying scalar coordinate multiplies either a chosen elementary input entry by a real scalar (real part) or by \(i\) times that scalar (imaginary part). Write the resulting \(A(z)\) as the affine polynomial \(A_0+\sum_\ell z_\ell B_\ell\), and its adjoint for real \(z\) as the affine polynomial \(A_0^*+\sum_\ell z_\ell B_\ell^*\). Use exactly these two affine polynomials when \(z_\ell\) are complexified. They agree with the Hermitian dilation on the real coordinate space, hence determine its characteristic polynomial extension. Identity (7) on the real inputs implies exact divisibility by \(s^{|n-p|}\) in the polynomial ring in all the variables: the coefficients of each smaller power vanish on every real input, so they are zero polynomials. The quotient has degree \(2m\) in \(s\). On the real slice its roots are the positive and negative singular values of the smaller Gram matrix, including any zeros of deficient-rank inputs; at full rank and distinct positive singular values each such positive root is simple. No spurious structural zero root is included in the tuple maps.

The degree of \(Q\) in **each** selected scalar entry is at most two. Indeed varying one coordinate changes \(M\) by a rank-one matrix (possibly purely imaginary as a matrix in the complex field), and so changes \(A\) by a rank-one matrix \(B_\ell\). The dilation coefficient \(\left(\begin{smallmatrix}0&B_\ell\\B_\ell^*&0\end{smallmatrix}\right)\) has rank at most two. For any matrix pencil \(C+zD\) with rank \(D\le2\), the determinant has degree at most two in \(z\): in the column-multilinear expansion, any term with more than two columns from \(D\) has linearly dependent columns and vanishes. This applies over \(\mathbb C\) to the just described affine polynomial, regardless of the other fixed coordinate values, and also when both real and imaginary components of one entry have been selected separately. Dividing the characteristic polynomial by the fixed structural power of \(s\) in (7) does not increase its degree in any entry coordinate. Thus \(Q\) has separate degree bounds
\[
                  \deg_s Q\le2m,\qquad
                  \deg_{z_\ell}Q\le2.                             \tag{8}
\]

We use the standard isolated-regular-solution form of the multihomogeneous Bézout bound, grouping the complex unknowns individually. If for \(k\) equations in \(k\) variables the rowwise degree upper bounds are all \((d_1,\ldots,d_k)\), the permanent is \(k!\prod_jd_j\), bounding the number of isolated regular solutions, even when the system also has positive-dimensional components. This is the actual multihomogeneous bound in [V, Theorem 2.4]; it is a classical counting result also used in the earlier eigenvalue papers [E1,E2]. In particular it upper bounds any set of real regular preimages of the real analytic maps considered here.

First fix \(k\) selected scalar entry positions with values \(z\) and a target list of distinct positive singular values \(a_1,\ldots,a_k\). Every real input with these as its indicated ordered singular values solves
\[
                     Q(a_j,z)=0,\quad j=1,\ldots,k.
\]
At a full-rank simple input where the selected \(k\)-tuple Jacobian is invertible, this polynomial solution is regular over \(\mathbb C\). Indeed differentiate the identity \(Q(s_{i_j}(z),z)=0\) along its locally smooth positive singular branch. Each \(Q_s(a_j,z)\) is nonzero there, so the derivative row of the polynomial with fixed target \(a_j\) is \(-Q_s(a_j,z)\) times the corresponding singular derivative row. The real derivative matrix is invertible, hence this polynomial Jacobian, observed as a complex matrix, is also invertible. Thus the solutions being counted are isolated regular solutions. Their number is at most
\[
                             2^k k!                                \tag{9}
\]
by (8) and the permanent bound. Each particular input and target of distinct positive numbers determines at most one ordered tuple of the simple positive singular values. Nonpositive or repeated target values have no such ordered preimage. This counts regular preimages across all possible labels, not only one locally labeled tuple.

For the difference map, fix \(k-1\) selected real scalar coordinates \(z\) and a difference target \((b_2,\ldots,b_k)\in\mathbb R^{k-1}\). Put \(b_1=0\) and introduce a scalar \(s\) for the first singular value of the tuple. Any actual ordered distinct positive-singular-value preimage solves
\[
                     Q(s+b_j,z)=0,\quad j=1,\ldots,k.
\]
If any \(b_j\)'s repeat, these cannot be distinct singular values; otherwise use the polynomial system in the \(k\) complex unknowns \((s,z_1,\ldots,z_{k-1})\) with rowwise degree bounds \((2m,2,\ldots,2)\). If the local selected difference Jacobian is invertible, this solution is regular: a differential in the kernel of the characteristic system satisfies
\[
               Q_s(s+b_j,z)\big(ds-ds_{i_j}(z)\big)=0
                 \quad\text{for every }j .
\]
All scalar coefficients are nonzero by positivity and simplicity. Subtract the first equation after dividing by its coefficient from each remaining equation (also divided by its own coefficient). Invertibility of the selected difference derivative forces \(dz=0\), and then the first forces \(ds=0\). Thus the complex polynomial Jacobian is nonsingular, and the number of such real regular preimages across ordered tuples is at most
\[
                             2^k m k! .                            \tag{10}
\]
Different possible first singular values at the same input are different common-origin solutions of this polynomial system and are all counted. If a complex solution does not describe positive real singular roots of an actual matrix, it is ignored on the input side; its inclusion in the upper bound causes no undercount. This fiber count is uniform in all the conditioned other entries and in the target, and does not require a bounded matrix norm.

## 4. Conditional real area formula and proof of (1)–(3)

Fix an entry position set \(\mathcal J\) of the size of the target tuple. For almost every conditioning on all other real scalar coordinates, the resulting polynomial rank-deficiency or repeated-singular-value condition is not identically zero, by the full-density exceptional-null statement of §2 and Fubini. Thus the exceptional input set in the selected coordinates has real Lebesgue measure zero. On the complementary open set the positive singular branches are locally smooth. Label them on a countable open cover, partition into disjoint measurable charts, and sum over the ordered distinct labels. On the region where a selected map has invertible Jacobian use the real inverse function theorem to obtain a further countable injective cover and integrate by the ordinary real change of variables; the irregular points contribute zero Jacobian weight. Equivalently this is the real area formula. Each regular tuple at each input is counted once. The target multiplicity is the number of regular ordered preimages bounded in (9) or (10).

In the absolute \(k\)-tuple case this gives the inequality
\[
 \int_{\mathbb R^k}\sum_{\bf i} 1_{\{(s_{i_1},\ldots,s_{i_k})\in D\}}
              |\det J_{{\bf i},\mathcal J}|\,dz
                      \le2^k k!\,|D|.
\]
The conditional density of those \(k\) scalar coordinates is bounded by the product of the corresponding \(K_\ell\)'s because all the original scalar coordinates are independent. Multiplication by that product, integration over the other entries, and summation over all choices \(\mathcal J\) give
\[
 \mathbb E\sum_{\bf i}1_{\{(s_{i_1},\ldots,s_{i_k})\in D\}}
             \sum_{|\mathcal J|=k}|\det J_{{\bf i},\mathcal J}|
               \le 2^k k!\,e_k(K)|D|.
\]
All summands are nonnegative, so Tonelli applies without prior integrability of the gradients with respect to the other random entries. The intrinsic sum is measurable from the local branch charts. The Gram lower bound (5) proves the first assertion of (1). This proof in fact gives the displayed Jacobian-weighted intensity as well.

For the difference map the same reasoning on the selected \(k-1\) real scalar coordinates, using (10), gives
\[
 \mathbb E\sum_{\bf i}
       1_{\{(s_{i_2}-s_{i_1},\ldots,s_{i_k}-s_{i_1})\in D\}}
             \sum_{|\mathcal J|=k-1}|\det G_{{\bf i},\mathcal J}|
      \le2^k m k!\,e_{k-1}(K)|D|.
\]
Use (6) to prove the second line of (1). In particular for \(k=2\) its density bound is \(4\sqrt2\, m e_1(K)/\sigma_*\). The interval \((-r,r)\) has length \(2r\); the ordered pair count is twice the unordered pair count. Dividing by two and using Markov proves (2). The one-point case of the absolute bound with \(D=(0,r)\) proves (3). The polynomial upper bounds with common scalar density \(K\), and the falling-factorial and clustered tuple statements, follow as stated in §1. This completes the theorem.

The entire proof is real-coordinate averaging. In particular it also works for complex matrices with independent real and imaginary parts because the full real coordinate metric was used in (4)–(6), and complexification was only an algebraic tool to count regular solutions in §3, not a replacement of the probability law by a complex one.

## 5. A limitation for arbitrary planar complex entry densities

The condition of independent bounded-density scalar real coordinates in the complex case is substantive, not just an artifact of the proof. Unlike the complex eigenvalue map, the absolute singular-value observable need not have a uniform bounded intensity when one assumes only a bounded *two-dimensional* entry density. Consider the one-by-one complex matrix \(M=[Z]\), \(L=R=[1]\), and let \(Z\) be uniform on the annulus
\[
        R_0<|Z|<\sqrt{R_0^2+1/\pi},\qquad R_0>0 .
\]
This annulus has planar area exactly one, so \(Z\) has density at most one with respect to planar Lebesgue measure, uniformly in \(R_0\). Its unique singular value is \(|Z|\), which lies surely in an interval of length
\[
           \sqrt{R_0^2+1/\pi}-R_0\longrightarrow0
                 \quad (R_0\to\infty).
\]
Consequently no uniform bound on the absolute singular-value mean density, with constants depending only on dimension and the planar entry-density upper bound, is possible in that class. This elementary counterexample does not by itself disprove a uniform gap-only statement for two or more positive singular values under planar density bounds, and we make no such assertion. It explains exactly why the complex spectral-gap result for *eigenvalues* cannot simply be transferred to all the singular-value assertions in (1) using only planar entry densities.

## 6. Source and related-work scope

The input-free singular-vector differential, Hermitian dilation, bounded-rank polynomial degree and classical multihomogeneous Bézout theorem are all antecedents. Related smallest-singular-value estimates with very weak/no moment assumptions also exist; we are not replacing those lower-tail results, especially sharper tall-rectangular estimates. Our contribution is the joint singular-value and arbitrary-cluster intensity hierarchy in the full continuous scalar-density setting, and the corresponding polynomial minimum-spacing guarantee uniformly over unbounded entry means and all dimensions, with explicit covariance conditioning. In particular no statistical universality asymptotic, no optimal aspect-normalized gap rate, and no original discrete Vu-conjecture proof is asserted.

[CLÖS] N. J. Christoffersen, K. Luh, S. O'Rourke, C. Shearer, *Gaps between Singular Values of Sample Covariance Matrices*, arXiv:2502.15002v2 (October 4, 2025), https://arxiv.org/pdf/2502.15002v2 . Actual Assumptions 1.1–1.2, Theorem 1.3, following discussion pp.4–5 on fourth moment and norm cutoffs, Corollaries 1.4 and 1.7. Their solution of Vu's conjecture (and concurrent results credited there) is antecedent. In particular their sharper \(n^{-3/2-o(1)}\) statement under those hypotheses is not claimed reproduced by our coarse general bound.

[T] K. Tikhomirov, *The smallest singular value of random rectangular matrices with no moment assumptions on entries*, https://arxiv.org/abs/1409.7975 . Strong lower-tail results for tall rectangular iid matrices with an anti-concentration condition are an independent historical antecedent to no-moment themes; this note does not claim stronger optimal least-singular-value estimates in that setting.

[V] J. Verschelde, *Homotopy Methods for Solving Polynomial Systems*, ISSAC 2005 tutorial, March 15, 2007 draft, https://homepages.math.uic.edu/~jan/tutorial.pdf . Actual Theorem 2.4, isolated-root multihomogeneous Bézout degree-matrix permanent bound.

[E1] B. Stone, *Jain's complex eigenvalue-gap conjecture: exact density scaling, a polynomial gap theorem, and all-order correlation bounds*, January 1, 2027, https://github.com/blakestone-x/math/blob/9ee070385b021609dc1c2948e2f1dd1569c4cf64/Random-Matrix-Theory/BanksGarzaVargasKulkarniSrivastava-Jain-ConjectureD6-CorrectedComplexGap-AllCorrelationDensities-20270101/paper.md . Algebraic fiber/area argument for complex eigenvalue and difference maps.

[E2] B. Stone, *Moment-free real non-Hermitian eigenvalue-gap bounds and mixed real–complex correlation densities*, January 1, 2027. https://github.com/blakestone-x/math/blob/c60d332fdb14fc5d0ee0d48b6ba302a57bc4c763/Random-Matrix-Theory/BanksGarzaVargasKulkarniSrivastava-Jain-ConjectureD6-CorrectedComplexGap-AllCorrelationDensities-20270101/RealNonHermitianGap-MomentFreeMixedCorrelationHierarchy/paper.md . Real-coordinate Jacobian/conditional area and conjugate-pair treatment for eigenvalues are preceding related work. The singular-value proof above reestablishes its own differential and fiber bounds: eigenvalues of a nonnormal matrix are governed by spectral projectors, whereas singular values here use orthonormal left/right systems and rank-two dilation perturbations.

All results here concern the specified random matrix laws. In particular no moment assumption is hidden in a norm-tail event, no independence is imposed on singular vectors, and no assertion about an experimentally measured covariance matrix follows solely from this model.
