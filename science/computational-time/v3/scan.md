# The least possible worst-case probability of needing every round

**Main extremal theorem.** At fixed dimension, among all proper convex cone orders, the Lorentz cone uniquely minimizes the highest probability that two uniformly chosen events in an interval must be handled in separate rounds. The same conclusion holds for every fixed number of events. In four dimensions the sharp two-event value is 10 percent. An arbitrary single window need not obey this lower bound. We prove the distinction, give an explicit counterexample and specify a finite test using only comparisons.

## 1. Statement

Let $K$ be a closed pointed convex cone with nonempty interior in real dimension $D\ge2$. Order by strict interior difference. Write $P_k(x)$ for the probability that $k$ independent uniform observations from the interval $(0,x)$ are totally ordered. Let $P_k^L(D)$ be its value for the Lorentz cone, independent of $x$ by the transitive action of linear boosts and dilations.

**Theorem 1.** For every integer $k\ge2$,
$$
\sup_{x\in\operatorname{int}K}P_k(x)\ \ge\ P_k^L(D),
\qquad
P_2^L(D)=\frac{\Gamma(D)\Gamma(1+D/2)}{\Gamma(3D/2)}. \tag{1}
$$
Equality for any one $k$ holds precisely when $K$ is linearly equivalent to the Lorentz cone. The supremum can be taken over subintervals strictly inside **any one** given window. For homogeneous cones the probability is the same on every interval, so one population probability suffices in that class. For $k=2$ the excess in (1) controls the squared distance of every bounded transverse section of $K$ from ellipsoids, measured in relative symmetric-difference volume, with a positive dimensional constant.

Equivalently, use the all-predecessor parity process and count the least number of parallel batches preserving the private records at any error below one half. The event in (1) is that the induced $k$-site process requires all $k$ rounds. This follows from the exact finite result in processes.md. In particular (1) is a statement about an operational cost.

## 2. The bridge between a cap and a window

Write $F=\mathbf 1_K$, $V=F*F$. For a linear functional $s$ strictly positive on nonzero cone directions put
$$
\phi(s)=\int_K e^{-s(y)}dy,\qquad L_k(s)=\int_K e^{-s(y)} V(y)^kdy .
$$
Both are finite and positive by exponential decay and homogeneity. On the one hand, counting the $k!$ strict orders using positive increments gives
$$
P_k(x)\, V(x)^k=k!\, F^{*(k+1)}(x).
$$
Taking Laplace transforms and using nonnegativity shows that the weighted mean of $P_k$ with weight $e^{-s(x)}V(x)^k$ equals $k!\phi(s)^{k+1}/L_k(s)$.

On the other hand let $C=\{y\in K:s(y)\le1\}$, take $X$ uniform on $C$, and write $H(X)$ for the fraction of this cap strictly below $X$. All predecessors within $K$ lie in the cap. Hence $H(X)=V(X)/|C|$ almost surely. Homogeneity and radial integration give
$$
\phi(s)=D!|C|,\qquad L_k(s)=((k+1)D)!\int_C V(y)^kdy .
$$
Combining the two computations yields the exact identity
$$
\frac{\int_K P_k(x)e^{-s(x)}V(x)^kdx}{L_k(s)}
=\frac{k!(D!)^{k+1}}{((k+1)D)!\,\mathbb E H(X)^k}. \tag{2}
$$
The expression $\mathbb E H(X)^k$ denotes the expectation of the $k$th power.

## 3. Why the extremizer is the Lorentz cone

Use Section 4 of tip.md with the bounded cross section $B=\{y\in K:s(y)=1\}$, identified with a body in $\mathbb R^{D-1}$. Its argument applies to every such section, independently of how the functional was chosen. With $h=s(X)$, $z$ uniform on $B$ and independent of $h$,
$$
H(X)=\frac{D h^D}{|B|}\,G_B(z),\qquad
G_B(z)=\int_0^1(\mathbf 1_{uB}*\mathbf 1_{(1-u)B})(z)\,du .
$$
Normalize $B$ to have the volume of a unit ball $B_0$. Let $g$ be the radially decreasing rearrangement of $G_B$ and $f=G_{B_0}$. Then $\int_A(f-g)\ge0$ on every centered ball $A$ by Riesz–Sobolev. The quantitative bound in tip.md gives a positive dimensional multiple of the squared distance to ellipsoids for radii in $[2/5,3/5]$.

For integer $k\ge2$,
$$
\int(f^k-g^k)=\sum_{j=0}^{k-1}\int(f-g) f^{k-1-j}g^j\ge0.
$$
Each term is nonnegative by integrating over the ball superlevel sets of the radial nonincreasing weight. The first gives a positive multiple of the squared distance, since $f^{k-1}$ decreases strictly through the displayed radii. Thus the moment in the denominator of (2) is largest for a ball section, strictly so unless the section is an ellipsoid. The reciprocal reverses the inequality. For a Lorentz cone the left side of (2) is constant in $s$ and equals $P_k^L(D)$. A supremum is at least its weighted mean. This proves (1) and the distance estimate, uniformly in the choice of section for fixed $D,k$. For $k=2$ substitute (1) of tip.md into (2), or evaluate the Lorentz integral as in chainrigidity.md, to get the displayed gamma expression.

The function $P_k$ is continuous on the interior. Indeed integrals defining the convolution powers are continuous there by local cutoff and convolution of bounded square-integrable functions. Also $P_k(tx)=P_k(x)$ for every $t>0$. For any window $W$, a translate of a sufficiently small scaled copy of $(0,x)$ lies strictly inside $W$. Hence the supremum can be tested there.

## 4. A counterexample to optimizing one arbitrary interval

Take the cone $t\ge\max(|u|,|v|)$ in three dimensions. For the interval ending at $(1,0,0)$ the square-section computation in chainrigidity.md gives
$$
P_2(1,0,0)=9/40 < 8/35=P_2^L(3).
$$
At $(1,1/2,1/2)$ the same formula yields $153/640$, above the Lorentz number. By continuity there is an interval of this non-Lorentz cone with *exactly* the Lorentz pair probability. This refutes single-window identification using just that number without an extra assumption. A homogeneous cone avoids this ambiguity because linear automorphisms carry any interior endpoint to any other, preserving uniform probabilities.

## 5. Scanning one order

Fix $k$ and one uniform window. For every pair of sampled endpoints $a\prec b$ with at least $\max(k,m_N)$ sampled points strictly between them, compute the fraction of their $k$-subsets that are chains. Take the maximum of these fractions, with zero for an empty scan. Suppose $m_N/\log N\to\infty$ and $m_N/N\to0$.

**Theorem 2.** The maximum tends almost surely to the left side of (1). For a Lorentz cone the probability of any retained interval having absolute error at least $t>0$ from $P_k^L(D)$ is at most
$$
2N^2\exp(-2m_N t^2/k^2). \tag{3}
$$
For a fixed pair of indices, condition on their endpoints and which other indices lie strictly between. The interior points are independent uniform observations in that interval. Replacing one of $m$ observations affects at most a fraction $k/m$ of the subsets. The bounded differences inequality [1] gives the corresponding two-sided tail about the population probability of that interval. A union bound gives (3), also about each interval's own target in any cone. For fixed positive $t$ the bounds are summable. This proves uniform consistency on retained intervals. For the other direction, a dense sample supplies endpoint pairs arbitrarily close to the supremum by continuity. Each fixed such interval has strictly positive mass, so its count exceeds $m_N$ eventually by the strong law, simultaneously for all sampled pairs. This proves the claim.

Under the null in known dimension, one can reject if a retained pair exceeds
$$
P_k^L(D)+k\sqrt{\log(2N^2/\delta)/(2m_N)}
$$
at significance at most $\delta$. This is a conservative bound and can be uninformative in small samples. It assumes exact comparisons, independent uniform samples and a fixed dimension. It does not cover selecting the dimension on the same data without accounting for that selection. The sharp rate of detection over a class of nearby alternatives is unknown here.

**A finite failure mode.** In scan_check.py, a uniform four-dimensional Lorentz sample of size 768 gave a full-window fraction of 0.09546. Maximizing over 1,194 intervals with at least 40 interior points raised it to 0.23846. The analogous orthant run had full fraction 0.12394 and maximum 0.22692 over 2,016 intervals. The empirical ranking reversed. The null bound at this small cutoff is far too wide to reject. This illustrates why it is unsafe to treat a raw maximum above ten percent as evidence against Lorentz geometry. The same script checks 72 independent parameter combinations for the analytical moment identity on each of the two cone families.

## 6. A local version with unknown density

Under the Lipschitz positive-density assumptions of tip.md the global scan may confuse different sampling densities with different cone shapes. There is a simple repair. Set $h_N=\lfloor\sqrt N\rfloor$. Retain the $h_N$ sites with the most successors. Scan pairs of endpoints among those sites with at least $\max(k,\lceil N^{1/4}\rceil)$ points between them, counting the intervening sites in the original full sample. Then the same maximum converges in probability to the same cone supremum.

Here are details. Let $s_N$ be the reference height of the planar cap from Section 3 of tip.md for $m=h_N$, using the density correction of Section 5. With probability tending to one all sites below height $s_N/2$ are retained and all retained sites are below $2s_N$. Indeed the counts below $3s_N/4$ and $3s_N/2$ concentrate strictly below and above $h_N$ respectively by the cap mass formula. The uniform deficit bounds in that proof separate heights $s_N/2$ from $3s_N/4$ and $3s_N/2$ from $2s_N$ by the expansion $q(y)=\ell(y)+O(\|y\|^2)$ near zero. Sites outside a fixed small neighborhood have deficits bounded away from zero. Since $\ell$ is positive, any scanned interval lies inside $2s_N C$. The density there is constant to relative error $O(s_N)$, so conditional probabilities of any fixed $k$-point pattern differ from the uniform ones by $O_k(s_N)$, uniformly in subintervals. The same union bound applies **before** selecting endpoints, about their true conditional targets.

Conversely, for any fixed tolerance choose a strict endpoint pair in the interior of $C/2$ with probability within tolerance of the supremum. Choose small neighborhoods about these endpoints that preserve this accuracy and enclose a common open interval. After scaling by $s_N$ these neighborhoods and the common interval each have expected sample size of order $h_N$. Binomial concentration supplies eligible endpoints and sufficient intermediate points with probability tending to one. This proves the local statement. The convergence can be taken almost surely on a dyadic subsequence by summing the same bounds, or by using binomial exponential tails throughout. A consistent dimension estimate is available independently from the first predecessor moment in tip.md.

This statistical minimax property does not imply that physical dynamics optimizes the statistic. It gives a precise additional principle that would select the cone at fixed dimension. It is compatible with a static mathematical description and with more than one law for the sampling density.

[1] C. McDiarmid, [On the method of bounded differences](https://doi.org/10.1017/CBO9781107359949.008), Surveys in Combinatorics (1989). The other external input is Christ's sharpened Riesz–Sobolev inequality, cited and applied in tip.md. The duality (2) and the resulting extremal and scan arguments are offered for independent review.

## 7. A connection to the volume characteristic problem

The same interval integrals have an independent use in noncommutative probability. In their 2021 paper on laws of small numbers, Oussi and Wysoczański [2, problem 2 in the closing list] ask for the volume characteristic for every positive symmetric cone. Their definition in Theorem 1.1 is, for interior $x$ and integers $n\ge1$,
$$
\gamma_n=\frac{\int_{0<y<x}V(y)^{n-1}\,dy}{V(x)^n}.
$$
Here is a direct evaluation from classical symmetric-cone integration. This computation addresses the stated question, without asserting that it remained open or has not appeared elsewhere.

First, for **every homogeneous cone** this number is independent of $x$. An automorphism carrying $x$ to another endpoint multiplies $V$ by the absolute determinant and the differential by the same factor. This gives cancellation of the $n$ powers. The convolution identity
$$
F*V^{n-1}=\gamma_n V^n
$$
uses $F$ for the zeroth power on the cone when $n=1$. It gives $\gamma_n=\phi(s)L_{n-1}(s)/L_n(s)$ by Laplace transformation. Iteration or (2) therefore yields
$$
P_k=k!\prod_{n=1}^k\gamma_n .
$$
In particular (1) gives sharp simultaneous lower bounds on these **products** among homogeneous cones of fixed dimension. This argument alone gives no separate extremal inequality for each factor beyond the pair case.

For an irreducible symmetric cone let $r$ be its Jordan rank, $a$ the dimension of each off-diagonal Peirce space and $\nu=D/r=1+(r-1)a/2$. Set
$$
G(z)=\prod_{j=0}^{r-1}\Gamma(z-ja/2).
$$
Then the answer is
$$
\boxed{\displaystyle\gamma_n=
\frac{G(n\nu)\,G(2\nu)}{G((n+1)\nu)\,G(\nu)}}. \tag{4}
$$
For direct products multiply the answers for the factors by Fubini. On the ray use $r=1$, giving $1/n$. In the irreducible matrix families over the reals, complex numbers and quaternions take $a=1,2,4$ respectively. The exceptional cone has $r=3,a=8$. The Lorentz family has $r=2,a=D-2$ in dimension at least three. The two-dimensional Lorentz cone is a product of rays.

**Derivation.** Work in the Euclidean Jordan algebra with identity $e$ and determinant $\Delta$. The quadratic representation of $\sqrt y$ maps $(0,e)$ linearly to $(0,y)$ for $y$ interior. In a Jordan frame diagonalizing $y$ with eigenvalues $\lambda_i$ it acts by $\lambda_i$ on each diagonal line and $\sqrt{\lambda_i\lambda_j}$ on the $a$-dimensional off-diagonal space for the pair $i,j$. These are standard structure facts for symmetric cones [3]. Hence its ordinary determinant is $\Delta(y)^\nu$ and $V(y)=V(e)\Delta(y)^\nu$. Substitution gives
$$
\gamma_n=\frac{\int_{0<y<e}\Delta(y)^{(n-1)\nu}dy}
{\int_{0<y<e}dy}
=\frac{B_\Omega(n\nu,\nu)}{B_\Omega(\nu,\nu)}.
$$
The classical beta formula [3,4] has $B_\Omega(z,w)=\Gamma_\Omega(z)\Gamma_\Omega(w)/\Gamma_\Omega(z+w)$ with $\Gamma_\Omega(z)=(2\pi)^{(D-r)/2}G(z)$ in the usual volume convention. All parameters exceed $\nu-1$ as required. Constants cancel, proving (4). The ratio also shows directly why changing the normalization of volume cannot affect the answer.

**Checks.** The orthant gives $\gamma_n=n^{-D}$. A rank-two complex matrix cone gives $\gamma_2=1/20$, hence $P_2=1/10$. At rank three the values of $\gamma_2$ are $1/980$ for complex matrices, $1/151008$ for quaternionic matrices, and $1/4347450800$ for the exceptional cone. Each value follows by the ordinary factorial rule for the integer gamma arguments in (4).

[2] L. Oussi and J. Wysoczański, [Noncommutative analogues of the Law of Small Numbers for random variables indexed by elements of positive symmetric cones](https://alea.math.cnrs.fr/articles/v18/18-03.pdf), ALEA 18 (2021), pp. 35–67. See Theorem 1.1 and the list of problems at the end.

[3] J. Faraut and A. Korányi, [Analysis on Symmetric Cones](https://doi.org/10.1093/oso/9780198534778.003.0007), especially the structure theory and Chapter VII on the gamma and beta functions.

[4] M. Rösler and M. Voit, [Beta distributions and Sonine integrals for Bessel functions on symmetric cones](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG_Harmonische_Analysis/Publications_Roesler/sapm12217_2.pdf), formulas around (9) and (10).
