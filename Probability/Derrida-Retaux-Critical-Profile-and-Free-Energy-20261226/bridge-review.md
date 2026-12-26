# Reflected trace, small counts and the two stable bridge arcs

26 December 2026. I checked the 190-line reflected.tex, 140-line
smallcount.tex, 77-line bridge.tex and 217-line arc.tex, including the
inputs from heattrace.tex. I found no blocking gap. The extension in
the last 50 lines of blowup.tex is addressed in spectral-review.md.
In [bridge-independent.tex](bridge-independent.tex) I give a separate
proof of the range identity on deterministic grids using compactness of
endpoint kernels. An optional last paragraph extends this verification
to the full arc law. The deterministic-grid derivation of the range
identity preceded my reading of the independent random-spacing proof.
The last paragraph was written afterwards. The two proofs share the
elementary splitting at the extrema and signed cyclic rotations.

## Sources and normalizations

* [Kwaśnicki, arXiv:1012.1133v1](https://arxiv.org/abs/1012.1133v1),
  Section 1, explicitly identifies the operator with zero exterior
  condition on the interval with the generator, up to sign, of the
  symmetric stable process killed upon leaving the interval. This is
  stated for \(0<r<2\). Proposition 2 itself assumes \(r\ge1/2\)
  for a bound on eigenfunctions. That bound is unnecessary here.
  Citing Section 1 alongside the proof of Proposition 2 would avoid
  confusion over the range of the probabilistic representation.
  The Fourier form in the manuscript corresponds to the zero extension.
  Approximating a supported finite-energy function by first contracting
  its support slightly about zero and then smoothing gives the closure
  of the interior smooth functions on the full interval. Even symmetry
  does not impose a zero value at the midpoint. The endpoint \(r=2\)
  is Brownian motion with variance rate two.
* [Dyda, Kuznetsov and Kwaśnicki, arXiv:1509.08533v2](https://arxiv.org/abs/1509.08533v2),
  Proposition 1, gives the dimension shift by twice the harmonic degree.
  In dimension one the odd sector uses degree one, giving precisely the
  radial problem in dimension three.
* The mean bridge range already follows from
  [De Bruyne, Majumdar and Schehr, arXiv:2105.09808](https://arxiv.org/abs/2105.09808),
  (12)–(13), by applying stable scaling to their bridge maximum,
  multiplying by two by symmetry, and passing along dyadic grids.
  The product with \(p_1(0)=\Gamma(1+1/r)/\pi\) equals \(r/4\).
  The independent argument at the end of arc.tex avoids invoking their
  asymptotics.
* [Chaumont and Uribe Bravo, arXiv:1405.1335](https://arxiv.org/abs/1405.1335),
  Section 3, Proposition 4 and the preceding paragraph establish
  continuity of the bridge at the terminal time, and continuity and
  uniqueness at the minimum under the relevant regularity and density
  assumptions. The symmetric stable law meets them. Their discussion
  of the Vervaat transformation puts the one-extremum shift in context.
  I did not locate the size-biased joint two-arc identity there or by
  arXiv searches using stable bridge, Lévy bridge, extrema, range and
  Vervaat terminology. This comparison does not establish priority.

## Small normalized counts

At \(0<r<2\), differentiating the noninteger Bessel correction three
times gives \(-F'''(s)\sim A_r\Gamma(2-r)s^{r-2}\) by the recurrence
of the gamma function. At \(r=1\) the term \(-s^2\log s/2\) gives
\(1/s\) after the negative third derivative. Differentiating just
an asymptotic equivalent would be inadequate. Here the convergent
Bessel series after removal of the leading power justify the derivatives,
as stated. Under the change \(y=sx\) the weighted densities have factor
\(s^{-2-r}\), so monotonicity on the two adjacent intervals about one
yields \(V_r(x)\sim A_r x^{-2-r}\).

For \(U=V^{-1}\) the first-moment balance gives \(J'=BJ\).
Since \(J(t)\sim t^r>0\) near zero and \(J\le1\), the integral of
\(B\) is finite away from zero. In the characteristic equation the
second argument \(y-z\) is at least \(s\), and the ratio
\(y/(y-z)\le2\) is bounded. Gronwall on the supremum gives a uniform
bound from every fixed positive starting time. In particular the
first moment decays at least as fast as \(t^{-r}\). For the upper and
lower limits at infinity, integrate against the dominating function
\(C U(s,z)\) and use the pointwise limits of the integration region
and the ratio. The upper integral inequality propagates an upper
bound by the factor \(J(t)/J(u)\), and the lower inequality gives
the reverse bound by positive iteration. The analytic entrance bound
times \(y^{2+r}\) gives error \(O(u^{2r})\) uniformly over \(y\ge u\).
Consequently the characteristic limit is \(A_r J(t)\). The tail
integral of \(B\) controls the difference from the same characteristic
at any earlier large time, giving the claimed uniform limit.

With \(t=s^{1/r}\), scaling gives the factor \(t^{2+r}\) in
\(s\mathbb E e^{-sW_x}\). The candidate equivalent \(D(x)\) is
bounded above and below. For any varying sequence of root parameters,
the exponentially weighted finite measures in the proof have Laplace
transforms converging to \(1/(1+z)\) at every \(z\ge0\).
Integration against \(e^y\) on \([0,1]\) is justified by the absence
of endpoint atoms in the limit. This proves uniformity in \(x\).
At \(x=0\) the heat-trace coefficient is \(A_r/(4r(r+1))\).
For large roots the Laplace limit is \(J(s^{1/r})/s\); Tonelli gives
the proposed nonincreasing density, and \(J(t)\sim t^r\) shows its
integral is one. The exponential bound from the analytic coefficients
is uniform in the root, giving all moment convergence.

## Even sector and reflected trace

The mixed transform is \(G(\lambda)=B_\lambda(1)/r\), since the
critical density has mass \(r\). Differentiating
\(J_\lambda(t)=-\lambda t^r\Psi(\lambda t^r)\) at time one and using
\(J_\lambda'=B_\lambda J_\lambda\) gives
\(\lambda(\log\Psi)'=G-1\). For negative \(\lambda\), integrating
this identity gives the indicated Lévy measure by Tonelli. Its
integrability follows from \(\mathbb E Y<\infty\). The logarithm
vanishes at zero, with no independent linear drift.

The kernel \(c\) integrates on the line to the first moment of the
profile. At \(\lambda<0\) this is below one, and at zero the finite
interval still loses positive tail mass. Reflection of the full
convolution gives the even and odd kernels with the stated signs.
On every bounded set of interval lengths the row sums are uniformly
below one, permitting the extended resolvent series in row \(L^1\)
and differentiation by moving a single integration boundary.
Writing \(a_s\) for the endpoint kernel, differentiating the left
and right exterior tails gives \(I_s'=a_s J_s^*\) and
\((J_s^*)'=a_s(I_s-1)\), including the negative moving-endpoint
term. The difference of the odd endpoint kernel integrated outside the
interval is \(I_{2l}-J^*_{2l}\). The integrated convolution exponential
has exponent \(-\int_0^l B_\lambda(u+t)\,dt/2\), since the change
of variable in \(A=V/4\) gives a factor two. The derivative of the
even-minus-odd trace series is \(2a_{2l}\). Together these identities
give \(2(\mathcal D_l^+-\mathcal D_l^-)=\int_0^l B_\lambda(u+t)\,dt\)
and hence the stated log ratio after subtracting parameter zero.

The cosine multiplier has exactly the same supremum and integral
bounds as the sine compression. Its squared frequency tail is
controlled by the same lower multiplier estimate. In the variational
argument for inverse convergence use all finite-energy even functions,
including those nonzero at the origin. The bound by the supremum of
the transform on the unit spatial interval still yields the counting
bound on low eigenvalues. In the Schatten comparison the exponent
for the high spectral part is \(rj-1/p>0\) when \(p=q/j\) and
\(rq>1\). For the low part the truncated power sum contributes
at most \(O(u^{r-1/p})\) when \(rp<1\), a logarithmic factor at
equality, and a bounded factor otherwise. Thus the trace coefficient
of order \(q\) tends to \(\operatorname{Tr}(D_\pm^{-q})/q\) with the
appropriate parity. The coefficient of \(\lambda^q\) in \(\log\Psi\)
is \(\mathbb E Y^q/(q!\,q)\), giving the stated factor two. Weighting
by \(w^{q-1}\) for one integer \(q>1/r\) makes both heat series
absolutely integrable and gives exponential moments near zero.
Equality of all weighted moments therefore suffices for the tail law.

The reflected heat trace counts the even sector positively and the
odd negatively. Semigroup factorization at half time gives the
integral with endpoints \(x,-x\). For discrete monitoring the change
of variable \(S_1=-2x\) gives the factor two in the path law. Splitting
at half time is essential in taking the limit, because equality of
transition densities almost everywhere need not hold along a prescribed
graph. For every interior start the decreasing monitoring events define
decreasing measures whose Lebesgue densities are bounded by the free
half-time density. The limiting measures contain the killed law on
the small interval and are contained in the killed law on any slightly
larger interval by right continuity. Products of the two densities
therefore give the required squeeze for the integrated kernel.
Continuity from the analytic heat series yields the stated law,
including equality for strict and non-strict thresholds.

## Bridge and path decomposition

For the full interval trace the admissible translations of a fixed
bridge occupy length \((2b-Q)_+\). The grid approximation and the
same half-time argument justify the equality. Subtracting the leading
trace term gives \(p_1(0)\mathbb E Q=2B_r-1/2=r/4\).
Differentiating \(B_\lambda(t)=r t^{-1}G(\lambda t^r)\) and using
the balance for mass yields
\[
 (r+2)\mathbb E e^{\lambda W}=2G-2r\lambda G'+rG^2.
\]
Subtracting at zero and dividing by \(\lambda<0\) gives exactly the
three indicated tail terms including \(-2rw f_Y(w)\). The analytic
trace expression gives a continuous density for \(Y>0\), and the
trace derivative of \(2Z+R\) weighted by \(-rw\) and minus the trace
itself leaves only \(r\mathbb P(Y_1+Y_2>w)/4\). At continuity points
of \(Q\) this is \(p_1(0)\mathbb E[Q\mathbf1_{\{Q<2b\}}]\).
These points determine the size-biased distribution, with the scale
factor \(d_r\) cancelling as claimed.

For the stronger arc result I checked all factors in the random
partition argument. Signed cyclic permutation of the \(j\) free
increments gives \(2j\) choices for the minimizing vertex in the
period-two extension, including the sign inversion after \(j\) steps.
The event of an initial minimum is precisely a positive endpoint and
strictly interior intermediate heights. For the bridge one cyclically
rotates to the minimum in \(n\) ways, then fixes the step \(j\) of
the maximum. In the base integration measure the durations have uniform
simplex density. Before restricting the vertices to the extrema event,
their two normalized duration vectors conditional on the first
duration total are independent and uniform, with that total having
the stated beta density. This order is important. After imposing the
extrema event one should no longer regard the durations as unbiased.
The manuscript uses the restriction inside the integral, as required.
The two pieces have common endpoint \(y\); the change from the first
\(n-1\) increments to interior heights and \(y\) has determinant of
absolute value one. Transforming endpoint and duration to
\(u=y t^{-1/r},v=y(1-t)^{-1/r}\) gives Jacobian
\(uv/(r y t(1-t))\), yielding the factor \(r\binom nj/4\) and powers
\(t^j(1-t)^{n-j}\) after size bias.

Under nested uniform sampling the free endpoints increase to their
limits, so for fixed \(n\) the threshold \(T_j\) decreases with \(j\).
The events in the common auxiliary uniform sample are consequently
disjoint. Edge terms with fixed \(j\) or fixed \(n-j\) vanish almost
surely and the total sum is bounded by one. The independent mean-range
calculation then gives convergence of the total weight to one in
\(L^1\). The cyclic maximum-excess identity used there follows by
telescoping prior records in the periodic extension for positive total
increment. For a nonpositive total each last-step excess is zero.
Averaging complementary step indices yields the factor \(n/(j(n-j))\).
The change of variables leaves the bounded integrand
\(r p_1(u)p_1(v)(1-t^n-(1-t)^n)\), giving \(r/4\).

The oscillation and jump exclusion proof for the free path works also
at \(r<1\), since symmetry and the zero-one law give both directions
immediately, and jump times above each fixed threshold are stopping
times. Reversal treats left limits. Uniqueness uses a continuously
distributed increment across a rational gap, and the period-two tie
has probability zero by conditioning before the terminal time.
For a bridge one may explicitly invoke terminal continuity by reversal
as in Chaumont and Uribe Bravo above. Sampling at nested uniform points
and replacing times by their ranks gives the claimed \(L^1\) convergence
and convergence of endpoints. Right averages and the separately retained
terminal value recover the càdlàg law. The size-biased expectation
convergence follows from domination by \(Q\), while on the free side
the common coupling and loss of the edge terms give independence
of the two entire arcs.
