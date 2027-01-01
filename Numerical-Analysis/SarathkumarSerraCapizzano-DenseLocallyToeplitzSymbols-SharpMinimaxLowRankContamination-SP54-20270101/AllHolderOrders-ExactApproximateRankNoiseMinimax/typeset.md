# Dense locally Toeplitz symbol recovery at arbitrary spatial smoothness and with approximate-rank noise

Blake Stone — January 1, 2027

## Abstract

We extend the exact SP-54 minimax result of [P] to every positive spatial Hölder order \(\sigma\), every positive Fourier decay exponent \(\alpha\), and jointly unbounded rank-\(r\) contamination and bounded full-rank adversarial noise. The sharp worst-case \(L^2\) error from one complete row-sampled \(n\times n\) matrix is
\[
 \asymp_{\alpha,\sigma}
 \max\{\min(1,\varepsilon),\, n^{-\sigma},\,
       ((r+1)/n)^{1/2+\min(\alpha,\sigma)}\}.
\]
This holds both when the additional noise has operator norm at most \(\varepsilon\) and when its Frobenius norm divided by \(\sqrt n\) is at most \(\varepsilon\). The competing spatial and Fourier localization exponents meet without logarithmic loss when \(\alpha=\sigma\), for arbitrary smoothness. A local polynomial norming argument handles high-order sampling and missing boundary coefficient portions. At the meeting point, the four-offset cycle in the fourth Schatten norm again yields summable dyadic gains, with exponents exactly independent of \(\sigma\). The result is an information-theoretic worst-case inverse bound, not a computational algorithm or a statistical noise-rate claim.

## 1. Model and main theorem

Let \(\alpha,\sigma>0\) be fixed and \(n\ge2,\ 0\le r<n\) integers, \(\varepsilon\ge0\). For precision write \(\sigma=m+\beta\) with integer \(m\ge0\), \(0<\beta\le1\); thus at integer \(\sigma\) take \(m=\sigma-1,\beta=1\). Define
\[
 \|u\|_{\mathcal H^\sigma}
  =\sum_{j=0}^m\|u^{(j)}\|_\infty+
     \sup_{x\ne y}\frac{|u^{(m)}(x)-u^{(m)}(y)|}{|x-y|^\beta}
\]
on \([0,1]\). This is the usual \(C^{m,\beta}\) class, with the Lipschitz endpoint \(C^{\sigma-1,1}\) for integer \(\sigma\). The same conclusions hold if at integer order one uses the \(C^\sigma\) norm \(\sum_{j=0}^{\sigma}\|u^{(j)}\|_\infty\), since that ball is contained in the indicated Lipschitz class and all lower examples are smooth with the corresponding uniform derivative bounds. We do not use the larger integer Zygmund convention.

Consider
\[
 a(x,t)=\sum_{k\in\mathbb Z}a_k(x)e^{ikt},\qquad
 \|a_k\|_{\mathcal H^\sigma}\le d_k=(1+|k|)^{-1-\alpha}.
 \tag{1}
\]
As in [P], write \(\|a\|_{\mathcal L^2}^2=\sum_k\|a_k\|_{L^2[0,1]}^2\) for the product-space norm normalized by \(1/(2\pi)\) in the Fourier variable. Absolute uniform convergence follows from \(\alpha>0\). Observe
\[
 Y=A_n(a)+R+N,\qquad (A_n(a))_{ij}=a_{i-j}(i/n),\quad
 \operatorname{rank}R\le r,
 \tag{2}
\]
with no norm bound on \(R\), and one of the following two separate bounds for the additional perturbation:
\[
 \|N\|_{\rm op}\le\varepsilon
 \quad\hbox{or}\quad
 n^{-1/2}\|N\|_{\rm F}\le\varepsilon.
 \tag{3}
\]
The operator-norm model is more restrictive, because \(\|N\|_{\rm F}\le\sqrt n\|N\|_{\rm op}\). Our minimax risk is the infimum over all estimators of the worst-case \(\mathcal L^2\) norm error under the specified model.

**Theorem.** For either model in (3), this risk is bounded above and below by fixed positive constants depending only on \(\alpha,\sigma\), times
\[
 \boxed{
 \max\left\{\min(1,\varepsilon),\
 n^{-\sigma},\
 \left(\frac{r+1}{n}\right)^{s}\right\},
 \qquad s=\tfrac12+\min(\alpha,\sigma).
 } \tag{4}
\]
The bounds hold for every \(n,r,\varepsilon\) as specified, for real or complex admissible data. The lower bound also holds for randomized estimators with worst-case expected norm error.

The preceding exact SP-54 result [P] has \(\sigma=1,\varepsilon=0\), answering the December 30, 2026 editorial problem [T]. The present theorem treats the separate practical extension of arbitrary smoothness and approximate rank rather than exact rank. The broader GLT symbol identification program of [SS] and [S] remains distinct.

## 2. Local polynomial tools and the sampling estimate

We record the elementary local norming consequences of the Hölder class. Suppose \(\|u\|_{\mathcal H^\sigma}\le D\). On any interval of length \(h\le1\), Taylor expansion of degree \(m\) about a point in it gives a polynomial \(P\) with
\[
 \sup |u-P|\le C_\sigma D h^\sigma. \tag{5}
\]
For \(m=0\) use the constant value and the Hölder bound; for \(m\ge1\), the integral Taylor remainder with the \(m\)th derivative minus its value at the expansion point gives (5), including \(\beta=1\). This also works for the integer \(C^\sigma\) convention described above.

For any interval \(J\) of length \(h\), polynomials of degree at most \(m\) satisfy
\(\|P\|_{L^\infty(J)}\le C_{\sigma,p}h^{-1/p}\|P\|_{L^p(J)}\) for \(1\le p<\infty\), by rescaling to \([0,1]\) and equivalence of norms in a fixed finite-dimensional polynomial space. Likewise on two adjacent equal-length intervals the \(L^2\) norm of such a polynomial on either half is at most a constant times its norm on the other, by rescaling the pair to \([0,2]\). These facts apply also to complex polynomials by finite-dimensional norm equivalence.

Using an interval of length \(h\) containing a given point \(x\in[0,1]\), (5) and the \(L^2\) norming bound yield
\[
 |u(x)|\le C_\sigma(h^{-1/2}\|u\|_2+D h^\sigma).
\]
Take \(h=(\|u\|_2/D)^{2/(2\sigma+1)}\le1\) when \(D,\|u\|_2>0\); the other cases are immediate as \(\|u\|_\infty\le D\). This proves
\[
 \|u\|_\infty\le C_\sigma D^{1/(2\sigma+1)}
                           \|u\|_2^{2\sigma/(2\sigma+1)}.
 \tag{6}
\]
Similarly on each grid cell \(J_i=[(i-1)/n,i/n]\), (5) and the \(L^4\) norming bound at its right endpoint give
\[
 |u(i/n)|\le C_\sigma\big(n^{1/4}\|u\|_{L^4(J_i)}+D n^{-\sigma}\big).
\]
Taking the normalized discrete \(\ell^4\) norm and using Minkowski,
\[
 \left(n^{-1}\sum_i|u(i/n)|^4\right)^{1/4}
 \le C_\sigma(\|u\|_4+D n^{-\sigma}).
 \tag{7}
\]
This avoids any incorrect high-order approximation by a piecewise constant sample function.

For the sampling estimate let \(f_k\) satisfy \(\|f_k\|_{\mathcal H^\sigma}\le D_k=2d_k\), let \(A=A_n(f)\), \(\delta=\|f\|_{\mathcal L^2}\), and \(F=n^{-1/2}\|A\|_{\rm F}\). For \(|k|\le n/2\) the observed interval \(I_k\) has length at least \(1/2\): \(I_k=[k/n,1]\) with sampled indices \(i=k+1,\ldots,n\) if \(k\ge0\), and \(I_k=[0,(n+k)/n]\) with sampled indices \(i=1,\ldots,n+k\) otherwise. Its observed samples are right endpoints of its grid cells, as in [P].

Assume first \(n\ge 2(m+1)\), so every such interval contains at least \(m+1\) sampled nodes. For each of its grid cells choose \(m+1\) consecutive observed sample nodes as close as possible to that cell, e.g. starting at its right-endpoint index if enough nodes remain, and otherwise the final \(m+1\) nodes. The cell and selected nodes lie in an interval of length at most \((m+1)/n\). For \(m=0\) choose the cell's own right endpoint. Lagrange interpolation of the sample values at those nodes has basis polynomials bounded by a constant depending only on \(m\) over the cell: on scaling by \(n\) node spacings are exactly one and every numerator argument has bounded distance from the nodes. Apply (5) to the short interval and compare with the degree-\(m\) Taylor polynomial on both the cell and the nodes. Since interpolation reproduces that polynomial exactly and the node errors are bounded by \(C_\sigma D_k n^{-\sigma}\), the interpolant differs from the function on the entire cell by at most the same order. Squaring and integrating the interpolating linear combination on each cell, then summing, gives
\[
 \int_{I_k}|f_k|^2
 \le C_\sigma n^{-1}\!\!\sum_{i:\,1\le i-k\le n}|f_k(i/n)|^2
       +C_\sigma D_k^2 n^{-2\sigma}.
 \tag{8}
\]
Each sample index is selected by at most \(2m+2\) cells (all selected nodes are at index distance at most \(m+1\) from the cell's right endpoint), which justifies the uniform coefficient in (8).

For the missing interval of length \(\ell=|k|/n\le1/2\), take the adjacent inside interval of the same length and apply (5) on their union. The two-half polynomial norming bound and the squared remainder integral give
\[
 \|f_k\|_2^2\le C_\sigma \int_{I_k}|f_k|^2
                      +C_\sigma D_k^2 (|k|/n)^{2\sigma+1}. \tag{9}
\]
If \(k=0\) there is no missing interval. For all other offsets with \(|k|>n/2\), just use \(\|f_k\|_2^2\le D_k^2\).

Sum these inequalities. The observed squares are bounded by \(\|A\|_{\rm F}^2\), the grid error by \(C_{\alpha,\sigma}n^{-2\sigma}\), and the large-offset tail by \(C_\alpha n^{-1-2\alpha}\). The extrapolation error is bounded by
\[
 C_{\alpha,\sigma} n^{-2\sigma-1}
                   \sum_{1\le k\le n/2} k^{2\sigma-1-2\alpha}
 \le C_{\alpha,\sigma}
 \begin{cases}
 n^{-1-2\alpha},&\alpha<\sigma,\\
 n^{-2\sigma-1}(1+\log n),&\alpha=\sigma,\\
 n^{-2\sigma-1},&\alpha>\sigma.
 \end{cases}
\]
At equality the extra logarithm is dominated by \(n^{-2\sigma}\). We conclude
\[
 \boxed{\delta\le C_{\alpha,\sigma}(F+B),\qquad
 B=n^{-\sigma}+n^{-\alpha-1/2}.} \tag{10}
\]
For the finitely many \(2\le n<2(m+1)\), this bound follows after increasing a constant depending only on \(\sigma,\alpha\), since \(B\ge n^{-\sigma}\) is then bounded below and \(\delta\le(\sum D_k^2)^{1/2}\). Thus no minimum sample size is required in the theorem.

## 3. Noncritical operator norm and approximate rank bounds

Let \(e_k=\|f_k\|_2\), \(\theta=1/(2\sigma+1)\). The Schur bound and (6) give \(\|A\|_{\rm op}\le C_\sigma\sum_k D_k^\theta e_k^{1-\theta}\). Hölder yields
\[
 \sum_{|k|\le M}D_k^\theta e_k^{1-\theta}
 \le \delta^{1-\theta}
       \left(\sum_{|k|\le M}D_k^{\,1/(\sigma+1)}\right)^{(\sigma+1)/(2\sigma+1)}.
 \tag{11}
\]
The exponent of \(D_k\) is obtained from \(\theta/(1-(1-\theta)/2)=1/(\sigma+1)\). If \(\alpha>\sigma\), the infinite sum converges, so
\(\|A\|_{\rm op}\le C_{\alpha,\sigma}\delta^{2\sigma/(2\sigma+1)}\).
If \(0<\alpha<\sigma\), (11) for the low modes and the envelope tail imply
\[
 \|A\|_{\rm op}\le
 C_{\alpha,\sigma}\left(
 \delta^{2\sigma/(2\sigma+1)}M^{(\sigma-\alpha)/(2\sigma+1)}
 +M^{-\alpha}\right).
\]
Choose \(M=\lceil\delta^{-2/(1+2\alpha)}\rceil\) if \(0<\delta\le1\), as before; the exponent balance is exact since
\((\sigma-\alpha)/(2\sigma+1)+\alpha=\sigma(1+2\alpha)/(2\sigma+1)\).
This gives \(\|A\|_{\rm op}\le C_{\alpha,\sigma}\delta^{2\alpha/(1+2\alpha)}\). The cases \(\delta=0\) and \(\delta>1\) follow as in [P] by zero or the uniform envelope sum. Thus away from \(\alpha=\sigma\),
\[
 \|A\|_{\rm op}\le C_{\alpha,\sigma}\delta^\gamma,\qquad
 \gamma=\frac{2\min(\alpha,\sigma)}{1+2\min(\alpha,\sigma)}.
 \tag{12}
\]

Now suppose \(A=Q+P\) where \(\operatorname{rank}Q\le q\le n\) and \(n^{-1/2}\|P\|_{\rm F}\le e\). Write \(\tau=q/n\). The Eckart–Young singular-value tail inequality gives
\[
 \frac1n\sum_{j>q}s_j(A)^2\le e^2,\qquad
 F^2\le \tau\|A\|_{\rm op}^2+e^2.
 \tag{13}
\]
The same conclusions hold if \(\|P\|_{\rm op}\le e\) because that implies the normalized Frobenius bound. There is no smallness requirement on \(Q\) or norm of its singular directions. By (10), (12), and (13),
\(\delta\le C_{\alpha,\sigma}(B+e+\sqrt\tau\delta^\gamma)\).
Absorb the first two terms unless already \(\delta\le C'_{\alpha,\sigma}(B+e)\) and solve \(1/(2(1-\gamma))=\min(\alpha,\sigma)+1/2=s\). Thus
\[
 \delta\le C_{\alpha,\sigma}(B+e+\tau^s)\qquad(\alpha\ne\sigma).
 \tag{14}
\]

## 4. Exact critical fourth moment for arbitrary smoothness

Let \(\alpha=\sigma>0\). Put \(E_k=e_k+D_k n^{-\sigma}\) and \(S=(\sum E_k^2)^{1/2}\le\delta+C_\sigma n^{-\sigma}\). By (6),
\[
 \|f_k\|_4\le\|f_k\|_\infty^{1/2}\|f_k\|_2^{1/2}
 \le C_\sigma D_k^a e_k^b,\quad
 a=\frac1{4\sigma+2},\quad b=\frac{4\sigma+1}{4\sigma+2}=1-a .
\]
For the full-grid normalized discrete fourth-power norm \(c_k=(n^{-1}\sum_i|f_k(i/n)|^4)^{1/4}\) when \(|k|<n\) (zero otherwise), (7) gives
\[
 c_k\le C_\sigma D_k^a E_k^b, \tag{15}
\]
because \(D_k n^{-\sigma}\le D_k^a(D_k n^{-\sigma})^b\).

As in [P], expand
\(\|A\|_{S_4}^4=\sum_{i,j,u,v} A_{iu}\overline{A_{ju}}A_{jv}\overline{A_{iv}}\).
The offsets \(k_1=i-u,k_2=j-u,k_3=j-v,k_4=i-v\) obey \(k_1-k_2+k_3-k_4=0\); for fixed offsets there is one free row index. Taking absolute values and Hölder with exponent 4 on its restricted normalized sum gives
\[
 n^{-1}\|A\|_{S_4}^4
 \le\sum_{k_1-k_2+k_3-k_4=0}c_{k_1}c_{k_2}c_{k_3}c_{k_4}. \tag{16}
\]
Full-grid bounds in (15) give the required bounds also for the shifted row sums.

For dyadic bands \(\mathcal B_j=\{k:2^j\le1+|k|<2^{j+1}\}\), set \(s_j=(\sum_{k\in\mathcal B_j}E_k^2)^{1/2}\). Their sizes are at most \(C2^j\) and \(D_k\le C2^{-(1+\sigma)j}\) there. By (15),
\[
 \begin{split}
 \|c\mathbf1_{\mathcal B_j}\|_{\ell^1}
 &\le C_\sigma 2^{j(1-b/2-(1+\sigma)a)}s_j^b
       =C_\sigma 2^{j/4}s_j^b,\\
 \|c\mathbf1_{\mathcal B_j}\|_{\ell^2}
 &\le C_\sigma 2^{j(1/2-b/2-(1+\sigma)a)}s_j^b
       =C_\sigma 2^{-j/4}s_j^b.
 \end{split} \tag{18}
\]
Indeed \(b/2+(1+\sigma)a=(6\sigma+3)/(8\sigma+4)=3/4\). Thus the exact same opposite dyadic powers hold at every positive spatial smoothness.

The two largest band indices in a quadruple of (16) differ by at most two: otherwise the largest offset magnitude exceeds the sum of the other three, contrary to the relation (for largest band \(j\ge3\), those others are each smaller than \(2^{j-2}-1\), while the largest magnitude is at least \(2^j-1\)). Sort the bands as \(j,j-d,j-u,j-v\), where \(0\le d\le2,\ d\le u\le v\); sum separately over the at most \(4!\) assignments to positions. Fix the smaller two offsets; Cauchy–Schwarz on the larger two, one determined from the other by an affine map of slope \(+1\) or \(-1\), gives their two \(\ell^2\) norms. Sum the smaller two with their \(\ell^1\) norms. By (18), the contribution is at most
\[
 C_\sigma 2^{d/4}2^{-(u+v)/4}
                 (s_js_{j-d}s_{j-u}s_{j-v})^b .
\]
Set \(s_j=0\) for negative indices. Hölder with four exponent-4 factors bounds the sum in \(j\) of the product by \(\sum_j s_j^{4b}\le (\sum_j s_j^2)^{2b}=S^{4b}\), since \(4b>2\) for every \(\sigma>0\). Sum the convergent geometric factors over \(u,v\ge0\), the three \(d\)'s and finitely many assignments. This proves
\[
 \boxed{n^{-1}\|A\|_{S_4}^4\le C_\sigma(\delta+C_\sigma n^{-\sigma})^{4b}.} \tag{19}
\]
The bound is genuinely critical and carries no logarithmic factor, even for noninteger or high smoothness.

For the approximate-rank situation of (13), apply Cauchy–Schwarz to the first \(q\) squared singular values, yielding
\[
 F^2\le \sqrt{\tau}(n^{-1}\|A\|_{S_4}^4)^{1/2}+e^2,\qquad
 F^4\le C_\sigma\tau(\delta+C_\sigma n^{-\sigma})^{4b}+2e^4 .
\]
Here \(B\le2n^{-\sigma}\). Unless already \(\delta\le C_\sigma'(B+e)\), (10) implies \(F\ge c_\sigma\delta\), \(\delta+C_\sigma n^{-\sigma}\le C_\sigma''\delta\), and the \(2e^4\) term can be absorbed by choosing \(C_\sigma'\) sufficiently large. We obtain
\(\delta^{4(1-b)}\le C_\sigma\tau\). Since \(1/(4(1-b))=(4\sigma+2)/4=\sigma+1/2\), (14) also holds at \(\alpha=\sigma\), with exactly the claimed exponent.

## 5. Upper recovery from noisy contaminated matrices

Given observed \(Y\), select any admissible symbol with residual expressible as rank at most \(r\) plus normalized Frobenius norm at most \(\varepsilon\). Under either noise model this feasible set is nonempty. Existence of a deterministic selector can be justified as in [P] by compactness: the \(C^{m,\beta}\) closed ball is compact in the uniform topology (indeed derivatives through order \(m\) have equicontinuity and uniform bounds, and compatibility of limiting derivatives follows by integration). The product coefficient class is compact and its \(\mathcal L^2\) symbol map continuous by the square-summable envelope. Feasibility of the residual is closed, because the distance of a finite matrix to the closed set of matrices of rank at most \(r\) in Frobenius norm is a continuous function, equal by Eckart–Young to the singular-value tail norm. Choose a unique symbol by successively minimizing a countable enumeration of real and imaginary rational-point evaluations, which separate the coefficients. This is a definition of a selector, not a runtime bound.

For an actual input \((a,R,N)\), the difference \(f=\widehat a-a\) has coefficient norm bounds \(2d_k\) and a decomposition \(A_n(f)=Q+P\) with \(\operatorname{rank}Q\le q=\min(2r,n)\) and normalized Frobenius norm of \(P\) at most \(2\varepsilon\), by subtracting the two feasible residuals. Thus (14) gives
\[
 \|\widehat a-a\|_{\mathcal L^2}
 \le C_{\alpha,\sigma}
       (n^{-\sigma}+n^{-\alpha-1/2}+2\varepsilon+(\min(2r,n)/n)^s).
\]
When \(2r\ge n\) the rank term is bounded by a constant and \(((r+1)/n)^s\ge(1/2)^s\), so the asserted rate follows also in that case. If \(\varepsilon\ge1\), the zero estimator has error at most the uniform envelope norm \((\sum d_k^2)^{1/2}\), so replace the noise term by \(\min(1,\varepsilon)\). Since \(s\le\alpha+1/2\), the unseen-mode term is bounded by the stated rank scale, including \(r=0\). This gives the upper bound of (4).

## 6. Matching lower bounds for both models

For any symbol in (1) whose sampled matrix has rank at most \(r\), pairs \((a,-A_n(a),0)\) and \((-a,A_n(a),0)\) give the identical observation zero. Their triangle inequality yields an estimator lower bound \(\|a\|_{\mathcal L^2}\). The same principle applies with \(R=0,N=\mp A_n(a)\) if the noise bound is satisfied. It also yields a worst-case expected error bound by averaging for a randomized estimator.

*Noise.* For \(a_0=c\min(1,\varepsilon)\), a real constant, and all other coefficients zero, the sampled matrix is that constant times the identity. Both operator and normalized Frobenius norms equal \(c\min(1,\varepsilon)\), hence the two cancelling noise matrices are admissible for fixed \(0<c\le1\). This gives the stated noise term.

*Grid.* Take \(a_0(x)=c_\sigma n^{-\sigma}\sin(2\pi n x)\), all remaining coefficients zero. Derivatives of order \(j\le m\) have sup norm bounded by \(C_\sigma c_\sigma n^{j-\sigma}\le C_\sigma c_\sigma\). For the \(\beta\)-Hölder seminorm of the \(m\)th derivative, use the difference bound \(C_\sigma c_\sigma n^{m-\sigma}\min(1,n|x-y|)\le C_\sigma c_\sigma|x-y|^\beta\). This follows from \(\min(1,z)\le z^\beta\). Thus a sufficiently small \(c_\sigma\) gives (1), and all samples vanish. Its norm is \(c_\sigma n^{-\sigma}/\sqrt2\).

*Unseen Fourier modes.* The constant coefficients \(a_k=d_k\) on \(|k|\ge n\), zero elsewhere, obey the \(\mathcal H^\sigma\) bound for every \(\sigma\). They have zero sampled matrix and norm \(\ge c_\alpha n^{-\alpha-1/2}\).

*Spatial localization.* For \(r\ge1\), put \(\eta=r/n\), let \(\phi\) be a fixed nonzero real smooth bump supported strictly in \((0,1)\), and take \(a_0(x)=c_\sigma\eta^\sigma\phi(x/\eta)\), all other coefficients zero. Extend the bump smoothly by zero outside its compact support. Each derivative of order \(j\le m\) has sup norm bounded by \(c_\sigma\eta^{\sigma-j}\|\phi^{(j)}\|_\infty\), and the highest Hölder seminorm is \(c_\sigma\eta^{\sigma-m-\beta}[\phi^{(m)}]_\beta=c_\sigma[\phi^{(m)}]_\beta\). The integer \(C^\sigma\) bound is also uniform by its last derivative scaling. With \(c_\sigma\) small this is admissible. Its matrix is diagonal supported on at most \(r\) rows, and its norm is \(c_\sigma\eta^{\sigma+1/2}\|\phi\|_2\).

*Fourier localization.* Use exactly the real centered exponential-sum coefficients of [P, §6.3] (recalled here in full). Choose a fixed integer \(M>1+\alpha\). For \(r\ge2M\), set \(L=\lfloor(r-1)/M\rfloor+1\), \(\eta=L/n\), and
\[
 H(k)= e^{-ikM(L-1)/(2n)}
       \left(L^{-1}\sum_{\ell=0}^{L-1}e^{ik\ell/n}\right)^M .
\]
This is real even, a sum of \(M(L-1)+1\le r\) exponentials. For \(|k|\le n-1\) the geometric-sum bound gives \(|H(k)|\le C_M(1+\eta|k|)^{-M}\), while for \(|k|\le(1/4)/\eta\) the phases in the uncentered average all lie in \([-1/4,1/4]\), hence \(|H(k)|\ge(\cos(1/4))^M\). Take \(a_k=c_\alpha \eta^{1+\alpha}H(k)\) on \(|k|\le n-1\), zero elsewhere, all constant in \(x\). The envelope holds for sufficiently small \(c_\alpha\) since \(\eta(1+|k|)\le1+\eta|k|\) and \(M>1+\alpha\). Constant coefficients satisfy the spatial bound for every \(\sigma\). The matrix is a sum of at most \(r\) rank-one exponentials \(e^{i(i-j)\omega}\), hence real rank at most \(r\) (real and complex ranks agree for real matrices). Counting the order \(1/\eta\) low modes gives norm \(\ge c_\alpha\eta^{\alpha+1/2}\ge c_\alpha'(r/n)^{\alpha+1/2}\). For \(r<2M\), the unseen-mode example gives the same bound with \(r+1\) after a constant adjustment depending on \(\alpha\).

For \(r\ge1\) use \(r+1\le2r\) in the spatial and Fourier bounds. When \(r=0\), \(n^{-\sigma}\ge n^{-\sigma-1/2}\), so the spatial rank scale is already covered by grid ambiguity. The two localization bounds together give \(c_{\alpha,\sigma}((r+1)/n)^{1/2+\min(\alpha,\sigma)}\). All other terms have been matched, proving the lower bound of (4).

## 7. Scope and references

The theorem gives a sharp deterministic resolution limit under every specified positive anisotropic smoothness pair, exact or approximate rank, and either of the standard additional noise budgets. In particular the spatial and nonlocal mechanisms exchange dominance at \(\alpha=\sigma\) with no critical logarithm. It makes no claim for arbitrary missing data, Zygmund endpoint classes, random noise minimax expectation with unbounded realizations, or efficient solution of the nonconvex feasible-set selection.

[P] Blake Stone, *Sharp minimax recovery of dense locally Toeplitz symbols under arbitrary low-rank contamination*, January 1, 2027, immutable main SP-54 manuscript, https://github.com/blakestone-x/math/blob/ee905ccb1fd83d017454feef875028ede24ed082/Numerical-Analysis/SarathkumarSerraCapizzano-DenseLocallyToeplitzSymbols-SharpMinimaxLowRankContamination-SP54-20270101/paper.md . Its exact critical four-offset method, clustered-frequency lower bound and original source comparison are explicitly credited. The present manuscript extends that result to arbitrary positive spatial Hölder order and nonzero noise, and gives the new local polynomial sampling proof. 

[T] Alex Townsend, *Open Problems in Numerical Linear Algebra*, SP-54 (December 30, 2026), https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-54/README.md . Exact published editorial model is \(C^1\) in the spatial variable and pure rank contamination, as answered in [P].

[SS] N. S. Sarathkumar and S. Serra-Capizzano, *GLT sequences and automatic computation of the symbol*, Linear Algebra and its Applications 697 (2024), 468–486, DOI 10.1016/j.laa.2024.03.024.

[S] S. Serra-Capizzano, *Spectral theory of matrix-sequences: perspectives of the GLT analysis and beyond*, arXiv:2509.19544, §3 RP2–3, https://arxiv.org/html/2509.19544 . The underlying broader automatic symbol and zero-distributed structure research program is credited; the exact minimax models are specialized to [T] and the extension here.

Current targeted searches for noisy, Hölder-smooth locally Toeplitz or GLT symbol minimax recovery with arbitrary low-rank contamination returned related work on momentary symbols (Bolten–Ekström–Furci–Serra-Capizzano, LAA 651 (2022), 51–82, DOI10.1016/j.laa.2022.06.017) and recovery of a low-rank Toeplitz matrix under norm-bounded perturbations (arXiv:2511.17239 and recent LAA publication), which are the opposite structural model or a different spectral-distribution problem. They are not claimed solved here. Taylor approximation, polynomial norm equivalence, Eckart–Young, the Schur bound and Schatten inequalities are classical. Raw/source exact searches for the base model were negative as recorded in [P]. Direct current searches on the broader noisy Hölder model found the distinct work above. The complete mathematical argument was independently reconstructed before release.