# Adversarial review of the linear program for complex super-resolution

26 December 2026

## Scope and verdict

I reviewed the versions of paper.tex (153 lines), program.tex (160), proof.tex (115), operators.tex (289), precision.tex (203) and consequences.tex (146) in the Algorithms directory. I checked the finite-grid theorem, its normalized Fourier corollary, the extension from a support partition to arc counts, the bit model, the lower examples and the transfer to a Fourier interval. I had previously investigated the underlying interpolation method and a different formulation of weighted residual minimization. This review is part of the research collaboration. It is neither external peer review nor a formal proof certificate.

**I found no substantive mathematical gap in the reviewed versions.** The tests below include exact arithmetic checks of the alias and color-lift formulas and one nontrivial complex interpolation witness. They do not numerically solve the large linear program. The general conclusions rest on the arguments in the draft.

Two small wording changes would help readers.

* State explicitly that the grid size and both frequency cutoffs are positive integers, and that \(1/p'=0\) when \(p=1\).
* Replace “In particular one may assume a partition” by the forward implication “A partition into \(r\) sets of within-set spacing at least \(\kappa/T\) suffices for this arc condition.” The converse can fail on a circle. For instance take \(r=2,\ T=50,\ \kappa=19.5,\ N=500\), and five equally spaced sites. Every arc of length \(0.39\) contains at most two of the sites. Neighboring sites at distance \(0.2\) would have to alternate colors around an odd cycle. This example meets the theorem's cutoff hypothesis, and the lift in the proof handles it correctly.

## The program and its witness

1. The inequalities on the bandwidths hold with both floors and at the lower threshold. In particular
\[
       M\le(1-2\rho)T/2,\qquad
       d+m=2rM+b\le(1-2\rho)f+\rho T\le(1-\rho)f .
\]
At \(r=1\) one may have \(2m=f\). The proof uses degree d for the annihilating factor and m for the interpolant. This is essential to the reserved margin for the triangular observation. The triangular inverse under the cutoff has \(O_\kappa(f)\) absolute coefficient sum and \(O_\kappa(1/f)\) absolute second-difference sum. The corner at zero and the two taper endpoints cost only \(O_\kappa(1/f)\) each. Two summations by parts imply a uniformly bounded discrete convolution norm for every p. No norm depending on the number of frequencies is hidden here.
2. Every pairing in the program is bilinear. For each Fourier monomial P and grid-coordinate h the product \(P I(h)\) depends linearly on U and the data Y are fixed. The range constraint uses the grid restriction of degree-m polynomials, unambiguous because \(N>2f\). Absolute values of the real and imaginary parts can be linearized with separate auxiliaries. The row-maximum duality gives the stated weights. Namely the dual of \(\max_{t,l}|u_{t,l}|/w_x(t)\) is \(\sum_{t,l}w_x(t)|c_{t,l}|\). The complex Hahn–Banach extension produces exactly this row bound. The conversion to the real-imaginary sum costs at most \(\sqrt2\), within the reserved factor \(2^r\).
3. The witness \(v=-Z,\ W=-\operatorname{diag}(Z)U\) cancels the noise term in the lifted bilinear equations for every h. This uses \(I_0h=h\) only at true sites and the degree sum above. The separate constraint on the low moments is needed since the remaining homogeneous equations alone allow a zero output and zero objective. Each coefficient in the objective before summing blocks is strictly positive. Thus a bounded sublevel bounds every \(\tau_x\) and hence the rows of W and v. Taking \(P=1\) and the coordinate tests bounds every output coordinate, giving attainment. Each block has independent variables, so a minimizer of the sum is a minimizer in each block. The same property remains true after adding nonnegativity, real-valuedness or the separate rational relaxations.
4. For an arbitrary computed feasible block, write \(g=B+P h\) using the true support. Then
\[
      (\nu^{(a)}-\mu)(g)=(Z+v)(B)+Z(P I h)+R(h)(P).
\]
In particular the computed I is never assumed to interpolate the unknown sites. The zero of P on the support kills the measured-band pairing with the noiseless data even if \(I h\) is completely different from the witness interpolant. By \(w_a(x)\le w_x(t)w_a(t)\), the matrix bounds transfer to the pointwise estimates on the outputs of I and R, with the stated factor \(\tau_x\) for R. The rate \(u^{2r-1}\) follows by pairing these with the local residual and noise, using \(|P|\le1\). This argument applies separately to each possible true signal with the given data.

## The analytic estimates in operators.tex

* **Frame and zeros.** The off-diagonal cotangent bound is strict. Indeed \((2J+2)\kappa/T>(1-4\rho)\kappa=(\kappa+1)/2\), so each row's cotangent intervals are disjoint. The normalized row bound is at most \(1/\kappa\). The diagonal \(\cot(\alpha/2)\) divided by \(2M+1\) is bounded below by an absolute positive constant. For example, \(2J+2\ge T/2\), \(2M+1\le2T\) give a lower bound \(1/(4\pi)\). Thus the actual lower frame constant is at least \(2\rho/\pi\), far larger than \(K^{-2}\). The upper estimate follows from the disjoint \(1/T\)-arcs and Parseval. An empty or singleton color causes no exceptional denominator.
* **Shift comparison.** The restricted coordinate comparison is valid since \(J+b=M\). If the residual has norm at most \(1/2\), the projection has squared norm at least \(3/4\), so the weaker stated bound \(\sum|c_x|^2\ge1/(4K^2)\) holds. With \(b\ge2\), summing the first \(\lfloor b/2\rfloor\ge b/3\) squared sine bounds gives at least \(16b^2v^2/81\) in the case \(bv\le1\). Otherwise the average is at least one by the geometric sum. Even the weaker \(10^{-2}\) bound in the manuscript yields \(\|V\|\ge (\rho/(80K^2))\min(1,T\operatorname{dist})\), sufficient for \(K^{-5}\).
* **Scalar factor and complex strip.** The nonnegative polynomial has degree at most \(2M\), so the spectral factor shifted by \(-M\) indeed has degree at most M. The real lower bound forces a nonzero derivative at each real zero. The derivative bounds \(10^4T^j\) for \(j=1,2\) on the \(1/T\) strip follow from \(M\le T/2\), Bernstein and exponential growth. In a disk of radius \(K^{-7}/T\) around a zero the linear coefficient is at least \(K^{-5}T\), with relative quadratic error at most \(5000K^{-2}\). Elsewhere the real projection lies at distance at least \(K^{-7}/(2T)\). The error in moving vertically is at most \(10^4K^{-20}\), smaller than half the real lower bound there. The complex distance differs from the projected distance by at most \(K^{-20}/T\). These comparisons imply the claimed \(K^{-8}\) lower estimate, including absence of other strip zeros.
* **Localized value interpolation.** The left inverse has norm at most K. The fourth power of the normalized Dirichlet factor costs at most \(4\lfloor b/4\rfloor\le b\) degrees, leaving two summable decay powers after the weight comparison. For \(b=2,3\) the factor is constant and \(T<4/\rho\), so the loose majorant still applies. The weighted bound near a real point follows by multiplying the polynomial by a localized Dirichlet fourth power with degree increase at most \(4T\). Each normalized summand changes by at most \(e^{2\pi/100}-1\) on the disk of radius \(1/(100T)\). Its normalized average therefore has modulus at least \(2-e^{2\pi/100}\), whose fourth power exceeds \(1/2\). Growth of the extra degree on this disk is uniformly bounded. This verifies both choices of weight and the derivative bound.
* **Consecutive differences.** Insertion of a missing point v gives exactly the two convex coefficients in the draft. In the barycentric formula the artificial point's coefficient cancels, and each original point's coefficient is restored. Iterating strictly decreases the grid span. The comparison from the first node of the original list to that of each resulting list costs at most \((1+\eta)^2<2\). The order-l consecutive divided difference is \(N^l\Delta^l/l!\), including a list crossing the cut of the circle. If the short-span seminorm only sees order-zero lists because of coarse spacing, the recursion for longer spans still applies. In that recursion the two shorter lists cost at most \((1+(1+3\eta)^2)\gamma/\eta\le3\gamma/\eta<1\). This precludes multiplication of constants with the order.
* **Division on a punctured grid.** The near site x is a unique closest lifted site throughout the indicated neighborhood since the layer separation is \(>\!1/T\). Inserting x raises the difference order by one and increases the span to at most \(3\eta/T\). The barycentric identity holds on lists in any order. Sorting the inserted site into the list costs at most two in the weight. The multiplier reciprocal bounds are valid on the entire Cauchy disks because \(\eta\ll\lambda\). The resulting geometric product-rule sum costs at most
\[
     (2/\gamma)(2K^8/\eta)(1-2\gamma/\eta)^{-1}<K^{90}.
\]
The far case has no factor \(2/\gamma\). Combining this with the interpolation and polynomial differentiation bounds at each stage costs at most \(K^{90}(1+K^{14})<K^{106}\). The final sum and the factor two for consecutive rows fit inside \((C_*/2)^r\). Only the true support is partitioned. The sequence of interpolation maps is fixed by that support and does not depend on the weighting point x used to bound a row.
* **Division of a high test.** The first strip growth costs \(K^2 e^{2\pi\lambda r}\). The numerator has a zero at each real site and there are no other zeros of the denominator in the strip. The reciprocal bound on the strip edges costs only \(K^8u/\lambda\). To use the maximum principle with the weight, the holomorphic function \(\Phi_a(z)\) has modulus comparable to \(1+T^2\sin^2(\pi(\Re z-a))\), because the change after scaling the sine by T is \(O(\lambda)\) and the resulting change of the squared expression is \(O(\lambda(1+T|\sin|))\). The comparison with \(w_a\) is uniform. A periodic holomorphic function on this bounded-height strip takes its maximum on the horizontal edges by the maximum principle on the annulus. No artificial vertical boundary contributes. Thus the r-th quotient costs \(C_\kappa^r u^r\), and the sum of interpolants costs \(C_\kappa^r u^{r-1}\) because its final term uses only \(r-1\) divisions. Taking derivatives through order \(r-1\) at radius \(\lambda/(2uT)\) and applying the simplex bound costs at most another \(C_\kappa^r u^{r-1}\). The consecutive differences have span \(<1/(2T)\), so the weight varies by at most \(9/4\). This verifies both exponents with the same D as in the program.

## Simultaneous spatial powers and the lift

For arbitrary phases on one output cell, the absolute value of the kernel test is at most the entire translated average of \(K_H\). The only aliases into the constant term occur at \(H=N\), when this average is \(1+2\cos(2\pi Nt)/(N+1)\). Outside \(3/T\) of the cell center, any cell point is at comparable distance from the test argument. The far bound for the full cell after weighting is \(O(T/H)\), and for a single summand it is \(O(T^2/(NH))\le O(H/N)\). The near bounds are \(O(1)\) and \(O(H/N)\) respectively. These are the two different gains required before interpolation.

The squared Fejér partition sums identically to one by absence of nonconstant multiples of N among its modes. Its decay is \(C(T/N)(1+Td(t,a))^{-4}\), writing \(d(t,a)\) for circular distance. One pair of powers controls the weight centered at the block and the other pair converts the output cell center to that block. Thus the test of the merged output in a block has weighted norm at most \(C(T/N)/w_{a_i}(a)\), with the extra \(H/N\) for a single summand. Its degree can exceed N but the analytic interpolation lemma is used on the continuous polynomial before restriction. The degree is at most \(2H\), so the power \((2H/f)^{2r-1}\) differs by at most \(4^r\) from the claimed form.

The weighted convolution bound follows by splitting the intermediate block index according to which of the two distances is at least half the endpoint distance. Each remaining reciprocal sums to \(O(N/T)\). The cell centers are spaced by \(1/\lfloor T\rfloor\), giving a summable matrix majorant \(C(1+|j|_{\rm cyc})^{-2}\). Weighted Hölder gives \((N/T)^{1/p'}\) on the input, including \(p=1,\infty\). The two output norms give the factor \((H/N)^{1/p'}\) on each cell by \(\|u\|_p\le\|u\|_1^{1/p}\|u\|_\infty^{1/p'}\). Multiplication yields
\[
        (H/f)^{2r-1}(H/T)^{1/p'}
          =r^{1/p'}(H/f)^{2r-1+1/p'} .
\]
The first factor \(r^{1/p'}\) is bounded by \(2^r\). There is no p-dependent optimization. The identity at \(K_{N-1}\) gives the direct estimate.

For the lift, if the original support has q points, the cyclic ordered list in the lifted grid has \(rq\) points. Across r consecutive steps the distance is at least \(\kappa/(rT)\), since otherwise projection of those \(r+1\) points would lie in a half-open arc shorter than \(\kappa/T<1\) and projection there is injective. If \(q=1\), every color is a singleton. The cyclic coloring is compatible at the cut. With lifted cutoff \(rf\), the new separation parameter is exactly \(\kappa/(rT)\). The preprocessed projection identity is preserved because nonmultiples of r vanish and multiples divide their frequency index by r. The change in noise norm is \(r^{1/p-1}\) and summing back over fibers costs \(r^{1-1/p}\), which cancel.

Specifically, the sampled Fejér gain is
\[
       W_{N,H}(k)=\sum_{l\in\mathbb Z}(1-|k+lN|/(H+1))_+ .
\]
For \(H<N\), \(W_{rN,r(H+1)-1}(rk)=W_{N,H}(k)\) term by term. This is why the shift by \(r-1\) in the high cutoff is correct. The lifted ratio is at most \(2H/f\). For \(H=N\) the lift uses direct loss and the original high operator has norm at most \(1+2/(N+1)\). In the Fourier RMS corollary the \(N^{-1/2}\) of Parseval cancels the extra square root of the grid ratio. At cutoff \(2H\) the gain through H is at least \(1/2\), and when \(2H=N\) the coincident Nyquist frequencies cost only the stated \(\sqrt 2\).

## Bit complexity and exact-data branch

The Hankel test on the original grid is a valid pretest. For a support of size d, the \(k\)-th matrix with \(k\le d\) has a Vandermonde factor on each side and a diagonal of nonzero shifted amplitudes. The left factor has at least \(d+1\) rows. For \(k<d\) the right factor has full column rank and at \(k=d\) its kernel is exactly the degree-d annihilator. For \(d=0\) the first kernel is a nonzero constant. Dividing the triangular gains is legal at every observed mode. An admissible support has size at most f by integrating the count bound, or at most r under the singleton convention. Two representations have at most \(2f\) sites in their union, and their weights are determined by consecutive measured modes. If the exact branch returns a different truth allowed by the observation, its witness has zero residual in each block. The same deterministic proof compares it to the actual noisy truth. Thus the pretest does not require knowing whether the noise truly vanished.

For the residual floor each cleared entry lies in the ring of cyclotomic integers. Taking the common denominator as displayed in precision.tex gives an upper conjugate bound by \(2^{10U_0}\), also for arbitrary rational power-basis coefficients by the sum of their absolute values. The nonzero cleared determinant has absolute norm at least one. With at most \(4N\) conjugates, the stated bound \(2^{-60U_0^3}\) before expansion is conservative. Expansion in the residual column costs at most a factorial since the signal columns have entries of modulus at most one. The positivity argument by nearest-point projection onto the cone is needed when the data lie in the unrestricted span but would require a negative coefficient. The strictly positive active coefficients allow both signs of an infinitesimal variation, yielding orthogonality to their span. Nonzero residual then puts the data outside that smaller span. The determinant argument applies to this subset and the norm comparison costs at most \(\sqrt N\).

The witness choice based on the smaller of the two weighted noise bounds is only used for existence inside a finite box. It involves no unknown input to the solver. When the zero-signal witness is used, its cost remains bounded by the original local noise cost up to the absolute real-imaginary comparison factor. When the true witness is used, \(\|Z\|_1\le(1+T)^2 F_a(|Y|)\le(1+T)^2\|Y\|_1\). The output bound from \(P=1\) in the lift uses the induced norm of D and the row budgets, valid without amplitude assumptions. These observations verify the box argument. With rational \(\kappa\), all D and weight entries are rational, and \(C_*\) and the binary descriptions of \(\gamma\) can be fixed once. The number of real coefficients and variables in the programs is polynomial, including after lifting.

The rounded range identity is especially important. The estimate on \((1-Q_m)UD\) is entrywise, giving error \(3N\epsilon\|h\|_\infty\) after application to h. Correct the test inside the **full known Y pairing** first, at cost at most \(3N\epsilon\|h\|_\infty\|Y\|_1\). Only then split the exact product into the noiseless and noise terms. This avoids multiplying an uncontrolled mass by a rounding error. The projected interpolant keeps the weighted pointwise estimate by the order-zero row and \(3N\epsilon(1+T)^2\le1\). The other equation errors are bounded by expanding on the original Fourier and coordinate bases, requiring at most \(O(N^2)\) terms with modulus bounded by the displayed \(L_0\). The chosen tolerance dominates these factors, all block and cell sums, and the lift. The rational approximation is additive in the output error and absorbed by the determinant floor. This verifies the bit model under ordinary polynomial-time rational linear programming, without assuming an exact real LP oracle or a uniform lower bound on the singular values.

## Sharpness and line transfer

The repeated differences in consequences.tex are separated between copies by more than \(\kappa r/f\) since the block span is less than \(4r/H\). Each signed part has exactly r layers per nonzero copy. If the spacing parameter is at least one the construction is necessarily in the single-copy case. The coefficient \(b_0\le0\) in the triple copy ensures nonnegative copy weights, and the Fourier multiplier vanishes at both low endpoints. In the rescaled frequency variable, derivatives through order two of the difference factor are bounded by \(C^r (f/H)^s\), including \(s=1\). The factor \(Df=O_\kappa(r)\) and the product-rule costs fit the same exponential base. The endpoint zeros ensure that zero extension contributes only first-derivative-size terms to the sum of second differences. This removes the possible logarithm in the flat \(\ell^1\) low error. The triangular low estimate follows by contraction.

For the high count, \(D<1/8\) and \(DH\ge k+1/4\ge22+1/4\) in the repeated case. The sampled angular interval therefore contains a positive absolute proportion of \(DH\) complete unit intervals. In any such interval the first and last sixth are each longer than one mesh step D. The count of points in these ranges is bounded below by a constant times \(1/D\). At each counted frequency \(|\widehat\tau(j)|=2|\cos(2\pi jD)-b_0|\ge1\). In the single-copy case all frequencies in the indicated interval work. The phases of the signed differences cannot cancel at these modes because \(1/8\le jh\le1/2\). The Fejér aliases have the same sign in the multiplier and every counted frequency is below the Nyquist limit. This gives \(\|A_H\sigma\|_2^2\ge c^r H/N\). The upper bounds on the first and supremum norms then yield the stated lower bound uniformly in p. Explicitly, for \(1\le p\le2\) use \(\|u\|_2^2\le\|u\|_\infty^{2-p}\|u\|_p^p\), and for \(2<p\le\infty\) interpolate between 1 and p to control 2. The midpoint argument applies to every estimator, even if allowed to choose its own output space after smoothing. The same frequency count proves the RMS lower bound.

For the finite-line reduction the half-step offset in the floor defining f keeps every integration bin inside the observation interval. Averaging the exponentials gives exactly the sinc factors shown in the draft, bounded below uniformly on \(|n|\le N/4\). The wrapped boundary is harmless by the support restriction and \(\kappa_1r/f<1/4\). Jensen's inequality for the subinterval averages supplies the factor \(\sqrt{2NF\Delta/(2f+1)}\). The estimate on pairs passes to \(\ell^2\) limits by Parseval, since restriction to the low interval is a bounded map on full-period \(L^2\). The support class is weakly closed by the finite-witness description of count violations. The estimate against zero bounds any residual-minimizing sequence, so weak lower semicontinuity gives a minimizer. Finite computation is asserted only with a finite known range and supplied averages.

## Independent shortcuts and cross-checks

### A common proof of the last two interpolation estimates

One may obtain the high-test division estimates directly from the divided-difference argument already needed for arbitrary grid inputs. This gives an independent check on the strip argument and avoids the weighted maximum principle there.

Allow the set E in the short-list seminorm to be the full circle, using a supremum over finite lists of distinct lifted points. The estimates for lists of span at most \(\eta/T\) are unchanged. In fact the same seminorm bounds any list of span at most \(1/(2T)\). For a longer-than-\(\eta/T\) span, one divided-difference recursion costs at most \((1+(3/2)^2)\gamma/\eta<1\), by the weight ratio on this arc and the two lower-order sublists. Induction on the order proves the claim. The proof of division on a punctured set uses only finite lists, so applies to these continuous sets. For a smooth numerator vanishing on its designated sites the quotient extends smoothly, since the zeros of the factor are simple. Any distinct list involving deleted sites is a limit of distinct lists avoiding them. One may therefore bound the quotient on the full circle after every division. Lists at the limiting span can first be approached by slightly shorter lists.

For \(g\in\mathcal P_H\) of weighted sup norm one take Cauchy disks of radius \(1/(100uT)\), \(u=H/f\). The weighted local complex bound in operators.tex gives
\[
   \sup_x w(x)|g^{(l)}(x)|/l!
      \le K^2\exp(2\pi r/100)(100uT)^l .
\]
The simplex formula thus yields \(D_j(g;\mathbb T,w)\le C_\kappa^r u^j\) for \(j\le2r-1\). Starting at \(j=r-1\), the first \(r-1\) divisions and last interpolation give the B estimate \(C_\kappa^r u^{r-1}\). Starting at \(j=2r-1\), the same maps plus the r-th division give \(D_{r-1}(h_r;\mathbb T,w)\le C_\kappa^r u^{2r-1}\). The enlarged-span observation above covers every row of the grid matrix D because \(r/N<1/(2T)\). This recovers exactly the required estimate for the last quotient. No off-real weighted comparison for that quotient is needed.

### Fewer optimization blocks

The proof works verbatim with only \(J_*=\lfloor T\rfloor\) equally spaced centers \(a_i=i/J_*\) on the circle, instead of all N grid centers. Use these same points as output-cell centers and replace N by \(J_*\) only in the normalization of \(\theta_a\). The weights stay rational on the grid. Since \(2\lfloor T/4\rfloor<J_*\), the translated kernels still form a partition. The relevant summation bound becomes
\[
       \frac T{J_*}\sum_{a\in G_{J_*}}
             \frac1{w_{a_i}(a)w_a(x)}
          \le C/w_{a_i}(x)
\]
by the same half-distance split. Here \(x\) remains a point of \(G_N\). Every row estimate in the program still uses \(x\in G_N\), and the weighted high-test estimate allows any center a. This changes the number of main-block variables and constraints for simultaneous p from order \(rN^3\) to \(rN^2\lfloor T\rfloor\) before any lift. It leaves the coefficients and objectives of each block otherwise unchanged.

### Independent algebraic reason for noiseless output uniqueness

Under a partition, each color has at most \(2J+1\) sites by the first frame bound, so the total count \(h_0\) is at most \(r(2J+1)\le2d\). For exact data and zero cost let
\[
          c(z)=\prod_{t\in S}(z-e(-t)),\qquad
          P(x)=e(dx)c(e(-x)).
\]
This belongs to \(\mathcal P_d\) and vanishes on the truth. Inserting each test \(h(x)=e(-kx)\) into the lifted identity yields
\[
             \sum_{j=0}^{h_0} c_j\widehat\nu(k+j-d)=0
                               \qquad(k\in\mathbb Z).
\]
The true Fourier sequence satisfies the same recurrence. Since \(c_{h_0}=1\), the low fit on \([-m,m]\) supplies enough consecutive values to determine the entire periodic sequence forward. The case \(h_0=0\) gives the zero sequence directly. This verifies the exact algebraic mechanism independently of the quantitative division bound.

### Reproducible exact arithmetic checks

The following short Python 3 program uses only integer and rational operations. The first loop checks alias-normalized pushforward at every frequency on the indicated grids. The second enumerates all nonempty supports on grid sizes 2 through 10 and tests all positive half-grid arc lengths below the circumference for \(1\le r\le4\). The third stresses the floors in the cutoff choices on both original and lifted dimensions. The last tests the lifted identities on one exact complex input. Its support is the shifted 16-comb in \(G_{128}\) with \(r=2,\ f=48,\ \kappa=3\), giving \(d=20,m=22\). The cardinal interpolator
\[
          I_0 h(t)=\frac1{16}\sum_{x\in S}h(x)
                                \sum_{k=0}^{15}e(k(t-x))
\]
has degree 15 and can use only the order-zero D rows. In the code the grid positions x are stored as integer indices. The shifted embedded frequencies for every test \(P(t)=e(-lt)\) have \(|l-k|\le35\), strictly inside the observed passband. Real and imaginary parts of the masses are integers. Equality is checked by reduction modulo \(X^{64}+1\) with \(X=e(1/128)\), so the signs and frequencies are tested exactly. Coordinate inputs off the support give zero on both sides. The script prints the four counts \(54550,\ 65733,\ 16160,\ 656\), respectively, in the reviewed run.

```python
from fractions import Fraction as F

# Unnormalized numerator of the sampled Fejer gain.
def gain(N,H,k):
    k %= N
    return sum(max(0,H+1-abs(k+l*N)) for l in (-1,0,1))

n_lift=n_color=n_band=0
for N in range(3,33):
    assert gain(N,N,0)==N+3
    for r in range(1,6):
        for H in range(1,N):
            for k in range(N):
                assert gain(r*N,r*(H+1)-1,r*k)==r*gain(N,H,k)
                n_lift+=1

for N in range(2,11):
    for bits in range(1,2**N):
        S=[i for i in range(N) if bits>>i & 1]
        for h in range(1,2*N):
            # Half-open arc length h/(2N).
            count=max(sum(2*((v-u)%N)<h for v in S) for u in S)
            for r in range(max(1,count),5):
                L=[x+j*N for j in range(r) for x in S]
                A=L+[x+r*N for x in L]
                assert all(2*(A[i+r]-A[i])>=h for i in range(len(L)))
                n_color+=1

for k in [F(101,100),F(187,100),F(2),F(3),F(100)]:
    rho=(1-1/k)/8
    for r in range(1,17):
        f0=-((-2*r)//rho)
        for f in range(f0,f0+101):
            for F0 in (f,r*f):
                T=F(F0,r)
                J=(1-4*rho)*T//2
                b=rho*T//1
                d=r*(J+b)
                m=d+b
                assert b>=2 and d+m<=(1-rho)*F0 and 2*m<=F0
                assert 2*d>=r*(2*J+1)
                n_band+=1

# Exact cyclotomic calculation with omega=exp(2*pi*i/128).
# A term a*omega^j is represented by a pair (a,j), then reduced
# modulo X^64+1. All amplitudes use integer real and imaginary parts.
def reduce128(terms):
    v=[0]*64
    for a,j in terms:
        v[j%64]+=a*(-1 if j%128>=64 else 1)
    return v
N,r,f,d,m=128,2,48,20,22
S=list(range(3,N,8))
A={x:[(i+1,0),(2-i,32)] for i,x in enumerate(S)}
n_lifted_tests=0
for x in S:
    for l in range(-d,d+1):
        lhs=reduce128((len(S)*a,j-l*x) for a,j in A[x])
        rhs=reduce128((a,j-k*x-(l-k)*u)
            for k in range(len(S)) for u in S for a,j in A[u])
        assert lhs==rhs
        n_lifted_tests+=1
print(n_lift,n_color,n_band,n_lifted_tests)
```
