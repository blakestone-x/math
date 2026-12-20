# How many quantum probes certify positive duration?

This supplement compares three quantities in one family of mathematical models. The first comes from the order of events, the second from the difficulty of a measurement, and the third from the number of elementary inputs. None of the experiments requires a spacetime metric. The link to physical elapsed time remains conditional.

## 1. Setup and access

Let $r\ge1$ be the complex Hilbert space dimension, also called the rank of the positive matrix cone. It differs from the real affine dimension $r^2$. An effect $0\preceq E\preceq I$ specifies the yes probability $\operatorname{tr}(E\rho)$ on an input state $\rho$. Compare two effects by their probabilities on **every** input state. Thus $E\preceq F$ precisely when $X=F-E$ is positive semidefinite. Include boundary increments to define zero tests, even when random interior samples almost surely avoid them. Use the calibrated continuum endpoint depth

$$
T(X)=(\det X)^{1/r},\qquad T(I)=1.
$$

For perspective, $Y\mapsto E+X^{1/2}YX^{1/2}$ identifies the full order interval with the interval from $E$ to $F$ for $X\succ0$. Diagonalize $X$ with eigenvalues $\lambda_i$. The map scales real diagonal coordinates by $\lambda_i$ and each pair of real off-diagonal coordinates by $\sqrt{\lambda_i\lambda_j}$ each. Its Jacobian is $(\det X)^r$. With homogeneous affine sampling the interval mass raised to $1/r^2$ is $T(X)$. The order-height law in the main argument supplies the connection to maximal depth. The zero on singular increments is the continuous extension, not the literal number of links in a finite sample.

The measurement problem supplies a *single* destructive two-outcome device with effect $X$. Each use returns a classical yes or no and discards its input. A physical implementation is the middle outcome of the three-outcome measurement with effects $E,F-E,I-F$. The operation on any retained memory on yes is $\rho\mapsto\operatorname{tr}_{\rm in}[(X\otimes I)\rho]$, with $I-X$ for no. The device has no additional memory or side channels. Calls can be entangled, and controls may adapt to outputs using arbitrary quantum memory. A protocol has a fixed maximum of $k$ calls, with any unused calls padded and ignored. It reports an unconditional acceptance probability $p(X)$. No free conditioning on rare successes or coherent access to a device implementation is granted.

## 2. The full minimax curve

Fix any spectrum $x=(x_1,\ldots,x_r)$ in $[0,1]^r$, and write $k=qr+s$, $0\le s<r$. Let $e_s(x)$ be the sum of all products of $s$ distinct coordinates, with $e_0=1$. For $D_x=\operatorname{diag}(x)$,

$$
\inf_{p:\,p(I)>0}\ \sup_{U\ {\rm unitary}}
\frac{p(UD_xU^\dagger)}{p(I)}
=
\left(\prod_{i=1}^r x_i\right)^q\frac{e_s(x)}{\binom{r}{s}}. \tag{1}
$$

A zero exponent means a factor of one, including on singular spectra. **One protocol attains this bound for every spectrum at once** and has $p(I)=1$. Fixing $p(I)=1$ gives the same infimum. The objective is to reject alternatives to $I$ with high probability while still accepting the reference. It is not an objective rewarding high sensitivity to *all* positive definite alternatives.

### Lower bound for all adaptive strategies

Fix a basis. For a diagonal effect, secretly measure each input in that basis, obtaining an index $i$, then output yes with probability $x_i$. This implements exactly the required action on retained memory, since the unnormalized yes state is $\sum_i x_i\langle i|\rho|i\rangle$. Operators on the memory are implicit in the matrix elements. By linearity, the probability of acceptance is a sum over histories of hidden indices and announced bits with nonnegative coefficients independent of $x$. Each term has one factor $x_i$ per yes and $1-x_i$ per no. Any additional internal randomness or quantum operations are absorbed into the coefficients. This proof keeps the memory states unnormalized.

Keep only histories with every answer yes. Their coefficients sum to $p(I)$. The corresponding monomials are $\prod_i x_i^{m_i}$ for nonnegative integer occupancies totaling $k$. Average over all permutations of the input spectrum, which are among the unitary conjugations allowed in (1). The mean monomial is minimized by occupancies differing by at most one. To see this, if two exponents $a,b$ have $a\ge b+2$, pool each permutation with the permutation exchanging the assigned values $u,v$. The decrease from replacing $(a,b)$ by $(a-1,b+1)$ is, apart from the common nonnegative factors,

$$
 u^av^b+u^bv^a-u^{a-1}v^{b+1}-u^{b+1}v^{a-1}
 = (uv)^b(u-v)(u^{a-b-1}-v^{a-b-1})\ge0 .
$$

Balancing terminates since the sum of squared exponents decreases. The final exponents are $q+1$ on $s$ indices and $q$ on all others. The mean over permutations is therefore exactly the right side of (1). All discarded histories had nonnegative weights. The maximum is at least the mean, proving the lower bound.

### Simultaneous attainment

On $j$ inputs prepare the normalized orthogonal projector onto the completely antisymmetric tensors $\bigwedge^j\mathbb C^r$, for $1\le j\le r$. Accept if all $j$ calls say yes. In an eigenbasis of $X$, the normalized alternating tensors over $j$ distinct eigenvectors form an orthonormal basis of this subspace. Each is an eigenvector of $X^{\otimes j}$ with eigenvalue the corresponding product. The acceptance probability is $e_j(x)/\binom rj$. This preparation is independent of the eigenbasis. At $j=r$ it is a pure determinant state. At $r=j=2$ it is the ordinary two-qubit singlet.

Use $q$ independent blocks of size $r$, followed by one block of size $s$ if needed. Requiring every outcome to be yes gives (1) with no dependence on $U$.

### A sharp noise threshold

Over effects whose smallest eigenvalue is at most $\eta$, $0\le\eta\le1$, the optimal worst acceptance relative to $p(I)$ is

$$
\eta^q\left(1-(1-\eta)\frac{s}{r}\right). \tag{2}
$$

Indeed (1) is coordinatewise nondecreasing, and its maximum in the promised set occurs at $(\eta,1,\ldots,1)$ up to permutation. At $\eta=0$ the formula reduces to $\max(0,1-k/r)$. For example, a two-call test in dimension three must accept some singular effect at least one third as often as it accepts $I$. In dimension two the singlet has optimal worst relative acceptance $\eta$ on this noisy set.

## 3. The first error-free certificate and its rigidity

A one-sided certificate has zero probability of clicking on every singular effect and positive probability on every positive definite effect. The least call count is exactly $r$, by (2) and the determinant-state construction. The certificate is probabilistic. Absence of a click cannot certify that an interval is null. At fixed $X\succ0$ the determinant test requires $1/\det X$ independent blocks on average until its first click.

At $k=r$, **every** such protocol has $p(X)=p(I)\det X$. There is also a stability guarantee. Suppose $p(X)\le\varepsilon$ on every singular effect. Then

$$
-r\varepsilon\det X
\ \le\ p(X)-p(I)\det X\ \le\ r\varepsilon. \tag{3}
$$

To prove this, choose any eigenbasis of $X$ and expand in hidden histories as above. The histories containing all $r$ distinct indices on their yes calls contribute $c\det X$. Every other history omits at least one index among its yes calls. Assign it to one omitted index $i$. Its contribution can only increase when $x_i$ is set to zero. The sum of these other contributions is bounded by $\sum_i p(X^{(i)})\le r\varepsilon$, where $X^{(i)}$ sets that one eigenvalue to zero. Applying the same argument at $I$ in the same basis gives $0\le p(I)-c\le r\varepsilon$. Subtraction proves (3). The factor $r$ here is an upper bound, without a claim of optimality.

There is a complementary uniqueness statement for parallel protocols that accept exactly when all calls say yes. At $k=r$ the input density matrix in the queried registers must be the pure determinant state to have zero false positives. For every hyperplane $W$, zero acceptance on its projector implies that each vector in the support is orthogonal to $W^{\otimes r}$. Each associated multilinear form thus vanishes on any linearly dependent tuple, since its span lies in a hyperplane. In particular it vanishes whenever two entries coincide. Polarization implies antisymmetry in every pair, and the fully antisymmetric space in degree $r$ is one dimensional. This argument does not assert uniqueness of all internal controls in general adaptive protocols.

## 4. Two separate endpoints are insufficient

Direct access to the interval device is an additional operational assumption. Suppose only two separate unknown destructive devices with effects $E$ and $F$ are available. A finite adaptive protocol with at most $k$ total calls satisfies

$$
 p(E,F)\ \le\ 2^k p(I/2,I/2).
$$

For each fixed output label, the completely positive memory map for the actual call is bounded in completely positive order by twice the corresponding fair-coin map. The difference is the memory map for a positive effect. Compose the inequalities along a fixed history using positivity of intervening controls, then sum histories. Thus vanishing acceptance at the equal pair forces vanishing everywhere. If the equal pair is excluded, the obstruction still holds for $r\ge2$ by continuity along distinct pairs with singular differences approaching zero. This distinguishes the direct-difference experiment from learning a difference by separate tomography.

## 5. The order exponent and the number of elementary directions

For strictly positive definite successive increments $A,B,C$ and $p>0$, define

$$
Q_p=\frac{T(A+B)^p+T(B+C)^p}{T(A+B+C)^p+T(B)^p}.
$$

The exact supremum is $\max(1,2^{1-p/r})$, including for increments that do not commute. Here is a self-contained proof.

The basic determinant inequality is $\det(A+B)+\det(B+C)\le\det(A+B+C)+\det B$. Factor each matrix as a product of a square root and its adjoint. By the Cauchy–Binet formula, the determinant of the aggregate is the sum of squared absolute values of the maximal minors of the concatenated roots. The two smaller aggregates count only subsets from the first two and last two groups, respectively. Their intersection is precisely the middle group. All omitted contributions are nonnegative.

Divide each determinant by $\det(A+B+C)$, obtaining $U,V,1,W$ respectively. Then $W\le U,V\le1$ and $U+V\le1+W$. For $t=p/r\le1$ use concavity and subadditivity to get $U^t+V^t\le2^{1-t}(1+W)^t\le2^{1-t}(1+W^t)$. For $t\ge1$, first increase entries up to total $1+W$ while keeping them at most one. Convexity bounds the sum of their powers by $1+W^t$. For sharpness take $A=C=\operatorname{diag}(1/2-\delta,\delta,\ldots,\delta)$, $B=I-2A$ as $\delta\downarrow0$. Then $U,V\to1/2$ and $W\to0$. The value one is approached by letting $A$ shrink to zero with the other two fixed. A common scaling and translation can move either witness strictly inside the effect interval.

Finally the extreme rays of the positive semidefinite cone are exactly the rank-one positive matrices up to scale. Higher ranks split by spectral decomposition, and positive summands of a rank-one matrix must have range in its support. A sum of $j$ elementary directions has rank at most $j$, even allowing repeated use of each direction. An orthonormal basis supplies $r$ that sum to $I$.

Consequently the same integer $r$ is the least exponent passing all overlap tests, the fewest distinct extreme rays that can generate a positive-duration increment, and the fewest direct destructive calls for a one-sided positive-duration certificate. A non-total effect order excludes $r=1$. In this family a two-call test with worst singular acceptance strictly below $p(I)/3$ and $p(I)>0$ then selects precisely $r=2$. This is an explicit extra measurement condition. It does not follow from depth alone.

## 6. Interpretation and nearby literature

A uniform complex-effect model and a device that exposes its positive differences are assumptions. Quantum effects describe possible measurement outcomes. Comparing their probabilities does not by itself establish physical causation. The probe reads a probability determined by an endpoint increment, and the square root in the qubit case is inferred from repeated statistics. A measurable device implementing this rule in a laboratory would test the specified model of the device. An independent dynamical law would still be needed to identify its output with the reading of a moving clock. Real and quaternionic two-level systems also illustrate why assuming complex scalars matters for the number of spatial dimensions.

Relevant precedents include the following.

- [Bollobás and Brightwell, 1991, Box-spaces and random partial orders](https://digitalcommons.memphis.edu/facpubs/4321/) treats scaling of random-order height for statistically self-similar intervals.
- [Brody and Hughston, Theory of Quantum Space-Time, §§3–4](https://arxiv.org/pdf/gr-qc/0406121) develops Hermitian chronometry with an $r$th-root integrand. [Busch and Schmidt, Coexistence of qubit effects](https://arxiv.org/abs/0802.4167) explicitly uses Minkowski geometry of qubit effects.
- [Functional Inequalities in the Framework of Banach Spaces, Theorem 10](https://doi.org/10.1007/s00025-024-02306-0) includes the underlying determinant inequality and its increasing convex transforms.
- [Determinant states, §IV, equation 9](https://arxiv.org/pdf/quant-ph/0205021) gives the normalized completely antisymmetric state. [Ziman, Heinosaari and Sedlák](https://arxiv.org/abs/0905.4445) address unambiguous comparison of unknown sharp measurements, a different discrimination task.
- [Wang, Property Testing of Quantum Measurements](https://arxiv.org/abs/1205.0828) gives context for black-box measurement tests. Device access models and decision objectives matter when comparing bounds.

The minimax, stability and correspondence arguments above are working derivations. No claim of priority or empirical discovery is made.
