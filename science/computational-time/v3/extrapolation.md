# A faster estimator from several chain lengths

**Research draft.** The statistic that distinguishes the Lorentz cone can be estimated at nearly the inverse square root of the sample size, with a loss of powers of its logarithm. This is an asymptotic guarantee. The elementary choices made in the proof require impractically large samples. The result concerns the scalar invariant. It does not supply this rate for reconstruction of a cone or make equality decidable from finite data.

## 1. Statement

Assume the single uniform cone window of chainrigidity.md. For now suppose the dimension $D\ge2$ is known. Let $P_k$ be the probability of a total order, $A_k$ the dimension-dependent factor in (5) of that note and
$$
L=\sqrt{\kappa_D J(C_s)},\qquad
Z_k=\frac{A_k^2 P_{2k}}{A_{2k} P_k^2}.
$$
The constant $\kappa_D$ here is the section factor in (3) of that note, unrelated to the height constant in other chapters. $Z_k$ differs from the Stirling-normalized statistic there by a known factor tending to one. The limiting number $L$ lies between two positive dimensional constants by the two ball bounds there.

**Theorem.** From one random order on $N$ samples one can estimate $L$ using only frequencies of total orders among subsets of sizes up to $O((\log N)^6)$. Uniformly over proper cones and windows in each fixed dimension, the estimator below satisfies
$$
\widehat L_N-L=O_{\mathbb P,D}\left(
(\log N)^{3D+4}/\sqrt N\right).
$$
In particular any fixed power rate slower than $N^{-1/2}$ is available. A consistent preliminary dimension estimate as in overlap.md permits the same rate in probability for each fixed dimension. All comparisons can be extracted from two-site depth tests. The number of required comparisons need not be small.

The proof replaces a low-order bias estimate by a polynomial approximation with exponentially small error on a shrinking interval. Its only analytic input beyond the two preceding notes is a uniform exponential moment, obtained directly from the tilted cone distribution.

## 2. A polynomial approximation

Let $Y$ denote the centered, standardized tilted variable in the proof of (4) of chainrigidity.md. Let $\chi$ be its characteristic function. Write $F_n$ for the density at zero of $n^{-1/2}\sum_{i=1}^n Y_i$ divided by $(2\pi)^{-D/2}$ for independent copies. Direct substitution in that note gives exactly
$$
P_k=A_k(\phi(s)/V(x))^k F_{k+1}/L,\qquad
Z_k=L F_{2k+1}/F_{k+1}^2. \tag{1}
$$
Uniformly in the cone and tilt, $\mathbb E e^{b\|Y\|}$ is bounded for small positive dimensional $b$. Indeed the section coordinates are bounded and the radial variable has a fixed gamma law. For any real unit vector $u$ the function $\log\chi(zu)$ has a single analytic branch vanishing at zero in a common small complex disk, and equals $-z^2/2+O_D(|z|^3)$ there. This follows by expanding the exponential using the moment bound and taking the power series for the logarithm near one.

For integer $m\ge2$ and real $w$ with $\|w\|\le\sqrt m$ put
$$
E(z,w)=\exp\!\left(z^{-2}\log\chi(zw)\right),
\qquad E(0,w)=e^{-\|w\|^2/2}.
$$
For complex $|z|\le a/\sqrt m$ with sufficiently small fixed $a>0$, the exponent differs from $-\|w\|^2/2$ by at most $C_D |z|\,\|w\|^3\le\|w\|^2/4$. Therefore
$$
H_m(z^2)=(2\pi)^{-D/2}\int_{\|w\|\le\sqrt m} E(z,w)\,dw
$$
defines an analytic function of $z^2$ on $|z^2|<a^2/m$. Indeed the integral is even by $w\mapsto-w$. The Gaussian majorant gives a uniform bound. At zero $H_m(0)=1+O_D(e^{-c_Dm})$. On a smaller disk $|z^2|\le b_D/m$ it stays within $1/2$ of one for all sufficiently large $m$, by Cauchy's coefficient bound and a geometric sum.

For integers $n\ge m/b_D$, $F_n=H_m(1/n)+O_D(e^{-c_Dm})$. To see this, use Fourier inversion as in the preceding notes. Outside $\sqrt m$ and up to $a\sqrt n$ the normalized integrand has modulus bounded by $e^{-\|w\|^2/4}$. Beyond $a\sqrt n$ the integral is bounded by $C_D n^{D/2}q_D^{n-2}$ for some $q_D<1$. Shrink $b_D$ when necessary.

It follows that on $|t|\le b'_D/m$ the function
$$
G_m(t)=L\,H_m(t/(2+t))/H_m(t/(1+t))^2
$$
is analytic and uniformly bounded, with $G_m(0)=L+O_D(e^{-c_Dm})$. For $k\ge m/b'_D$, equation (1) shows $G_m(1/k)=Z_k+O_D(e^{-c_D m})$. Let $p_m$ be its Taylor polynomial through degree $m-1$. By the geometric tail bound from Cauchy's formula, for $M=32m^4$ and all sufficiently large $m$,
$$
|p_m(0)-L|+\sup_{k\ge M}|p_m(1/k)-Z_k|\le C_D e^{-c_Dm}. \tag{2}
$$
We can ensure a known exponential rate if desired. Replace $\sqrt m$ in the integral by $R\sqrt m$ with a fixed sufficiently large $R$, shrinking all analytic disk constants accordingly. The Gaussian tail is then $O_D(e^{-R^2m/8})$. For the arguments actually used in (2), $n\ge M$, so the remaining Fourier tail is $O_D(e^{-m})$ eventually. The Taylor tail is $O_D((C_Dm/M)^m)$. Taking $R=4$ gives (2) with $e^{-m}$ in place of $e^{-c_D m}$ for all sufficiently large $m$. We use this choice below. No evaluated polynomial coefficients or knowledge of the cone are required.

## 3. Stable interpolation at reciprocal integers

Take the $m$ shifted Chebyshev roots
$$
x_i=\tfrac12(1+\cos((2i-1)\pi/(2m))),\qquad
k_i=\lceil M/x_i\rceil,\qquad y_i=M/k_i .
$$
Then $M\le k_i\le 4M m^2+1$ because the smallest root is $\sin^2(\pi/(4m))\ge1/(4m^2)$. Moreover $|x_i-y_i|\le1/M$.

For a polynomial $p$ of degree below $m$, expand $p(x)=\sum_{j<m}a_j T_j(2x-1)$, with $T_j(\cos u)=\cos(ju)$. Discrete cosine orthogonality at the roots gives $|a_j|\le 2A$ where $A=\max_i |p(x_i)|$. This follows by summing the products of cosines at the indicated angles, with squared norms $m$ for the constant and $m/2$ otherwise. The bound $|T_j'|\le j^2$ follows from $|\sin(ju)|\le j|\sin u|$. Thus $\max_{[0,1]}|p'|\le4m^3 A$, so $\max_i|p(y_i)|\ge A/2$. This also proves the rounded nodes are distinct. Evaluation at zero has norm at most $4m$ on these nodal values. In particular with
$$
w_i=\prod_{j\ne i}\frac{-y_j}{y_i-y_j},
\qquad \sum_i |w_i|\le4m,
$$
we have $p(0)=\sum_i w_i p(y_i)$ by interpolation, and the norm bound follows by taking the nodal signs. Apply this to $p(x)=p_m(x/M)$. By (2) the combination $\sum_i w_i Z_{k_i}$ differs from $L$ by $O_D(m e^{-m})$.

## 4. Sampling error

Set $m=\max(2,\lceil\log N\rceil)$ using natural logarithms. If $2\max k_i>N$, define the estimate as zero. Otherwise substitute the empirical frequencies from overlap.md for the probabilities in $Z_{k_i}$, setting ratios with zero denominator to zero. Use their weighted sum with the above $w_i$ as $\widehat L_N$.

All subset sizes are at most $O(m^6)$. For $D\ge2$, the variance bound of overlap.md for each empirical frequency divided by its mean is $O_D(m^{6D+3}/N)$, since $H_D(k)\le C_D k^{D+1/2}$. The maximum absolute relative error over the at most $2m$ frequencies is $O_{\mathbb P,D}(m^{3D+2}/\sqrt N)$ by summing their second moments. With probability tending to one that error is below $1/2$. On this event the absolute errors of all the estimated $Z_{k_i}$ are at most a dimensional constant times the maximum relative error, by (1). The weight norm gives a stochastic error $O_{\mathbb P,D}(m^{3D+3}/\sqrt N)$, even slightly stronger than stated. The deterministic approximation error is smaller. This proves the theorem. The necessary integer counts have polynomially many bits and ordinary dynamic programming suffices.

## 5. Numerical scope

The script extrapolation_check.py uses exact probabilities and high precision to check the rounded nodes, coefficient bounds, cancellations and finite extrapolation on three examples. It tests the algebra without pretending that the required very long empirical chains can be measured in a modest network.

A separate finite experiment in chains.cpp used 16 independent orders of 16,384 points and four of 32,768 points for each of three four-dimensional models. The sample order is formed in double precision, with independent coordinates sampled from a bounding box and rejection into the appropriate diamond. Counts use floating-point summation and are checked at length three by a second identity. For the larger orders and $k=2$, the median estimates of $Z_k$ were 0.863, 1.009 and 1.179 for the Lorentz cone, the product of a three-dimensional Lorentz cone with a ray, and the orthant. The exact finite targets are 0.858, 1.029 and 1.167. At $k=6$ the corresponding medians were 0.600, 0.963 and 0.828, reversing the last two. These are observations on unextrapolated estimates, with only four replicates per model. The limiting values are about 0.637, 0.827 and 1.000. The smaller experiment and the full spreads are recorded in chains.csv and verification.txt. No claim about an optimal finite implementation is made.

The nearly parametric estimate is a consequence of uniform Fourier truncation, interpolation and the overlap bound. Its novelty has not been established. In particular the power of the logarithm is conservative. The theorem concerns only the extremal statistic and presupposes affine-uniform sampling.
