# Audit of multivariate rational prediction near exact data

26 December 2026

I reviewed the draft *Exact rational prediction at tiny noise in several dimensions* (SHA-256 `fbb2e282ab9a26de7cf1f9964c86b79a3451acda448a6adcfe6c8ae4129ed2b3`) and the interface to *A continuous-location polynomial moment solver and Fourier feedback* (SHA-256 `dd2d2d635e8f9e71073a4520468c7bdb2d08d0435ff51b2bc7f0e63ffbee9691`). Line references below are to the first draft. This is an internal mathematical check.

## Verdict

I found no fatal gap in the rational algorithm or in its use for simultaneous all-noise prediction. The proof needs the full low tensor box, the stated dimension-dependent density margin, fixed dimension for polynomial cost, and rational real and imaginary parts of the observations. It makes no separation or bit-size assumption on the truth. It gives high moments, with no assertion that the computed moments have a sparse or positive realization.

I give a shorter alternative proof below. It proves the stronger local assertion
\[
              \dim E_w\ \le\ \#\{t\in S:\|X(t)-w\|_\infty<\rho\}.
\]
The entire argument after the commuting shifts uses rational matrix bounds, two Kronecker products, and interpolation. It eliminates the algebraic-number-field argument and the arithmetic lower bound on arbitrary products of nilpotents. The stronger assertion controls the dimension of the local generalized eigenspace even when the jet has many mixed components.

For the all-noise implication one precision conversion should be explicit. The continuous feedback draft gives a relative additive term multiplied by the data norm and an amplification factor. The switch in the rational draft asks for an absolute additive term. Below I give a polynomial choice of the feedback iteration count giving precisely that interface.

## Independent proof after the rank test

Use the notation of lines 42–86. Retain the constants \(A,J,\rho,P\) of that draft and the hypothesis \(\delta\le 2^{-J^5}\). Take \(R>0\). In particular \(D=\{0,\ldots,f-1\}^k\), \(F=\{0,\ldots,f\}^k\), \(I\subset D\) is the selected index set, \(G=H_I\), the \(v_i\) for \(i\in I\) are the standard basis, and \(v_{a+e_j}=T_jv_a\) whenever both indices lie in \(F\). Put
\[
 Y^0(q)=\mu(X^{-f\mathbf1}q),\qquad
 b_\gamma=G^{-1}\big(Y^0(X^{i+\gamma})\big)_{i\in I}
               \quad(\gamma\in\mathbb N_0^k).
\]
This is a proof device only. The true functional \(Y^0\) exists on all polynomials even though only a finite window of noisy entries is available.

### Propagate the comparison with true columns

For \(a\in F\) all \(i+a\) are measured, so the inverse minor estimate gives
\[
           \|b_a-v_a\|_2\le 2^{A^7}\delta.
\]
For \(|\gamma|_1\le A\), take the interpolant
\(F_\gamma=\sum_{a\in D}c_aX^a\) of input 1, with \(\sum_a|c_a|\le2^{A^4}\). On the true support both \(X^\gamma=F_\gamma\) and \(X^{\gamma+e_j}=X_jF_\gamma\) hold. Thus
\[
 b_\gamma=\sum_{a\in D}c_a b_a,\qquad
 b_{\gamma+e_j}=\sum_{a\in D}c_a b_{a+e_j}.
\]
Every \(a+e_j\) lies in \(F\). Subtract, use \(T_jv_a=v_{a+e_j}\), and use \(\|T_j\|_2\le 2^{A^8}\) to obtain
\[
 \|b_{\gamma+e_j}-T_jb_\gamma\|_2
 \le 2^{A^4}(1+2^{A^8})2^{A^7}\delta
 \le 2^{A^9}\delta .
\]
Iteration along any path of at most \(A\) unit steps, starting from \(b_0-v_0\), gives
\[
             \|b_\gamma-T^\gamma v_0\|_2
                         \le 2^{A^{11}}\delta
                    \qquad (|\gamma|_1\le A).                  \tag{A}
\]
No propagation step multiplies by the total variation of \(\mu\).

For a polynomial \(Q\) of degree at most \(\#S\) with coefficient sum at most \(2^A\), define
\[
    M_Q=\big(Y^0(X^{i+j}Q)\big)_{i,j\in I}.
\]
Apply (A) on the \(j\)-th column with exponents \(j+\gamma\) for monomials of \(Q\). Indeed \(|j|_1+\deg Q\le k(f-1)+f^k\le A\), by \(\#S\le f^k\) and the definition of \(A\). For \(k\ge2\), \((f+1)^k-f^k\ge kf^{k-1}\ge k(f-1)\), and \(4H\) covers \(k=1\). Using \(v_j=T^jv_0\), commutation, and \(\|G\|_2\le2^{A^5}\), we have
\[
          \|GQ(T)-M_Q\|_2\le2^{A^{13}}\delta.                \tag{B}
\]
For example the column error is at most \(\|G\|_2 2^A 2^{A^{11}}\delta\), and passing to operator norm costs at most \(\sqrt R\). The matrix \(M_Q\) is a sum of rank-one matrices indexed only by sites at which \(Q\) is nonzero. In particular
\[
                  \operatorname{rank} M_Q
                  \le\#\{t\in S:Q(X(t))\ne0\}.               \tag{C}
\]
This argument compares *all* such polynomials with rank-controlled matrices, including polynomials which vanish on only a prescribed part of the true support.

### Two elementary arithmetic gaps

For each coordinate matrix \(T\), consider the rational complex matrices
\[
                T\otimes I-I\otimes T,\qquad
                T\otimes\overline T-I .
\]
Here the last identity is of size \(R^2\) and the bar means entrywise complex conjugation. Their eigenvalues include every difference \(w-w'\) of coordinate eigenvalues of \(T\), and every \(|w|^2-1\), respectively. This follows by ordinary triangularization, including for defective matrices. They have size \(d=R^2\le A^2\), common positive denominator \(D_1^2\le2^{2A^7}\), and operator norm at most \(2^{A^9}\) by lines 86 and 128. The last estimate also follows directly from \(\|T\|_2\le2^{A^8}\).

For a matrix of this kind, the product of its nonzero eigenvalues counted with multiplicity is up to sign the lowest nonzero coefficient of its characteristic polynomial. Clearing denominators by \(D_1^{2d}\) makes every coefficient a Gaussian integer. If there is at least one nonzero eigenvalue, each such eigenvalue therefore has modulus at least
\[
               D_1^{-2d}2^{-(d-1)A^9}>2^{-J}.
\]
This proves both separation of different joint eigenpoints in maximum distance and the gap from the unit circle expressed via \(\big||w|^2-1\big|\). Neither a splitting field nor spectral projectors are needed.

### Dimension bound and mixed jets

Use the joint generalized eigenspaces \(E_w\) of lines 112–117. For each \(w\) let \(S_w=\{t\in S:\|X(t)-w\|_\infty<\rho\}\). These sets are disjoint by the first gap, since \(2\rho<2^{-J}\). For each \(t\notin S_w\) choose \(a(t)\) with \(|w_{a(t)}-X_{a(t)}(t)|\ge\rho\), and form
\[
                  Q_w(X)=\prod_{t\in S\setminus S_w}
                          (X_{a(t)}-X_{a(t)}(t)).
\]
The empty product is one. The coefficient sum is at most \(2^{\#S}\). Thus (B) and (C) apply with \(\operatorname{rank}M_{Q_w}\le\#S_w\).

On \(E_w\) every factor of \(Q_w(T)\) is invertible. Writing \(N_a=(T_a-w_a I)|_{E_w}\), the inverse is a sum of at most \(R\) terms because \(N_a^R=0\). Its norm is at most \(R\rho^{-R}(1+\|N_a\|)^{R-1}\). With \(\#S,R\le A\), \(\|N_a\|\le 2^{A^8+1}\), and \(\log_2(1/\rho)=J^2\), the product of these bounds is at most \(2^{J^3}\). Thus for any unit vector \(v\in E_w\),
\[
           \|G Q_w(T)v\|_2\ge2^{-A^6-J^3}.
\]
The factor \(G\) need not preserve the block. Its global smallest singular value suffices. If \(\dim E_w>\#S_w\), then \(E_w\) contains a unit vector in \(\ker M_{Q_w}\), contradicting (B) since \(2^{A^{13}-J^5}<2^{-A^6-J^3}\). This proves the claimed dimension bound, including the impossibility of an empty assigned set. In particular, an empty truth cannot yield \(R>0\).

Every \(w\) now lies within \(\rho\) of a true point on the torus. The second gap forces \(|w_a|=1\) for each coordinate. On \(E_w\) the commuting nilpotents \(N_a\) are simultaneously strictly upper triangular in some basis. To see this, intersect kernels successively, using invariance under the remaining nilpotents and the existence of a nonzero kernel on each nonzero invariant space. Take a common kernel vector as the first basis vector and repeat on the quotient. Every mixed product of \(\dim E_w\) shifts centered at the eigenvalues is zero on this block. Therefore the binomial series in lines 159–166 truncates at total order strictly below \(\dim E_w\le\#S_w\), also for negative powers. This proves all conclusions needed for the jet estimate. No quantitative condition number of a triangularizing basis enters.

One can also sum the local dimension bounds to get \(R\le\#S\). At exactly zero noise \(H_D\) has rank \(\#S\) by input 1 and nonzero weights, and the shifts are then diagonal on the true evaluation coordinates. At tiny positive noise the general proof permits nilpotent blocks, as it must.

## Checks of the submitted proof

### Moment geometry and exact operations, lines 7–108

* Treat \(k,f,H,r\) and the auxiliary cutoffs as positive integers. Haar measure on the torus has total mass one. “Gaussian rational” here means a number in \(\mathbb Q(i)\). Formula (1) is for the tensor Fejér image with gain \(\prod_a(1-|j_a|/(h+1))\) on the target box. The RMS conclusion requires the extra look-ahead through twice the requested cutoff.
* The qualitative interpolation claim on \(S\) indeed implies the cardinality bound. For any fixed site, taking one linear factor for each of the other sites in a coordinate separating it from that site gives a polynomial equal to one there after normalization and zero at all other sites. Hence the evaluation span on \(D\) must have rank \(\#S\). No bound on this possibly ill-conditioned normalization is used. A direct covering by \(\lceil f/(B_kr)\rceil^k\) cubes also suffices in the large-bandwidth case.
* The shift by \(-f\mathbf1\) makes the measurement box exactly \(F+F\). With the **bilinear** convention the noiseless \(H_F^0\) equals the sum over the sites of evaluation columns times their transposes weighted by \(X^{-f\mathbf1}\mu\). This gives the identity with \(V_E H_E^0 V_E^{\mathsf T}\) even for signed or complex weights. For \(D+e_a\) the shifted interpolation argument only uses exponents with absolute coordinate at most \(f\), including a possible \(-1\). The entrywise perturbation is at most \((f+1)^k\delta\). With \(|F|\le A\) and the coefficient bound, the two interpolation matrices and both errors fit the factor \(2^{A^5}\).
* Inverting the triangular gains introduces denominators \(\prod_a(f+1-|j_a|)\), each dividing \(((f+1)!)^k\). Multiplication by the product of the supplied denominators therefore clears all measurements simultaneously. Repeated appearances of an entry in many Hankel positions do not require new denominator factors. The claimed powers \(A^3,A^4,A^6\) dominate the binary sizes and inverse minor norm by the determinant expansion. For a nonsingular minor \(B\) and rank-deficient comparison \(C\) take a unit vector in \(\ker C\), giving \(\|B-C\|\ge1/\|B^{-1}\|\). This proves all the rank tests even without a lower bound on any nonzero singular value of the true Hankel matrix.
* For a symmetric matrix of rank \(R\), selecting \(R\) independent columns also selects spanning rows by transpose. A relation of the columns on those rows extends to every row. Thus the corresponding principal submatrix is invertible. This argument works for complex symmetric matrices even with isotropic vectors. Replacing transpose by conjugate transpose would break the moment argument.
* The Schur complement of the chosen principal block is zero in \(H_F\). Pairing \(T_jv_c\) with a basis vector \(v_i\) gives \(Y(X^{i+e_j+c})=Y(X^{i+c+e_j})\) whenever \(c+e_j\in F\). For distinct \(j,l\), \(i+e_j+e_l\in F\) for every basis index \(i\in D\). Equality of the two mixed products therefore holds on a basis. The translated rank test implies the shifted columns span, since the restriction \(H_{D+e_j}\) factors through their span. This proves invertibility and allows negative powers. With \(G\) symmetry of every shift, (5) extends every measured value exactly after division by the gains. In the zero-rank case \(F+F\) covers the whole data box, so the stated zero prediction is correct.
* Exact Gaussian rational rank and inverse computations admit polynomial bit complexity via elimination with minor bounds or fraction-free elimination. The shift entries all use the same cleared minor. Multiplication by its conjugate clears the Gaussian denominator using the integer norm, within \(2^{A^7}\). Inverses of the shifts have polynomial-bit common denominators by the same argument. Products of \(O_k(H+f)\) matrices then use denominator bit length at most that number times the per-factor bound. Numerator bit length adds at most another \(O_k((H+f)\log A)\) from matrix multiplication counts. Rounding or approximating eigenvalues is unnecessary. A fixed pivot order makes the rank selection deterministic.
* For the submitted vanishing-ideal estimate, \(Y(X^iQ)\) for \(Q\) supported in \(F\) uses only available entries when \(i\in I\). The proof first estimates \(Q(T)v_0\), then commutes it with \(T^i\). This correctly avoids asking for unobserved \(Y(X^{i+j}Q)\). The coefficient bound \(2^{A^4}\), the path length at most \(A\), and the exponential powers in (6)–(7) have ample slack. In particular the interpolated sum \(\sum_\gamma c_\gamma F_\gamma\) has coefficient sum at most \(2^{A+A^4}\). The telescoping argument uses \(F_0=1\). All interpolants are used only in estimates.

### Arithmetic and local multiplicity, lines 110–168

* In the original proof the degree of the field of the \(k\) joint eigenvalues over \(\mathbb Q(i)\) is at most \(R^k\). It suffices to adjoin each one successively. The clearing scalar \(D_1\) is a positive integer. Its scaled eigenvalues are integral over \(\mathbb Z[i]\), hence over \(\mathbb Z\). Every conjugate is a root of the characteristic polynomial of a scaled matrix or of the conjugate matrix according to the image of \(i\). For \(\lambda\overline\lambda-D_1^2\) one can separately adjoin the conjugate root, giving degree at most \(2R^2\) over \(\mathbb Q\). This needs no assumption that the joint field is closed under conjugation.
* The cofactor argument is sound for nonnormal blocks. The row span of \(C\) is the annihilator of \(\ker C\) in the linear dual. A row of \(M\) outside that span increases the rank by one. The last-row cofactor vector of a nonsingular minor lies in \(\ker C\) upon extension by zeros. The determinant and cofactors lie in the joint field with integral entries, and the determinant is nonzero. With \(R,m\le A\), the submitted conjugate bounds \(2^{A^{10}}\) for entries and \(2^{A^{12}}\) for determinants suffice by matrix multiplication and the determinant expansion. Dividing the determinant bound by the norm of the cofactor vector and \(D_1^m\) leaves a lower bound larger than \(2^{-J}\). This controls the restriction directly and avoids amplification by oblique projections.
* The original assignment uses one coordinate per true site, and this coordinate can vary from site to site. In particular one can prescribe every coordinate sequence on the assigned sites. Unassigned factors are inverted first on the joint block. The resulting loss is at most \(2^{J^3}\), and replacing the assigned coordinates by the exact eigenvalues costs at most \(m2^{mA^{10}}\rho\). Both losses are harmless at the stated tiny-noise threshold. The resulting mixed products vanish by the arithmetic gap. Separate nilpotence of each shift alone would be insufficient for the desired total degree.
* A moment sequence \(w^\gamma p_w(\gamma)\) on the unit torus is realized by a linear combination of derivative evaluations at the unique corresponding point, by the monomial identity \(\partial^\alpha X^\gamma=(-2\pi i)^{|\alpha|}\gamma^\alpha X^\gamma\). This uses ordinary derivatives of tests and works for both positive and negative frequencies. Chord distance bounds torus distance as stated. Each assigned site belongs to at most one joint block. The enlarged large-bandwidth charts have side at most \(4br/f+\rho/2<B_kr/f\). This gives the needed multiplicity count, including collisions of true and predicted sites, with slack even for a half-open source hypothesis. The factor \(2r\) counts the true and candidate budgets together.

### Analytic inputs, lines 170–255

* The Kergin remainder identity uses fixed directional vectors during each differentiation. The simplex volume \(1/j!\) is necessary for the exponential-in-\(r\) bound. If a knot occurs \(m\) times, the remainder is \(O(|u-a|^m)\) there, and \(C^{2r}\) Taylor expansion forces all derivatives of total order below \(m\) to vanish. This argument is valid also at a boundary of a chart, by taking interior directions in an open cone. The sum of coefficient bounds is at most \(e^{2kr}\) times the scaled derivative norm. The product rule for \(\chi_i\) times a jet test does not enlarge the jet order. Charts without sites contribute zero.
* It is enough to describe the partition as \(C^{3r}\). The beta-switch derivatives through that order agree at both endpoints. The normalization \((6r+1)!/((3r)!)^2\) and the finite binomial expansion have at most exponential size in \(r\). In rescaled coordinates differentiating a polynomial of degree \(O(r)\) costs \(O(r)\) per derivative in coefficient sum. The factors \(nr\) and \(C_k^r\) in the weighted estimate follow since \(W_i\le4^k\) on its own chart.
* \(S=I-(I-\Phi)^r\) is spectrally supported in the low half-box because the constant term vanishes and each power is a composition of convolutions. Its norm is bounded by the sum of the remaining binomial coefficients. For the inverse gain, the compact taper on \(|j|\le3F_0/4\) keeps the denominator away from zero. On smooth pieces the second differences are \(O(F_0^{-2})\), and the finitely many crossing differences cost \(O(F_0^{-1})\) each. This yields an integrable kernel majorant. The two powers in \(W_i\) and one in the shift moment leave integrable tails under sixth-power kernel decay. The weighted finite difference integrates \(r\) directional derivatives at total order at most \(3r-1\), enough for both endpoints in \(p\).
* The residual partition costs exactly one summable matrix of weights \(D(i,j)\) after (8). Its row and column sums are bounded by \((1+2\sum_{a\ge1}(1+a)^{-2})^k\). All constants in that contraction estimate are independent of \(b\) until it is chosen large. For the block data term Hölder costs \((2/n)^{k/p'}\), and there is bounded overlap including chart boundaries. This gives the advertised \(n^{-k/p'}\) dependence.
* In the cell duality step, the derivative estimates of the Fejér kernel follow by sampling \(x^l(1-|x|)_+\) at mesh \(1/(h+1)\). The variation of its first derivative on smooth pieces plus its jumps is bounded by \(C^{l+1}\), including \(l=0,1\). Two summations by parts give the asserted envelope. For each cell the \(L^1\) bound has no \(h^k\) and the pointwise bound has \(h^k\). The inequality \(\|g\|_p\le\|g\|_1^{1/p}\|g\|_\infty^{1/p'}\) then gives \(h^{k/p'}\) before summing. The factor \((f/n)^{k/p'}\) is at most \((2br)^k\le C_k^r\).
* The input-1 argument uses the independently proved **jet** estimate with flat gains at the smaller cutoff, rather than a prediction algorithm. At \(F_0=\lfloor(f-1)/2\rfloor\), the original density assumption ensures its charts meet the count requirement. Modulating by \(X^{F_0\mathbf1}\) maps its low box into \(D\). The chosen high gain at \(\gamma-F_0\mathbf1\) is at least \(2^{-k}\). The bound for all complex weight vectors \(\lambda\) gives a factorization of the evaluation functional through the low analysis map with the maximum norm. Extending this functional by Hahn–Banach yields coefficients of the stated absolute sum. No site conditioning enters.
* In the global regime the Laurent divided differences respect negative exponents because the quotient by \(X_j-a_j\) is a geometric sum. Every branch of the iterated formula contains one annihilating factor per knot, giving the claimed jet agreement. The shift by \(X^{r\mathbf1}\) and back puts a total-degree \(2r-1\) interpolation polynomial in \([-r,r]^k\). The annular contour argument has the right exponent even for repeated knots. A shorter check is to use the closed polyannulus \(e^{-1/T}\le|X_j|\le e^{1/T}\), \(T=h/r\), as in the grid manuscript. On that annulus the shifted input grows by at most \(e^{2kr}\). Each coordinate division costs at most \(4T\) there by the maximum principle on the two boundary circles and the bound \(|X_j-a_j|\ge1-e^{-1/T}\ge1/(2T)\). This argument also handles negative powers and many alternating divisions. For the last conversion to (2) all residual polynomial factors in \(f\) are absorbed since \(f\le B_kr\).

## All-noise switch and feedback interface

Lines 257–268 are sound under the additive premise. I also checked the interface against the continuous feedback draft. Choose \(b\) large enough for **both** contractions, and enlarge \(B_k\) to at least \(64b\). The rational algorithm can use the global-count argument throughout \(f<B_kr\). The continuous feedback proof can switch to charts already at \(4br\) because their side is still below \(B_kr/f\) or the count bound is global.

The feedback estimate is
\[
 \|A_h(v^L-x)\|_p\le C_k^r(h/f)^{s+k/p'}
             \big(\|z\|_p+2^{-q}\|y_{\rm pol}\|_p\big),
                  \qquad f\le h\le4H,
\]
where \(y_{\rm pol}=\sum_j y_j e(j\cdot t)\). For the absolute-precision interface take
\[
 q=P^3+A^4.
\]
Indeed \(\|y_{\rm pol}\|_p\le(2f+1)^k 2^{B_{\rm in}+1}\) for every \(p\). The logarithm base two of the product of this bound and \(C_k^r(4H/f)^{s+k}\) is \(O_k(A^2)\). Enlarging \(C(k)\) once covers all small sizes and makes this less than \(A^4\). Thus the absolute additive error is at most \(2^{-P^3}\). This conversion remains polynomial in the input size and \(H\) at fixed dimension. The precision parameter grows very rapidly, so this is a bit-complexity assertion.

I checked the following parts of the continuous feedback proof which are important to this conversion.

* For polynomials through degree \(M\), sampling all scaled derivatives of order below \(r\) on a mesh of spacing at most \(1/(2kM^2)\) has norming factor at most two by the univariate Markov inequality applied to each derivative. Each Kergin remainder term has a polynomial quotient of degree at most \(M-r\). The local LP therefore tests the needed product *exactly*. No support is rounded and no truth amplitude bound is implicit. The auxiliary estimate for \(C^{r-1}\) tests follows by first using smoother tests and then standard polynomial or smooth approximation in that norm. For the actual feedback residuals the higher smoothness is already present.
* The order-\(4J\) Bernstein polynomial of the sampled switch has zero endpoint derivatives through \(J\) because the first and last \(J+1\) samples are constant. Through order \(3r\), the derivative factors from finite differences cancel against the step sizes by repeated integration. This keeps the contraction constant independent of the high smoothness \(J\). Beyond order \(3r\) the bound \((8J)^l\) suffices. For \(P_0\) a sufficiently large multiple of \(nJ\), the Fourier tail in the scaled derivative norm is exponentially small in \(J\). Taylor truncation on the chart can use degree a large multiple of \(J+\max(P_0,4H)/n\) because the scaled derivative factor is at most \(e^{2V}\) with \(V\) the bound on the phase. The required rational approximations have polynomial guard-bit cost. The normalization \(Y_*\) is either zero or has a reciprocal of polynomial bit length.
* The feedback identity compares \((w_l^t-v_l)(P)\) by the local LP and \(v_l(P-G)\) by the exact local moment inequality. This split is essential. The true local moment norms themselves are bounded by the same contraction and the true low data \(y_{\rm pol}-z\). The all-ones matrix for the approximation errors has norm \(n^k\) on every \(\ell^p\), and the factor \((1+4H)^{-4k}\) in the precision absorbs both this and the output coefficient count. A separate application with zero truth and noise \(y_{\rm pol}\) controls intermediate array sizes by observed data. Rounding each new array to a fixed precision and solving a rational LP at each update therefore has polynomial bit cost.
* In the small-cutoff case the Laurent box \([-4H-2r,4H+2r]^k\) covers every tested product after the shift. Rational points \(\pm(1-t^2+2it)/(1+t^2)\) with \(-1\le t\le1\) and rational mesh give a polynomial-sized norming set by angular Bernstein. The exact small-cutoff LP has no precision term. The output can be a list of moments with no realizing sparse measure specified.

Use the comparison tolerance \(2^{-P^2}\) on \(|\gamma|_\infty\le2H\), squaring the moduli for a rational comparison. When \(\delta>2^{-P}\), \(\|z\|_p\ge\delta\) by coefficient extraction. A successful switch changes the output through \(2H\) by at most \((4H+1)^k2^{-P^2}\) in any of the image norms by the triangle inequality. This and \(2^{-P^3}\) are absorbed by \(\|z\|_p\). Rejection leaves only the additive term to absorb.

When \(\delta\le2^{-P}\), the rational branch succeeds and is safe if selected. On rejection, both estimates at \(4H\) and one differing Fourier coefficient of index at most \(2H\) yield
\[
       2^{-P^2}<2^k\{C_k^r(4H/f)^{s+k}\|z\|_p+2^{-P^3}\}.
\]
The constant here may be enlarged to combine the two errors. This holds separately for every \(p\), although the algorithm never uses \(p\). Since the amplification has logarithm \(O_k(A^2)\), the inequality forces \(\|z\|_p\) large enough to absorb \(2^{-P^3}\). Rejection is impossible at exactly zero noise.

The all-noise result obtained this way gives the image estimates through \(2H\). At \(2h\), \(f\le h\le H\), the gain on \([-h,h]^k\) is at least \(2^{-k}\). Parseval and \((2f+1)/(2h+1)\le(3/2)f/h\) absorb the extra power \(k/2\), giving the normalized Fourier RMS power \(2r-1\) as claimed. The returned vector can then be restricted to \(H\).

## Reproducible test of a nontrivial mixed block

Take \(k=2,\ f=r=5\), flat gains and the Gaussian rational measurements
\[
                y_{j,l}=jl+3(-1)^j i^l.
\]
The first term arises as the limit of the four-point signed difference
\[
                 \frac{(u^j-1)(u^l-1)}{(u-1)^2}
                 \quad\text{as } |u|=1,\ u\to1,\ u\ne1.
\]
Together with the atom at \((-1,i)\) in complex coordinates, this gives valid five-site truths arbitrarily close to the rational observations on the entire measured box. The four weights may diverge. A simple-root-only reconstruction would miss the mixed term. The joint block at \((1,1)\) has dimension four, the separate centered shifts square to zero on it, and their mixed product has rank one. The polynomial \(Q=X_1+1\) kills the other block, and \(GQ(T)\) has rank four as predicted by (B)–(C). This example also shows why one should distinguish local block dimension from the least jet multiplicity.

I ran the following with Python 3.12.14 and SymPy 1.14.0. All assertions passed, including exact extrapolation at all \(25^2\) indices through cutoff 12. The reported pivot indices were \((0,0),(0,1),(0,2),(1,0),(1,1)\).

```python
from itertools import product
from sympy import I, Matrix, eye, zeros
f = 5
D = list(product(range(f), repeat=2))
F = list(product(range(f+1), repeat=2))
def value(j, l):
    return j*l + 3*(-1)**(j%2)*I**(l%4)
def entry(a, c):
    return value(a[0]+c[0]-f, a[1]+c[1]-f)
def hank(B):
    return Matrix([[entry(a,c) for c in B] for a in B])
def shift(c, j):
    return tuple(c[l]+(l==j) for l in (0,1))

B = [D[t] for t in hank(D).to_DM().rref()[1]]
assert len(B) == 5 == hank(F).to_DM().rank()
assert all(hank([shift(c,j) for c in D]).to_DM().rank() == 5 for j in (0,1))
G = hank(B)
U = G.inv()
def v(c):
    return (U*Matrix([entry(a,c) for a in B])).expand()
T, V = [Matrix.hstack(*(v(shift(c,j)) for c in B)) for j in (0,1)]
assert (T*V-V*T).expand() == zeros(5)
assert all((M.T*G-G*M).expand() == zeros(5) for M in [T,V])
N1, N2 = T-eye(5), V-eye(5)
W = Matrix.hstack(*((N1**5).col_join(N2**5)).nullspace())
assert W.cols == 4
assert (N1**2*W).expand() == (N2**2*W).expand() == zeros(5,4)
assert (N1*N2*W).rank() == 1
assert (G*N1).rank() == 3
assert (G*(T+eye(5))).rank() == 4
assert (G*N1**2).rank() == 1
v0 = v((0,0))
R = range(-12,13)
a = {j: v0.T*G*T**(f+j) for j in R}
c = {l: V**(f+l)*v0 for l in R}
assert all(((a[j]*c[l])[0]-value(j,l)).expand() == 0 for j,l in product(R,repeat=2))
print("rank", len(B), "basis", B, "mixed rank", (N1*N2*W).rank())
```
