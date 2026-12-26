# Independent checks on the prediction theorem for off-grid sources

26 December 2026

## Scope and conclusion

I checked the versions of paper.tex (128 lines), cutoff.tex (178), predict.tex (321), exact.tex (179) and sharp.tex (76) in Prediction. I checked the dependence on the interpolation and division results of the companion Algorithms draft. This is an internal adversarial review in the research collaboration. I did not establish priority, implement the linear program or formally certify the proof.

**I found no substantive mathematical gap.** In particular the two places where uncontrolled total variation might invalidate a polynomial size estimate have the right order of operations. The approximation truncates the quotient while retaining its exact annihilating factor. The rounded program restores the polynomial range inside the pairing with the observed data before using the noiseless identity. The exact-data branch works by perturbing a recurrence for an error sequence of small initial norm.

I checked the two wording changes made during review. The statement that the truncation error vanishes at every true site permits other zeros. The singleton interpolation estimate now uses the padded support for global tests and stops after the actual sites for restricted tests. This avoids any need to control a dummy evaluation from the restriction to the actual support.

The final section below gives optional reductions in program size. The conclusions above concern the original construction.

## Statement and cutoff reductions

* The integral of the count of points in a translated arc of length \(\kappa r/f<1\) is \(\#S\,\kappa r/f\), hence \(\#S\le f/\kappa\). In the other case \(\#S\le r\le f\). This proves the cardinality bound used by the recurrence argument, including \(f=r\). Reducing \(\kappa\) to at most two preserves the hypotheses since the shorter arcs have no more points. The partition condition in the introduction implies the arc condition. The converse is unnecessary.
* For \(T=f/r>\kappa\), the covering order \(b_0=r\lceil 2/(\rho f)\rceil\) is a multiple of \(r\), is at most \(r+2/\rho\), and satisfies \(b_0T\ge 2/\rho\). The cyclic ordering of the lifted support has length divisible by \(r\). If \(r\) successive steps had total length strictly less than \(\kappa/(b_0T)\), the projected arc would have length less than \(\kappa/T<1\). Projection on this short arc is injective, so the \(r+1\) lifted points would contradict the original count. Equality in the spacing bound is permitted. A color with just one point creates no pairwise condition. The empty support can be handled with all layers empty.
* Nonmultiples of \(b_0\) have zero lifted moment and the multiples reproduce the unlifted ones exactly. For triangular gains this statement about the observations requires preprocessing before lifting. The cutoff in the draft is applied in this order. The piecewise inverse with taper has coefficient sum \(O_\kappa(f)\) and sum of absolute second differences \(O_\kappa(1/f)\), including the corner at zero and both taper boundaries. The resulting kernel is bounded by \(C_\kappa\min(f,1/(f\,d(t,0)^2))\). This gives uniform convolution cost for every \(p\), including both endpoints. Composition by the covering map preserves all continuous \(L^p\) norms.
* With working \(T,f\), one has \(M\le(1-2\rho)T/2\) and \(m+d=2rM+b\le(1-2\rho)f+\rho T\le(1-\rho)f\). The high cutoff \(h'=b_0(h+1)-1\) satisfies \(1-|b_0j|/(h'+1)=1-|j|/(h+1)\). Averaging over fibers removes all nonmultiples of \(b_0\) and is contractive in \(L^p\). The ratio \(h'/(b_0 f_{\rm orig})\) is at most \(2h/f_{\rm orig}\). On the mass grid the lifted error norm changes by \(b_0^{-1/p'}\) and pushing forward costs the reciprocal. For grid \(h=N\) the direct loss covers the case where \(h'\) would exceed the enlarged grid. The sampled kernel at \(N\) has norm \(1+2/(N+1)\).
* For \(T\le\kappa\le2\), the full inverse costs at most \((2f+1)(f+1)\le C^r\). The singleton factor at \(z=x+iy\) has modulus
\[
 e^{-\pi(-1)^i y}\sqrt{\sin^2(\pi(x-t_i))+\sinh^2(\pi y)} .
\]
This gives the advertised complex lower bound. Alternation leaves degree at most \(\lceil j/2\rceil\) for the first \(j\) factors. In particular the final interpolant term has degree at most \(\lceil(r-1)/2\rceil=\lfloor r/2\rfloor\). The product and interpolation degrees sum to \(r\) and the case \(r=1,m=0\) works. All weights and reciprocals are bounded by four.
* The companion proof of the linear bound first works with arbitrary finite subsets and lists of short span. Its frame and spectral-factor bounds apply to separated points of the circle, and the deletion step uses only distinct knots. The later restriction to consecutive grid differences is unnecessary for that bound. The division step inserts a real zero into a list within \(3\eta/T\) of span or uses the reciprocal directly away from the zeros. In the former case the span enlargement is controlled by the short-list recursion, the insertion costs \(2/\gamma\), and the multiplier \(T(z-x)/q_i(z)\) is bounded on the indicated disks. In either case the estimate
\[
  (2/\gamma)(2K^8/\eta)(1-2\gamma/\eta)^{-1}<K^{90}
\]
suffices, also for the singleton case. Factoring in interpolation leaves per-layer cost below \(K^{106}\). The same linear map works for all row centers. For high tests the quotient is holomorphic because the real zeros are simple, the numerator vanishes there, and the complex lower bound excludes further zeros in the strip. The boundary reciprocal cost \(K^8u/\lambda\) on each division gives \(u^r\) for the quotient and \(u^{r-1}\) for the last interpolation term. The singleton maximum principle uses the ordinary unweighted strip bound. These verifications also allow the companion grid proof at the smaller cutoffs.

## The sampled linear program

### Lines 13–80

The grid is much finer than \(2f\) and \(2L\). Pairing \(q\) with the sampled polynomial divided by \(N\) gives its constant Fourier product coefficient exactly, because the degree of the product is at most \(2f<N\). The signs agree with the bilinear pairing and \(x_j=\int e(-jt)\,d\mu(t)\). The kernel \(2K_{2f-1}-K_{f-1}\) has gain one through \(f\), including \(f\). Each nonnegative summand has normalized integral one and every translated grid average one. Hölder's inequality against the absolute kernel followed by summation gives the sampling estimate, with \(N^{1/p}/N=N^{-1/p'}\), also directly at infinity.

For the finite differences the exact integral of the \(l\)-th derivative over the \(l\) independent shift variables gives \(N^l\Delta^l h\). If \(t\) maximizes \(w|h^{(l)}|\), the error after replacing the derivative there by that average at the nearest grid point is at most
\[
 \frac{2\pi L(l+1)}{N}\frac{\max w}{\min w}
 \sup w|h^{(l)}|
\]
in the weighted norm at \(t\). This is less than half for the chosen \(N\), for either weight and also at \(l=0\). The nearest-point weight ratio is at most two. The integral simplex representation bounds each short divided difference by the derivative supremum on its span divided by \(l!\), with a further weight ratio at most two. Thus the factor \(8rK^{106r+10}\) fits the claimed \((C_*/2)^r\).

The linear extension is rowwise on the range of the sampled operator, with domain norm \(\max_{t,l}|(Dh)_{t,l}|/w_x(t)\). Its dual norm uses multiplication by \(w_x(t)\). The true interpolant vanishes on the kernel of the sampled operator by the bound, so the extension is well-defined. Complex Hahn–Banach yields the row and the real-imaginary absolute sum costs at most \(\sqrt2\). Rows fit together because their actions on the original range agree with the same interpolating operator. Nothing here moves a source to the grid.

### Lines 82–128

For fixed monomial tests the constraints are linear in all unknowns. The product \(P I(h)\) has a measured-band representative of degree at most \(d+m\), unique since \(N>2f\). Taking \(v=-Z\) and \(W=-\operatorname{diag}(Z)U\) cancels the noise exactly and leaves the correct support values. The other comparator uses \(\nu=U=W=0,\ v=-Y\). The sum of real-imaginary absolute values is submultiplicative. These witnesses bound each optimum by the stated smaller weighted cost. The cost is positive in every nonzero nonnegative \(\tau\), and bounds \(\|\tau\|_1\) with a factor \((1+T)^2\).

On a monomial of frequency \(|j|\le L\),
\[
 |(De(j\,\cdot))_{t,l}|
 \le (2\pi\gamma r)^l (L/f)^l/l!
 \le e^{2\pi\gamma r}(L/f)^{r-1}.
\]
Every frequency through \(L+d\) is a sum of one such frequency and one through \(d\). The lift equations bound its moment by the last display times \(C_*^r M_Y+\|\tau\|_1\). This proves the estimate using only the given data, and gives bounded sublevels together with the row bounds. Auxiliaries may be taken at the absolute values. Attainment follows. In particular a putative large hidden signal with small observed data cannot force the selected witness or optimum outside this bound.

### Lines 130–171

Shifting the Fourier integrals to the horizontal strip boundaries bounds the absolute tail by
\[
  2C_\kappa^r u^r
  \frac{e^{-2\pi\lambda L/(uT)}}{e^{2\pi\lambda/(uT)}-1}.
\]
This implies the stated tail. The expression \(G=g-B-P h_L=P(h-h_L)\) is a trigonometric polynomial of degree at most \(L+d\) because \(uf\le2H\le L\). Its integral against the true measure is exactly zero. Each Fourier coefficient is bounded by \(\epsilon_L(u)\), so the cost of testing it against the computed block is at most the number of coefficients times this bound times the previously derived moment bound. The test would be unsafe if its value at the true sites were only numerically small.

Cauchy's derivative estimate on radius \(\lambda/(2uT)\) cancels the factorial in the sampled test map. Its derivative cost at order \(l\) is bounded by \((2\gamma u/\lambda)^l\) times a fixed weight ratio and \(C_\kappa^r u^r\). All difference spans are less than \(1/(2T)\), so the weight ratio stays bounded. Maximizing for \(l<r\) gives \(u^{2r-1}\). The absolute sum of the \(l\)-th difference coefficients is \(2^l\), which justifies the extra \((1+T)^2(2N)^r\epsilon_L(u)\) after truncation. The formula for the difference rows naturally extends to the untruncated analytic function for this estimate alone.

The range constraint applies to \(h_L\). For any feasible interpolator, \(P I(h_L)\) vanishes on the support and is measured. Consequently
\[
 (\nu^{(a)}-\mu)(g)
 =\langle B,Z+v\rangle
   +\langle P I(h_L),Z\rangle+\langle P,R(h_L)\rangle+\nu^{(a)}(G).
\]
The identity uses the zeros of \(P\), so the fitted interpolator need not interpolate. The inequality \(w_a(x)\le w_x(t)w_a(t)\) and the two row budgets bound the terms by the local noise cost and local optimal objective. The weighted estimate follows, including the scaling of its additive term when a general test is normalized.

### Lines 172–223

The partition identity holds on the entire circle by \(2n<N\), since summing the shifts keeps only the constant mode. The decay follows from \(K_n(t)\le C(n+1)(1+(n+1)d(t,0))^{-2}\) and \(\int K_n^2\asymp n+1\). When \(n=0\) the weights are bounded by an absolute constant. In all cases \(\deg(\theta_a g)\le j+2n\le2j\le2H\).

For the dual of \(L^1\) on a cell one integrates the kernel against a test of modulus at most one, using the full unit integral near the cell. If \(v>3/T\) the distance from the test argument to any point in the cell is at least \(v-1/T\), since \(\lfloor T\rfloor\ge T/2\). The weighted far bound is \(O(T/j)\). For evaluation at a single point the corresponding bounds are \(O(j)\) nearby and \(O(T^2/j)\) in the far region. Hence the claimed bounds follow for \(j\ge f\ge T\).

One of the two reciprocal weight factors in \(\theta_a\) absorbs the block weight, and the other combines with the cell test by the distance triangle inequality. The additive error \(e_0\) in the normalized estimate scales by exactly the same test norm. Summing \(T/(Nw_{a_i}(a))\) costs only an absolute constant. The two-reciprocal convolution estimate follows by splitting at half the endpoint distance. This gives \(E_i\) and \(jE_i\) for the two local errors. The matrix \(1/w_{a_i}(x)\) has row sums \(O(N/T)\) and column sums \(O(1)\), so weighted Hölder gives all the stated \(\ell^p\) estimates, including \(p=1,\infty\). The inequality
\[
 \|g\|_{L^p(\text{cell }i)}
 \le \|g\|_{L^1(\text{cell }i)}^{1/p}
       \|g\|_{L^\infty(\text{cell }i)}^{1/p'}
\]
costs \(j^{1/p'}\). Combined with sampling, \(j^{1/p'}T^{-1/p'}=r^{1/p'}(j/f)^{1/p'}\). The factor \(r^{1/p'}\le 2^r\) is harmless. The additive bound \(Cj^{1/p'}T^{1/p}e_0\) is at most the claimed \(CHT e_0\). The optimizer and its output map are independent of both \(j\) and \(p\). No union or discretization over loss exponents is required.

### Lines 224–310

The explicit powers here leave ample slack. The weighted strip maximum estimate can be obtained by multiplying by \(1+T^2\sin^2(\pi(z-a))\). On the strip the scaled sine changes from its real value by \(O(\lambda)\), so the modulus of this multiplier is comparable to \(1+T^2\sin^2(\pi(\Re z-a))\) and thus to \(w_a(\Re z)\). The comparison factors fit the indicated 100. Periodicity allows the boundary maximum estimate with no vertical sides. With initial cost \(K^2e^{2\pi\lambda r}\), a factor \(1+K^{14}\) for subtraction and \(100K^8u/\lambda\) for division per layer, \(K^{500r}u^r\) is conservative. The Fourier tail needs at most \(10/\lambda\) more.

The preprocessing bounds imply \(M_Y\le (2f+1)(f+1)2^B\) using the working \(f\). Since \(B\ge K\), \(N\le B^{106}\), and \(uT\le 2H\), we have
\[
 \frac{\lambda L}{uT}\ge \tfrac12 B^{79}\ge B^{78}.
\]
The logarithms of the prefactors in both tail tests, including \((2N)^r\), \(C_*^r\), \(M_Y\) and \((L/f)^{r-1}\), are bounded by \(B^5\). Both errors can thus be taken much smaller than \(e_0\). The choices also absorb the cell and final coefficient summations. Enlarging the working dimensions by \(b_0\) stays polynomial for fixed rational \(\kappa>1\). The assertions concern polynomial bit complexity at fixed margin and explicit target length, with very large exponents.

All weights and row inequalities are rational. The real equations using roots of unity have polynomial length. Each coefficient can be computed to absolute error \(\xi^2\) with polynomially many guard bits by expanding finite sums with polynomial bit-length rational factors and using standard sine and cosine approximations. Approximating the assembled coefficients avoids accumulation at matrix products. The box radius \(2^{N^6}\) and the reciprocal tolerance \(2^{N^{12}}\) have polynomial bit lengths. For any boxed point, the perturbation per real row is at most the row length times \((R_0+1)\xi^2<\xi\), so exact comparators remain feasible and the original equations hold within \(2\xi\) per real row.

When the true witness is the cheaper comparator, \(\|Z\|_1\le(1+T)^2 F_a(|Y|)\le(1+T)^2 M_Y\). The other comparator uses total mass \(M_Y\). The row and monomial estimates bound all their coordinates using the observed data, so the box covers an adequate comparator in each block. The choice is needed only for the proof. For the computed optimum a complex monomial equation costs at most \(2\sqrt2\xi\le3\xi\), giving the stated additive correction even at \(M_Y=0\).

Expanding the linear and bilinear tests on monomials costs at most \(O(N^2)\) times this residual and the test supremum bounds. For the range condition, summing the \(2L+1\) errors gives a supremum cost at most \(3N\xi\|h_L\|_\infty\). One must project \(I(h_L)\) **inside the pairing with \(Y\) before splitting it**. This incurs a cost bounded by the last expression times \(M_Y\). After projection the product is exactly measured and zero at the true sites. The projected noise term still has the requisite weighted bound, since \((1+T)^2 3N\xi\|h_L\|_\infty\le1\). Thus there is no dependence on the total variation even in the finite precision proof. The final sum uses Fourier coefficients of \(\theta_a\), explicit rational factors times roots of unity. The box suffices to round the final moments within \(e_0\) at polynomial bit cost. This adds at most \((2H+1)e_0\) to every working image norm.

### Lines 312–321

Take one fixed minimizer of the exact-coefficient program for each precision using only the data common to the two interpretations. Every such minimizer obeys both error bounds. The triangle inequality eliminates the computed output, and one then lets \(b_1\) tend to infinity. The constants are independent of \(b_1\). This proves the two-support estimate for arbitrary complex amplitudes before invoking the recurrence branch. Continuity or convergence of LP minimizers is unnecessary.

## The exact recurrence and the switch

### Lines 1–92

All gain divisions are by positive rationals. With the leading coefficient fixed, the finite recurrence conditions form a rational complex affine system. A nonzero constant term exists if some particular solution has it or some free direction changes it. Thus existence over \(\mathbb C\) suffices to find a rational complex candidate. Each monic recurrence with nonzero constant extends both ways, and the difference of any two such extensions satisfies the product recurrence of order at most \(2f\). Its \(2f+1\) zero samples force it to vanish everywhere. This proves uniqueness even with distinct degrees or repeated roots. The degree-zero case means the zero sequence. A fixed denominator per recurrence step gives additive polynomial bit growth over \(O(H)\) steps.

The observed Hankel matrix has \(2f+1-k\) rows and \(k+1\) columns. With the true polynomial \(a\) its residual is at most \(2^f(f+1)\delta\). After clearing all input denominators and the triangular inverse denominators using the product in the draft, the entries are Gaussian integers of modulus at most \(2^{A^2}\). A nonzero cleared determinant has modulus at least one. Cofactors of any rank-size minor and the common denominator therefore give the bound \(2^{3A^3}\) for entries of the inverse unscaled minor. Correcting the residual only on pivot rows by coordinates in pivot columns suffices by row rank. This gives a kernel vector within \(2^{A^5}\delta\) of \(a\) in coefficient sum norm. For \(\delta\le2^{-A^9}\) the endpoint coefficients stay nonzero. This also rules out full column rank in this case. The renormalization bounds in the draft follow since \(\|a\|_1\le2^f\) and \(|a_0|=1\). If \(k=0\), the resulting nonzero constant annihilator forces zero data.

The close polynomial \(b\) is needed for analysis alone. Its coefficients may be irrational, and it can differ from the recurrence found by the algorithm, since extension uniqueness has already been proved.

### Lines 94–149

The error \(e^*=v^R-x\) satisfies the product recurrence \(ab\) and has size at most \((f+1)\delta\) on the low samples. The first \(2k\) samples starting at \(-f\) are available even at \(k=f\). The \(\ell^1\) coefficient bound on \(ab-a^2=a(b-a)\) and the endpoint lower bound \(1/2\) give the claimed matrix norm and perturbation estimates for both shift directions. For the inverse shift use the difference of reciprocals as well as the difference of the coefficients. Telescoping \(n\le 2A\) powers costs at most
\[
   n(2^{4A})^{n-1}2^{3A^5}\delta\, (f+1)\delta
   \le 2^{A^6}\delta^2 \le 2^{-A^7}\delta .
\]
The second \(\delta\) is supplied by the small initial **error** vector. This prevents any dependence on large true amplitudes or the condition number of a Vandermonde matrix.

The sequences \(\zeta^j,j\zeta^j\) with distinct nonzero \(\zeta=e(-t)\) span the solutions of \(a^2\), by the confluent Vandermonde argument. The derivative of \(e(-jt)\) supplies the factor \(-2\pi i j\), which can be absorbed into \(\beta_t\). The stated difference of measures evaluates on \(g\) as
\[
   \sum_t \left(\alpha_t g(t)+\beta_t\frac{g(t+\epsilon)-g(t)}{\epsilon}\right)
\]
where both terms are included in each summand. The sign is correct. The common translation preserves the arc condition separately for each measure, even at equality in a spacing bound, and a zero coefficient only removes a site. The two-support estimate permits arbitrarily large coefficients. Pass to the limit for fixed finite bands, where moment convergence gives uniform convergence of all the relevant trigonometric polynomials, including at \(p=\infty\). This passage does not assume uniform control of the individual coefficients of the limiting functional. Finally \(\ell_j e_j^*=u_j\) at low frequencies, and the uniform comparison errors in both low and high polynomials are negligible since \(\delta\le\|z\|_p\).

### Lines 151–179 and the return to the theorem

For large \(\delta\), accepting the recurrence adds at most \((4H+1)2^{-A^{11}}\), negligible compared to \(\delta_0\). For small \(\delta\) the recurrence exists and is safe. Rejection implies a coefficient difference exceeding \(2^{-A^{11}}\) in the band through \(2H\). The gain at \(4H\) is at least \(1/2\) there. Bounding this coefficient by the \(L^p\) norm of the difference gives the stated inequality separately for every \(p\). Since \((4H/f)^{2r}\le2^{2A^2}\), the additive precision cost is absorbed into \(C_\kappa^r\|z\|_p\). Rejection is impossible at zero noise. Comparing squared moduli is exact rational arithmetic, and requesting \(A^{14}\) precision bits is still polynomial. This test is independent of all unknown errors and all loss exponents.

For \(f\le h\le H\), the gain at \(2h\) through \(h\) is at least \(1/2\). Parseval supplies the ratio \(\sqrt{(2f+1)/(2h+1)}\), which cancels the extra \(1/2\) power at \(p=2\) up to an absolute constant. The final coefficient restriction therefore gives both losses on the same output.

## Sharpness checks

The single-copy difference has \(r\) atoms of each parity. For the two-copy choice the span of a copy is at most \((2r-1)/h\), and \(2D<1/4\). Both circular gaps exceed \(\kappa r/f\) since \(k\ge(\kappa+4)r+16\) and \(f\ge8(k+1)\). The endpoint factor \(1+e(-2Dfu)\) vanishes for \(u=\pm1\). Thus zero extension of the sampled low coefficients costs only \(O(C_\kappa^r(f/h)^s/f)\) in absolute second differences, by the derivative estimates, including the endpoints. The uniform \(L^1\) upper bound for the low polynomial follows by two summations by parts. The supremum bound and interpolation give the other low norms. The triangular gain is convolution by a positive unit-mass kernel. In the single-copy case \(f=O_\kappa(r)\) and the direct sum costs only an exponential factor.

On \([h/8,h/4]\), the difference multiplier has modulus at least \((2\sin(\pi/8))^s\). In the two-copy case \(D<1/8\) and \(D(h/8-2)\ge(k+1/4)(k-1)/(8(k+1))>2\). The interval traverses at least one full unit period, with a number of complete periods comparable to its length. Each contains subintervals of fixed positive length where \(|\cos(2\pi jD)|\ge1/2\), giving \(ch\) good indices. The single-copy count also works for \(4\le h<8\) by using \(j=1\). Combining the high squared \(L^2\) lower bound with the high \(L^1\) and supremum upper bounds by interpolation gives the lower bound uniformly on both sides of \(p=2\). One may use \(\|g\|_2^2\le\|g\|_p\|g\|_{p'}\) and the interpolated upper bound at \(p'\) directly. For \(h<4r\), both \(f\) and \(h\) are less than \(4r\), so powers of \(h/f\le4\) are absorbed by the exponential constants. The rational midpoint perturbation is harmless for nonzero low discrepancies. The lower claim for both positive candidate truths follows by the triangle inequality.

For \(f<r\) and a target beyond \(f\), the translated comb is a valid obstruction. On the grid, the sine formula for \(P'(z_j)\) cancels the phase of \(z_j^f\) up to a common phase and alternating sign. The Lagrange leading coefficient kills powers \(0,\ldots,2f\) and gives one on \(2f+1\). This yields the two half-supports and the claimed failure at the next frequency. When the request stops at the observed cutoff there is no extrapolation problem.

## A reproducible recurrence stress check

For a small check with off-grid sites I used \(a=X^2-(2/3)X+1\), whose roots are unit conjugates. Since their sum \(2/3\) is a nonintegral rational, they cannot both be roots of unity. For \(f=2,\ H=4\) I perturbed the middle coefficient by \(10^{-q}\), kept the initial entries at indices \(-2,-1\) equal to \(1,0\), and formed the comparison sequence from the first four errors. This tests the scaling and the shift directions. The chosen errors are much larger than the tiny-noise threshold, so this is a check of the algebra only.

~~~python
from fractions import Fraction as Q

def extend(a, first, values):
    d = dict(enumerate(values, first))
    k = len(a) - 1
    for j in range(first + len(values) - k, 17 - k):
        d[j+k] = -sum(a[i] * d[j+i] for i in range(k)) / a[k]
    for j in range(first-1, -17, -1):
        d[j] = -sum(a[i] * d[j+i] for i in range(1, k+1)) / a[0]
    return d

a = [Q(1), Q(-2, 3), Q(1)]
aa = [sum(a[i]*a[l-i] for i in range(3) if 0 <= l-i <= 2)
      for l in range(5)]
x = extend(a, -2, [Q(1), Q(0)])
for q in [2, 4, 8, 16]:
    b = [a[0], a[1] + Q(1, 10**q), a[2]]
    v = extend(b, -2, [Q(1), Q(0)])
    e = {j: v[j]-x[j] for j in range(-16, 17)}
    E = extend(aa, -2, [e[j] for j in range(-2, 2)])
    delta = max(abs(e[j]) for j in range(-2, 3))
    print(q, float(max(abs(e[j]-E[j]) for j in range(-16, 17)) / delta**2))
~~~

All operations before the final display are exact rational arithmetic. The observed ratios \(\max_{|j|\le16}|e_j-E_j|/\delta^2\) were \(20.24077425,\ 20.37388163,\ 20.37507679,\ 20.37507691\), respectively.

## Optional reductions in the linear program

These observations can be used independently of the proof as written.

**Fewer centers.** Keep the sampling grid \(G_N\) for the row constraints and instead take blocks at \(a=i/J\) for \(J=\lfloor T\rfloor\). Replace only the normalizing \(N\) in \(\theta_a\) by \(J\), and use these \(J\) shifts in the output. Since \(2\lfloor T/4\rfloor<J\), the sum is still identically one. The grid sum of a reciprocal weight over these centers is \(O(J/T)\) since \(1\le T/J<2\). Thus the weighted convolution proof holds with \(T/J\) in the partition bound. The sum over the sample variable \(x\) still uses \(N/T\). Block weights remain rational, and the final phases now use \(J\)-th roots. This reduces the number of independent optimization blocks from \(N\) to order \(T\).

**Derivative tests.** Because the input space is \(\mathcal P_L\), one may instead take \(N=\lceil100(L+1)\rceil\) and rows
\[
    (D' h)_{x,l}=\frac{(8\gamma/T)^l}{l!}(2\pi i)^{-l}h^{(l)}(x).
\]
On the input basis the multiplier is rational, \((8\gamma j/T)^l/l!\), followed by a root of unity. The derivative bound can be verified without the old factor \((r+1)(1+T)^2\) in \(N\). Let \(B=h^{(l)}\), let \(M=\sup w|B|=w(t)|B(t)|\), and multiply \(B\) by
\[
 \phi(v)=\left(\frac{\sum_{|q|\le\lfloor T\rfloor}e(q(v-t))}
                            {2\lfloor T\rfloor+1}\right)^4.
\]
Its absolute value is at most \(\min(1,(2T\,d(v,t))^{-4})\). For either weight \(w\), the ratio \(w(t)/w(v)\) is at most \((1+T\,d(v,t))^2\). Thus \(B\phi\) has real supremum at most \(4M/w(t)\) and degree at most \(L+4T\le3L\). By Bernstein at a nearest grid point \(x\),
\[
    |B(t)-B(x)\phi(x)|\le (12\pi L/N)M/w(t)< M/(2w(t)).
\]
Since \(|\phi(x)|\le1\) and \(w(t)/w(x)\le2\), it follows that \(M\le4\max_x w(x)|B(x)|\). As \(8>2\pi\), the oversampling inequality survives. The monomial bound uses \(e^{8\gamma r}\) instead of \(e^{2\pi\gamma r}\).

To bound \(D'h_L\) directly, shift Fourier coefficients as before and sum their tails on the strip of half the width. The weighted supremum of \(h-h_L\) there is at most
\[
 C_\kappa^r(1+T)^2u^r (uT)e^{-\pi\lambda L/(uT)}\le1
\]
with the same large size choices. Cauchy's estimate at radius \(\lambda/(4uT)\) for \(h_L\) now controls the derivative rows by \(C_\kappa^r u^{2r-1}\). This avoids bounding high powers of the finite-difference norm in the truncation estimate. The measured products, row duality and the rounded range correction are unchanged.

**Truncation length.** For fixed \(\kappa\), the original tail estimates also permit a much smaller order of \(L\). For example take \(S=B_{\rm in}+b_1+100r\lceil\log_2(2H+2)\rceil\), \(e_0=2^{-10S}\) and \(L=\lceil C(\kappa) H S/r\rceil\). Here \(H,f\) are the working cutoffs. Now \(uT\le2H/r\), so \(\lambda L/(uT)\ge\lambda C(\kappa) S/2\). The logarithms of all tail prefactors are \(O((1+\log K+\log C(\kappa))S)\) by \(r\log(1+S/r)\le C S\), the monomial moment bound, and \(N\) polynomial in \(r,L,T\). For the data bound one uses the actual \(B_{\rm in}\) in \(M_Y\le(2f+1)(f+1)2^{B_{\rm in}+1}\). Thus a sufficiently large effective \(C(\kappa)\) suffices. The box and tolerance still dominate all auxiliary precision costs since \(N\gtrsim S\). In particular the tail argument itself only calls for \(L=O_\kappa(H(\log(2H)+(B_{\rm in}+b_1)/r))\). These reductions do not establish practical running times.
