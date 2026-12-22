# Microscopic-to-macroscopic matching fixes the stationary left wave

Use the two bounded-family lattice branching-selection laws of [4311](../4311-finite-height-boundary-barrier/theorem.md). In the stationary relative shape law put \(L=\log_2N\), let \(W_t\) be the absolute additive mass, set
\[
 c_t=\lfloor\log_2(W_t/N)-2\log_2 L\rfloor,\quad
 \xi_t=\frac{W_t}{N2^{c_t}L^2}\in[1,2),\quad
 u_t(x)=2^x N^{-1}\#\{j:X_j(t)\ge c_t+x\}.
\]
We use the full no-escape local wave classification of [4348](../4348-no-stationary-left-escape/theorem.md), the macroscopic stationary weighted sine law and diffusive raw mass ratio of [4320](../4320-stationary-sine-profile/theorem.md), and the Haar phase theorem of [4321](../4321-stationary-maximum-and-mass/mass-and-phase.md).

**Theorem.** In every joint subsequential stationary limit \((u,\xi)\), the parity-resolved proper two-cycle of [4342](../4342-overlap-and-left-edge/left-edge.md) has interior *point-count* tilted slope exactly
\[
 s_{\mathrm{wave}}=\pi^2\xi\quad\text{almost surely}.
\]
Consequently the entire joint mass-centered local profile law converges and is the same for both models. To describe it, take \(\log_2\xi\) uniform on \([0,1]\), set
\[
 s=\pi^2\xi,\qquad m=\lfloor\log_2(s/(3/4))\rfloor,\qquad B=2^{1-m}s,\qquad
 r=\frac{9/B-5}{3},\quad a=rB/2.
\]
Here \(B\in[3/2,3)\), \(-2/3<r\le1/3\). Use the two alternating count profiles of 4342 with parameters \(a,B\), translated by \(m\); conditional on \(\xi\), either phase has probability \(1/2\). At each non-exceptional parameter (almost surely under the Haar law) the actual finite-\(N\) cutoff converges jointly to the support minimum of the limiting count profile. This is a full identification of the *local stationary wave*, not the next-order speed correction.

## 1. Normalize the initial weighted tails and resolve parity

For a time window starting from stationarity, use the old fixed frame \(c_0\), writing \(\widehat u_j\) for the weighted empirical upper tail in this frame, so \(\widehat u_0=u_0\). The normalized atom masses are
\[
 a_N(y)=2^y N^{-1}\#\{j:X_j(0)=c_0+y\}.
\]
They sum to \(\xi_0 L^2\), and the probability measure \((\xi_0L^2)^{-1}\sum_y a_N(y)\delta_{y/L}\) converges in probability to density \(\rho(z)=(\pi/2)\sin(\pi z)\) on \([0,1]\). This follows from the stationary sine law in the rightmost frame since \(c_0-F_0=-L+O_P(1)\) by reciprocal compactness of the rescaled mass. All original atom masses have one parity \(p\). Now
\[
 u_0(x)=\sum_{y\ge x}2^{x-y}a_N(y).
\]
For either parity class of \(x\), the normalized measure of these tails converges to \(C_p\rho(z)\,dz\), where \(C_p=4/3\) on the population parity, \(C_p=2/3\) on the other. Indeed, for each \(y\) on population parity, sum \(2^{-k}\) over \(k=y-x\ge0\) of the corresponding parity, giving the two factors. Finite \(k/L\) tends to zero and the geometric tail is uniformly negligible; this proves the assertion for bounded continuous test functions by tightness and uniform approximation on compacts. The total of all weighted tails is exactly \(2\xi_0 L^2\).

Use natural logarithms for heat and speed constants. Let \(t=\lfloor bL^2\rfloor\), with \(b>0\) fixed for now. By the raw-mass theorem \(W_t/W_0\to e^{-\kappa b}\) in probability, \(\kappa=\pi^2/2\). The frame mismatch probability \(P(c_t\ne c_0)\) has limsup tending to zero as \(b\downarrow0\): the shift of the unrounded frame is asymptotically \(-\kappa b/\log 2\), while the initial fractional phase tends to Haar. On matching frames \(\xi_t/\xi_0=W_t/W_0\). For any fixed finite coordinate, the weighted tails are bounded by \(2^x\); hence when taking first \(N\to\infty\) and then \(b\downarrow0\), replacing fixed old-frame endpoint values divided by \(\xi_0\) by the corresponding stationary mass-frame values divided by \(\xi_t\) has an error vanishing both in probability and in expectation. This assertion is only for fixed coordinates; we do not take \(x\to\infty\) until after these limits.

## 2. Upper slope bound by conditional expectation

Let \(A<0\) be a fixed integer. The conditional expectation of the next weighted tail in the old frame is at most \(P\widehat u_j\), where \(P\) is simple symmetric averaging, since clipping can only lower the offspring tail. Also \(\widehat u_j(A)\le2^A\). Iterate on \(x>A\), stopping the simple walk on reaching \(A\); for any initial cloud,
\[
 E[\widehat u_t(x)\mid\mathrm{cloud}_0]\le
 2^A+(P_A^t u_0)(x).
\]
Here \(P_A\) is the transition killed at \(A\).

For each fixed positive integer \(q=x-A\), the reflected kernel on compatible parity at \(y/L\to z>0\) satisfies
\[
 L^2 P_A^t(x,y)\longrightarrow 2q\,\partial_v p_b^{+}(0,z),\qquad
 \partial_v p_b^+(0,z)=\frac{2z}{b\sqrt{2\pi b}}e^{-z^2/(2b)}.
\]
The other parity contributes zero. This follows from the reflection difference of binomial masses at \(y-A-q,y-A+q\): telescope the \(q\) differences of step two, using
\(p_t(k)-p_t(k+2)=2(k+1)p_t(k)/(t+k+2)\) and the parity-resolved local binomial limit \(p_t(k)\sim 2(2\pi t)^{-1/2}e^{-k^2/(2t)}\) for \(k=O(L)\). The same reflection bound \(2q(y-A)t^{-3/2}\) near the lower end and local Gaussian tails for large \(y/L\) give uniform convergence on compact \(z\)-ranges including zero (with zero limiting derivative there), and a uniform bound \(L^2 P_A^t(x,y)\le C_{q,b}\) for all \(y>A\). For example when \(y-A\ge q\), telescope the differences and bound \((k+1)p_t(k)/(t+k+2)\) by \(C/t\); if \(y-A<q\) there are finitely many coordinates and the previous reflection bound suffices. Thus the normalized initial tail measure of Section 1 can be integrated against the limiting kernel, and the deterministic mass bound \(2\xi_0 L^2\) permits taking expectations.

Write \(h(b)=\int_0^1\partial_v p_b^+(0,z)\rho(z)\,dz\). Applying the kernel to the pair of consecutive targets \(x,x+1\) averages the two parity factors \(4/3,2/3\). Dividing by \(2\xi_0\), the conditional expectation bound after passage to the limit is at most
\[
 2^A+2(x+1-A)h(b),
\]
regardless of initial parity. More explicitly, the linear term is
\([(x-A)C+(x+1-A)(2-C)]h(b)\), where \(C\) is one of \(4/3,2/3\), which is bounded by the display. The continuous kernel formula and \(\rho(z)\sim(\pi^2/2)z\) at zero give \(h(b)\to\pi^2/2\) as \(b\downarrow0\), by substituting \(z=\sqrt b\,v\) and dominated convergence. Using the frame comparison of Section 1 and stationarity, every limiting law obeys for each fixed integer \(x>A\)
\[
 E\frac{u(x)+u(x+1)}{2\xi}\le 2^A+\pi^2(x+1-A).
\]
For a proper two-cycle wave its pair-averaged weighted tail has slope \(s_{\mathrm{wave}}\): in the aligned parity the tilted point counts are affine of slope \(s_{\mathrm{wave}}\) and tail summation gives slope \((4/3)s_{\mathrm{wave}}\); off parity the factor is \(2/3\). Divide the preceding expectation by \(x\) and let \(x\to\infty\) through positive integers. Fatou gives \(E[s_{\mathrm{wave}}/\xi]\le\pi^2\).

## 3. Lower slope bound from a clipped-safe heat comparison

Fix \(0<\alpha<\beta<\infty\), then choose \(b>0\) sufficiently small that \(\beta\sqrt b<1/8\). Use an integer lower endpoint \(A>0\) to be chosen and upper endpoint \(R_N=\lfloor L/4\rfloor\). Initialize a deterministic heat subsolution \(v_0\) by using \(u_0\) on the integer band \([\alpha\sqrt b\,L,\beta\sqrt b\,L]\) and zero elsewhere, and evolve \(v_j=P_{(A,R_N)}^j v_0\), with zero boundary. For all fixed sufficiently small \(b\), the convergence of the normalized weighted tail measures of Section 1 and the bound \(\rho(z)\le C z\) give, with probability tending to one, \(\sum_yv_0(y)\le C_{\alpha,\beta} bL^2\) with constant independent of \(b\). The endpoints have limiting measure zero. In what follows restrict to this event.

For \(0<x-A\le(\alpha/4)\sqrt b\,L\), all initial band sites \(y-A\) are separated from \(x-A\) by order \(\sqrt b\,L\). Reflection at \(A\), the step-two binomial differences and the local Gaussian bound, exactly as in [4348](../4348-no-stationary-left-escape/theorem.md) with length \(\sqrt b\,L\) in place of \(L\), imply the uniform-in-time bound
\[
 \sup_{j\ge0} P_A^j(x,y)\le C_\alpha (x-A)/(b L^2).
\]
Indeed, telescope \(x-A\) differences with \(k\asymp_{\alpha,\beta}\sqrt b\,L\), bound each by \(C(k+1)j^{-3/2}e^{-c k^2/j}\), and maximize over \(j\) (at \(j=0\) the separated entries are zero). Therefore \(v_j(x)\le C'_{\alpha,\beta}(x-A)\) uniformly for all such \(x,j\). Choose the fixed \(A\) sufficiently large, depending only on \(\alpha,\beta\), to have \(C'_{\alpha,\beta}(x-A)\le2^x\) for all integer \(x>A\). At \(x-A>(\alpha/4)\sqrt b\,L\), the entire initial mass \(O(bL^2)\) bounds the heat solution since the killed kernels are substochastic, and is less than the exponentially large \(2^x\) for fixed \(b\) and sufficiently large \(N\). At boundary points the solution is zero. Thus \(v_j(x)\le2^x\) throughout the domain and all times.

The actual count tail updates obey, with probability tending to one simultaneously throughout \(t=O(L^2)\) steps, \(\widehat u_{j+1}(x)\ge\min(2^x,P\widehat u_j(x))-2^x\delta_N\) for every integer \(x\), with \(\delta_N=C\sqrt{\log N/N}\), by conditional Hoeffding and a union bound over steps and the at most \(2N+1\) distinct threshold patterns. Initially \(\widehat u_0\ge v_0\), and at the two endpoints the actual values are nonnegative. Because the subsolution is below clipping threshold and both averaging and clipping are monotone and sup-norm 1-Lipschitz on the strip, induction gives \(\widehat u_j(x)\ge v_j(x)-j2^{R_N}\delta_N\). The error is \(o(1)\) uniformly through terminal time \(t\). No approximation of the actual selection by independent unselected labels is made here.

At each fixed \(x>A\), the exact killed finite-strip kernel on compatible parity obeys
\[
 L^2 P_{(A,R_N)}^t(x,y)\longrightarrow
 2(x-A)\partial_v p_b^{(0,1/4)}(0,z),\qquad y/L\to z
\]
uniformly over the initial band. To check this, use the sine expansion of the finite strip of width \(R_N-A\): on matching parity the opposite-index modes add, at fixed \(x-A\) the first sine at each fixed mode is \(\pi j(x-A)/(R_N-A)+o(L^{-1})\), and the eigenvalue powers converge to \(\exp[-b\pi^2j^2/(2(1/4)^2)]\). After multiplication by \(L^2\), the folded high-mode tail is bounded by \(C(x-A)\sum_{j>J}j e^{-c_bj^2}\), using \(\cos\theta\le e^{-\theta^2/2}\) for \(0\le\theta\le\pi/2\). This proves the uniformly convergent continuum derivative formula (the continuum Dirichlet heat kernel for generator \(\frac12\partial_z^2\)). Endpoint offsets \(A\) and the floor of \(R_N\) are fixed or bounded relative to \(L\), and do not change the coefficients.

Let
\[
 h_{\alpha,\beta}(b)=\int_{\alpha\sqrt b}^{\beta\sqrt b}\partial_v p_b^{(0,1/4)}(0,z)\rho(z)\,dz .
\]
Using the two parity factors as in the upper bound, the old-frame terminal pair average divided by \(\xi_0\) is at least \(2(x-A)h_{\alpha,\beta}(b)-o_P(1)\) for fixed \(b,x\). Brownian scaling or the Gaussian image representation of the Dirichlet kernel gives
\[
 \lim_{b\downarrow0} h_{\alpha,\beta}(b)
 =\frac{\pi^2}{2}\sqrt{\frac2\pi}\int_\alpha^\beta v^2e^{-v^2/2}\,dv.
\]
In detail, in the variable \(z=\sqrt b\,v\), the halfline derivative has \(b\partial_v p_b^+(0,\sqrt b\,v)=\sqrt{2/\pi}\,v e^{-v^2/2}\) (the derivative here is with respect to the starting coordinate). The additional upper-wall image terms and their first derivatives, after the same scaling, vanish uniformly for \(v\in[\alpha,\beta]\), since their Gaussian arguments are shifted by nonzero multiples of \(2(1/4)/\sqrt b\). Meanwhile \(\rho(\sqrt b\,v)/\sqrt b\to(\pi^2/2)v\). This proves the limit. Taking \(N\to\infty\) along the stationary joint subsequence, then \(b\downarrow0\) with fixed \(x,A,\alpha,\beta\), transferring the fixed-frame value by Section 1, proves almost surely in the limiting law that
\[
 \frac{u(x)+u(x+1)}{2\xi}\ge
 \pi^2(x-A)\sqrt{\frac2\pi}\int_\alpha^\beta v^2e^{-v^2/2}\,dv.
\]
For clarity, the lower probability bounds pass to this almost sure statement by testing below the displayed constant by any positive tolerance, using the vanishing mismatch probability as \(b\downarrow0\) and the weak subsequential convergence of the bounded coordinate pair. There is no exchange of unbounded-coordinate and large-\(N\) limits. Intersect over integers \(x>A\), let \(x\to\infty\), and then expand \((\alpha,\beta)\) to \((0,\infty)\) along countably many fixed choices (each has its own finite \(A\)). The Gaussian integral with the prefactor is one, so \(s_{\mathrm{wave}}/\xi\ge\pi^2\) almost surely. The expectation inequality of Section 2 forces equality.

## 4. Unique orbit and the actual cutoff

The proper wave classification has weighted point-count slope \(2^m B/2\), where the translated smaller minimum is \(m\) and \(3/2\le B<3\); the two phase minima are \(m,m+1\). Thus every positive slope gives exactly one translated orbit via the formula in the theorem: the half-open intervals \([(3/4)2^m,(3/2)2^m)\) tile the positive line. The marginal law of \(\log_2\xi\) is Haar by 4321. The joint subsequential law of profile and \(\xi\) is invariant under \((\mathcal F,\xi)\): the one-step mass ratio tends to one, the frame mismatch probability tends to zero, and the update error tends to zero at every finite coordinate. This swaps the two phases of a given orbit, so conditional on \(\xi\) their probabilities are equal. It gives the same unique limit law for every subsequence and for either twin. Haar has no mass on the orbit junction values \(s=(3/4)2^m\). At every other phase parameter the deterministic pretrim tail at the next intended minimum strictly exceeds one, and the tail at the next lattice site of its parity is strictly below one (4342). Uniform one-step concentration for the actual counts and vanishing frame mismatch therefore enforce the exact next minimum with probability tending to one on compact interior parameter sets. Exhaust these sets using the atomless marginal. By stationarity of the minimum/profile joint law this identifies the actual minimum in the local limit as the corresponding support minimum.

## Context and limits

This uses elementary discrete heat-kernel comparisons, the exact deterministic obstacle wave, and the previously established macroscopic stationary sine and phase theorems. Compare [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) and [Bérard–Frénais](https://arxiv.org/abs/2311.12453) for selection and moving-boundary results; the continuous-time hydrodynamic context does not identify this discrete parity-dependent stationary law. Both the parity factors and the short-diffusive-window upper and lower comparisons were independently cold-audited. This pins the entire microscopic stationary count law in its additive-mass-centered frame, not the asymptotic fine-speed coefficient.