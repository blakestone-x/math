# All continuum threshold exponents for the periodic Gaussian maximum relative to its initial value

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [full-alpha-prior-audit.md](full-alpha-prior-audit.md) and [geometry-audit.md](geometry-audit.md). Frozen pre-status manuscript SHA-256 643afed49f756cb6606fae9977dad1fe712abc45941ab8dd6580c8e702fd7094; candidate wording below describes its pre-audit state. The completed internal mathematical checks and the prior literature limitations are documented; no external peer review or absolute priority claim. See [priority review](priority-screen.md).

T. W. Burkhardt, G. Györgyi, N. R. Moloney, Z. Rácz, *Extreme statistics for time series: Distribution of the maximum relative to the initial value*, arXiv:0707.2753v1, §VI Eqs. (62)–(65), printed pp22–25, predict the near-origin MRHI/density-of-near-extremes exponent \(\gamma(\alpha)=(3-\alpha)/(\alpha-1)\) for 1<α<5 and −1/2 for α≥5, explicitly saying that the heuristic needs a firmer foundation (p25). This companion establishes the exact logarithmic exponent on the complete continuum range α>1, including marginal α=3 and α=5, with concrete two-sided polylogarithmic bounds for the rough-phase CDF. The preceding independently written smooth result gives even the exact pure-power constant for α>5. No claim of exact pure-power asymptotic without possible logarithmic corrections for 1<α≤5. The mechanism is a localized Cameron–Martin bump together with the stationary uniform location of the unique maximizer, not assumption of a typical local path at its maximum.

Prior provisional: exact source directly verified. Conventional direct title/exponent and persistence searches found original scaling arguments, subsequent *Order statistics of 1/f^α signals* arXiv:1109.5360 and adjacent stationary Gaussian/persistence work, but no matching all-α exponent theorem. Stationary near-extreme occupation identity is original source §VI; classical Cameron–Martin theorem, Gaussian dyadic modulus and Prékopa log-concavity credited. No settled novelty or human-reviewed claim. This is a substantial companion, not a new count of the smooth source question.

## 1. Model and theorem

On the unit circle define the real periodic Gaussian series

\(X(t)=\sum_{j\ge1}j^{-\alpha/2}(A_j\cos 2\pi jt+B_j\sin 2\pi jt)\),

where all A_j,B_j are independent standard normals. Fix any α>1; this is the continuum fixed-period source model up to a fixed positive height factor. Let \(M=\sup_t X(t)\), \(R=M-X(0)\), \(F(\varepsilon)=\mathbb P(R\le\varepsilon)\). Define

\(H=(\alpha-1)/2,\quad h=\min(H,2).\)

Then

\(\lim_{\varepsilon\downarrow0}\frac{\log F(\varepsilon)}{\log\varepsilon}=1/h,\quad
\lim_{\varepsilon\downarrow0}\frac{\log f_R(\varepsilon)}{\log\varepsilon}=1/h-1,\)  (1)

where \(f_R\) is the right-derivative version of the density, and the same density exponent holds wherever the ordinary derivative exists. Explicitly for 1<α≤5 and all sufficiently small ε,

\(c\,\varepsilon^{1/H}(\log(1/\varepsilon))^{-b/H}
\le F(\varepsilon)
\le C\,\varepsilon^{1/H}(\log(1/\varepsilon))^{1/(2H)},\)                  (2)

with b=1/2 if α≠3,5, and b=1 at α=3 or5. Constants depend on α. These bounds do not decide whether the logarithmic factors are actually present; in particular α=5 does not assert a C² path or pure square-root constant. Combined with the exact smooth density theorem for α>5, (1) yields the source's full exponent function

\(\gamma(\alpha)= (3-\alpha)/(\alpha-1)\) for 1<α<5 and \(\gamma(\alpha)=-1/2\) for α≥5

in rigorous logarithmic sense. For α>5 the stronger \(F(\varepsilon)\sim C_\alpha\sqrt{\varepsilon}\), \(f_R(\varepsilon)\sim C_\alpha/(2\sqrt{\varepsilon})\), with explicit curvature constant, was established in the preceding smooth companion. We give no continuum process at α≤1, where the unnormalized Fourier variance diverges; the weak-phase finite-grid maximum is a separate question.

## 2. Regularity and unique stationary maximizer

For α>1 dyadic frequency block estimates exactly as in the smooth companion (without differentiating) give a continuous version: the variance of each partial block at each point is O(2^{-l(\alpha-1)}), and Bernstein grid bound plus Gaussian union bound over O(2^{2l}) grid/prefix possibilities gives expected block maximal sup O(sqrt(l+1) 2^{-lH}), summable. Hence uniform convergence almost surely. For α>3, repeat with one derivative, replacing α by α−2; the resulting derivative series converges uniformly and X has a C¹ version. For α>5 the same holds with two derivatives. Stationarity follows from independent rotationally invariant sine/cosine coefficient pairs.

For completeness the maximizer is unique for every α>1, even without differentiability. Condition on all coefficients except A_1,B_1. For continuous residual path Y, the function \((a,b)\mapsto\max_t[Y(t)+a\cos2\pi t+b\sin2\pi t]\) is convex and Lipschitz on R², hence differentiable Lebesgue almost everywhere. At a differentiability point each maximizing t supplies a subgradient \((\cos2\pi t,\sin2\pi t)\), which must be the same gradient, and the circle parametrization is injective modulo one. The independent first-mode Gaussian pair has a density, proving uniqueness. By translation invariance, the unique argmax \(t_*\) is uniform on the unit circle.

Also by stationarity the source occupation identity is exact:

\(F(\varepsilon)=\mathbb E\big|\{t\in[0,1): M-X(t)\le\varepsilon\}\big|,\)   (3)

where |·| denotes normalized arc length (period one). This follows from Fubini and invariance under shifting the deterministic tested point zero.

## 3. Lower bound: modulus of continuity at the maximizer

For 1<α≤3 put l=0 and H_0=H∈(0,1]. For 3<α≤5 put l=1 and H_0=H−1∈(0,1]. Let \(Y=X^{(l)}\), which is continuous by §2. Its Gaussian increments obey

\(\mathbb E|Y(t+s)-Y(t)|^2\le
C\sum_{j\ge1} j^{-1-2H_0}\min(1,j^2s^2)
\le C'
\begin{cases}
|s|^{2H_0},&H_0<1,\\
|s|^2\log(e/|s|),&H_0=1
\end{cases}\)                                             (4)

for 0<|s|≤1/2. The first bound follows directly from the Fourier series variance; split its sum at j≈1/|s| for the second. When H_0<1, the low frequencies contribute \(s^2\sum_{j≤1/|s|}j^{1-2H_0}=O(|s|^{2H_0})\), and high frequencies same order. At H_0=1 the low sum is harmonic, giving the logarithm.

A direct dyadic chaining argument gives a finite random constant K such that, for all sufficiently small circular distances s (we may enlarge K for a fixed finite range),

\(|Y(t+s)-Y(t)|\le K |s|^{H_0}(\log(e/|s|))^b\)             (5)

uniformly in t, where b=1/2 if H_0<1 and b=1 if H_0=1. Here are details. At scale 2^{-j} the grid of 2^j points has at most 2^j neighboring increments. Their standard deviations by (4) are at most C 2^{-jH_0} (times sqrt(j+1) when H_0=1). A Gaussian union tail bound implies that, for a sufficiently large deterministic K_*, the probability some neighboring increment exceeds \(K_* 2^{-jH_0}(j+1)^b\) is summable in j. Borel–Cantelli and the finite early levels supply a finite random K_0 bounding all adjacent increments in these units. Approximate any two points at distance between 2^{-J-1} and 2^{-J} by chosen dyadic grid points at level J, at most a bounded number of adjacent grid increments apart, and refine both approximations through all subsequent levels (one adjacent difference at each refinement). By continuity the sum bounds the actual increment by \(C K_0 \sum_{j≥J}(j+1)^b 2^{-jH_0}\le C' K_0(J+1)^b 2^{-JH_0}\), proving (5). No independence among increments is needed.

When l=0, apply (5) directly at the global maximizer. When l=1, X' vanishes at its maximum, so integrating (5) for Y=X' from that point to a neighboring point gives an upper bound for the deficit by \(K|s|^{1+H_0}(\log(e/|s|))^b\), with adjusted constant (the elementary integral bound follows by \(|u|\le|s|\) and the integrability of \(u^{H_0}\) times the logarithm, or a geometric subdivision). In both cases, for 1<α≤5 we obtain uniformly near the maximum

\(0\le M-X(t_*+s)\le K' |s|^H(\log(e/|s|))^b,\)            (6)

with b as stated, and K' finite almost surely. Choose a deterministic K_1 with P(K'≤K_1)>0. On that event, if

\(r_\varepsilon=k_0\,\varepsilon^{1/H}[\log(1/\varepsilon)]^{-b/H}\)

with sufficiently small positive constant k_0 depending on K_1,H,b, then (6) ensures every point within circular distance \(r_\varepsilon\) of \(t_*\) has deficit ≤ε, for all small ε. Indeed \(r_\varepsilon^H(\log(e/r_\varepsilon))^b\le C_H k_0^H \varepsilon\) eventually. From occupation identity (3),

\(F(\varepsilon)\ge 2r_\varepsilon\,\mathbb P(K'≤K_1)\),

which is the lower bound of (2). No assertion that a typical path has exactly its usual increment scaling at its own maximizer is needed.

## 4. Upper bound: localized Cameron–Martin bump

This step supplies the complementary exponent, rather than a heuristic near-maximum local picture.

Choose a nonnegative \(C_c^\infty(\mathbb R)\) bump b_0 supported in (−1,1), with b_0(0)=1. For δ∈(0,1/4), define its periodic rescaling B_δ(t)=b_0(t/δ) on the representative t∈(−1/2,1/2], and extend periodically. Define deterministic shift

\(h_{\varepsilon,\delta}(t)=2\varepsilon [B_\delta(t)-\int_0^1 B_\delta(s)ds].\)

Subtracting the mean ensures the shift has no constant Fourier coefficient, as required by the given Gaussian process, and has no impact on maximizer comparisons.

If R≤ε, then the shifted path X+h has its maximizer in the arc of radius δ centered at zero: for any t outside the bump support,

\((X+h)(0)-(X+h)(t)=X(0)-X(t)+2\varepsilon\ge\varepsilon>0.\)

Thus, writing \(A_\delta\) for the event that the path maximizer is in that circular arc,

\(F(\varepsilon)\le \mathbb P(X+h_{\varepsilon,\delta}\in A_\delta).\)       (7)

The event can equivalently be defined by existence of a global maximizer in the closed arc, a measurable maximum comparison. Under the unshifted law it has probability 2δ by unique uniform argmax; endpoints have zero probability.

We bound the Gaussian Cameron–Martin norm of the shift. For the stated Fourier series this norm squared is the sum over j≥1 of \(j^\alpha\) times the squares of the deterministic cosine and sine coefficients (up to an irrelevant fixed common convention factor). Since b_0 is smooth compactly supported, the nonzero complex Fourier coefficients of B_δ are δ times its Fourier transform at jδ, bounded by \(C_m\delta(1+j\delta)^{-m}\) for each fixed m. Therefore, choosing 2m>α+1,

\(\|h_{\varepsilon,\delta}\|_{\rm CM}^2
 \le C\varepsilon^2\delta^2\sum_{j\ge1}j^\alpha(1+j\delta)^{-2m}
 \le C'\varepsilon^2\delta^{1-\alpha}
 =C'\varepsilon^2\delta^{-2H}.\)                          (8)

For the second estimate split at j≤δ^-1 and bound the complementary decaying power sum; the constants are uniform for δ small. Thus the shift belongs to the Cameron–Martin space. By the classical Cameron–Martin likelihood formula, its shifted law has density \(L=\exp(\mathcal N-\|h\|_{\rm CM}^2/2)\) relative to the original law, where \(\mathcal N\) is centered Gaussian of variance \(\|h\|_{\rm CM}^2\). This also follows directly from the independent Gaussian coefficient product and convergence of the square-summable score. Consequently for every q>1 and every measurable event A, Hölder yields

\(\mathbb P(X+h\in A)\le \mathbb P(X\in A)^{1-1/q}
       \exp[(q-1)\|h\|_{\rm CM}^2/2].\)                    (9)

Take \(s=\log(1/\varepsilon)\), \(\delta=\varepsilon^{1/H}s^{1/(2H)}\) and \(q=s\) for ε sufficiently small (so q>1, δ<1/4). Equation (8) gives \(\|h\|_{\rm CM}^2\le C/s\). Also \((2\delta)^{-1/q}\le C_H\) since \(|\log(2\delta)|\le C_H s\). Therefore (7)–(9) give

\(F(\varepsilon)\le (2\delta)^{1-1/q}e^{Cq/s}\le C'\delta
 =C'\varepsilon^{1/H}s^{1/(2H)},\)

as asserted in (2). This upper bound is valid for every α>1, though for α>5 the already proven exact parabolic result is stronger. Its proof only uses stationary uniform argmax, the Fourier Cameron–Martin norm, and a local deterministic bump. For 1<α≤5 the lower and upper bounds in (2) match their logarithmic exponent, proving the first limit in (1).

## 5. Actual density exponent, not merely a CDF statement

By the same finite-grid Gaussian convexity argument as in the smooth companion, F is log-concave: for each finite grid the event \(X(t)-X(0)\le\varepsilon\) at all grid points is a convex system jointly in Gaussian coefficients/values and ε; Gaussian log-concavity (Prékopa) gives log-concave probability in ε. Nested dense grids decrease to the continuum event by continuity, preserving log-concavity in the limit. Hence \(\log F\) is finite concave on (0,∞), since the lower bound gives positivity, with finite one-sided derivatives and local Lipschitzness. F is locally absolutely continuous there, and F(0)=0 by (2) (or unique uniform argmax). Its right derivative gives a density version, with the usual density equal to it almost everywhere.

Let p=1/H and write \(\log F(\varepsilon)= (p+o(1))\log\varepsilon\) from (2). For fixed η in (0,1), consider concavity's forward secant from ε to \(\varepsilon^\eta>\varepsilon\): the right (and left) derivative of log F at ε is at least

\([\log F(\varepsilon^\eta)-\log F(\varepsilon)]/(\varepsilon^\eta-\varepsilon)
 = [p(1-\eta)+o(1)]|\log\varepsilon|/\varepsilon^\eta.\)

For fixed ζ>1, the backward secant from \(\varepsilon^\zeta\) to ε bounds either one-sided derivative above by

\([\log F(\varepsilon)-\log F(\varepsilon^\zeta)]/(\varepsilon-\varepsilon^\zeta)
 = [p(\zeta-1)+o(1)]|\log\varepsilon|/\varepsilon.\)

Thus both derivatives are eventually strictly positive and their log exponents equal −1 by taking η↑1 (the signs in dividing by the negative \(\log\varepsilon\) reverse inequalities). The chain rule for the positive F gives a density \(f_R=F(\log F)'_+\) with logarithmic exponent p−1, as claimed. At α>5 the exact asymptotic in the smooth companion already provides p=1/2 and density exponent −1/2. At α=3 and α=5 the preceding bounds prove the source exponents 0 and −1/2 respectively without affirming the neglect of possible logarithmic corrections.

## 6. General mechanism and precise scope

The upper argument is reusable for any stationary Gaussian field on a compact homogeneous space with almost surely unique maximizer and available localized Cameron–Martin shifts: the random maximizer event has probability equal to the target region's invariant volume, and a shift bump of height exceeding ε makes any ε-near-max event at its center imply an argmax in that region under shifted law. A bound on shift norm and Hölder then supplies an upper near-gap estimate. We have established it completely for this Fourier model and stated no abstract universality without verifying its regularity, shift norm and uniqueness assumptions.

The main achievement here is the full power exponent in the sense of (1), not a finite positive exact coefficient for rough α. The previous smooth theorem proves such a coefficient for α>5. The discrepancy between power exponent and exact asymptotic equivalence matters in critical logarithmic cases and remains open here. In particular the quoted heuristic's pure \(\sim\) power law is not claimed established for 1<α≤5; the exponent is. No finite-grid rough-phase order statistic joint laws are asserted.