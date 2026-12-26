# Internal review of the fixed-dimensional off-grid prediction manuscript

26 December 2026

I checked the theorem and all included sections of *Predicting Fourier moments in fixed dimension from noisy data at arbitrary source locations*. File hashes are listed at the end. My checks emphasized the two approximation regimes, exact arithmetic, the local spectral argument and the all-noise decision. I also ran the rational Hankel companion program and an additional mixed-block example.

## Verdict and scope

I found no mathematical gap in the stated theorem. In particular, the moderate branch controls errors on the true local moments without bounding the absolute source amplitudes. Its bit cost can be bounded polynomially by rounding only the updated inputs of the local programs. The small-cutoff LP uses a common output over all cutoffs and has no additive accuracy term. The short spectral argument proves the stronger local dimension inequality on the generalized eigenspaces. This is sufficient for the total mixed derivative order, including at negative frequencies.

The hypotheses matter. The guarantee is for the full tensor observation box, rational real and imaginary parts of the observed coefficients, fixed dimension, and the indicated dimension-dependent local count bound. It predicts moments without requiring a positive or sparse realization. The proof gives polynomial bit complexity with large exponents. It does not establish practical run times or an optimal density threshold. The mathematical proof and numerical checks below address validity. The priority comparison remains provisional.

There are two small clarifications worth considering.

* In the bounded interpolation subsection of *flat.tex*, use \(f_1\) or another distinct symbol for \(\lfloor(f-1)/2\rfloor\). The nearby \(F_\gamma\) denotes a polynomial and \(\gamma=0\) is allowed. In the definition of \(Y',Y^0\), explicitly give \(Y^0(p)=\mu(X^{-f\mathbf 1}p)\) on **all polynomials**. Only \(Y'\) is restricted to the observed box. The proof in *spectrum.tex* correctly uses \(Y^0\) at unobserved exponents.
* In the small-cutoff LP, explicitly say to pad a shorter list to length \(r\) by repetitions or arbitrary extra sites, exactly as for the real local LP. The zero truth can use any such list. In the bit discussion, standard polynomial-time rational LP means selecting a polynomial-bit optimal solution. The set of all optimal functionals need not be bounded in unused coordinates.

## Local polynomial program and jets

For the Kergin formula the direction vectors are held fixed during differentiation. Splitting the last simplex weight and integrating the derivative gives the stated telescoping recurrence. The simplex integral of one is \(1/j!\). Each direction has at most \(k\) terms with linear coefficient sum at most two each, so the exponential bound follows from the sum of \((2kr)^j/j!\). The remainder estimate near a knot repeated \(m\) times is \(O(|u-a|^m)\). A nonzero lower Taylor term cannot vanish to that order in every direction in an open cone pointing into the cube. This proves agreement of all the claimed derivatives even at boundary sites. The uses here involve polynomials or masks with at least \(2r\) derivatives.

For the derivative sampling map \(D\), the distance to a nearest sample in one coordinate is at most \(1/(4kM^2)\). The Markov bound applies to each derivative polynomial separately. Moving one coordinate at a time incurs at most one quarter of its maximum, so the norming factor two is safe. The mesh has \(O_k(M^{2k})\) points, each with \(O_k(r^k)\) derivative entries. Evaluation of a scaled derivative of a monomial uses a product of falling factorials, a power of \(1/r\), and powers of rational mesh points. Their bit lengths are polynomial in \(M\) and the input length at fixed \(k\).

The witness is feasible even when sites and weights are irrational. The LP has rational coefficients at rational inputs, and the real witness bounds the optimum. Each Kergin coefficient extends from the range of \(D\) with norm at most \(2e^{2kr}\), within the budget in the paper. For any fitted map and any \(P\) of degree at most \(r\) annihilating the sites, the terms involving the true measure on both \(Ph\) and \(PI(h)\) are zero. The moment error and the bound on \(W\) therefore yield the displayed product estimate. In the remainder, the quotient is a polynomial of degree at most \(M-r\) because the evaluation argument is affine in \(u\). Differentiating this quotient to order \(|\beta|<r\) involves only derivatives of \(g\) through \(r+|\beta|\le s\), with barycentric factors at most one. The bound \(r^r/r!\le e^r\) holds after derivative normalization. The \(k^r\) expanded directions are only used in the proof. The LP never enumerates them. Separate real and imaginary LPs followed by splitting a complex test cost at most a fixed factor.

## Charts and filters

The sampled switch is constant on the first and last \(J+1\) samples out of \(4J+1\). Its Bernstein polynomial therefore matches endpoint derivatives through \(J\). For \(l\le3r\), expressing a consecutive \(l\)-th difference as an integral over \(l\) steps contributes a factor \((4J)^{-l}\) which cancels the falling factorial. The beta integral and binomial coefficients bound the low derivatives by \(C^r(Cr)^l\). Multiplication by the centered monomials, tensor products and rescaling preserve the stated bounds. This matters because \(J\) can be much larger than \(r\).

The support assertion for \(S\) uses powers of convolution operators, hence products of symbols. The constant term cancels. The tapered inverse in the triangular case has no near-zero denominator on its support. Its univariate second differences sum in absolute value to \(O(1/F)\), including the few indices straddling a derivative jump. Two summations by parts and the trivial sum bound give an integrable majorant uniformly in \(F\). For the shift expectation the sixth-power tail per axis leaves an integrable majorant after the weight of degree two and the first moment. Integrating \(r\) directional derivatives for the residual only uses total order \(s+r=3r-1\). The constants in the contraction depend only on the dimension until \(b\) is chosen.

For the propagation bound, the first derivative of \(u^a(1-|u|)_+\) has variation \(O((a+1)^2)\) including jumps. Sampling at scale \(h+1\) gives second differences of absolute sum \(O(C^{a+1}h^{a-1})\) for the Fourier coefficients of the differentiated kernel. This also works at \(a=0\). If the cyclic center gap on one axis exceeds three, the cell and chart are separated by at least half the center gap. The integrated univariate envelope then costs \(O((n/h)d^{-2})\). The point version costs \(O(h(1+d)^{-2})\). The row and column sums of the product matrix are uniformly bounded by a dimension-only constant. The estimates for cell integrals and point evaluations give the factor \(h^{k/p'}\) by the elementary \(L^1,L^\infty\) inequality on each cell, with no extra volume loss. Chart integrals of the low input give \(n^{-k/p'}\) by Hölder and bounded overlap. The remaining \((F/n)^{k/p'}\) is absorbed since \(F/n\le2br\).

## Moderate branch and finite precision

The frequency and polynomial cutoffs in *moderate.tex* suffice simultaneously for all mask tests and output frequencies.

1. In a chart, the order-\(a\) scaled derivative of a Fourier term of maximum coordinate frequency \(m\) costs at most \((2\pi m/(nr))^a\). For \(m>P_0\), \(P_0\ge f\), use \(a=s\) in the upper bound. Multiply by the shell size and the integration-by-parts estimate. The sum is bounded by a dimension constant times
\[
 C_k^r n^{-k}(C_k nJ)^J(C_k/(nr))^s P_0^{s+k-J}.
\]
This is the stated tail. Since \(s+k\le J/4\), the large fixed multiplier in \(P_0\) can outweigh all exponentials in \(J\), including the factor \((J/r)^{2r}\). Increasing \(J\) proportionally to \(q+r+\log(2+H_0)\) then gives the absolute error budget.
2. The largest phase on the chart is at most \(V\). After total derivative order \(a\le s\), the scalar Taylor tail starts at \(M-a+1\) and the scaled prefactor is at most \((1+V/r)^s\le e^{2V}\). For \(M\) a sufficiently large multiple of \(J+V\), the factorial tail is exponentially small even after multiplying by \(e^{2V}\) and the absolute sum of retained mask coefficients. The latter sum uses \(\|G\|_1\le2^r\|g\|_1\), so it does not require \(G\) to be supported on the original chart. For \(X^\gamma\) use the negative phase. Both families use polynomials of total degree at most \(M\).
3. The switch samples and polynomial coefficients are rational and have polynomial bit length by direct binomial and beta expansions. The original Fejér coefficients are rational, as are their convolution powers, normalizing constant and finite symbols of \(R,S\). Every one-dimensional oscillatory mask integral uses only endpoint phases and finitely many terms with powers of an inverse frequency of modulus at most \(n/(2\pi)\), or polynomial integration at zero. With polynomially many factors and sums of bit-sized coefficients and factorials, intermediate magnitudes are at most \(2^{\mathrm{poly}_k(f,H,J)}\). For example one can compute \(\pi\) by a Machin identity with geometrically convergent arctangent series, and exponentials by a Taylor series of degree a large multiple of the argument bound plus requested precision. The reciprocal of \(\pi\) is well conditioned around its positive real value. Polynomial guard precision therefore suffices even with cancellation. A monomial on the cube has derivative norm at most \((1+M)^s\) through order \(s\). This verifies the aggregate coefficient rounding budget.
4. The split \(w_l^t(P)-\mu_l(G)=(w_l^t-\mu_l)(P)+\mu_l(P-G)\) avoids charging the truncation error against true total variation. The second term is bounded by \(e^{2kr}\xi E_l^0\) by the jet estimate applied to the actual local support. The first is bounded by the LP using its prescribed polynomial test space. At \(t=0\) the zero functional is the appropriate solution for zero data. The matrix of ones has exact norm \(n^k\) on each \(\ell^p\). With \(b\) chosen for the first contraction and \(C_0\) for the extra error, the total norm multiplying \(E^t\) is at most \(1/2\). The rounding vector contributes at most \(\xi n^{k/p}Y_*\le 2^{-q} n^{-k/p'}\|Y\|_p\). Iterating the contraction and using the initial estimate gives the claimed bound for \(E^q\), uniformly in \(p\).
5. The same iterates are admissible with truth zero and noise \(Y\). The recurrence at \(p=1\) then bounds each updated moment array by \(C_k^r\|Y\|_1\) throughout. Since \(\|Y\|_1\le(2f+1)^k\max|y_\gamma|\), its integer part needs polynomially many bits. Unless \(Y=0\), the observations imply \(Y_*\ge2^{-B}\) in the usual numerator-denominator encoding with total length \(B\). A fresh dyadic precision of \(O_k(B+q+r+\log(2+H_0))\) fractional bits suffices for each updated array, allowing guard precision internally for the known integrals. Exact rational dot products with a polynomial-bit LP solution take polynomial cost on each pass. These products need not be retained after rounding. This prevents iterating a potentially expanding denominator bound \(q\) times. At \(Y=0\), the zero arrays satisfy the same proof with rounding error zero.
6. The Fourier coefficients of either kind of output test have absolute sum at most \((2H_0+1)^k\) by the coefficientwise bound one. The extra matrix factor from the polynomial approximants is bounded by \(C_k^r(2H_0+1)^k \xi n^k\). The factor \((1+H_0)^{-4k}\) in \(\xi\) absorbs both counts while preserving \(2^{-q}\). The same split and the cell estimates therefore give the desired simultaneous bound. No algorithmic choice uses \(p\) or the noise level.

## Small-cutoff LP

For \(f<B_k r\) the entire count is at most \(r\). Multiplying a monomial of total degree at most \(2r-1\) by \(\omega=X^{-r\mathbf1}\) gives exponents in \([-r,r-1]^k\). Division by the observed gains costs at most \((f+1)^k\), and each error coefficient is at most \(\|z\|_1\).

The rational circle parametrization traces the right semicircle for the positive sign and the left for the negative sign. Its angular derivative has modulus \(2/(1+t^2)\le2\). Tensor sampling with mesh \(1/(128kD)\) therefore has norming constant less than two by the Bernstein inequality in radians. The negative monomial quotient \((X^{-d}-a^{-d})/(X-a)\) uses only exponents \(-d,\ldots,-1\), so repeated divisions stay in the Laurent box. On the polyannulus the disk and exterior maximum principles give one factor \(e^{D/T}\) per axis. On either boundary circle the denominator in one division is at least \(1/(2T)\), giving the stated \(4T\) cost. The directions in the products can vary among knots. Listing all \(k^r\) terms is only a proof device.

For a fixed padded true list, the coefficient functional of \(B_h\) has norm on sampled vectors at most
\[
             2 e^{2kr}\sum_{j<r}(8kT)^j.
\]
Complex Hahn–Banach gives the same bound in the ordinary absolute row-sum norm. Passing to the sum of the absolute real and imaginary parts costs at most \(\sqrt2\), still bounded by \(2^{20kr}T^{r-1}\) for \(k,r,T\ge1\). Defining \(W\) using the true functional \(P\mapsto\mu(\omega P)\) and its errors against \(m\) gives the common witness with \(\tau=2\delta_0\). For \(|\alpha|\le r\), \(h\) of box radius \(D=b_0+r\), the shifted product \(\omega X^\alpha h\) has all indices between \(-b_0-2r\) and \(b_0+r\). This fits the common unknown box for every cutoff. The polynomial products used with \(m\) have total degree at most \(s\).

For the error analysis, \(h=g/\omega\) has radius at most \(D\), and \(\|h\|_\infty=\|g\|_\infty\) on the unit torus. Each remainder term annihilates the true sites before or after applying the fitted map to its quotient. The budget \(T^{r-1}\) and the quotient bound \(C_k^rT^r\) give exactly \(T^{2r-1}\). The output exponent follows from
\[
 (b_0/r)^s=(b_0/f)^s(f/r)^s,\qquad
 b_0+1\le(f+1)b_0/f ,
\]
and \(f/r<B_k\). In particular the loss from a point test and gain division beyond the claimed power is at most \(B_k^s(f+1)^{2k}\le C_k^r\). The matrices at distinct cutoffs share the unknown moments and objective. Thus the program gives one output valid for all cutoffs, including zero noise. It never computes the interpolation coefficients on the unknown list.

The sample points have rational real and imaginary parts of length \(O_k(\log(2+D))\). Their powers, including negative powers by conjugation, have polynomial bit length. With \(O(H)\) cutoffs there are still only polynomially many LP rows and columns for fixed dimension, and real and imaginary absolute-value auxiliaries are linear. A rational optimal solution of polynomial bit size exists by rational LP theory. The true witness can have irrational coefficients.

## Rank, spectral rigidity and decision

I rechecked the short local-rank proof as written in *flat.tex* and *spectrum.tex*.

* At the smaller cutoff \(\lfloor(f-1)/2\rfloor\), the charts have side at most \(16br/f\), and the cutoff is at least \(4br\). The modulated low box lies in \(D\), and the chosen high gain is at least \(2^{-k}\). The stability estimate for arbitrary complex masses thus yields an interpolant by duality with coefficient sum bounded independently of the sites. All \(\gamma\) in the asserted range satisfy the bound \(2^{A^4}\). The construction uses no extension algorithm.
* The translated rank tests apply the same argument after division by \(X_j\). The resulting congruence for noiseless Hankel blocks is bilinear. The product of input denominators and \(((f+1)!)^k\) clears all gain divisions. The bounds \(2^{A^5}\delta\) on the comparison and \(2^{A^6}\) on inverse minor norms are ample. Restricting to an invertible minor of full rank proves the tests pass near exact inputs. Passing the rank tests alone need not certify a torus model.
* A column basis in a symmetric matrix selects a row basis at the same indices, proving the principal minor is invertible even for complex symmetric matrices. Factoring the full matrix through that minor gives the shift identity by pairing with each basis vector. Distinct coordinate pairs fit the outer box after incrementing both. The translated ranks ensure the shifts are invertible. One can use the first independent columns in a fixed enumeration. Elimination over Gaussian rationals has polynomial bit bounds by minors. Inverse shifts have polynomial-bit common denominators by cofactors, so all products through \(4H\) have polynomial bit lengths.
* The true comparison columns \(b_\gamma\) are auxiliary, using the full true functional. The two expansions with identical coefficients give step error at most \(2^{A^4}(1+2^{A^8})2^{A^7}\delta<2^{A^9}\delta\). Propagation through \(A\) unit steps gives the stated \(2^{A^{11}}\delta\). On column \(j\) of the polynomial comparison, the error is at most \(\|G\|2^A2^{A^{11}}\delta\). The factor \(\sqrt{R_0}\) to pass to operator norm fits the claimed bound. This uses only degree \(|j|+\deg Q\le kf+f^k\le A\). The matrix \(M_Q\) is a sum over the sites where \(Q\) remains nonzero.
* The two Kronecker products give the arithmetic gaps without assuming diagonalizability. Clearing the characteristic coefficients by \(D_1^{2d}\) is valid for \(d=R_0^2\). Bounding the other nonzero eigenvalues by the operator norm works with multiplicity. The lower-bound exponent is at most \(2A^9+A^{11}\), well below \(J_0=A^{24}\).
* The polynomial with one separating factor per unassigned site has coefficient sum at most \(2^{\#\mathcal S}\) and degree at most \(\#\mathcal S\), including the empty product. Its restriction to \(E_w\) after evaluation at the shifts has inverse norm bounded by \(2^{J_0^3}\), since the logarithm is at most \(A\log_2 A+A^2(J_0^2+A^8+2)\). The inverse bound for \(G\) is global, so invariance under \(G\) or orthogonality of blocks is unnecessary. The rank bound intersects \(\ker M_Q\) with \(E_w\) in a nonzero vector if the proposed dimension inequality fails. The two norm estimates contradict one another. The assignments are disjoint and nonempty, and the second arithmetic gap now puts every coordinate on the unit circle.
* Commuting nilpotents on a block of dimension \(d_w\) have a common flag, killing every mixed product of length \(d_w\). The negative binomial expansions terminate. Thus the candidate acts by jets of the stated total orders. Each enlarged chart is still strictly smaller than \(B_k r/f\), giving the predicted local budget by disjoint assignment. The weighted low polynomial of the difference equals \(z\) exactly. No spectral calculation is required by the algorithm.
* The choice \(q=2P^3\) dominates the bit length and the logarithm of every amplification factor through \(4H\), giving an absolute error of \(2^{-P^3}\) or smaller. On a switch to the rational output at larger noise the change through \(2H\) is bounded by \((4H+1)^k2^{-P^2}\), absorbed since \(\|z\|_p\ge\delta\). At tiny noise a rejection implies a lower bound on \(\|z\|_p\) by one differing coefficient measured at \(4H\). This suffices for every \(p\) and rules out rejection at zero noise. The stated image bound through \(2H\) then yields the normalized RMS assertion by Parseval and the gain lower bound \(2^{-k}\) on the smaller box. Since \(A=C(k)+B+4kH+(f+1)^k\), even \(2P^3=2A^{360}\) is polynomial at fixed dimension.

## Lower bounds and related work

The two signs of the \(s\)-th difference have exactly \(r\) sites each for \(h\ge8r\). The first-coordinate span is \(s/h\), and the copy spacing exceeds \(B_k r/f+s/h\). Moreover \(2d+s/h<1/2\), excluding a shorter wrap-around distance. The copy multiplier has zeros at both band edges, so extension by zero preserves the required second-difference bound. The first two derivatives of the signed difference factor in the scaled frequency variable cost \(C_k^r(f/h)^s\) by the product rule. With no copies, the crude low coefficient sum suffices because \(f=O_k(r)\). The triangular observation is obtained from the flat one by contraction.

In the copy case the interval swept by \(jd\) has length \(hd/8\ge(K+1/2)/8>3\). It contains a constant proportion of that length in whole periods. On a favorable interval of length \(1/6\), a grid of step \(d<1/8\) contains at least \(\lfloor 1/(6d)\rfloor\ge1/(12d)\) points. This gives a fixed proportion of the high box with the required lower bound. The \(L^2\) lower estimate and \(L^{p'}\) upper estimate yield the claimed \(L^p\) lower estimate by Hölder, including endpoints. For \(h<8r\) the single-site test works since \(h/f<8\), and polynomial factors in \(r\) are absorbed in the constants to power \(r\). A common rational perturbation of the midpoint can be arbitrarily small in all observed norms by bounding the coefficient sum. The two indistinguishable nonnegative truths therefore give the claimed powers for arbitrary predictors.

I checked the numbered comparisons against the cited preprints. Morgenshtern §9 poses the complex-valued algorithm question. Diab and Batenkov Theorem 7 concerns a grid and an asymptotic separated-cluster model. Poon and Peyré Theorems 3 and 5, Kurmanbek and Robeva Theorems 2.2 and 3.7, and Jin, Liu and Song Theorems 1.1 and 1.2 concern the recovery settings described in the manuscript. Zhang's Theorem 1.1 is a continuous extrapolation inequality in the total number of Fourier terms with the growth exponent sharp up to constants. Mourrain Theorem 4.2 gives flat extension and polynomial-exponential decomposition. Wu et al. Theorem 2 assumes incoherence. Both pinned companion PDF paths exist at the given revisions. These comparisons look appropriately limited. I have not established historical priority.

## Executable checks

Both `python3 -B flat.py` and `python3 -OB flat.py` reproduced `flat.txt` exactly. I also ran the code below, from the companion program directory, with Python 3.12.14. The mixed derivative at \((1,1)\) together with a separate ordinary atom at \((-1,i)\) gave rank five and all 625 extrapolated or supplied values correct for each gain choice. This checks the rational branch as algebra. The numerical example does not run the moderate LP or test the asymptotic noise threshold.

```python
from flat import Flat, G, indices, gain
f, H, k = 5, 12, 2
def x(j, l):
    return j*l + 3*(-1)**(j%2)*G(0,1)**l
for tent in (False, True):
    data = {a: x(*a)*(gain(a,f) if tent else 1) for a in indices(k,f)}
    model = Flat(data,k,f,triangular=tent)
    high = model.box(H)
    assert model.rank == 5
    assert all(high[a] == x(*a) for a in indices(k,H))
    print("triangular",tent,"rank",model.rank,"checked",len(high))
```

## Reviewed file hashes

```text
11c06922912bdb52afa78d20a590bb20272c6449fb479b58d3945ee23be8b6e7  charts.tex
9072d944c8fa0c9f73bf1154fb5a833260482ed6a81c5a39a7c2b74a28ce5471  finish.tex
cb43f6832c5114d09b6bef8e4928fd8799794690153c58c11eb3982409553ab0  flat.tex
06ce224453b044e18cc41bc2198a8c439310a117ad8a70b079f1b26c867c952a  local.tex
7fca8d6921582f65aaeba63d575d4f6f24d716fa5a5f094224a3ae28f117a5b9  moderate.tex
7ad8ab4dcca350d212a5ab6d2f3a8daa87df3deff96c61507c273f6f7c6dfa15  paper.tex
1149662655c929299a09ca8c7e272a82bb51813541cc45d7d1526b252f92fb43  prior.tex
f0560ea8782b1934581d47425b6e60e6d76116ddf16cbb41bce8489316c31306  references.tex
71b440c7ae16d0850edf0bde30d520490d715eacbc54031525fb9a3702ae63d5  small.tex
9b244daa8dd92622e0fd2ce15db4641c09cb26df054abf9687fe46aa9412cec5  spectrum.tex
9ad9149b97bf8181754b67a75700a68339ca2e4fbcebd3e43e0eb84de1151d78  flat.py
5bb7798f0d33c61ce8cdaca03337e07aea674ed83a363b0e6c8611b3123b03b1  flat.txt
```
