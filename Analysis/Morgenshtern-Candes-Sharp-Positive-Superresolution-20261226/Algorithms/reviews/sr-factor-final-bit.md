# Independent audit of the finite algorithm and bit bound

26 December 2026. I checked the eight TeX sources in Algorithms, with SHA-256 prefixes paper a253dae2c2a1, program a018964c03c7, proof ff2c7f9dac3b, operators f74901b9747b, precision 1d9b6ff2aafb, consequences a5903241ab29, background ab185cdf0995 and references c7b8d635e2ec. Line references below apply to those versions.

**Verdict.** I find no mathematical gap in the finite-grid theorem, including the single output for all spatial norms, exact treatment of positivity, and polynomial bit complexity for the stated inputs. I checked the proof as a mathematical complexity argument. I have not implemented the full LP or audited an implementation. The finite interval reduction has a distinct input model, correctly qualified in the text. The priorities of individual estimates in the historical literature remain a separate question.

## Clarifications worth making

1. Explicitly say that \(f,H,N\) are positive integers. In paper.tex 96–97 the partition hypothesis is a sufficient condition. The general arc count need not imply the existence of that partition on the original circle. For example, \(r=2,\ \kappa=2,\ f=64,\ N=153\), with the 17 equally spaced sites in this grid, meets the cutoff and every half-open arc of length \(1/16\) contains at most two sites. Consecutive sites around the 17-cycle must have different colors, so two colors do not suffice. The covering argument resolves exactly this issue. A clear phrasing would be “The count hypothesis holds, in particular, if the support can be partitioned into \(r\) sets of within-set spacing at least \(\kappa/T\).”
2. In precision.tex 114–117 use “working grid lengths and cutoffs” for the quantities bounded by the original \(rN\). The column count of a lifted unknown matrix can be \(r^2N\), which remains polynomial. The working notation for \(N,f,Y\) should run through both the rational LP and tolerance subsections. Keep \(U_0\) defined using the original dimensions. For real or nonnegative output, omit the imaginary coordinates of the candidates entirely.
3. If desired the unspecified integer \(C_0\) can be avoided. I give explicit bounds below. No issue of existence depends on this change.
4. The exact bit claim applies to the grid with inputs in the stated cyclotomic field. As in consequences.tex 129–131, the reduction on a Fourier interval needs supplied subinterval averages. For square-summable infinite signals, one can state explicitly that the Fourier series is interpreted in \(L^2\) on a period. The finite-range corollary does not imply an exact Turing procedure for arbitrary continuous data or arbitrary real averages.

## Exact branch and error floor

**precision.tex 3–21.** Real projection is a contraction in every spatial norm, and both measurement matrices are real. Over \(D_0=\mathbb Q(e(1/(4N)))\) the two Cartesian projections are exact field operations using conjugation and \(i\in D_0\). The number of occupied sites in the non-singleton case obeys \(|S|\kappa/T\le r\) by integrating the arc count. In the singleton case it is at most \(r\le f\). The admissible support family is hereditary, as needed for the positive branch.

**23–53.** The measured Fourier coefficients extracted from the entire vector have gains 1 or \(1-|j|/(f+1)>0\) for \(|j|\le f\), since \(N>2f\). If the datum has a class representation then
\[
 s_l=\sum_{t\in S} \mu_t e(ft) e(-t)^l .
\]
At degree \(k\le k_0=|S|\), the left Vandermonde in the Hankel factorization has \(2f-k+1\ge k_0+1\) rows, so remains injective. The diagonal entries are nonzero. The right kernel consists exactly of polynomials of degree at most \(k\) vanishing at all \(k_0\) nodes. This identifies the first nontrivial kernel, including the constant-polynomial case for the zero vector. In particular no numerical root finding occurs. Verification against the full grid data is essential because noise can lie outside the passband. It is included. The count test starts at each occupied site since moving the initial point of a violating half-open arc to its first occupied site keeps all its sites. If the length is at least one, use the total count. Any second representation would give a vanishing Fourier Vandermonde on at most \(2f\) sites and hence coincide.

Returning a verified class member is sound even for adversarial noise on another truth. After preprocessing and any lift the exact member supplies a feasible zero-cost witness for every block. Its candidates are all the same vector, the merge preserves it, and the proof against the other truth applies to those witnesses. This avoids any need for a rounded LP to return exact zero-noise answers.

**55–82.** Over the complex numbers the matrix \(L_S\) has full column rank by its first \(|S|\) consecutive measured modes. A point outside its span gives a nonzero square minor of \([L_S\ y]\) of order \(a=|S|+1\). The denominator \(D_1\) works even for the triangular matrix since \(N(f+1)L\) is a matrix of integral sums of roots of unity. Every conjugate of each uncleared matrix entry has modulus at most 1 by the absolute sum of the Fourier gains divided by \(N\). Every conjugate of an input is at most \(4N\,2^{B_{\rm in}}\) by the power basis. Thus the stated bound \(2^{10U_0}\) on all cleared conjugates is safe. The lower estimate follows from
\[
 |\Delta|\ge D_1^{-a}2^{-12U_0^2(4N-1)}\ge 2^{-60U_0^3}.
\]
Replacing the last column by the residual preserves the determinant for *arbitrary* amplitudes. The cofactor sum is at most \(a!\), so this lower bound loses only a factorial. There is no implicit assumption that a competing truth has algebraic or uniformly bounded coefficients.

**83–94.** Failure of the exact class check implies the projected real datum lies outside the real column span on every admissible support for the unrestricted real problem, and complex and real column membership coincide for real data here. In the positive problem a datum can be in the linear span but outside the cone. Projection onto the cone is the correct repair. The cone is closed by full column rank, and two-sided derivatives in its strictly positive active coordinates give orthogonality of the nonzero residual to those columns. A datum lying in that smaller span would force a zero residual, so the smaller span has the required nonzero minor. The active set is admissible, including the empty set, where the minor reduces to a nonzero coordinate. The Euclidean distance on the whole cone is therefore at least the smaller-span bound. The conversion \(\|v\|_p\ge N^{-1/2}\|v\|_2\) proves the stated floor for every \(p\). An arbitrary unknown noise size causes no difficulty.

**96–110.** Rational multiplication matrices over a field of degree at most \(4N\) give exact field linear algebra by rational systems of polynomial size. Polynomial bit lengths follow from ordinary rational linear-system determinant bounds. Computing the cyclotomic polynomial by monic division over divisors is polynomial in \(N\). All factors have unit roots and coefficient bit lengths \(O(N)\). For a nonzero real element with polynomial-size rational coefficients the same clearing and norm argument bounds its absolute value below by an inverse exponential with polynomial exponent. This suffices for sign after testing exact zero. Exponentials of rational angles can be evaluated to polynomial precision by range reduction and convergent series with a polynomial number of guard bits.

## Rounded program

**112–135.** The objective is rational. The block centers are actual working-grid points, and all the distance weights there are rational. The postprocessing weights involve roots of unity but occur only after the solve. Componentwise equality rounding is valid when performed on the final expanded scalar rows. The row length is polynomial, and the absolute error including the constant term is at most the row length times \((R_0+1)\epsilon^2<\epsilon\). The two implications with tolerances \(\epsilon\) and \(2\epsilon\) follow. The row-norm inequalities, objective and real or positivity restrictions are preserved exactly. Different blocks remain uncoupled.

**137–154.** A block may choose its own bounded comparator. If \(F_a(|Z|)\le F_a(|Y|)\), then \(\|Z\|_1\le(1+T)^2\|Y\|_1\). Otherwise a valid comparator is \(\nu=0,U=W=0,v=-Y,\tau_x=|Y_x|_\square\). Its weighted objective is no greater than \(\sqrt2 F_a(|Z|)\). In the former case the exact witness and the submultiplicativity of \(|\cdot|_\square\) give the claimed cost and absolute bounds on rows. For either comparator the \(P=1\) equation gives the claimed candidate bound by summing absolute values over the coordinate tests. This handles possible large cancellations in the true signal. The binomial difference matrix has row norm at most \(\max_{0\le l<r}(2\gamma N/T)^l/l!\le (2N)^r\). Auxiliary absolute-value variables can take their true moduli. Since the blocks do not share variables, a minimizer of the total objective minimizes each weighted objective. The argument continues to hold in the box after rounding.

**156–165.** The binomial formula gives rational powers and factorials with polynomial bit lengths. Projection, Fourier rows, triangular preprocessing and lifting use rational terms and roots of unity in \(\mathbb Q(e(1/(4rN)))\). Its degree is at most \(4rN\), including the field of the original data. Rounding to \(2U_0^{16}\) fractional bits with suitable guards and solving the rational LP is polynomial in the announced parameters. There is no need for an algebraic LP routine. The denominator of the merge weight is rational by Parseval applied to the rational Fejér gains. Evaluation of the weights, merging and pushing down only require polynomially many field operations of bounded multiplicative depth after the rational solve. The output has a polynomial-size field representation.

**167–203.** Each rounded complex equation has discrepancy less than \(3\epsilon\). There are \(2m+1\le N\) Fourier fit tests and \(N(2d+1)\le N^2\) lifted scalar tests per block. For a normalized high test of degree up to \(2N\), use \(|\widehat B_j|,\|h\|_\infty\le L_0\) and \(|\widehat P_j|\le1\). These costs sum to at most \(6N^2\epsilon L_0\). In the pairing with \(Y\), the error of replacing \(I(h)\) by \(Q_m I(h)\) is at most \(3N\epsilon L_0\|Y\|_1\) from the entrywise range equations. This replacement is made **before** invoking the measurement identity. The polynomial \(P Q_m I(h)\) then has degree at most \(d+m\), lies in the exact measured subband and vanishes on the true support. Only \(Z\) remains, with
\[
 w_a(x)|Q_m I(h)(x)|
 \le\big(C_*^r+3N\epsilon(1+T)^2\big)
       \max_{t,l} w_a(t)|(Dh)_{t,l}|.
\]
Here the order-zero rows are essential. This proves the stated estimate without multiplying a tolerance by either an unbounded truth or an unbounded noise norm. After merging, the normalized test scaling on a cell is bounded absolutely, so the same per-block error times a polynomial in the working dimensions suffices. Taking the direct estimate at the grid identity and pushing down costs at most further polynomial factors. The stated precision dominates them and \(2^{-U_0^{12}}\) is absorbed by the original error floor.

**Optional explicit choice.** One can take \(U_0=rN+B_{\rm in}+1000\) instead of choosing an unspecified \(C_0\). Indeed \(K=10^6/\rho\le 5\cdot10^5 T\le 5\cdot10^5 U_0\le U_0^3\). Therefore \(\log_2 C_*^r\le 601 U_0\log_2 U_0\). The crude bound \(\|Y\|_1\le(2f+1)(f+1)\|y\|_1\) using original dimensions follows by summing the preprocessing gains, and the lift preserves this norm. These explicit bounds suffice for the comparator box. In the final tolerance calculation leave the factor \(C_\kappa^r\) in \(L_0\) outside the numerical estimate. The additive error becomes at most \(C_\kappa^r 2^{-U_0^{12}}\), which still gives the theorem by the same floor, with an increased base. In particular no unknown analytic constant is needed to run the program. The same argument would allow a valid rational \(\kappa\) given as part of the input by including its bit length and using \(\gamma=K^{-40}\).

## Cross-checks of the mathematical input

**Measured bandwidth and the LP.** With the stated floors, \(M\le(1/2-\rho)T\), \(d+m\le(1-\rho)f\), and \(m\le f/2\), including \(r=1\). Thus the triangular equalization uses only a strict subband. The cutoff vanishes before the small-gain edge. Its finitely many first-derivative jumps cost \(O_\kappa(1/f)\) in the sum of sampled second differences, as do the smooth pieces combined. The resulting kernel has bounded absolute grid average since \(N>2f\). Products in the feasibility and error proofs have exactly this measured degree, including when the final input test itself has degree above the number of grid sites. That high test is first decomposed into \(B+Ph\). Only \(B\) and \(PI(h)\) are used as measured polynomials. No bandwidth condition on \(Ph\) is needed. The row Hahn–Banach step uses a complex-linear extension with dual weights \(w_x(t)\), absorbing the Cartesian modulus loss \(\sqrt2\) in the declared slack.

**operators.tex.** I checked the frame estimates, scalar factor and both division arguments. The cotangent intervals are disjoint and the off-diagonal fraction is at most \(1/\kappa\), leaving gap \(8\rho\). The averaging over frequency shifts is valid for \(b\ge2\), and \(b\ge\rho T/2\) gives the claimed loose \(K^{-5}\) distance constant. Fejér–Riesz followed by the monomial shift retains the half degree. Outside the small disks the real projected distance is at least \(K^{-7}/(2T)\) and at least half the complex distance, so the derivative perturbation of size \(10^4K^{-20}\) is harmless. The localization kernel in the interpolator keeps summable decay after multiplying by the weight ratio, including \(\lfloor b/4\rfloor=0\). The normalized fourth-power Dirichlet multiplier for the weighted growth bound is bounded away from zero on the specified disk.

For the discrete quotient, the inserted-node convex combination follows by comparing coefficients at the two extreme nodes and using the barycentric formula. The weight comparison to the original list applies once to the final sublists. The extension from spans \(\eta/T\) to \(3\eta/T\) follows by recursion with cost \(3\gamma/\eta<1\). In the near case the zero at the additional site gives the exact divided-difference identity, the price \(2/\gamma\) and a removable scalar multiplier. The product sum costs at most \(8K^8/(\eta\gamma)\le16K^{78}<K^{90}\). Thus the subsequent \(K^{106}\) and \(C_*^r\) budgets are adequate. This construction is linear and independent of the row whose weight is used in its analysis.

For the continuous quotient, \(\Phi_a(z)=1+T^2\sin^2(\pi(z-a))\) is comparable in modulus to the real weight on the strip. Indeed the change in \(T\sin\) is at most \(4\lambda\), so the relative change in \(1+(T\sin)^2\) is at most \(4\lambda+16\lambda^2\). The weighted maximum principle therefore applies. Cauchy and the consecutive divided differences use spans at most \(r/N<1/(2T)\), giving \(u^{r+l}\le u^{2r-1}\) for \(0\le l<r\). This verifies the full range through merged tests of degree at most \(2N\).

**Spatial estimates and merging.** The weights \(\theta_a\) have degree \(2n<N\) and sum to one identically by grid orthogonality. They are nonnegative and preserve realness and positivity. A normalized test on an output cell has the stated weight bound by positivity of the sampled Fejér kernel near the cell and inverse-square decay outside. A single summand has the extra factor \(H/N\). In each block the merged test has degree \(H+2n\le2H\), and the extra factor \(2^{2r-1}\) fits in the exponential base. The bound on the merged weight follows directly from \(w_{a_i}(a)\le w_{a_i}(t)w_a(t)\). The discrete convolution of the two inverse weights costs \(O(N/T)\) by splitting according to which distance is at least half the total distance. Equivalently, the matrix \((1/w_{a_i}(x))_{i,x}\) has column sums \(O(1)\) and row sums \(O(N/T)\), giving the asserted \(\ell^p\) bound by Hölder, uniformly at both endpoints. Thus one output controls all \(p\) without an approximation to a norm objective. For direct recovery \(K_{N-1}/N\) really is the grid delta.

**Lift.** Every \(r\)-step oriented gap of the lifted ordered support is at least \(\kappa/(rT)\) by the half-open count. Its cardinality is a multiple of \(r\), so cyclic coloring works including the closing gap. The cutoff becomes \(rf\) and the scale becomes \(rT\). The lifted noiseless preprocessed datum agrees with the lifted truth on the whole new subband. At nonmultiples of \(r\) both Fourier coefficients vanish. At multiples of \(r\) equality follows from the original preprocessed subband through \((1-\rho)f\). It is important here that the lifted preprocessed data have that whole subband, as supplied by the cutoff, and not merely agreement through the possibly smaller original \(d+m\). Summing over fibers in the pushforward kills nonmultiples of \(r\) and identifies the gains of \(A_{r(H+1)-1}\) at \(rj\) with those of \(A_H\) at \(j\), also for aliased grid modes. The two norm factors \(r^{-1/p'}\) and \(r^{1/p'}\) cancel. At \(H=N\), the direct estimate and bounded grid norm of \(A_N\) suffice.

**Sharpness and interval consequence.** I checked the phase of the endpoint-canceling kernel, the gaps including wrap-around, and the lower frequency count. In the multiple-copy case \(D(H/8-2)>2\) follows from \(H\ge f,\ fD\ge k+1/4,\ D<1/8,\ k\ge22\). A positive proportion of the samples satisfy the cosine condition. Distinct frequencies in the chosen interval stay distinct modulo \(N\), and any aliases in the gain have the same sign. Interpolating the lower square norm with the upper maximum norm for \(p\le2\), or with the upper sum norm for \(p\ge2\), gives the stated lower bound with bases uniform in \(p\). The Fourier RMS conversion uses the gain at \(2H\) and at most one duplicated endpoint. On the line, the choice \(f=\lfloor NF\Delta-1/2\rfloor\) keeps all averaging intervals inside the measured band and the factor \(\sin(\pi n/N)/(\pi n/N)\) is bounded below on the modeled range. The line count passes to the circle by the stated comparison of lengths and the unused gap. Truncation, Parseval and weak sequential compactness establish the infinite-sequence claims.

## Reproducible auxiliary checks

I also checked the two covering identities by independent finite tests in Python using exact arithmetic. They are sanity checks for cyclic ties and the Fejér index offset. The proof above is independent of their range.

~~~python
from fractions import Fraction

pairs = samples = 0
for n in range(3, 30):
    for h in range(1, n):
        for r in range(1, 7):
            hp = r*(h+1)-1
            a = [0]*n
            b = [0]*n
            for j in range(-h, h+1):
                a[j % n] += Fraction(h+1-abs(j), h+1)
            for k in range(-hp, hp+1):
                if k % r == 0:
                    b[(k//r) % n] += Fraction(hp+1-abs(k), hp+1)
            assert a == b
            pairs += 1
            samples += n
print(pairs, samples)  # 2430, 48708

checked = valid = 0
for n in range(3, 13):
    for mask in range(1, 1 << n):
        S = [i for i in range(n) if (mask >> i) & 1]
        for length in range(1, 2*n):
            count = max(sum(2*((y-x) % n) < length for y in S) for x in S)
            for r in range(1, 5):
                checked += 1
                if count > r:
                    continue
                valid += 1
                T = [x+j*n for j in range(r) for x in S]
                for j in range(r):
                    t = T[j::r]
                    assert all(2*(v-u) >= length
                               for u,v in zip(t, t[1:]+[t[0]+n*r]))
print(checked, valid)  # 687536, 257188
~~~
