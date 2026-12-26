# Independent check of the exact derivative constant

26 December 2026. The files scratch/prob/exacttype.tex and Multiplier/exacttype.tex were identical at review time, with SHA-256 a1d6a499f013cffed05b7bd4c502e50cec188d3a79544e9ff2515f5428a168ab.

I found no substantive gap. I obtained the coefficient transfer estimate independently before seeing the completed second half. The dyadic ranges, subintervals of \(n/k\), and limit in the Cauchy radius work for every fixed compact interval of positive length in \((0,\infty)\). Neither a singleton interval nor one shrinking with \(k\) is established by this argument. The theorem does not assert either. The formula is a limsup and need not give the coefficient growth at every individual order.

## 1. The two nested phase domains

At phase \(\theta_*\), the limiting energy \(g\) has finite positive Taylor radius \(R\) by the preceding radius theorem. Given a strictly smaller \(\rho\), the complex trajectories on the closed disk of radius \(\rho\) enter strict escape uniformly. Thus the actual normalized energies \(g_n\) have holomorphic extensions and a common bound there for all sufficiently large \(n\). This also follows directly by the restart argument below. A lower bound on the physical Taylor radius alone would not give the bound on the norm.

The choice \(D_2>D_1>|\theta_*|+R+1\) is made before any \(\rho\), and the negative offset \(J\) works on a slight enlargement of \(|\theta|\le D_2\). The states \(S_n=(s_{n-J},u_{n-J})\) exist uniformly and converge throughout it by the incoming, middle and outgoing norm estimates of radius.tex. This construction requires no holomorphy of the terminal energy on the enlarged phase disk. The choice of offset is essential.

Near phase zero the holomorphic interpolation \(G_r(v,\theta)\) in interpolation.tex reconstructs a terminal state on the level of energy \(G_r\) at
\(x=x_0^+(G_r)-\xi(z,G_r)/r^2\). The minus sign and the scaling agree with the matching displacement. At a real sample \(v=r/n\), both \(G_r-g_n\) and the error in the scaled displacement at the true energy are exponentially small. Replacing that energy by \(G_r\) uses bounded derivatives of the implicit solution on smaller fixed disks. The energy graph is holomorphic near the relevant real terminal point. Backward iteration \(J\) times is regular there since each divisor is strictly positive on the real trajectory and \(J\) is now fixed. A fixed decrease of the phase and \(v\) radii suffices. The state at \(v=0\) tends to the true outgoing state at \(-J\) by \(G_r(0,\theta)\to g(\theta)\) and boundedness of \(\xi\).

The local real sampling estimate covers \([b,8b]\) by the three ranges with left endpoints \(b,2b,4b\). For each fixed small \(b>0\) the exponential rates can be replaced by their positive minimum. To extend to a fixed complex phase disk, choose an inner phase interval first, strictly inside the real sampling range and much smaller than the joint holomorphy radius of the two states. Interpolate the bounded difference at \(\lfloor c_b r\rfloor\) equally spaced real phases in this interval. The Lagrange norm costs \(K^{\lfloor c_b r\rfloor}\) and the analytic remainder decays geometrically in the number of nodes. Choosing \(c_b>0\) small relative to the sampling exponent suffices. The resulting disk radius \(D_0\) can therefore be independent of \(b\), even though the exponent \(c(b)\) need not be.

## 2. Larger phases and the dyadic comparison

For \(v_i=r/n_i\in[b,2b]\), the mesh before thinning is \(O(b^2/r)\). Selecting \(q_r=\lfloor\epsilon r\rfloor\) nodes with the stated separation is possible for small \(\epsilon\). At \(|v|\le256b\) each numerator factor in the Lagrange formula has modulus at most \(258b\). The denominator product at node \(i\) is bounded below by
\[
 (b/(3q_r))^{q_r-1}(i-1)!(q_r-i)! .
\]
Summing gives an upper bound \(K^{q_r}\) with an absolute \(K\), independent of \(b,\epsilon\). For the holomorphic auxiliary function on \(|v|\le V\), the contour factor is at most \(258b/(V-2b)\). For the comparison of the two auxiliary functions at arguments \(2v,v\) on \(|v|\le128b\), the available contour has radius \(V/2\) and the factor is at most \(130b/(V/2-2b)\). Both are bounded by \(K_2 b/V\) for a fixed \(K_2\) when \(b\) is small. At the latter nodes the arguments of the second block are \(2r/n_i\in[2b,4b]\), so the target states are exactly the same \(S_{n_i}\). The comparison does not require the two interpolating polynomials to use nested node sets.

Write \(w=\log(D_2/D_1)/\log(D_2/D_0)\in(0,1)\). The outer norm grows at most as \(\exp(K_1 q_r)\) with \(K_1\) independent of \(b,\epsilon\), using \(q_{2r}\le2q_r+1\). First choose \(L\) with \(w L>(1-w)K_1\). Then take \(b\) small enough that \(K_2 b/V\le e^{-L-1}\), followed by \(\epsilon\) sufficiently small that \(K^{q_r}e^{-c(b)r}=O(e^{-L q_r})\) and the node selection works. Three circles in \(\theta\) gives \(O(e^{-cr})\) on the \(D_1\) disk, simultaneously for each component of the dyadic comparison and the comparison at the sampled points. In particular \(c>0\) is chosen before \(\rho\).

The dyadic telescoping identity is exact since the summand at \(s\) is the value at \(2s v/r\) for block \(2s\) minus that at \(s v/r\) for block \(s\). The bound on \(|v|\le128b\) suffices for all these terms. At \(v=0\) it gives exponential convergence with the limit identified first on the small disk using the auxiliary approximation and then on the full disk by holomorphic uniqueness. For general \(v\), each fixed summand converges uniformly to its value at zero while the tails are uniformly summable, so the same constant-in-\(v\) limit follows. Only uniform convergence is needed away from the special samples.

## 3. Applying the energy and taking growing-order coefficients

Starting at index \(-J\) the energy of an outgoing state is \(m^{-J}g(\theta)\). For the physical state at \(n-J\) it is \(m^{n-J}F(p_n^\theta)\). Hence multiplication by \(m^J\) is correct in both cases. The compact set of limiting states at \(|\theta-\theta_*|\le\rho\) has a common finite continuation past a strict escape threshold. No intermediate hit of a singularity is possible there. These strict conditions persist in one open neighborhood of the compact set, where the same limiting energy of the iterates defines a single holomorphic function. After shrinking this neighborhood the gradient is bounded, and close states can be compared on straight segments by a fixed positive distance margin. Uniform convergence to the limiting state permits composition on \(|v|\le128b\) for all sufficiently large dyadic \(r\), even if this threshold depends on \(\rho\). The resulting sample and zero errors are \(C_\rho e^{-cr}\), with \(c\) independent of \(\rho\).

Suppose a fixed coefficient gap of size \(e^{-d_0 k}\) in the statement of line 186. For an interior \(\lambda\) and fixed \(\gamma\) as in the proof, choose a dyadic \(r\in[3b\lambda k/2,3b\lambda k)\). Every such half-open factor-two interval contains a dyadic integer for large \(k\). For \(\lambda(1-\gamma)k\le n\le\lambda(1+\gamma)k\),
\[
 \frac{3b}{2(1+\gamma)}\le\frac rn<\frac{3b}{1-\gamma},
\]
so the nodes are strictly in \([b,4b]\) because \(\gamma<1/4\). The continuous range of \(r/n\) has length at least \(3b\gamma/(1-\gamma^2)\). Integer rounding costs \(O_{\lambda,\gamma}(b/k)\) at the endpoints. The successive gaps are \(r/(n(n+1))=O_{\lambda,\gamma}(b/k)\). Consequently \(q=\lfloor\eta k\rfloor\) nodes of separation at least \(c_{\lambda,\gamma}b/q\) can be chosen for all large \(k\) whenever \(\eta>0\) is sufficiently small. The separation constant is independent of \(\eta\) and \(\rho\), by using equally spaced targets inside the central half of this range.

Cauchy in phase for the normalized coefficient \(\rho^k[h^k]\) costs no exponential factor when the whole comparison uses radius \(\rho\). At each selected node the bound is
\[
 (\rho/R)^k e^{-d_0 k}+C_\rho e^{-cr}
 \le (1+C_\rho)e^{-d_1 k},\qquad d_1=\min(d_0,3cb\lambda/2).
\]
For extrapolation in \(v\), use radius \(128b\) and parameter \(2b\) in the interpolation estimate. Its remainder factor is \(8(2b)/(128b)=1/8\). Let \(K_I^q\) be the Lagrange weight bound. Choose \(\eta\) small enough for the selection above and \(\eta\log K_I<d_1/2\). The approximation at zero then gives
\[
 \rho^k |[h^k]g(\theta_*+h)|
 \le C'_\rho\left(e^{-d_1k/2}+8^{-\lfloor\eta k\rfloor}+e^{-3cb\lambda k/2}\right).
\]
Thus a single strictly positive exponential saving survives independently of \(\rho\). First take the limsup of \(k\)-th roots at fixed \(\rho\), then send \(\rho\) to \(R\). Cauchy–Hadamard for the limiting germ precludes this strict gap. The absence of uniformity of \(C'_\rho\) or of the starting indices causes no issue in this order of limits.

## 4. Sharp constants and the global supremum

Exactly,
\[
 [h^k]g_n(\theta_*+h)=m^n\frac{F^{(k)}(p_n^{\theta_*})}{k!}
                   (-2C^2/n^3)^k.
\]
Solving and dividing by \((k!)^4\) gives the \(k\)-th root factor \(m^{-n/k} n^3/(2C^2(k!)^{3/k})\). Stirling gives the displayed \(\exp(3)/(2C^2)\) times \((n/k)^3m^{-n/k}\), with relative error independent of \(n\). For the lower bound one may take any positive-length closed subinterval of \(I\) on which this weight is uniformly within any prescribed tolerance of its maximum. This works also at either endpoint. The coefficient argument applies on each such fixed subinterval before the tolerance is sent to zero. It does not require maximizing coefficient and weight at the very same integer.

For a physical input near criticality, \(n=\lfloor B\rfloor\) gives the exact affine phase
\(\theta=(n/2)(1-n^2/B^2)\in[0,1)\). At any fixed \(\rho<R_*\), choose \(\rho'\) strictly between them. Finitely many real centers in \([0,1]\) with disks of radius \(\rho'\) suffice to cover all phase disks of radius \(\rho\), in the sense that each smaller disk is contained in one of the larger disks. This gives uniform Cauchy bounds for all sufficiently large \(n\) and all real phases in \([0,1]\). The residual part of a sufficiently small fixed physical neighborhood is compactly separated from \(p_c\) for this \(\rho\). The physical holomorphy estimate in derivatives.tex gives a uniform \(A_\rho^{k+1}k!\) bound there, negligible after dividing by \((k!)^4\) and taking \(k\)-th roots. Equivalently, strict real escape for any supercritical point and compactness give the needed bound under the present hypotheses.

The weight \(\lambda^3m^{-\lambda}\) peaks at \(3/\log m\), with value \(27e^{-3}/(\log m)^3\). Multiplication by \(\exp(3)/(2C^2 R_*)\) gives exactly \(27/(2C^2 R_*(\log m)^3)\). A phase attaining \(R_*\) exists by continuity and periodicity, and the corresponding sampled physical inputs all eventually lie in the stated interval for every fixed \(\delta>0\). This checks both sides of the claimed constant.

## Build

I built the standalone manuscript twice with pdfLaTeX from an isolated output directory using the repository copy of exacttype.tex. The second run gave 46 pages with no unresolved references, multiply defined labels or overfull boxes. One bibliography paragraph was underfull. This is a build check and the proof review above is mathematical, without formal verification.
