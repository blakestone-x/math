# Exact rational prediction at tiny noise in several dimensions

26 December 2026

## Result and mechanism

Fix the dimension \(k\). Write \(X_a(t)=e(-t_a)\), \(X^\gamma=\prod_{a=1}^k X_a^{\gamma_a}\), \(e(u)=\exp(2\pi i u)\), \(\mathbf1=(1,\ldots,1)\). A finite complex off-grid atomic measure \(\mu\) on \(\mathbb T^k\) has moments \(x_j=\mu(X^j)\). Given Gaussian rational observations
\[
      y_j=\ell_j x_j+u_j,\quad |j|_\infty\le f,\qquad
       \delta=\max_{|j|_\infty\le f}|u_j|,\quad z=\sum_j u_j e(j\cdot t),
\]
use either flat gains or the tensor triangular gains \(\ell_j=\prod_a(1-|j_a|/(f+1))\). Assume \(H\ge f\ge r\ge1\) and let \(s=2r-1\). For a sufficiently large constant \(B_k\), assume at most \(r\) true sites in every axis-parallel cube of side \(B_k r/f\), with total count at most \(r\) when that side reaches one.

**Claim.** There is a deterministic rational algorithm returning a candidate \(v^R_j\) through \(|j|_\infty\le4H\), or reporting failure. It runs in polynomial bit time in the input length and \(H,f,r\) for fixed \(k\). There is an effective polynomial \(P\) in these parameters such that whenever \(\delta\le2^{-P}\) the algorithm succeeds and
\[
  \|A_h(v^R-x)\|_{L^p}
       \le C_k^r(h/f)^{s+k/p'}\|z\|_{L^p}
       \quad(f\le h\le4H,\ 1\le p\le\infty), \tag{1}
\]
where \(A_h\) forms the tensor Fejér image and \(1/p'=1-1/p\). In particular the rational prediction is exact at zero noise. No bound on true amplitudes, separation, or bit length of the source coordinates enters. Combining this branch with an additive-precision algorithm gives a noise-oblivious switch exactly as in Prediction/exact.tex, detailed below. The argument includes the special case of globally at most \(r\) sites at all \(f\ge r\).

The critical observation is that tiny noise forces a rational **flat Hankel extension**. Every polynomial vanishing on the true sites, up to degree equal to the total site count, nearly annihilates its rational commuting shift matrices. Algebraic lower bounds force the joint spectrum onto the unit torus. Near a joint spectral point assigned \(m\) true sites, every product of \(m\) centered shifts vanishes exactly on its generalized eigenspace. Thus the candidate consists of derivative evaluations of orders below \(m\), consuming at most \(m\) units of the local site budget. This gives a sharp stability estimate by interpolation with repeated knots. It avoids any lower bound on the separation of the true sites. In particular taking a separate squared recurrence in each coordinate, which can create too many mixed derivatives, is unnecessary.

## Two analytic inputs

The following statements will be justified below. A jet of multiplicity \(d\) at a point means an arbitrary linear combination of evaluations of derivatives of total order less than \(d\). Multiplicity is counted once for the point, irrespective of the number of such derivative coefficients.

1. On the true support \(S\), every \(X^\gamma\), \(\gamma\in\mathbb Z^k\), coincides with a polynomial \(F_\gamma\) in \(X\) supported on the box \(D=\{0,\ldots,f-1\}^k\). For \(|\gamma|_\infty\le A\) the coefficient sum can be bounded by \(2^{A^4}\), with the size parameter \(A\) given below. Take \(F_0=1\). Since polynomials separate finite sets, the qualitative statement for all \(\gamma\) implies \(\#S\le |D|=f^k\).
2. The estimate
\[
 \|A_h\widehat\sigma\|_p
      \le C_k^r(h/f)^{s+k/p'}
            \left\|\sum_{|j|_\infty\le f}\ell_j\,\sigma(X^j)e(j\cdot t)\right\|_p
       \quad(h\ge f) \tag{2}
\]
holds for any finite jet functional \(\sigma\) whose multiplicities total at most \(2r\) in each chart of the large-bandwidth construction below. At \(f<B_k r\) it suffices to assume total multiplicity at most \(2r\) globally.

The small loss in the density constant required by the first input is immaterial for a dimension-only threshold. For a concrete choice take the analytic filter constant \(b\) below, \(B_k=64b\). In the large-bandwidth case the charts for (2) have side \(2/\lfloor f/(br)\rfloor\le4br/f\). They remain small enough after expanding them by the tiny distance used for spectral assignments.

## Rank plateau from rational data

Let \(B_{\rm in}\) be total input bit length. For generous explicit powers take
\[
 A=C(k)+B_{\rm in}+4H+(f+1)^k,\quad
 J=A^{k+20},\quad \rho=2^{-J^2},\qquad P=J^5 .
\]
Here \(C(k)\) is a sufficiently large effective integer including \(100+k+B_k\) and the fixed constants in the analytic input bounds. The algorithm never needs to know \(\delta\). In proving its properties assume \(\delta\le2^{-J^5}\). Set \(F=\{0,\ldots,f\}^k\), and define the shifted functional \(Y(X^\gamma)=y_{\gamma-f\mathbf1}/\ell_{\gamma-f\mathbf1}\) on \(0\le\gamma_a\le2f\). Its noiseless version is integration against \(X^{-f\mathbf1}\mu\). The entrywise error is at most \((f+1)^k\delta\). Put
\[
  H_E=(Y(X^{a+c}))_{a,c\in E},\qquad E\subset F .
\]
All these matrices are complex symmetric for the **bilinear** pairing, without conjugation.

For \(E=D\) and each \(E=D+e_a\), write \(V_E\) for an interpolation matrix expressing all monomials indexed by \(F\) in the span of those indexed by \(E\) on \(S\). For translated \(E\) apply input 1 to the monomials shifted by \(-e_a\) and multiply back. Its rows have coefficient sums at most \(2^{A^4}\). For the noiseless matrices we have the exact identity \(H_F^0=V_E H_E^0 V_E^{\mathsf T}\). Hence
\[
              \|H_F-V_E H_E V_E^{\mathsf T}\|_2
                               \le 2^{A^5}\delta . \tag{3}
\]
Here and throughout, matrix norms are Euclidean operator norms unless stated otherwise.

Clear the rational entries using the product of all input denominators times \(((f+1)!)^k\). The denominator has at most \(A^3\) binary digits and all cleared Gaussian integers have modulus at most \(2^{A^4}\). Every nonsingular square submatrix has inverse norm at most \(2^{A^6}\), by the cofactor formula and the lower bound one for a nonzero Gaussian integer determinant after clearing. If \(H_F\) had larger rank than \(H_E\), restrict (3) to a nonsingular rank-size minor of \(H_F\). The rank-deficient comparison matrix cannot be within the reciprocal inverse norm of this minor. This contradiction proves
\[
         \operatorname{rank}H_F=\operatorname{rank}H_D
          =\operatorname{rank}H_{D+e_a}=R\quad(1\le a\le k). \tag{4}
\]
On arbitrary data the algorithm tests (4) exactly, reporting failure on a mismatch. If \(R=0\) all data vanish since \(F+F=\{0,\ldots,2f\}^k\). Return the zero candidate. Input 2 applied to \(-\mu\) gives (1) in this case.

## Canonical commuting shifts

Assume \(R>0\). Select \(R\) independent columns in \(H_D\), with indices \(I\subset D\). By symmetry the corresponding rows also span its row space. The principal submatrix \(G=H_I\) is invertible, since a relation on those rows among the selected columns would extend to every row. For \(c\in F\) put
\[
  v_c=G^{-1}(Y(X^{i+c}))_{i\in I}\in\mathbb C^R .
\]
For \(i\in I\) these are the standard basis vectors. Since (4) makes the selected minor a full-rank minor of \(H_F\), its row and column factorizations give
\[
              v_a^{\mathsf T}Gv_c=Y(X^{a+c})\qquad(a,c\in F).
\]
Define \(T_jv_i=v_{i+e_j}\) for \(i\in I\). These shifts satisfy \(T_j^{\mathsf T}G=GT_j\) by the Hankel identity on basis pairs. Consequently \(T_jv_c=v_{c+e_j}\) whenever \(c,c+e_j\in F\), by pairing with every basis vector and moving the shift across \(G\). For \(j\ne l\), \(i+e_j+e_l\in F\) for every \(i\in I\), which proves commutation. The span of \(v_{D+e_j}\) has dimension \(R\) by (4), so \(T_j\) is invertible. Also \(v_c=T^c v_0\) throughout \(F\). For a multi-index \(\alpha\in\mathbb Z^k\) write \(T^\alpha=\prod_j T_j^{\alpha_j}\). Define the predicted moments by
\[
                v^R_\gamma=v_0^{\mathsf T} G T^{\gamma+f\mathbf1}v_0
                          \qquad(\gamma\in\mathbb Z^k). \tag{5}
\]
In particular \(v^R_\gamma=y_\gamma/\ell_\gamma\) for \(|\gamma|_\infty\le f\), by splitting \(\gamma+f\mathbf1=a+c\) in \(F+F\). Formula (5) is the entire prediction algorithm after the rank test. Gaussian rational elimination, matrix inversion, and powers through the requested band cost polynomial bit time at fixed \(k\). A common denominator for each fixed shift and its inverse raised to the number of products bounds the denominator growth, and the logarithm of the numerator grows at most linearly in this number times the matrix entry and dimension bit bounds.

## Quantitative transfer of the vanishing ideal

The matrices \(T_j\) have a common positive integer denominator \(D_1\) with \(D_1\) and the moduli of the Gaussian integer entries of \(D_1 T_j\) at most \(2^{A^7}\). Indeed Cramer's rule on the same cleared minor gives common Gaussian denominator its determinant, and one may multiply by the conjugate of this determinant. In particular \(\|T_j\|_2\le 2^{A^8}\).

If \(Q\) has exponents in \(F\) and vanishes on \(S\), then
\[
        G Q(T)v_0=(Y(X^i Q))_{i\in I}.
\]
The right side has entries bounded by \((f+1)^k\delta\|Q\|_{\mathrm{coeff},1}\), since the noiseless version is zero. The inverse bound on \(G\) estimates \(Q(T)v_0\). To pass to the whole matrix, note that \(v_i=T^i v_0\) for \(i\in I\), and commute \(Q(T)\) with \(T^i\). This gives
\[
    \|Q(T)\|_2\le 2^{A^{11}}\|Q\|_{\mathrm{coeff},1}\,\delta . \tag{6}
\]
Using \(G Q(T)\) directly on two basis vectors could require unobserved frequencies. The cyclic vector \(v_0\) in this argument avoids this problem.

For arbitrary \(\gamma\ge0,\ |\gamma|_1\le A\), use the interpolants of input 1. Along any unit-step path from zero to \(\gamma\), each polynomial \(F_{\beta+e_j}-X_jF_\beta\) has exponents in \(F\), vanishes on \(S\) and has coefficient sum at most \(2^{1+A^4}\). By (6) and telescoping along the path,
\[
              \|T^\gamma-F_\gamma(T)\|_2\le 2^{A^{12}}\delta .
\]
For \(Q=\sum c_\gamma X^\gamma\) of total degree at most \(A\) vanishing on \(S\), the polynomial \(\sum c_\gamma F_\gamma\) also vanishes there and has exponents in \(D\). Applying (6) again gives in particular
\[
 \boxed{\quad \|Q(T)\|_2\le 2^{A^{13}}\delta
       \quad\text{if }\deg Q\le A,\quad
           Q|_S=0,\quad\|Q\|_{\mathrm{coeff},1}\le2^A .\quad} \tag{7}
\]
All the interpolants in this argument are for the proof only. The bound on the actual total variation of the truth has never been used.

## A bounded arithmetic separation for the joint blocks

By successive generalized eigenspace decompositions of the commuting matrices one has
\[
       \mathbb C^R=\bigoplus_w E_w,\qquad
       E_w=\bigcap_j\ker(T_j-w_j I)^R\ne0 .
\]
Each summand is invariant under all shifts. We do not compute this decomposition. It may be far from orthogonal. All block norms below use the ambient Euclidean norm on \(E_w\).

For clarity the arithmetic estimates needed are the following.

* Distinct joint points have maximum coordinate distance at least \(2^{-J}\). If \(|w_j|\ne1\), then \(\big||w_j|^2-1\big|\ge2^{-J}\).
* For \(0\le m\le A\) and any coordinate list \(i_1,\ldots,i_m\), the operator
\[
       \left.\prod_{a=1}^{m}(T_{i_a}-w_{i_a}I)\right|_{E_w}
\]
is zero or has norm at least \(2^{-J}\). The empty product is the identity.

Here is a proof including the possible nonnormal blocks. Put \(\lambda_j=D_1 w_j\), an algebraic integer by the monic characteristic polynomial of \(D_1T_j\) over \(\mathbb Z[i]\). Each conjugate is an eigenvalue of the integer matrix or of its complex conjugate, so has modulus at most \(2^{A^8}\). The field \(\mathbb Q(i,\lambda_1,\ldots,\lambda_k)\) has degree at most \(2R^k\le A^{k+1}\). For the first assertion take the norm of \(\lambda_j-\lambda_j'\), or of \(\lambda_j\overline{\lambda_j}-D_1^2\), in a field of degree at most \(2R^2\). A nonzero algebraic integer has absolute norm at least one, so bounding its other conjugates and dividing by \(D_1\) or \(D_1^2\) gives the asserted lower bounds.

For the second assertion stack the rows of all \((D_1T_j-\lambda_j I)^R\) in a matrix \(C\), so \(E_w=\ker C\). Write \(M=\prod_{a=1}^m (D_1T_{i_a}-\lambda_{i_a}I)\). If \(M\) does not vanish on \(E_w\), some row of \(M\) is outside the row span of \(C\). Take \(d=\operatorname{rank}C\) independent rows of \(C\) and this row, and a nonsingular minor of size \(d+1\). The cofactors along its last row, extended by zeros in the unused columns, give a vector \(v\in E_w\). The selected component of \(Mv\) is the nonzero determinant. This includes \(d=0\). Entries of the stacked matrices have conjugates bounded by \(2^{A^{10}}\) by the earlier entry bounds and \(m,R\le A\). All these determinants and cofactors are algebraic integers with conjugates at most \(2^{A^{12}}\). In the field of degree at most \(A^{k+1}\), the nonzero determinant has modulus at least \(2^{-A^{k+14}}\). Dividing by \(\|v\|_2 D_1^m\) still gives the claimed \(2^{-J}\). This proof uses no estimates for projectors, choices of eigenbases, or the degree of a splitting field.

## Assigning true sites to the spectrum and forcing the jet orders

For each joint point \(w\) assign to it the true sites \(t\) with \(\|X(t)-w\|_\infty<\rho\), and let \(m=m_w\) be their number. These assignments are disjoint by the first arithmetic bound. For a site outside this set choose a coordinate \(j(t)\) with \(|w_{j(t)}-X_{j(t)}(t)|\ge\rho\). For an assigned site choose **any** coordinate \(j(t)\), independently. Form the single polynomial
\[
       Q(X)=\prod_{t\in S} (X_{j(t)}-X_{j(t)}(t)).
\]
The second occurrence \(X_{j(t)}(t)\) denotes the fixed scalar at that site. This polynomial vanishes on the whole true support, its degree is \(\#S\le A\), and its coefficient sum is at most \(2^A\). Thus (7) applies. This includes \(Q=1\) for empty support, ruling out \(R>0\) there.

Every factor from an unassigned site is invertible on \(E_w\). On this space put \(N_j=T_j-w_j I\). Since \(N_j^R=0\), the inverse of \((w_j-X_j(t))I+N_j\) is a finite geometric series with norm at most
\[
          R\,\rho^{-R}(1+\|N_j\|_2)^{R-1}.
\]
The product of all these inverse norms is at most \(2^{J^3}\), by \(R,\#S\le A\), the matrix and eigenvalue bounds, and \(\log_2(1/\rho)=J^2\). Restricting (7) to the block and multiplying by these inverses now gives
\[
       \left\|\left.\prod_{t\ {\rm assigned}}
        (T_{j(t)}-X_{j(t)}(t)I)\right|_{E_w}\right\|_2
                              \le 2^{2J^3}\delta .
\]
For \(m=0\) this is impossible. Thus every block is assigned at least one true site. Since each \(w_j\) is then within \(\rho\) of a unit coordinate, \(\big||w_j|^2-1\big|\le 3\rho<2^{-J}\). The arithmetic bound proves that all \(w\) are on the unit torus.

For the assigned factors replace the scalars by \(w_{j(t)}\). The telescoping error in the product has norm at most \(m 2^{m A^{10}}\rho\), using ambient norms of the factors. Consequently
\[
     \left\|\left.\prod_{t\ {\rm assigned}}N_{j(t)}\right|_{E_w}\right\|_2
        \le 2^{2J^3-J^5}+m2^{m A^{10}-J^2}<2^{-J}.
\]
By the second arithmetic bound this product vanishes identically. The assigned coordinates were arbitrary, so **all mixed products of total length \(m_w\) vanish on \(E_w\)**. This is stronger than separate nilpotency of the coordinate shifts.

On \(E_w\), for each \(\gamma\in\mathbb Z^k\) the matrix \(T^{\gamma+f\mathbf1}\) therefore equals
\[
       w^{\gamma+f\mathbf1}
         \sum_{|\alpha|_1<m_w}
            \prod_{j=1}^k\binom{\gamma_j+f}{\alpha_j}
                            (N_j/w_j)^{\alpha_j}.
\]
The finite binomial expansion is valid for negative exponents since the nilpotent ideal truncates it and \(w_j\ne0\). Decomposing \(v_0\) into the joint blocks in (5) shows \(v^R_\gamma=\sum_w w^\gamma p_w(\gamma)\) for polynomials of total degree \(<m_w\). This is the moment sequence of a finite jet functional \(\nu\) at the corresponding points of the real torus, since differentiation gives the factors \(-2\pi i\gamma_j\). Coefficients of the individual jets may be very large.

The chord bound \(|e(t)-e(t')|\ge4d(t,t')\) puts all sites assigned to a joint point within circular coordinate distance \(\rho/4\). In the large-bandwidth case every chart in input 2 enlarged by \(\rho/4\) on either side in every coordinate still fits strictly inside a cube of side \(B_k r/f\). Disjoint assignment shows that \(\nu\) has total multiplicity at most \(r\) on each such chart. The true measure has the same count bound there. In the global case \(\sum_w m_w\le\#S\le r\). In either case (2) applies to the difference \(\sigma=\nu-\mu\). By (5) its measured low polynomial is exactly \(z\), proving (1).

## Proof of the analytic inputs at large bandwidth

Here is a direct continuous argument, so the proof of the rational branch is independent of any prediction algorithm. Let \(F_0\ge4br\) denote a cutoff for this paragraph, \(n=\lfloor F_0/(br)\rfloor\ge4\) and let \(C_i\) be the closed cubes of side \(2/n\) at \(i/n,\ i\in(\mathbb Z/n)^k\). Suppose the total multiplicity of \(\sigma\) on each \(C_i\) is at most \(2r\). Use the chart variables \(u=nt-i\in[-1,1]^k\). For a smooth partition \(\chi_i\) subordinate to these charts put
\[
       M_i=\max_{|\alpha|_1\le s}|\sigma(\chi_i u^\alpha)|,\qquad
       \|g\|_{s,r}=\max_{|\alpha|_1\le s} r^{-|\alpha|_1}
                                      \|\partial_u^\alpha g\|_\infty .
\]
The local functional \(g\mapsto\sigma(\chi_i g)\) still consists of jets of no greater orders. It satisfies
\[
              |\sigma(\chi_i g)|\le C_k^r M_i\|g\|_{s,r}. \tag{8}
\]
For completeness, list the sites with repetitions according to their multiplicities as \(a_1,\ldots,a_d\) in the chart, \(d\le2r\). The Kergin polynomial
\[
     I g(u)=\sum_{j=0}^{d-1}
       [a_1,\ldots,a_{j+1}]\,D_{u-a_1}\cdots D_{u-a_j}g
\]
uses the unnormalized integral over the barycentric simplex of volume \(1/j!\) at the displayed knots. The remainder is \([a_1,\ldots,a_d,u]D_{u-a_1}\cdots D_{u-a_d}g\). This follows by splitting the last barycentric weight in \([A,u]h-[A,a]h=[A,a,u]D_{u-a}h\) and iterating. For \(C^{2r}\) tests the remainder vanishes to order at least the listed multiplicity at each knot, since its absolute value is bounded by a finite constant times \(\prod_j|u-a_j|_\infty\). Taylor's formula gives agreement on every jet in question. The coefficient sum of \(Ig\) is at most \(\sum_{j\le s}(2kr)^j\|g\|_{s,r}/j!\le C_k^r\|g\|_{s,r}\). This proves (8). The estimators below only require tests of class \(C^{2r}\) or better, so no limiting issue at \(s=2r-1\) arises.

Take the product partition with complementary weights \(1-B(t),B(t)\) on each consecutive mesh interval after rescaling that interval to \([0,1]\), where
\(B(t)=\int_0^t [v(1-v)]^{3r}\,dv/\int_0^1[v(1-v)]^{3r}\,dv\).
The pieces join with \(3r\) continuous derivatives. For \(g_{i,\alpha}=\chi_i u^\alpha\), extended by zero outside its chart, the piecewise coefficient bound from the beta integral gives
\[
 W_i(t)=\prod_a(1+n d(t_a,i_a/n))^2,\qquad
 \| W_i\partial_t^\beta g_{i,\alpha}\|_\infty
       \le C_k^r(C_k nr)^{|\beta|_1}\quad (|\beta|_1\le3r-1).
\]

Use the univariate Fejér kernel \(K_m\) at \(m=\lfloor F_0/6\rfloor\) and \(\psi=K_m^3/\int K_m^3\). This is a probability density of degree at most \(F_0/2\) and \(\psi(t)\le C F_0(1+F_0 d(t,0))^{-6}\), by the sine formula and the near-zero integral. Put \(\Phi g=\psi^{\otimes k}*g\) on the continuous torus, and \(S=I-(I-\Phi)^r\), of degree at most \(F_0/2\) with \(L^p\) operator norm at most \(2^r\). For the measured low polynomial \(Z=\sum_{|j|_\infty\le F_0}\ell_j\sigma(X^j)e(j\cdot t)\), one has \(S\sigma=R Z\) with \(\|R\|_{p\to p}\le C_k^r\). For flat data take \(R=S\). For triangular data multiply its symbol by the tensor product of the inverse triangular gains with a linear taper from \(F_0/2\) to \(3F_0/4\). The univariate tapered inverse has coefficient sum \(O(F_0)\) and sum of absolute second differences \(O(1/F_0)\), including the breaks. Two summations by parts bound its kernel by \(C\min(F_0,1/(F_0d(t,0)^2))\), proving the operator bound.

For a random shift \(h\) of density \(\psi^{\otimes k}\), represented in \([-1/2,1/2]^k\), one has \(\mathbb E[|h|_1 W_0(h)]\le C_k/F_0\) by the sixth-power decay. The derivative of \((I-S)g\) of order \(\beta\) is the expectation of \(\prod_{a=1}^r(I-T_{h_a})\partial^\beta g\), with independent translates \(T_{h_a}\). Integrate one directional derivative on each segment. The weight at the starting point is bounded by the weight at \(t-\sum_a s_a h_a\) times \(\prod_a W_0(h_a)\), \(0\le s_a\le1\). Consequently on chart \(C_j\),
\[
  \| (I-S)g_{i,\alpha}|_{C_j}\|_{s,r}
           \le (C_k/b)^r\,D(i,j),\qquad
   D(i,j)=\prod_a(1+|i_a-j_a|_{\rm cyc})^{-2}. \tag{9}
\]
Indeed the derivative bound uses \(|\beta|_1+r\le3r-1\) and the factor \((nr/F_0)^r\le b^{-r}\). In going to coordinates of \(C_j\) one uses \(W_i(j/n)\le4^k W_i(t)\) there. All constants before choosing \(b\) are independent of \(b\).

Apply (8) and (9) after partitioning the residual by the \(\chi_j\). Since \(S\) is symmetric and \(S\sigma=R Z\), we obtain
\[
         M_i\le\int_{C_i}|R Z(t)|\,dt
                    +(C_k/b)^r\sum_j D(i,j)M_j .
\]
Choose \(b\) large in terms of \(k\) so the last matrix has every row and column sum below \(1/2\). Hölder and bounded overlap now imply \(\|M\|_{\ell^p}\le C_k^r n^{-k/p'}\|Z\|_p\) simultaneously for all \(p\).

For \(h\ge F_0\), test the tensor Fejér image on a cell of side \(1/n\) at \(i/n\) against a function bounded by one, or at a single point in the cell. In either case the corresponding test on input chart \(C_j\) has norm \(\|\cdot\|_{s,r}\) at most
\[
    C_k^r(h/F_0)^s D(i,j)
                \begin{cases}1 &\text{for a cell dual test},\\
                              h^k &\text{for evaluation}.
                \end{cases}
\]
To verify this use \(|K_h^{(l)}(v)|\le C^{l+1}h^{l+1}(1+h d(v,0))^{-2}\). The derivative Fourier coefficients have absolute sum at most \(C^{l+1}h^{l+1}\) and absolute second-difference sum at most \(C^{l+1}h^{l-1}\), by rescaling the piecewise polynomial \(x^l(1-|x|)_+\) and including the derivative jumps. This proves the bound by two summations by parts. Integrating the normalized envelope \(h(1+h d)^{-2}\) over one cell costs \(O(1)\), and when the cyclic center gap is \(d_0>3\), at most \(C(n/h)d_0^{-2}\) since each distance is at least \(d_0/(2n)\). Evaluation costs at most \(C h(1+d_0)^{-2}\). Multiply over coordinates and use \(h/(nr)\le 2b h/F_0\). Applying (8), interpolating the cell \(L^1,L^\infty\) bounds and summing over cells gives
\[
         \|A_h\widehat\sigma\|_p
           \le C_k^r(h/F_0)^s (h/n)^{k/p'}\|Z\|_p .
\]
Absorb \((2br)^{k/p'}\le C_k^r\). This proves input 2 for \(F_0=f\).

For input 1 at \(f\ge B_k r\), use this estimate with flat gains at \(F_0=\lfloor(f-1)/2\rfloor\ge f/4\). Its charts have side at most \(16br/f<B_k r/f\). For every measure \(\lambda\) supported on \(S\) apply the estimate at \(p=1\) to \(X^{F_0\mathbf1}\lambda\). Choose \(h=\max(F_0,2|\gamma-F_0\mathbf1|_\infty)\). The desired coefficient has Fejér gain at least \(2^{-k}\), and hence
\[
       |\lambda(X^\gamma)|
          \le 2^k C_k^r(h/F_0)^s(2F_0+1)^k
                    \max_{a\in D}|\lambda(X^a)|.
\]
By finite-dimensional duality or Hahn–Banach this gives the required interpolating polynomial with coefficient sum bounded by the displayed prefactor. For \(|\gamma|_\infty\le A\) it is at most \(2^{A^4}\). This reasoning requires no higher assumption on the amplitudes and makes no use of the rational algorithm.

## Proof of the analytic inputs for the global count at \(r\le f<B_k r\)

For input 1 let \(a_1,\dots,a_d\) denote the points of \(S\) in unit complex coordinates, \(d\le r\). The empty set is immediate. For a Laurent polynomial \(h\) one has the identity
\[
 h(X)=h(a)+\sum_{j=1}^k(X_j-a_j)D_j^a h(X),\qquad
 D_j^a h(X)=[a_j,X_j]_j\,h(X_{<j},\,\cdot\,,a_{>j}).
\]
Here the bracket is the complex divided difference. The quotient is Laurent polynomial by the geometric sum, also for negative powers. Iterating at \(a_1,\dots,a_d\) gives a polynomial part of degree at most \(d-1\) and a remainder which is a sum of products of \(d\) factors times iterated differences of length \(d\). Each product contains one coordinate difference for each site. Thus the polynomial part agrees on all sites. For a monomial with \(|\gamma|_\infty\le A\), each difference operation costs at most \(A\) in coefficient sum and does not enlarge the Laurent box. The interpolant therefore has coefficient sum at most \(\sum_{l<d}(2k A)^l\le2^{A^4}\), as required.

For input 2 list the jet sites with repetitions according to their orders, using \(d\le2r\). The same interpolation formula agrees with every jet since the remainder products vanish to the corresponding orders and all Laurent polynomials are analytic near these sites. Apply it to \(g(X) X^{r\mathbf1}\) for a Laurent test \(g\) of degree \(h\) in each coordinate. Multiplication of the interpolant by \(X^{-r\mathbf1}\) returns a test supported in the measured box \([-r,r]^k\).

Here is the sharp bound on its coefficient sum. Put \(R_*=h/r\ge1,\ \eta=(4R_*)^{-1}\). An iterated difference of length \(l\) at unit coordinates has supremum at most \(C_k^r R_*^l\|g\|_\infty\) there. Indeed each such expression is either zero or a mixed divided difference. After a difference in coordinate \(j\) no variables larger than \(j\) remain. A further difference at \(j\) appends a knot by the divided-difference identity with one varying knot. A difference at a smaller coordinate freezes later coordinates at the new site and takes a first difference in that smaller coordinate. This proves the description by induction. For the bound, \(g X^{r\mathbf1}\) grows by at most \(\exp(C k(h+r)\eta)\le C_k^r\) on the product of annuli of boundary radii \(1\pm\eta\), by the maximum principle for Laurent polynomials in each variable. In a coordinate with \(q\ge1\) divisions use the divided-difference contour formula on both circles of the annulus, with the inner orientation reversed. This excludes the pole at zero. Of the \(q+1\) reciprocal linear factors bound \(q-1\) by \(\eta^{-1}\) each. The last two integrate to at most \(C/\eta\) by Cauchy–Schwarz and \(\int |z-a|^{-2}\,|dz|\le C/\eta\) for unit \(a\) on either circle of integration. Repeated knots follow by continuity. Thus the cost in that coordinate is \(C\eta^{-q}\). Multiplying the estimates gives the claimed bound.

Each product of \(l\) coordinate differences has coefficient sum at most \(2^l\), and there are at most \(k^l\) terms at that level. Thus the measured interpolant has coefficient sum at most \(C_k^r(h/r)^s\|g\|_\infty\). The measured low moments of a jet functional \(\sigma\) are individually bounded after gain division by \((f+1)^k\|Z\|_p\), where \(Z\) is its measured low polynomial. The continuous full \(L^1\) dual tests of the high Fejér image have supremum at most one, and pointwise tests at most \((h+1)^k\). Interpolating these bounds yields
\[
      \|A_h\widehat\sigma\|_p
         \le C_k^r(h/r)^s(f+1)^k (h+1)^{k/p'}\|Z\|_p .
\]
Since \(f\le B_k r\), all extra factors relative to (2) are bounded by another \(C_k^r\). This proves the global case.

## Switching with any additive prediction algorithm

Suppose a rational polynomial-time algorithm gives the estimate (1) through \(4H\) with additive error \(2^{-b}\), polynomial in \(b\). Take \(b=P^3\) and write this approximation \(v^L\). Use \(v^R\) through \(2H\) if the rank test succeeds and
\[
             \max_{|\gamma|_\infty\le2H}|v^R_\gamma-v^L_\gamma|
                                      \le 2^{-P^2} .
\]
Otherwise use \(v^L\). This comparison uses rational squared moduli. For \(\delta>2^{-P}\) the change costs at most \((4H+1)^k2^{-P^2}\), absorbed along with \(2^{-P^3}\) into \(\|z\|_p\). If \(\delta\le2^{-P}\), the rank test succeeds and the rational branch is safe. Rejection implies, by the gain at least \(2^{-k}\) at \(4H\) through \(2H\), that
\[
  2^{-P^2}<2^k\big(C_k^r(4H/f)^{s+k}\|z\|_p+2^{-P^3}\big).
\]
The factor outside \(\|z\|_p\) has logarithm \(O_k(A^2)\), so rejection permits absorption of the additive term into \(\|z\|_p\) for every \(p\). It cannot occur at zero noise. For normalized Fourier RMS through \(h\le H\), Parseval at \(2h\) gains \(((2f+1)/(2h+1))^{k/2}\), canceling the extra exponent \(k/2\) at \(p=2\). The returned moments can then be restricted to the requested box.

## Checks and limitations

* The rank and block arguments use the full tensor observation box and the extra translated rank tests, since negative powers require invertible shifts. No projection onto a one-dimensional frequency line has enough moments in general.
* The only arithmetic orbit is that of the rational candidate. The true spectrum may have arbitrarily close or nonalgebraic sites. Membership of a joint eigenvalue on the unit circle is forced arithmetically only after assigning it at least one nearby true site.
* A projected residual on two annihilating factors is small to second order, but converting that estimate to jets using the true support would raise a conditioning issue. Instead the proof forces exact nilpotency identities in a rationally defined candidate. The associated number fields have polynomial degree for fixed \(k\), even when the full splitting field does not.
* The rational branch is unconditional under the stated count hypothesis. The last switching argument presupposes the separate additive algorithm for the same model. This note does not supply that algorithm, check bibliographic priority, or formalize the argument in a proof assistant.
