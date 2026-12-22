# Every mass-centered stationary local limit is a left-edge wave or zero

Use either bounded-family lattice law in [4311](../4311-finite-height-boundary-barrier/theorem.md), and the parity-pure reachable invariant shape distribution used in [4321](../4321-stationary-maximum-and-mass/mass-and-phase.md). Consider actual stationary-shape evolution on the absolute integer line, write \(L=\log_2 N\) and \(W_t=\sum_j2^{x_{j,t}}\), and set
\[
 c_t=\left\lfloor\log_2(W_t/N)-2\log_2 L\right\rfloor,\qquad
 H_t^N(x)=N^{-1}\#\{j:x_{j,t}\ge c_t+x\}.
\]
The random frame is shift-equivariant, so \(H_t^N\) has stationary marginals. Coordinates \(x\) are integers.

**Theorem.** The laws of these tails are subsequentially compact in the coordinatewise topology. Every subsequential limit is almost surely either the identically zero tail, or one of the proper parity-pure deterministic two-cycle profiles of [4342](../4342-overlap-and-left-edge/left-edge.md), with an integer translation and phase. The limiting law is invariant under moving one step along its deterministic two-cycle. The mass-centered minimum is bounded from above in probability; every fixed count quantile is tight relative to the actual minimum. The identically zero case corresponds precisely to the possibility of the entire ordinary count profile escaping far left of \(c_t\), and is **not** excluded here. Neither the random distribution of phase parameters nor the fine speed is determined.

## Invariant limiting obstacle dynamics

The leading speed bound and stationary moment identities of [the companion drift theorem](theorem.md) give \(E R=O(L^{-2})\) and \(E P_2=O(L^{-2})\) for the discarded-mass ratio \(R\) and participation \(P_2\). Since the pretrim additive ratio \(U\) has conditional mean 1 and variance \(3P_2/2\), the retained ratio \(S=U-R=W_{t+1}/W_t\) tends to 1 in probability in stationarity. By the Haar phase theorem of 4321, the fractional part of \(\log_2(W_t/L^2)-\log_2N\) modulo one converges to uniform (absolute integer translations do not change this). The deterministic \(N\)-dependent rotation of the Haar limit preserves uniformity by compactness of the rotation circle. It follows from \(\log_2 S=o_P(1)\) and the vanishing probability of proximity to integer phase boundaries that \(P(c_{t+1}\ne c_t)\to0\). No independence between phase and increment is needed.

Conditional Hoeffding for the independent bounded families, followed by clipping the candidate upper tails at one, gives uniform one-step errors tending to zero in probability in any fixed frame. Thus, in the mass frame (unchanged with probability tending to one), \(H_{t+1}^N-\mathcal F H_t^N=o_P(1)\) coordinatewise where
\[
 \mathcal F H(x)=\min\{1,H(x-1)/4+H(x+1)\}.
\]
The product \([0,1]^{\mathbb Z}\) is compact metrizable. Since the map is coordinatewise continuous and the marginals are stationary, every subsequential limiting law is invariant for \(\mathcal F\). Its samples are nonincreasing tails and supported in the closed union of the two parity tail classes (in each class, differences \(H(x)-H(x+1)\) vanish off its designated parity). The finite non-zero count measures have this property by common parity in the reachable invariant shape class. Take \(H_0\) with this invariant law and iterate deterministically to obtain a stationary-in-law trajectory \(H_t\) for \(t\ge0\).

## Finite expected curvature forces period two

Define \(u_t(x)=2^x H_t(x)\), the simple averaging operator \(P u(x)=[u(x-1)+u(x+1)]/2\), and the loss \(\ell_t(x)=(Pu_t(x)-2^x)_+\). Then \(u_{t+1}=P u_t-\ell_t\). By the exact deterministic trim identity in the companion theorem, for the finite-\(N\) mass-centered tail,
\[
 \sum_x(Ph_t^{\rm w}(x)-2^x)_+
   =\frac{2 W_t}{N2^{c_t}}r_t \le4 L^2r_t,\qquad h_t^{\rm w}(x)=2^xH_t^N(x).
\]
Here \(r_t\) denotes the mean-candidate trim fraction, and the defining floor implies \(L^2\le W_t/(N2^{c_t})<2L^2\). Its expected value is \(O(L^{-2})\) by the companion theorem. Each term on any fixed finite set of \(x\) is bounded and continuous in the corresponding tail coordinates. Convergence and monotone exhaustion of these finite sets give \(E\sum_x\ell_t(x)<\infty\) uniformly for any limiting law.

Write \(\bar u(x)=Eu_t(x)\). The invariant law gives
\[
 \Delta^2\bar u(x)=2E\ell_t(x)\ge0,\qquad
 0\le\bar u(x)\le2^x,\qquad \sum_x\Delta^2\bar u(x)<\infty .
\]
Its differences are increasing, with left limit zero from the exponential left bound and finite right limit by summability. Consequently \(\bar u(x)\le C(1+x_+)\) for a finite law-dependent constant \(C\).

Let \(d(x)=E|u_{t+2}(x)-u_t(x)|\), independent of \(t\). The clipped map in weighted coordinates is pointwise 1-Lipschitz after averaging, so \(d\le P d\). We show \(d(x)=o(x)\) as \(x\to+\infty\). Use \(n=x\) (positive integer), and compare \(u_n(x)\) and \(u_{n+2}(x)\); by stationarity their expected difference is \(d(x)\). Iterate the averaging-with-loss relation backwards along an independent simple symmetric walk, stopping on exit from integers in \([x/2,3x/2]\). The boundary mean is \(O(x)\) uniformly in time and the maximal walk exit probability by \(n+2\) is \(O(e^{-c x})\), by the exponential bound for bounded symmetric increments. The discrepancy between each killed initial convolution and its free convolution is also \(O(xe^{-c x})\) in expectation, since any reached coordinate in at most \(n+2\) steps has mean at most \(C(1+2x+2)\). The cumulative expected loss within the interval is bounded by
\[
 (n+2)\sup_{y\ge x/2}E\ell_0(y)=o(x)
\]
by summability. Therefore, for either \(s=n,n+2\), \(u_s(x)\) differs from \(P^s u_0(x)\) by \(o(x)\) in expected absolute value.

The initial convolution difference has expected absolute value at most \(C(1+2x+2)\) times the \(\ell^1\) difference between the lattice walk laws at times \(n\) and \(n+2\). This \(\ell^1\) difference is \(O(n^{-1/2})\): the latter law is the former convolved with the two-step distribution on \(-2,0,2\), and a shift by two of the unimodal binomial probabilities on the parity lattice has \(\ell^1\) difference at most twice its largest atom. Hence this error is \(O(\sqrt x)\), finishing \(d(x)=o(x)\).

The nonnegative convex sequence \(d\) tends to zero at the left (bounded by \(2^x\)), and is sublinear on the right. Any strictly positive value would imply a positive secant slope from sufficiently far left and thus a positive lower bound on its eventual slope, contradicting sublinearity. Therefore \(d\equiv0\), and countably many coordinates give \(u_{t+2}=u_t\) almost surely. This proof uses only the first moment bound, not an unproved uniform exponential tail or a second moment of the weighted profile.

## Identifying all possible limits

Since \(EH_t(x)\le C(1+x)2^{-x}\) for \(x\ge0\), monotonicity and bounded convergence give right tail limit zero almost surely. At the left, along each exact two-cycle the limiting left tail must be a fixed point of the second iterate of \(s\mapsto\min(1,5s/4)\), hence either zero or one. If zero, monotonicity forces the entire tail to be zero. If one, both phase tails approach one on the far left; the next clipped mean exceeds one for all sufficiently negative coordinates, hence the tails equal one there in both phases. Thus the nonzero case is a proper probability tail with a finite lower support endpoint. The parity property and the exact classification in 4342 apply samplewise. This rules out all other mass-frame stationary limits; it does not establish that each allowed wave, or the zero tail, is actually attained.

## Actual unweighted count tightness relative to the minimum

Write \(m_t=\min_j x_{j,t}\) and \(M_t=\max_j x_{j,t}\). The mean-candidate count is exactly \(5N/4\), and all its positions are at least \(m_t-1\). So its deterministic weighted trim satisfies \(r_t\ge N2^{m_t}/(8W_t)\). It follows that \(E2^{m_t-c_t}\le16L^2Er_t=O(1)\), proving upper tightness of \(m_t-c_t\).

For \(p\in(0,1)\) fixed, let \(q_p\) be the largest integer with at least \(pN\) initial particles at or above it. Starting with these particles, follow the selected population counts above thresholds \(q_p-s\) for fixed times \(s\). All children of parents above the current threshold lie above the next one. Their independent offspring counts have mean \(5/4\) and are bounded by eight, so Hoeffding ensures that the next count before selection is at least \(9/8\) times the current count except with probability at most \(e^{-c pN}\) as long as the current count is at least \(pN\). Rightmost selection retains at least the smaller of this count and \(N\). Choose a fixed \(k=k(p)\) such that \(p(9/8)^k>1\). A union bound gives \(m_k\ge q_p-k\) with probability at least \(1-k e^{-cpN}\), uniformly in the initial cloud, while always \(m_k\ge m_0-k\).

The width \(D_t=M_t-m_t\) is stationary and finite almost surely, and \(D_{t+1}-D_t\le2\). For the truncated widths \(D_t\wedge A\), stationarity equates the expectations of the positive and negative increments; their signs are preserved by truncation and each magnitude increases to the untruncated magnitude. Monotone convergence and the one-sided increment bound therefore give \(E(D_{t+1}-D_t)=0\) with both parts integrable. Thus \(E(m_k-m_0)=k\,v_N/\log 2\) for physical speed \(v_N\), with no width moment assumption. Integrating the conditional inequality above yields
\[
 E(q_p-m_0)\le \frac{k(1+v_N/\log2)}{1-k e^{-cpN}}=O_p(1)
\]
for sufficiently large \(N\). This is tightness of every fixed count quantile after recentering at the actual minimum. For any fixed \(p>0\), the fraction of particles beyond an upper gap of size \(A\) is less than \(p\) unless \(q_p-m_0>A\); Markov's inequality and then \(p\downarrow0\) give ordinary probability-measure tightness in probability.

By this count tightness and the one-sided mass-center minimum bound, in joint subsequential limits (using the extended integer line for \(m_0-c_0\)) the zero tail occurs exactly on the event \(m_0-c_0=-\infty\): when the centered minimum stays bounded below, some finite-coordinate tail is one; when it escapes to \(-\infty\), every fixed-coordinate count tail tends to zero in probability on that branch, by tightness of \(q_p-m_0\) for each \(p\). This characterizes, rather than removes, the remaining escape obstruction.

## Scope and prior context

Compare Bérard–Gouéré's [discrete branching-selection speed analysis](https://arxiv.org/abs/0811.2782) and Bérard–Frénais's [hydrodynamic moving-boundary framework](https://arxiv.org/abs/2311.12453) in continuous time. The exact stationary mass-centered local limit reduction above uses the discrete mean obstacle map, the earlier leading stationary mass-phase theorem, and the stationary speed moment bounds. A targeted search did not identify this specific phase-dichotomy in those sources. The argument passed independent cold audits, including the heat-kernel loss estimate, the parity assertion and the possibility of zero escape. It does not compute the fine speed or establish lower tightness of \(m_t-c_t\).