# Review of the stable windows, marked paths and boundary measure

26 December 2026. I checked the 431-line stablewindow.tex, 205-line
irregularwindow.tex, 306-line stablemarks.tex, 83-line stableghp.tex
and the accompanying 136-line irregulartree.tex. I found no blocking
gap in these versions. I rederived the measure entrance argument and
the unsplit branch mixture before reading the corresponding proofs.
I contributed the infinite-product coefficient asymptotic used in the
critical correction, and later supplied a converse to the near-critical
survival implication. These contributions require separate review.

## Stable windows

**Lines 62–153.** Under the mixture assumptions the two laws remain
ordered and their nonnegative tilted tail difference is transported by
a convolution kernel followed by killing at zero. Its first shifted
moment is \(|\Delta_j|/a^2\). On a short block without jumps the initial
index must exceed the number of steps minus one. This costs at most
\(C_\theta\varepsilon_j/(j+1)\). The total product weight of paths
with at least one jump is \(O(\theta)\), uniformly for the temporary
bounds on the two products. The target weight at \(j-\lfloor\theta j\rfloor\)
is comparable to that at \(j\), with bounded constants for
\(\theta\le1/4\). The induction therefore works also when \(r<1\)
and the weight is decreasing. Summing logarithmic differences uses
\(\sum_{i\le j} b(i+1)/(i+1)\lesssim b(j+1)\) for \(r>0\).

The compensated expansion at scale \(R\) has linear term
\(g_j^a\widehat D\) and quadratic numerator
\(g_j^{a-1}(\widehat D-s\Delta_j)^2-s^2g_{j+1}\).
For the divided frequency difference the bracket is
\((u_d-u_s)(u_d+u_s-2\Delta_j)\), bounded above by
\(2|\Delta_j|u_s\). Thus after summing the defect terms cost
\(O(\varepsilon_j R^{-1}\sum_{i<j}\widehat D_{i,R}(s))\).
The cubic Taylor remainders contribute at most \(C b_j/b(R)\)
by the same sum of reciprocal products as at criticality. The initial
uniform tail equivalent needed here is only an upper bound, since the
positive sites are multiplied by \(p/p_c\). The exponent
\(\min(3r/4,1)\) first follows by boundedness of \(u_s\).
If \(r>4/3\), integration against \(\min(1,k/R)\) with the first tail
bound costs \(O(((i+1)/R)^{1/2})\), giving the stronger exponent
\(3r/4\le3/2\). Thus every stated \(1+\delta\) moment is available
for \(\delta=r/8\). The increment estimate for \((k+y)^{1+\delta}\)
uses \(0<\delta<1\) and follows by separating \(y\le k+1\) and
\(y>k+1\). The additive remainder after division by the product
sums like \(\sum_{i\le j}(i+1)^{\delta-1}/b(N)\); multiplication
back gives \(O(\varepsilon_j(j+1)^\delta)\) as required.

**Lines 155–209.** The stopped envelope still has mass \(O(1/l)\)
and bounded first moment. Its upper tail at \(R\ge4l\) is bounded by
\(C l^\eta/R^{1+\eta}\) using the improved first-moment tail at the
stopped time. For the two marks the powers before the small thresholds
are \(2\eta-9r/8=3r/8\) and \(1+\eta-9r/8=1-3r/8\), strictly positive
up to \(r=2\). Thus the large total sibling event is controlled without
a local input assumption. The smooth input is needed at this stage for
the complementary event. For fixed \(t>0\), the ratio
\(b(\lfloor Nt\rfloor+1)/b(\lfloor N(t+x)\rfloor)\) tends to
\((t/(t+x))^r\) uniformly on bounded spatial intervals. This gives the
stated density bound on the full half-line by increasing the spatial
cutoff. It also gives uniform smallness of the translated initial
term \(O(u^r)\) on any compact time set away from zero. Convolution
of two bounded integrable densities extended by zero is continuous
by translation in \(L^1\). The resulting integrated source is jointly
continuous by dominated convergence even with merely measurable
time dependence of representatives. Uniform approximation by these
continuous terms yields the continuous solution.

**Lines 211–263.** I checked the entrance uniqueness proof allowing
signed measure differences, as required in the irregular case.
The time-dependent positive evolution on \([u,2u]\) is defined by
iterated shifts and convolutions. Its mass is \(O(u^{r-1})\) and
its first moment obeys \(M'=k_0M+(k_1-1)\|U\|_0\). The error relative
to multiplication of the initial first moment by \(2^r\) is
\(O(u^{2r})\). If the limsup of the rescaled first absolute difference
is positive, along a maximizing sequence the two signs both have
mass at least a constant times \(u^{r-1}\) on a common compact
rescaled interval. One jump with the critical kernel places a common
density \(c u^{r-2}\) on a second such interval. The total variation
cost of restoring the true kernel there is \(O(u^{2r-1})\), which
is smaller than the overlap mass by a factor \(O(u^r)\) even when
\(2r<1\). The first-moment overlap therefore contradicts maximality.
Restarting at a fraction of the current time bounds the rescaled
zeroth moment by the rescaled first moment. The doubling estimate
with this zeroth moment as a factor then absorbs the remaining error.
The local lattice upgrade for smooth input uses the same early bound
and product integration, including the endpoint \(x=0\).

**Lines 265–336.** The triangle closes under the shifted convolution.
When width \(R\) is extended to \(2R-D\), at each integration time
\(w\) the smaller argument has size at most
\((2R-D-(w-u))/2\le R-(w-u)\). One factor is thus known, and the
time-ordered exponential series solves the extended linear equation
over the original time interval. Repeated enlargement works since
\(R>D\). If the space-time mass in a strip near zero were finite up
to a finite maximal time, the Gronwall estimate on width \(2\rho\)
would bound the solution through width \(\rho\). A short uniform
restart and enlargement contradict maximality. A bounded boundary
value also forces continuation by transport positivity, as verified
in [spectral-review.md](spectral-review.md).

The cone comparison discards the zero probabilities only in the
positive-site recursion, where all coefficients are nonnegative
and increasing in \(p_j\). The scaling of the discrete quadratic
term is \(1/(2N)\) times convolution with mesh \(1/N\). Each higher
arity costs \(O(N^{-2})\) or less on bounded balls. The sampled
mild solution has local error \(o(1/N)\) by uniform continuity.
The cone is closed under inputs because their sum is at most \(K_j\)
when the output is at most \(K_j-1\). If an input exceeds \(K_j\),
the total is bounded by \(m\) times the sum of those exceeding it.
Otherwise a large output requires total input at least \(K_j\).
There are \(O(N^m)\) such input tuples, each with probability at
most \(C m^{-K_j}\), and output \(O(N)\). The resulting recurrence
has multiplier \(m^2\) over at most \(T'N\) steps and cutoff loss
at most \(T'N+1\), so \(R>3T'+3\) suffices. Restoring the actual
zero probabilities costs \(O(N^{-2})\) per step and does not change
the limiting conclusion.

**Lines 338–431.** Monotonicity is recovered from the ordinary
upper tails rescaled by \(m^k\), whose geometric sum factor is
\(m/a\). This is important since ordinary stochastic domination
alone does not compare site probabilities. Dilation follows from
the entrance moments and uniqueness. The scale
\(c_1=(t+x+y)/(t+x)\) indeed keeps the transported starting time
at least \(t\) when \(0\le y\le x\). A floor \(64/R^2\) then
amplifies by at least four each time the spatial width halves.
A global solution would satisfy \(x^2 V(t,x)\le256\).
For an exponentially damped first moment this bound justifies
the identity \(M'=sM+(M-1)B\) by testing with \(x e^{-sx}\).
The excess of the first moment at small time for \(\lambda>0\)
makes \(M>1\) possible for some \(s>0\). Exponential increase,
then the quadratic differential lower bound, contradict global
existence. This independently agrees with the spectral criterion.
For the lower bound on free energy the diverging space-time
strip mass times the positive critical lower bound yields the
required uniform floor away from zero. The subsequent single-input
comparison loses at most a factor \((1-2K/R^2)^R\to1\).
Two blocks of length \(R\) thus suffice before sending \(R/N\)
to zero after the scaling limit.

## Irregular windows

**Lines 24–87.** Vague compactness on the open half-line needs no
single-site estimate at the origin. For the missing boundary layer,
the single positive input bound reads \(f_j(k)\le C f_{j+k-1}(1)\)
up to the doubled stopping horizon. For fixed \(k\) these terminal
indices are distinct as \(j\) varies. The sum of their probabilities
is \(O_u(1/N)\) on a compact time interval, so summing to
\(\epsilon N\) gives exactly the claimed \(O_u(\epsilon)\)
time-averaged loss. This removes both possible small inputs in the
quadratic convolution before taking the limit. For a compact test
away from zero no large input can enter the bounded translated support.
The signed uniqueness argument above applies to the resulting finite
measures. After identification, restarting at \(t-\gamma\) costs
\(O_t(\gamma)\) in nonlinear inputs, and the remaining translated mass
converges to the mass of \([\gamma,\gamma+\epsilon]\) at that earlier
time. Taking limits in the specified order eliminates boundary
concentration even at a single time.

**Lines 89–126.** Shifts and convolution on shrinking cones respect
the interval norm because translated intervals intersect the original
cone in intervals. For positive measures this norm is the entire
mass, so the polynomial Lipschitz bounds on a fixed ball are justified.
For the actual zero probability the layer-cake formula with the
decreasing test \(m^{-Nx}\) costs at most the interval error and
\(O(1/N)\) from the reference density. The extra factor \(1/(aN)\)
from the measure normalization is essential. The earlier tail
argument starts here with just \(g_{j_0}=O(1)\), sufficient because
\(\sup_{k>K} k m^{-k}\le C K m^{-K}\) for large \(K\).
The error recurrence is then stable over \(O(N)\) steps.

**Lines 128–205.** The two retained terms of the restarted model are
dominated at every positive site by the actual update of its current
law, since its positive support stays above \(R/2-h\) and the total
tilted positive mass is \(O_t(1/N)\). Thus reassigning missing
probability to zero preserves stochastic domination. The first merge
at time \(i\) has labels summing to \(k+h+i\) and coefficient at least
\((a/4)c_N^{2h}\), since the exact power is \(h-1+i\).
The chosen square of labels has side \(h/3\) and all its points select
an integer \(i\) in \([0,h-1]\) for large \(h\). Cumulative convergence
gives the lower bound uniformly over these intervals. Their mass is
of order at least \(M\rho/(aN)\), so the choice of \(M\) may depend
on \(\rho\) before taking \(N\to\infty\). This produces the required
consecutive sites and the escape estimate. The final local argument
splits small shifts at \(\gamma K\). The first part vanishes by the
small-range test and the remaining bound \(C b_j/(\gamma b(K))\)
after scaling tends to zero when \(j/K\to0\) at fixed \(\gamma\).
This order of cutoffs avoids assuming any uniform local estimate for
the initial coefficients themselves.

## Stable marks

**Lines 45–135.** The negative exponent requires taking absolute
differences. For \(d=\widehat g_j<g=g_j\), the second term in the
identity for \(U_{j+1}\) lies between
\(g d^{a-1}(g-d)\) and \(g^a(g-d)\). Together with
\((U_j-D_j)d^a\) this gives precisely the quoted two-sided bound.
For positive exponent the inequalities of the critical marks section
apply. The short-block proof allows each zero coefficient to exceed
one by \(O(1/(j+1))\), so the resulting finite product on the block
is bounded. The signed defect satisfies
\(\widehat\Delta_j=\operatorname{sgn}(\theta)(aU_j-mD_j)\).
It need not obey the unmarked defect recursion. The expansion uses
only the next first moment, which is
\[
 \widehat M_{1,j+1}=\widehat g_j^a\widehat M_{1,j}
          -(\widehat g_j^m-\widehat p_j^m)/m .
\]
This confirms the linear compensation and the coefficient
\(-s^2(\widehat g_j^m+a\widehat p_j^m)/m\) in the quadratic bracket.
The latter cancels, so the earlier tail proof goes through with the
pointwise defect bound. The estimate \(\widehat p_j\ge c>0\)
follows from fixed-index convergence and the uniform difference
bound. The positive-site mass telescope then gives the held-site sum,
and the fixed unmarked all-zero term gives the required estimate on
\(\sum|\widehat p_j-1|\).
For interval continuation the reference mass of one site is
\(O(1/N)\) in scaled units. Undoing scaling costs another \(1/N\).
Thus the one-step delay in the error from \(\widehat p_j\) gives
a running-maximum Gronwall recurrence, and the first step uses
\(o(1/N)\) directly from the earlier cumulative limit.

**Lines 137–197.** All positive inputs in the largest-child formula
remain nonnegative and normalize by \(\widehat g_j\). In the truncated
product one must account for constant terms above one. Their product
is bounded by the summed boundary estimate. The local proof thus
applies under the same small-range hypothesis. The omitted unscaled
tail on a shrinking cone has multiplier at most \(m3^{m-1}\) while
the total marked unscaled mass stays below three. Increasing the
initial width independently of \(N\) makes this bound exponentially
small for the whole fixed time interval, preventing exit. The
zero-coefficient difference has limit
\(V^{\lambda_h\theta}(1,0)-V_r(0)\) after multiplying by \(an^2\);
the positive sites add the geometric factor \(1/a\), yielding
\(m/a^2\) in the unconditioned formula. The open event has probability
\(1-p_{n-1}^m\), giving the same conditional transform at mass zero.
Convergence on a real neighborhood with an upper positive exponential
moment gives moment convergence and the claimed derivatives.
For the limit at large negative parameter, monotone comparison and
dilation give a self-similar density dominated by the critical one.
Its constant first moment is strictly below one by comparison at a
small time with parameter \(-1\). Integrating the shift loss and
convolution gives \(M_1'=M_0(M_1-1)\), so the density vanishes almost
everywhere. The pointwise mild equation then recovers zero at every
point by varying the initial time. This proves strict positivity of
the limiting normalized count under the small-range test.

**Lines 199–306.** I checked specifically the claim with an infinite
correction. On the shrinking spatial cone the cumulative mass relation
controls intervals of held sites even without local convergence.
The integral of the profile to the moving endpoint is Lipschitz by
the mild equation, since transport loses mass only at the lower
boundary and the source is bounded on this cone. This gives the
required signed product change \(O_\epsilon(1/n)\) over late times,
while the maximum site is \(o_\epsilon(1/n)\).
At early times an absolute comparison of the two coefficient products
could fail for rare large atoms. The comparison actually made is
relative. For the bound on \(D(j)\), along \(j\to\infty\) and
\(j/n\to0\) the critical and marked input measures on bounded rescaled
time intervals at scale \(j\) differ by \(o(1)\) in total variation
after scaling. Squeezing the time sum between characteristic endpoints
gives the same limit for the marked and unmarked kernels. Their
coefficient differences have a fixed sign, so any subinterval of this
range also has vanishing error. The stopped tail and mass envelopes
handle the earlier and later blocks. Bounded \(j\) are covered by the
sum of all \(D(j)\). After telescoping the products, separate \(j\le h/2\)
and \(j>h/2\) as in the manuscript. The resulting error is uniformly
small relative to \(b(h+1)/(h+1)\), which is bounded by a constant
times \(R_\infty(h)\). Hence the final error
\(o(1+C(K)_+)\) is sufficient even for \(C(K)\to\infty\).
The limit there has transform one, as it must for zero mass.

## Stable measured trees and irregular mixing

For stableghp.tex the finite-cut and consistency argument uses regular
variation at each fixed remaining fraction. Conditional distributions
of the normalized count are continuous in the initial mass, as seen
from their Laplace transforms. At \(r=2\) the earlier variance proof
applies after the normalization change. For \(r<2\), the lower tail
bound on \(V_r\) follows by taking a smooth reference input and
restricting the total sibling shift to \(K/4\). Its mean is \(n\),
so this event has probability at least \(1/2\) when \(K\ge8n\).
The designated input stays larger than all siblings throughout.
This gives the uniform power lower bound. Dilation of the small-time
upper bound for the perturbed continuum profile therefore yields a
uniform positive exponential moment for \(W_r(y)\) over every \(y\).
Splitting convolution at \(x/2\) bounds the split rate by
\(C/(1-s)\), giving a polynomial first-moment bound for particle
counts. Truncating the second moment at \(B\) then gives
\(B u^r\mathbb E W+C_\theta u^{2r-C}e^{-\theta B/2}\).
Taking \(B=1+C'\log(1/u)\) makes variances summable along dyadic
cuts. Each earlier labelled weight is a sum over a subset of cut
descendants, so the same estimate controls the projected conditional
means. Countable intersection and projection give the asserted weak
limit and the rooted measured-tree convergence.

For irregulartree.tex the probability of no split to the cut telescopes
to \(A_l f_h(K-h)/(A_h f_l(K-l))\). With \(J=ac/z^2\) the limit
is exactly the ratio \((v_u+J)/(v_t+J)\) evaluated along the same
characteristic. For a split at child height \(i\), the ordered labels
satisfy \(i=B_1+B_2-K\), \(k_1=K-B_2\), so the area Jacobian has
absolute value one. The late product argument gives the claimed
split density and total weight. The critical correction and weak
profile imply that \(\sum|C(B)|=o(n)\) on every compact rescaled
positive label interval. Each exceptional child label set therefore
costs \(o(n)\) under the bound \(1+|C(B)|\). Since each ordered pair
can occur only once, exceptional labels have vanishing split weight.
Thus all post-split branches use the regular law. At an unsplit cut
the marked count mixture weights cancel the numerator \(v_u+J\),
leaving the extra unsplit segment with zero projected mass. Stopping
at bounded branching generation gives tightness by nonexplosion of the
limit, and the zero-child union bound is \(O_u(M/n)\) before a fixed
population bound \(M\). This validates the removal of both cutoffs.

For the last two conditionings the \(k>3\log_m n\) tail contributes
\(O(n^{-3})\) by bounded tilted mass, negligible by the universal
lower limit. In the finite-\(n\) comparison the expression
\(V_r(0)/(an^2 f_n(k))\) may exceed one by \(o(1)\). It can be
clipped to one to make it literally a mixture weight, without affecting
the limiting computation. The zero-root event with one positive
child has probability \(p_{n-1}^a f_{n-1}(1)\), giving the stated
additional term and factor \(m\). This last clipping convention is a
presentation point, with no effect on the theorem.
