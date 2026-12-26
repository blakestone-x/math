# A continuous-location polynomial moment solver and Fourier feedback

Research note, 26 December 2026. The local statement has an exact noise-only bound. For Fourier data with arbitrary locations, the argument below gives an explicitly controlled additive term in the large-cutoff case, with no dependence on the sum of amplitudes. It does not by itself remove that term at zero noise. The small-cutoff version has no additive term. The output consists of predicted moments, without a positivity requirement on a representing measure.

## Exact local polynomial statement

Use \(Q=[-1,1]^k\), \(s=2r-1\), and let \(\mathcal P_M\) denote polynomials of total degree at most \(M\), with \(M\ge s\). Suppose that \(\mu\) is any real signed measure on at most \(r\) arbitrary sites in \(Q\). Write
\[
 \epsilon=\max_{|\alpha|\le s}|m_\alpha-\mu(x^\alpha)|,\qquad
 \|g\|_{s,r}=\max_{|\alpha|\le s}r^{-|\alpha|}
                          \|\partial^\alpha g\|_{\infty,Q}.
\]
There is a rational LP at rational inputs returning one functional \(w\in\mathcal P_M^*\) with
\[
             |(w-\mu)(g)|\le C_k^r\epsilon\|g\|_{s,r}
                         \quad(g\in\mathcal P_M).                      \tag{1}
\]
Its dimensions and bit cost are polynomial in \(M,r\) and the supplied bit length at fixed \(k\). Two real LPs give the complex version, with the same power.

For \(h\in\mathcal P_{M-r}\) let \(D h\) list \(r^{-|\beta|}\partial^\beta h(t)\) for \(|\beta|<r\) at every point of a tensor mesh on the cube with endpoints included and spacing at most \(1/(2kM^2)\). The one-variable Markov inequality on each axis gives
\[
               \|D h\|_\infty\le\|h\|_{r-1,r}\le2\|D h\|_\infty .
\]
Indeed choose a maximizing point of each derivative polynomial and move to a nearest mesh point one coordinate at a time. Each step costs at most \(M^2\) times the mesh spacing times the global supremum of that derivative. This also proves injectivity. The mesh and derivative rows are rational, with polynomial bit size.

Use the local LP of the grid algorithm with \(w\) now the list of monomial moments of a functional through degree \(M\). With \(A=2^{20kr}\) and \(d_r=\binom{r-1+k}{k}\), use
\[
 I(h)=\sum_{|\beta|<r}x^\beta(UDh)_\beta,\qquad
 \|U_{\beta,\cdot}\|_1\le A,\quad
 \|W_{\alpha,\cdot}\|_1\le A d_r\tau .
\]
Minimize \(\tau\ge0\) subject to
\[
 \begin{split}
  |w(x^\beta)-m_\beta|&\le\tau &&(|\beta|<r),\\
  w(x^\alpha h)&=m(x^\alpha I(h))+(WDh)_\alpha
             &&(|\alpha|\le r,\ h\in\mathcal P_{M-r}).
 \end{split}
\]
It suffices to use the monomial basis of the last space. The product on the left has degree at most \(M\); the observed product has degree at most \(s\). Every monomial through \(M\) admits the required splitting. Thus bounded sublevels give bounded moment coordinates.

The Kergin interpolator on the padded list of true sites has absolute coefficient sum at most \(e^{2kr}\|h\|_{r-1,r}\). Extending each coefficient functional from the range of \(D\) gives the required matrix \(U\) by Hahn–Banach. With \(w=\mu|_{\mathcal P_M}\) the witness at \(\tau=\epsilon\) uses
\[
 W_{\alpha,\cdot}=\sum_{|\beta|<r}(\mu(x^{\alpha+\beta})-m_{\alpha+\beta})U_{\beta,\cdot}.
\]
At an optimum the low fit bound and the annihilating product bound of the grid proof therefore hold, the latter for \(P h\) with \(\deg P\le r\) and \(h\in\mathcal P_{M-r}\). For \(g\in\mathcal P_M\) expand its Kergin remainder on the same list as \(\sum_l P_l h_l\) exactly as in the local argument. The crucial fact is
\[
 h_l(x)=[a_0,\ldots,a_{r-1},x]\partial_{l_0}\cdots\partial_{l_{r-1}}g
                                  \in\mathcal P_{M-r}.
\]
The derivative reduces the degree by \(r\), and substituting the barycentric combination is affine in \(x\). The bound \(\|D h_l\|_\infty\le e^r\|g\|_{s,r}\) follows from the normalized derivatives. This proves (1). There is no truncation in the annihilator identity, including for points arbitrarily close to one another.

We will also use, for **every** \(C^{r-1}\) test \(g\) on the cube,
\[
 |\mu(g)|\le e^{2kr}\max_{|\alpha|<r}|\mu(x^\alpha)|\,\|g\|_{r-1,r}.   \tag{2}
\]
This follows by integrating the Kergin interpolant through the true sites. The interpolation identity only needs derivatives through \(r-1\). In particular it does not bound or use the absolute amplitudes.

## Fourier prediction with an adjustable precision

Use normalized Lebesgue measure on \(\mathbb T^k\). Let \(y=L\mu+z\) be the observed trigonometric polynomial on the box \([-f,f]^k\) with flat or tensor triangular gains as in the grid paper. Suppose the same local cube count holds for arbitrary sites. For integers \(q\ge1,\ H\ge f\ge r\), one can predict the moments through \([-H,H]^k\) so that simultaneously for \(f\le h\le H\) and \(1\le p\le\infty\),
\[
 \|A_h(\widehat\nu-\widehat\mu)\|_{L^p}
 \le C_k^r(h/f)^{s+k/p'}
             \big(\|z\|_{L^p}+2^{-q}\|y\|_{L^p}\big).                \tag{3}
\]
Here \(A_h\) applies the tensor Fejér weights and synthesizes the resulting trigonometric polynomial. For rational real and imaginary parts of the observed coefficients the cost is polynomial in \(f,H,r,q\) and the input bit length, at fixed dimension. Running through \(2H\) gives the corresponding normalized Fourier RMS bound with power \(s\) by Parseval.

### Masks with derivative control at two scales

For \(f\ge4br\) use \(n=\lfloor f/(br)\rfloor\ge4\), with \(b\) a sufficiently large fixed integer. Use the charts \(C_i\), coordinates \(u=nx-i\), weights \(W_i\), and \(D_{il}\) of the grid argument. Fix a high smoothness order \(J\ge 4(2r+k+1)\) to be chosen below. On the unit interval take \(F=0\) up to \(1/4\), \(F=1\) from \(3/4\) onwards, and between these use the beta-integral switch of order \(3r\) from the grid proof, rescaled from \([1/4,3/4]\) to \([0,1]\). Set
\[
 B_J(t)=\sum_{a=0}^{4J} F(a/(4J))\binom{4J}a t^a(1-t)^{4J-a}.
\]
This has rational coefficients with polynomial bit length. It lies between zero and one and has vanishing derivatives of orders \(1,\ldots,J\) at each endpoint by the constant plateaus. The derivative of order \(l\) is the Bernstein average of the \(l\)-th consecutive differences of the sampled \(F\) multiplied by \((4J)!/(4J-l)!\). Therefore
\[
 \|B_J^{(l)}\|_\infty\le
 \begin{cases}
 \|F^{(l)}\|_\infty\le C^r(Cr)^l,&0\le l\le3r,\\
 (8J)^l,&3r<l\le J.
 \end{cases}
\]
The first inequality uses integration over the forward steps. The second uses the coefficient sum of the difference. In particular the low-order bounds are independent of \(J\).

Use \(1-B_J,B_J\) between consecutive centers in each axis and tensor to obtain the nonnegative partition \(\chi_i\). Put
\(g_{i,\alpha}(x)=\chi_i(x)(nx-i)^\alpha\) with centered chart coordinates, extended by zero, and \(v_i=\chi_i\mu\) in the chart. The masks \(g_{i,\alpha}\) are \(C^J\). They obey the grid proof's weighted derivative estimate through order \(3r\), with constants independent of \(J\). Through order \(J\) they have bounds \(C_k^r(C_k nJ)^l\) by the product rule, with support volume at most \((2/n)^k\).

Use continuous convolution \(\Phi\) by the probability density \(\psi^{\otimes k}\), \(\psi=K_{\lfloor f/6\rfloor}^3/\int K_{\lfloor f/6\rfloor}^3\), \(S=I-(I-\Phi)^r\). Let \(R\) be the same tapered equalization after \(S\) as on the grid. Continuous integration gives the same weighted first moment, and the continuous multiplier kernel has the same integrable envelope. Hence \(RL=S\), \(\|R\|_{p\to p}\le C_k^r\), and for \(G_{i,\alpha}=(I-S)g_{i,\alpha}\),
\[
 \|G_{i,\alpha}|_{C_l}\|_{s,r}\le(C_k/b)^r D_{il}.                   \tag{4}
\]
The norm in (4) uses local coordinates. The proof integrates one derivative along each independent shift, through total order \(3r-1\). As before \(b\) can make the feedback matrix, including the solver constant in (1), have both row and column sums at most \(1/4\).

### Rational approximation of the residual tests

Let \(\xi=2^{-q}(1+H)^{-4k}C_0^{-r}\) with a sufficiently large dimension-dependent \(C_0\). One can choose \(J=O_k(q+r+\log(2+H))\) and \(M=O_k(J+H/n)\), with \(M\ge s\), to construct rational complex polynomials \(P_{i,\alpha,l}\) in the \(l\)-th chart satisfying
\[
             \|P_{i,\alpha,l}-G_{i,\alpha}|_{C_l}\|_{s,r}\le\xi.    \tag{5}
\]
The same degree suffices for rational approximations to every exponential \(e(-m\cdot x)\), \(|m|_\infty\le H\), on every chart with the same accuracy.

Here are details of the approximation. Integrating \(J\) times by parts in a coordinate of maximal frequency gives, for \(m\ne0\),
\[
 |\widehat g_{i,\alpha}(m)|\le C_k^r n^{-k}
                          (C_k nJ/|m|_\infty)^J .
\]
Take \(P_0=\lceil A nJ\rceil\ge f\) for a sufficiently large constant \(A=A(k,b)\). Outside that box the Fourier coefficients of \(G\) equal those of \(g\). The tail in the rescaled \(C^s\) norm is at most
\[
 C_k^r(P_0/n)^k(C_k P_0/(nr))^s(C_k nJ/P_0)^J .
\]
Indeed each differentiated frequency incurs at most \((2\pi |m|_\infty/(nr))^{|\beta|}\), and the number in an integer shell of radius \(v\) is \(O_k(v^{k-1})\). The displayed expression decays exponentially in \(J\) for sufficiently large fixed \(A\). To see this use \(s+k\le J/4\), \((J/r)^{2r}\le e^{2J/e}\) and \(J^k\le e^{kJ/e}\). Increase the proportionality constant in \(J\) to bring the error below \(\xi/4\).

In each retained Fourier term substitute \(x=(l+u)/n\). Approximate its exponential by the total-degree Taylor sum in the scalar \(-2\pi i\,m\cdot u/n\). Its modulus argument is at most \(C_k \max(P_0,H)/n=:V\). Differentiating through \(s\) times leaves a Taylor remainder of order at least \(M-s+1\) and a prefactor at most \((1+V)^s\). Taking \(M\) a large multiple of \(J+V\) bounds the factorial tail exponentially in \(M\). In the scaled norm the prefactor can be bounded by \((1+V/r)^s\le e^{2V}\), so the same choice absorbs the prefactor. The sum of retained absolute Fourier coefficients of \(G\) is at most \(2^r(2P_0+1)^k(2/n)^k\) by its support before applying the multiplier and the bound \(\|I-S\|\le2^r\). This is absorbed by the exponential estimate. The same argument applies to an individual output exponential.

For rational evaluation, the one-dimensional mask integrals are finite sums of integrals of rational polynomials times exponentials on rational subintervals. Repeated integration by parts computes them using endpoint phases and powers of reciprocal frequencies. In local coordinates a nonzero angular frequency has magnitude at least \(2\pi/n\), and all degrees are \(O(J+r)\). Thus the intermediate factorials, powers and coefficient sums are bounded by \(2^{\mathrm{poly}_k(f,H,J)}\). Zero frequency uses ordinary polynomial integration. Tensor products and the rational Fourier multipliers preserve polynomial precision cost. Standard series for the phases and \(\pi\) with polynomial guard bits suffice. Rounding a Taylor polynomial's coefficients so that the sum of absolute errors is at most \(\xi/[4(1+M)^s]\) controls all scaled derivatives on the cube. These estimates prove (5) with polynomial bit lengths. No approximation of an unknown support or amplitude enters the construction.

### The feedback estimate

Start at \(m_i^0=0,\ w_i^0=0\). Form the array
\[
 m_{i,\alpha}^{t+1}
   =\langle g_{i,\alpha},Ry\rangle+
       \sum_l w_l^t(P_{i,\alpha,l})+\rho^t_{i,\alpha},
 \qquad |\rho^t_{i,\alpha}|\le \xi Y_* ,
\]
and apply (1) separately to each chart. Here \(Y_*\) is the maximum absolute real or imaginary component of any observed Fourier coefficient, so \(Y_*\le\|y\|_{L^p}\) for all \(p\). At \(y=0\) use the zero answer. The displayed rounding tolerance includes numerical integration of the known low term and rounding of the updated arrays. Use bilinear, rather than conjugate-linear, test pairings.

Write \(E_i^t=\max_\alpha|m_{i,\alpha}^t-v_i(u^\alpha)|\). Combining (1), (2), (4) and (5) gives
\[
 E_i^{t+1}\le \int_{C_i}|Rz|+
    (C_k/b)^r\sum_l D_{il}E_l^t+
    C_k^r\xi\sum_l(E_l^t+E_l^0)+\xi Y_*.                             \tag{6}
\]
In fact, for a fixed chart and residual test the error splits exactly as
\[
 w_l^t(P)-v_l(G)=(w_l^t-v_l)(P)+v_l(P-G).
\]
The first term uses the polynomial estimate (1), and the second uses the **true local low moments** via (2). Charging the second term to total variation would lose uniformity for signed sources. This split avoids that loss even after many iterations.

The starting vector satisfies
\[
 \|E^0\|_{\ell^p}\le C_k^r n^{-k/p'}(\|y\|_{L^p}+\|z\|_{L^p})
\]
by writing \(\mu=R(y-z)+(I-S)\mu\), applying (2) and (4), and absorbing the contraction. In (6) the all-ones matrix has norm \(n^k\), so \(C_0\) can make the total coefficient of \(E^t\) at most \(1/2\) simultaneously for all \(p\). Integrating on the charts and using bounded overlap gives the noise norm \(C_k^r n^{-k/p'}\|z\|_{L^p}\). After \(q\) updates,
\[
 \|E^q\|_{\ell^p}\le C_k^r n^{-k/p'}
               (\|z\|_{L^p}+2^{-q}\|y\|_{L^p}).                       \tag{7}
\]
In particular one may compare against the zero truth with noise \(y\) to bound all intermediate arrays in terms of the observations. A nonzero rational \(Y_*\) has a polynomial-bit reciprocal in the input encoding length. Each update is rounded to a fresh fixed precision, so denominators cannot accumulate across iterations. Each local rational LP has polynomial dimensions and bit length and admits a polynomial-bit solution.

### Output

For each frequency through \(H\), sum the values of \(w_l^q\) on the respective rational polynomial approximants to the exponential. For a Fejér image test on an output cell of side \(1/n\), let \(g\) denote the resulting continuous input test. The frequency-section kernel estimate of the grid proof, replacing sums by integrals, yields
\[
 \|g|_{C_l}\|_{s,r}\le C_k^r(h/f)^s D_{il}
 \begin{cases}
 1 &\text{for a cell }L^1\text{ test},\\
 h^k &\text{for a point test}.
 \end{cases}
\]
The absolute sum of coefficients of either test is at most \((2H+1)^k\), so the linear combination of the rational approximants has error at most \((2H+1)^k\xi\) in each chart norm. Use the same split as in (6). Both cell and point bounds acquire an extra term at most \(C_k^r(2H+1)^k\xi\sum_l(E_l^q+E_l^0)\). Its \(\ell^p\) norm over cells is bounded by \(C_k^r(2H+1)^k\xi n^k(\|E^q\|_p+\|E^0\|_p)\). This term fits (7) by the choice of \(\xi\). Interpolating within cells gives \(h^{k/p'}\), and then applying (7) gives (3) since \(f/n\le2br\). For the zero answer when \(y=0\), the same estimates apply with identically zero arrays, using (2) and the bound on \(E^0\).

## Exact small-cutoff variant

When \(r\le f<4br\), the support has at most \(r\) sites in total. Use the Laurent-polynomial division argument of the grid paper with \(D=H+r\). Replace the unknown grid vector by the list of unconstrained Fourier moments through the box \([-H-2r,H+2r]^k\). All shifted Laurent products from the fit and lift lie in this box. The true moments give feasibility, and testing the constraints on monomials gives exactly the same supremum-norm estimate for all targets of degree at most \(H\). Use separate matrices at each desired cutoff and a common moment list, as in the grid proof. For a rational LP use rational complex points on the unit circle, obtained from \(\pm(1-t^2+2it)/(1+t^2)\) with a rational mesh of spacing at most \(1/(128kD)\) in \([-1,1]\). Their angular gap is at most twice the parameter spacing, so tensor sampling is norming with factor two by Bernstein. Laurent monomials there have rational real and imaginary parts of polynomial bit length. One may impose a box on the unknown moments only if justified separately. No box is necessary for the rational LP, whose feasible objective is bounded below and attained.

Full-image tests have supremum at most one and point tests at most \((h+1)^k\). The input moment error is bounded by \((f+1)^k\|z\|_{L^1}\), and factors depending polynomially on \(f=O_k(r)\) are absorbed in \(C_k^r\). This gives (3) with the additive term deleted for this regime. The method estimates moments of complex sources and makes no assertion of a sparse or positive realizing measure for the computed list.
