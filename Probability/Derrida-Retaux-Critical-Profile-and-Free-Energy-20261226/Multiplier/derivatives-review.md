# Independent check of smooth extension and phase differentiation

26 December 2026

I first worked from the proposed statement and the preceding results of the Multiplier manuscript, before reading derivatives.tex. Here is my independent argument. Throughout, the offspring mean and the input and deduction families are fixed at a model with an interior transition.

## Complex control of the orbit

Let \(B=C/\sqrt{\delta}\), \(\delta=p-p_c>0\), \(n=\lfloor\log_m(1/F(p))\rfloor\), \(f=m^n F(p)\). Thus \(m^{-1}\le f\le1\) and \(n=B+O(1)\). I claim that for some fixed \(\eta>0\) and every sufficiently large \(n\), there is a holomorphic extension on
\[
 |p'-p|<\eta n^{-3},\qquad |F(p')|\le C_0 m^{-n}.
\]
The exponent 3 in this disk radius arises from the two different scales of the index and the two coordinates. Constants below can be chosen uniformly over this compact \(f\)-interval.

Use the actual trajectory as central trajectory. For the first \(r=\lfloor c n\rfloor\) steps with \(c>0\) small, the incoming estimates in allorders.tex give
\[
 x_j=-\frac1{\alpha j}+O\left(\frac{\log j}{j^2}+\frac j{n^2}\right),\qquad
 h_j=\frac1{\alpha j^2}+O\left(\frac{\log j}{j^3}+\frac1{n^2}\right).
\]
Indeed the unperturbed critical trajectory has these estimates without the \(n\)-dependent errors, and the real displacement \(\delta\) is \(O(n^{-2})\). These estimates apply from any sufficiently late fixed starting index. In the last \(r\) steps, with \(k=n-j\) the distance to the last point, the same formula holds with positive first term and \(k\) replacing \(j\). This uses the outgoing comparison \(\xi=O(n^{-2})\) and the backward derivative bounds of allorders.tex. One can reduce \(c\) to use both bounds simultaneously. Between the two segments monotonicity of \(x\) and the decrease followed by increase of \(h\) imply \(|x|\le C/n,\ |h|\le C/n^2\). In all these estimates the choice of \(n\) is fixed by the real central trajectory.

At each step the complex derivative of the map is
\[
 \begin{pmatrix}
 1&1\\ h w'(x+h)&w(x+h)+h w'(x+h)
 \end{pmatrix}.
\]
On the incoming segment beginning at a fixed sufficiently large index, give a displacement \((u,v)\) the norm \(\max(|u|/j,|v|)\) at index \(j\). In the ball of radius \(n^{-3}\) about the real trajectory, the first absolute row sum between successive norms is one and the second is bounded by
\[
 |w(x+h)|+(j+1)|h w'(x+h)|
 \le 1+C\left(\frac{\log(j+1)}{j^2}+\frac{j}{n^2}\right).
\]
The cancellation is between \(1-2/j\) and \(2/j\) in the leading real terms. The perturbations from the complex ball cost no more than the displayed error by local analyticity. Products stay bounded. The finitely many initial steps are holomorphic in a fixed neighborhood of \(p_c\), even at the lattice boundary \(s_0=d\), since the first argument in the recursion is already strictly greater than \(d\). Starting with radius \(\eta n^{-3}\) therefore gives \(O(\eta n^{-2}),O(\eta n^{-3})\) coordinate errors at \(r\). The argument within the balls is justified by stopping at a first crossing and choosing \(\eta\) sufficiently small.

In the middle use \(\max(n^2|u|,n^3|v|)\). On the unit balls the derivative has norm at most \(1+C/n\), because \(w(x+h)=1+O(n^{-1})\) and \(h w'(x+h)=O(n^{-2})\). The propagated norm is \(O(\eta)\) up to \(n-r\), again by first crossing. Now with \(k\) steps left use \(\max(k^2|u|,k^3|v|/2)\). For \(k\) from \(r\) down to a fixed large number the first row sum is
\[
 R_k=\left(\frac{k-1}{k}\right)^2(1+2/k).
\]
The second is bounded by
\[
 \left(\frac{k-1}{k}\right)^3 |w(x+h)|
   +R_k\frac{k-1}2 |h w'(x+h)|
 \le 1+C\left(\frac{\log(k+1)}{k^2}+\frac{k}{n^2}\right).
\]
The leading contributions are \(1-1/k\) and \(1/k\), still valid on the complex unit balls because the corresponding extra coordinate errors are \(O(k^{-2})\) and \(O(k^{-3})\). Once more the products are bounded, now giving \(O(\eta)\) ordinary errors before the final fixed number of steps. Compactness of the limiting positive-energy points handles those last steps and places the perturbed endpoint in a neighborhood where \(\mathcal F\) is holomorphic and bounded. A finite cover of the real compact family yields a uniform radius and bound there. The logarithmic-moment proof of holomorphy in allorders.tex suffices. Restarting gives the claimed extension of \(F\) by \(m^{-n}\mathcal F\) of the perturbed endpoint.

## Cauchy estimates and phase differentiation

Cauchy's inequality on a disk of half the stated radius gives
\[
 |F^{(q)}(p)|\le C_1^{q+1}q!\,n^{3q}m^{-n}.
\]
At every fixed order these bounds vanish faster than any power of \(\delta\). Hence the extension by zero is smooth with all derivatives zero at \(p_c\), by applying difference quotients successively. The elementary bound \(n^{3q}m^{-n}\le (3q)!/(\log m)^{3q}\), followed by \((3q)!\le 3^{3q}(q!)^3\), gives the local order-four bound, also on the zero side.

The phase map \(p(B)=p_c+C^2/B^2\) sends sufficiently small disks of fixed radius about all large real \(B\) into the corresponding parameter disks, since \(p'(B)=O(B^{-3})\) and \(n=B+O(1)\). Consequently \(G(B)=m^B F(p(B))\) is uniformly bounded on those disks. All its real derivatives of any fixed order are uniformly bounded by Cauchy's inequality.

For clarity the real asymptotic remainder need not satisfy its original decay estimate in that complex neighborhood. Put \(R_M(B)=G(B)-\sum_{j=0}^M B^{-j}\mathcal H_j(B)\). Then \(R_M=O(B^{-M-1})\) on the real axis and every fixed-order derivative of \(R_M\) is bounded there by the phase bounds and smooth periodicity. For a target truncation \(N\) and derivative order \(q\), take \(h=B^{-N-1}\) and \(M+1\ge(q+1)(N+1)\). The forward difference formula at step \(h\) yields
\[
 R_M^{(q)}(B)=h^{-q}\Delta_h^qR_M(B)+O(h)
              =O(B^{-N-1}).
\]
Here the \(O(h)\) uses the uniform bound on the derivative of order \(q+1\) over the finite-difference interval. Moving the finitely many extra terms back to the remainder proves \(R_N^{(q)}(B)=O(B^{-N-1})\) with the same truncation order. This avoids differentiating a bare real-axis error estimate.

## Audit of derivatives.tex

The manuscript's disk argument agrees with the independent proof above. It uses the incoming derivative bound on a complex ball centered at the critical orbit, which is legitimate after reducing the constant defining the incoming segment. The size \(O(n^{-2})\) of the real displacement fits this ball, leaving room for the \(O(n^{-3})\) complex perturbation. The resulting endpoint perturbation and the outgoing row-sum bounds have the stated scales. The Cauchy argument and finite-difference truncation index \(L=N+k(N+1)\) are correct. Applying \(\partial_p=-B^3\partial_B/(2C^2)\) repeatedly gives the quoted leading differential operator, since any differentiation of an existing power of \(B\) lowers the normalized order by at least one.

The lower bound on the possible Gevrey class follows from Taylor's theorem because all critical derivatives vanish. At order \(1<s<3\), choosing \(k=\lfloor c\delta^{-1/(s-1)}\rfloor\) with \(A c^{s-1}<1/2\) would give \(F(p)\le A2^{-k}\). This contradicts the positive minimum of the leading multiplier and the exponent of order \(\delta^{-1/2}\). Order one is excluded as a subset of these classes. I checked that the reference to Chen's Theorem 1.1, arXiv:2405.09741, concerns deterministic arity and the stated smoothness under an exponential moment condition. The proof here does not use Chen's hypotheses for the random deduction.

## Fourier constraint

I also checked the second theorem in the file. If \(F\) is Gevrey of order three, Taylor expansion at \(p_c+C^2/n^2\) on the real parameter interval \(B=n(1+\eta y)\), \(|y|\le1\), has a remainder bounded by \(A^{n+1}(n!)^2(C_6\eta/n^2)^n\). One can choose \(\eta\) independent of \(n\) to absorb multiplication by \(m^{2n}\) and leave exponentially small error. On the complex disk \(|y|\le2\) the same displacement estimate and \((k!)^2/n^{2k}\le1\) for \(k<n\) bound the composed Taylor polynomial by a geometric sum. Only the polynomial is being evaluated there, so this step does not require a complex extension of \(F\) on a disk larger than the one proved earlier. After multiplying the polynomial by \(m^B\), Taylor truncation in \(y\) on the smaller real interval at degree \(C_4n\) still gives exponentially small error for a large enough \(C_4\).

Chebyshev coefficients are bounded by orthogonality because the final polynomial is uniformly bounded on the real interval. For \(2\pi |k|\eta>2C_4+1\), the derivative of each normalized phase has modulus greater than one on the support of the test function. Integration by parts \(L+1\) times absorbs the \(O(n)\) terms. In contrast, insertion of the phase expansion gives the claimed asymptotics because all nonresonant Fourier frequencies differ from the test frequency by a nonzero integer, and the coefficient sequences are absolutely summable. Successive orders therefore force vanishing of the selected coefficient for every \(\mathcal H_j\). The frequency cutoff is genuinely common to all orders.

The second argument only needs an unbounded largest frequency as \(m\to\infty\). The normalized time increment \(\ell\) tends to zero by the shift relation and the finite limiting energy ratio at each fixed \(y>0\). Monotonicity passes locally uniform convergence to the inverse scaled time. Under a fixed frequency cutoff \(J\), multiplication by \(e^{2\pi iJ\ell y}\) converts the normalized ratio to a polynomial of degree at most \(2J\) in an argument converging to \(y\). The Vandermonde matrices at \(2J+1\) fixed distinct positive \(y\)'s have bounded inverses eventually. The value one at zero excludes the zero limiting polynomial when \(\ell\log m\to\infty\). When the limit is finite, the limiting function cannot be polynomial by its asymptotic behavior at \(+\infty\) and the strictly increasing Laplace factor. Finally the analytic normalization changes the spectrum only by phases and a nonzero constant factor. For each \(J\) at least one coefficient outside that cutoff is nonzero somewhere, and its real analytic dependence on \(m\) makes the zero set discrete in \((1,\infty)\). The union over \(J\) gives the stated countable exceptional set. This argument uses both extra assumptions of the second part of the theorem.

I found no mathematical gap in either theorem. Two minor wording choices could be tightened. The asymptotic formula at step \(n-j\) uses \(1\le j\le r\). The subheading on the large-mean argument is most precise if it refers to the largest frequency, since that argument excludes a fixed spectral cutoff along a sequence of means. A bound on the number of possibly moving frequencies would be a different condition.
