# Independent audit of the deduction response

26 December 2026

I checked the theorem in Multiplier/response.tex against the fixed-mean holomorphic construction and the Fourier constraint in the preceding sections. I found no mathematical gap in the countable-exception statement, the differentiation argument or the infinite-dimensional response. The proof works for a fixed mean \(m>1\) and the specified spacings with a strictly positive initial deduction of finite logarithmic moment, including essential infimum zero in the exponential input model. It does not require an ordinary first moment or an exponential moment of the base deduction.

## Model and quantifiers

The additional geometric random variable is positive and has finite logarithmic moment for \(0\le b<1\). In the lattice case every positive integer is an allowed deduction because the spacing is the reciprocal of a positive integer. Independent mixing changes the survival transform to exactly the given affine mixture. For each perturbed real law, there is some initial conditional mean giving an interior transition, by choosing it between \(\max(d,\sigma/m)\) and \(\sigma\). The outgoing curve and its normalized energy are independent of the particular starting mean. In the normalization of analytic.tex, write \(P(t)=m^{-t}f(t)\). Then
\[
 \mathcal H(u)=m^{a_0}P(a_0-u),\qquad a_0=\tau_{\rm in}+\chi\log\alpha.
\]
Thus the conclusion about the Fourier support is simultaneous over all interior transitions for each single perturbed law. No regularity of the incoming time as a function of that law is required.

Given an original interior transition at a fixed starting mean, \(s_0<\sigma\) and a strict crossing of \(\sigma\) in finite time at \(p=1\) both persist for all small enough mixture weights at fixed \(b\), by the implicit root and finite-step continuity. This proves the stated preservation in the sense of a still-interior transition. The countable exceptional set of weights cannot fill an interval adjacent to zero.

## Analyticity and coefficient extraction

At a fixed real mixture the critical Laplace argument is strictly positive and the derivative of the defining equation in the root is nonzero. On compact subsets of the right half-plane the base transform and all required derivatives are holomorphic, including for heavy tails. The geometric transform is jointly holomorphic locally for \(|b|<1\) there. Consequently the root, the scaling constants, the trial-point equation and the finite iterations depend holomorphically on both parameters. The rescaled map retains its normalized first two coefficients. This gives locally uniform summability of the negative-time trial errors by the estimates in analytic.tex.

For positive times the offspring mean remains real and fixed. In the scaled disk of allorders.tex the Laplace arguments satisfy \(\Re r_j>0\), \(|r_j|\le C m^{-j}\). The absolute deviation of the mixture transform from one is bounded locally by
\[
 C_1\mathbb E\min(2,C m^{-j}Z)+C_2 m^{-j}.
\]
Indeed the geometric transform minus one equals \((e^{-r}-1)/(1-b e^{-r})\), whose denominator is bounded away from zero locally in \(b\). The series is summable by the logarithmic moment assumption. This verifies local uniform holomorphic convergence also at the positive end. For a fixed deterministic replacement \(L\), the bound has a constant depending on \(L\), which suffices at this step. Compact time intervals can be covered by finitely many neighborhoods. Cauchy's formula therefore permits taking mixture derivatives, Taylor coefficients and time integrals in the stated limits, including derivatives at zero mixture weight and at \(b=0\).

At finite cutoffs, first differentiation in the mixture is linear in the perturbation of \(Q\) and its derivatives. This includes the root, both coordinate scalings, the normalized time and the derivative through the trial point. The base point at zero mixture weight has no \(b\)-dependence. Dividing the perturbation direction by \(1-b\) gives
\[
 \frac{e^{-r}}{1-b e^{-r}}-\frac{Q(r)}{1-b}
    =\sum_{L\ge1} b^{L-1}(e^{-Lr}-Q(r)).
\]
Linearity proves the coefficient identity at finite cutoffs. Passing first through the negative limit and then through the positive limit is justified by the holomorphic convergence above. In particular this does not assume an exchange of an infinite sum over replacement costs with a derivative of the full energy. A hypothetical finite-dimensional span of the \(A_b\) is closed in the uniform norm, so the coefficients at zero also belong to it by taking one-sided difference quotients and limits.

## The remote-cost limit

For fixed \(c,y\) the two integer replacement costs are positive and strictly ordered for all sufficiently large \(N\). In the difference of the first variations the two terms \(-Q\) cancel. Every Laplace argument of the reference outgoing trajectory up to time \(t\in[0,1]\) lies in a fixed compact subinterval of \((0,\infty)\), since \(s\) there ranges from \(\sigma\) to a finite upper bound. The perturbation \(D_N\) and its derivatives tend to zero uniformly on a complex neighborhood of that interval. Thus the auxiliary signed perturbation \(Q+\zeta D_N\) is admissible for the local holomorphic construction on a fixed complex disk in \(\zeta\), even though it need not represent a probability law. The trial-point errors are uniform in large \(N\) on that disk. One can first truncate the distant past uniformly, pass to the limit in the remaining finite composition, and then remove the cutoff. Cauchy's formula yields vanishing variation of the time-\(t\) state. This step includes the change in the time normalization.

At positive times the scaled means \(m^{-j}u_j(t)\) decrease to the positive continuous \(f(t)\), hence converge uniformly on \([0,1]\). Averaging gives the same uniform limit for \(m^{-j}s_j(t)\). In particular \(r_j\asymp m^{-j}\), \(m^jr_j\to1/f(t)\), and \(\inf Q(r_j)>0\). Differentiating the logarithm of the mean gives the exact two forcing terms in the manuscript. The direct term is bounded by a constant times \(\min(m^{N-j},\exp(-c_0m^{N-j}))\), by the mean value theorem and the size of the smaller replacement cost. This bound is summable in the shifted index \(j-N\).

The feedback coefficient multiplying \(m^{-j}\dot s_j\) is bounded by a constant times \(\mathbb E[m^{-j} Z\exp(-c_0m^{-j} Z)]\). For each fixed \(Z\), put \(v_j=m^{-j}Z\). Terms with \(v_j\le1\) are bounded by \(v_j\), while terms with \(v_j>1\) are bounded by \(C/v_j\). Both geometric sums are bounded independently of \(Z\), so Tonelli gives an absolutely summable majorant for the feedback. Since \(m^{-j}\dot s_j\) is bounded by a constant times the initial variation plus the previous running maximum of \(|\dot u_l/u_l|\), the product of one plus these summable coefficients bounds the running maximum uniformly in \(N\). For fixed \(j\) both variations tend uniformly to zero by the initial-state limit and the recurrence. The feedback sum therefore tends uniformly to zero by dominated convergence.

The energy derivative at each fixed \(N\) is the limit of the scaled mean derivatives by the earlier holomorphic convergence. No uniform holomorphic neighborhood for the whole positive-time energy as \(N\to\infty\) is needed. At \(j=N+k\) the two exponents converge to \(cym^{-k}/f(t)\) and \(ym^{-k}/f(t)\), with the integer roundings contributing \(o(1)\). Extending the direct forcing by zero outside its index range allows dominated convergence in \(k\). This proves the stated uniform limit with the denominator \(m^{-t}f(t)\).

## Infinite-dimensional span and exceptional sets

The periodized summands have absolutely summable suprema on each compact interval. The Mellin integral at a nonzero Fourier frequency is absolutely convergent because the difference of exponentials vanishes to first order at zero. Integration by parts gives \(\Gamma(1+s)(c^{-s}-1)/s\) before the factor \(1/\log m\), with \(s=-2\pi i l/\log m\). No boundary term survives, and irrationality of \(\log_m c\) excludes cancellation for every \(l\ne0\).

The real translates of this function cannot lie in a finite-dimensional subspace. In its complexification, integration of the continuous translates against each Fourier character would put the corresponding nonzero multiple of every harmonic in that same closed subspace. The shift \(f(t+1)=m f(t)\) and continuity imply that \(-\log_m f(t)\) ranges through a full period on \([0,1]\). Composition is therefore injective on periodic continuous functions, and multiplication by \(m^{-t}f(t)>0\) preserves linear independence. As \(y>0\) varies, the remote-cost limits give all translations composed and multiplied in this way. They lie in the closed span of the responses by the coefficient argument. This contradicts finite dimensionality.

Finally, for each cutoff \(J\) there must be a frequency beyond \(J\) whose coefficient on \(A_b\) does not vanish identically. Otherwise Fourier uniqueness would place every response in the same finite-dimensional space of trigonometric polynomials. The selected coefficient is real analytic in \(b\), so its zeros in \((0,1)\) are discrete. Removing the countable union over \(J\), the corresponding coefficient of the perturbed normalized energy has nonzero derivative at zero mixture weight for every selected frequency. It is analytic along the whole mixture interval, so for each such \(b\) another countable union of zero sets suffices for the weights. The order of these quantifiers is exactly the one in the theorem. The first part of the preceding Fourier constraint then excludes local Gevrey order three with no extra deduction assumptions.
