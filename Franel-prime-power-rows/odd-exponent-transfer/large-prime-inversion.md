# A single large candidate prime from an unsigned depth-one parent

Fix an integer \(a\ge9\), \(p>a\) prime and depth one. Put \(N=ap-1,\ Q=2^{a-1}\). Use the following sufficient thresholds:
\[
 p\ge C(a),\qquad
 C(a)=\begin{cases}8a^2&9\le a<13,\\3a^2&13\le a<39,\\2a^2&a\ge39.\end{cases}
\]
For a higher integer root \(m\ge2\), \(m<a/2\) by [808](linear-integer-ceiling.md), and the block phases are real (see below). In **unsigned local parity**, normalize the central phase to \(+1\) and let \(M=L/Q^m>0\) be the resulting full parent value. Then the only possible prime for this parent sign vector and exponent is
\[
 \boxed{\displaystyle
 p=\operatorname{nearest\ integer}\left(
 \frac{1+(2/\pi)(mM^2)^{-1/(m-1)}}{a}\right).}
\]
This is a necessary condition, not an existence test. It concerns a single parent vector; distinct sign vectors can select the same prime. No statement about irrational exponents is made.

### Sharpening the real-phase threshold

The [large-prime depth-one reduction](large-prime-first-depth.md) uses \(8a^2\) to guarantee \(ap Q e^{-p/(2a)}<1\). The same proof works at the two lower thresholds above: at \(3a^2,\ a\ge13\) check \(3a^3 2^{a-1} e^{-3a/2}<1\) at 13, decreasing thereafter; at \(2a^2,\ a\ge39\) check \(2a^3 2^{a-1} e^{-a}<1\) at 39, again decreasing. The estimates follow at the endpoints already from \(e>8/3\). For fixed \(a\), \(p e^{-p/(2a)}\) decreases above these thresholds. At all three thresholds \(Qe^{-p/(2a)}<1\). Thus the outer-block differences have no vanishing nontrivial signed subset, and the cyclotomic basis forces real phase ratios as before. The odd-multiplier, signed-parity conclusion (both moments would have to be zero) also holds: now use \(m<a/2,\ p\ge2a^2\), giving \(\pi^2 N/(8m^2)>(a-1)\log2+(\log2)/m\), while \(5e^{-mp/(2a)}\le5e^{-ma}<Q^{-m}/2\). The other one-row concentration, parity and modulus arguments in that paper only require \(p>a\). In particular in even-multiplier signed parity the absolute full child is \(<3x_p^m\), \(x_p\) its binomial peak, by alternating monotonicity in the two central blocks and the geometric tip tails.

### Ordinary norm to relative precision \(O(m/N)\)

Write \(b(k)=2^{-N}\binom Nk\) and \(S_m=\sum_k b(k)^m\). The characteristic polynomial \(\sum_k b(k)e^{ik\theta}=e^{iN\theta/2}\cos(\theta/2)^N\) gives \(S_m\) as the \(m\)-fold normalized circular convolution at zero. Unwrap it into lifts with ordinary sum \(2\pi k\), all angles in \([-\pi,\pi]\); the factor \(e^{iN\sum\theta_i/2}=(-1)^{Nk}\) is retained, including the possible negative signs for odd \(N\). Set \(T=N/m\) and
\[
 B=\frac1{\sqrt m}\left(\frac2{\pi N}\right)^{(m-1)/2}.
\]
The Gaussian integral on the whole zero-sum hyperplane, normalized by the Haar factor \((2\pi)^{1-m}\) and parametrized by its first \(m-1\) coordinates, is exactly \(B\) for the integrand \(\exp[-N\sum\theta_i^2/8]\). This follows by taking independent normal variates of variance \(4/N\) and multiplying their normalizing constants by the density of their sum at zero.

Since \(\log\cos(\theta/2)\le-\theta^2/8\), the absolute total of nonzero lifts divided by \(B\) is at most \(2\sum_{k\ge1}\exp(-\pi^2 T k^2/2)<1/(100T)\): translating by \(2\pi k/m\) in every coordinate in the full Gaussian hyperplane integral gives the indicated exponential. The bound follows by the geometric majorant \(2e^{-4T}/(1-e^{-4T})\) for \(T\ge3\). The principal lift itself is at most \(B\).

For a lower bound restrict the principal lift to \(|\theta_i|\le1\). There
\(\log\cos(\theta/2)\ge\log(1-\theta^2/8)\ge-\theta^2/8-\theta^4/112\), by summing the log series and bounding its terms beyond the first. Under the Gaussian measure conditioned on sum zero each coordinate has variance \((4/N)(1-1/m)\), and hence fourth moment at most \(48/N^2\). The probability of omitting any coordinate by this restriction is at most \(48m/N^2<m/(100N)\), since \(N>4800\) in all three regimes. On the retained slice the quartic factor loses at most \((N/112)\mathbb E\sum_i\theta_i^4\le(3/7)m/N\) by \(e^{-z}\ge1-z\). This controls the true convolution from below including the subtracted absolute nonzero-lift bound.

### Tail correction and inversion

On the normalized unsigned child the exterior blocks carry signs of modulus one, two reflected central blocks having the same sign at even \(a\). Deviation from \(S_m\) is at most \(2ap\,x_p^m e^{-mp/(2a)}\) by the tip estimate in the large-prime reduction. The peak satisfies \(x_p\le\sqrt{2/(\pi N)}\) for either row parity by the central Wallis integral (normalize odd \(N\) at the next even index). Dividing by \(B\) bounds this error by \(4\sqrt{Nm}\,e^{-p/a}<m/(100N)\). For the last inequality it suffices that \(e^{p/a}>400(ap)^2\), which holds at the three threshold starts \(a=9,13,39\) by integer comparisons using \(e>2\), increases along \(p=C(a)\), and then improves with increasing \(p\) at fixed \(a\). Thus at an actual root
\[
 \left|M/B-1\right|<\left(3/7+3/100\right)\frac mN <\frac{m}{2N}.
\]
In particular \(M>0\). The assumptions give \(m/(2N)<1/2000\) (use \(p\ge8a^2\) at \(9\le a<13\), \(3a^2\) from 13, and \(2a^2\) from 39). Put \(K=(2/\pi)(mM^2)^{-1/(m-1)}\); then \(K/N=(M/B)^{-2/(m-1)}\). By the mean-value theorem
\[
 |K-N|<\frac{m}{m-1}(1-1/2000)^{-3}<3.
\]
As \(N=ap-1\) and \(a\ge9\), the claimed nearest integer is unambiguous. For example at \(a=23,m=3\), the half signs \(+,+,+,+,+,+,-,+,-,+,-,+\) give \(M=138092724692108/2^{66}\); the real prediction is about \(8538.917\), so 8539 is the only possible prime. A modular substitution still has to be made; this is not a root certificate.

[Exact checker](verify-large-prime-inversion.cjs) and [replay](large-prime-inversion.out): the endpoint constants and 416 literal signed-block binomial-moment predictions (odd and even row sizes) are checked in integer arithmetic. These regressions are not the proof of the general estimate.
