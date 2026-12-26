# Smooth periodic Gaussian signals: exact threshold density and curvature-driven order statistics

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [smooth-prior-audit.md](smooth-prior-audit.md) and [geometry-audit.md](geometry-audit.md). Frozen pre-status manuscript SHA-256 febf681244ac23c6bfc3ea6d5818db770b6f82d9ce79f84cb544fe0f7c8a92ea; candidate wording below describes its pre-audit state. The completed internal mathematical checks and the prior literature limitations are documented; no external peer review or absolute priority claim. See [priority review](priority-screen.md).

Two related source predictions in the smooth phase are resolved rigorously here. T. W. Burkhardt, G. Györgyi, N. R. Moloney, Z. Rácz, *Extreme statistics for time series: Distribution of the maximum relative to the initial value*, arXiv:0707.2753v1, §VI Eq. (65) printed p24 and discussion p25, predict the near-zero density exponent −1/2 for 1/f^α signals with α≥5, based on local parabolic geometry. We prove the exact density asymptotic (including finite strictly positive constant) for every fixed α>5, rather than the marginal α=5 or rough phase. The related N. R. Moloney, K. Ozogány, Z. Rácz, *Order statistics of 1/f^α signals*, Phys. Rev. E 84 (2011)061101, DOI10.1103/PhysRevE.84.061101, arXiv:1109.5360v1, intro Eqs. (1)–(2) and §IV, predict that in this smooth phase the mean kth gap is proportional to k and the spectrum to k². We prove exact constants uniformly along every sublinear rank sequence, and the joint fixed-rank grid law, for their actual Fourier-truncated sampled process. These are neighboring source results, not the previously developed weak-correlation α<1 maximal-height rate. The source scaling heuristics and stationarity identity of near-extreme density with MRHI, classical Gaussian regression/Bulinskaya/Prékopa, and elementary local curvature geometry are credited.

Priority provisional. Live exact source IDs 0707.2753 and 1109.5360 yielded no matching repository proof; previous 0610463 weak-alpha program is distinct and credited. Conventional direct searches found both source papers, prior α=2,4,∞ exact special cases therein and related smooth Gaussian maximum density and Rice methods; no exact general α>5 near-gap density constant or full grid law located. No settled novelty, human review or Lean label.

## 1. The continuum model and main results

Use time period one and write

\(X(t)=\sum_{j=1}^\infty j^{-\alpha/2}(A_j\cos 2\pi j t+B_j\sin 2\pi j t)\),

with all coefficients independent standard real Gaussian. A fixed positive prefactor for all coefficients may be added; all results scale with this height factor. This is the same power-spectrum Gaussian process as the sources, with zero mode irrelevant to relative heights. The source's actual period T and action normalization can be restored by time change t→t/T and multiplying heights by their fixed unit-period factor times \(T^{(\alpha-1)/2}\). Fix α>5. Let \(M=\max_{t\in\mathbb R/\mathbb Z}X(t)\), \(t_*\) its unique maximizer and \(\kappa=-X''(t_*)>0\). Define \(R=M-X(0)\ge0\), the maximum relative to the initial height.

**Theorem A.** The process has a C² version, unique nondegenerate maximum almost surely, and \(\|X''\|_\infty\) has every finite positive moment. Write \(D=X'(0)\), let \(p_D\) be its centered nondegenerate Gaussian density, take Gaussian regression

\(X(t)=Y(t)+D\,a(t),\quad a(t)=\operatorname{Cov}(X(t),D)/\operatorname{Var}(D)\),

with Y independent of D. Set \(\kappa_0=-Y''(0)\), and let E be the event that Y attains its global maximum at zero (then almost surely it is unique and κ_0>0). There is a finite, strictly positive constant

\(C_\alpha=2\sqrt2\,p_D(0)\,\mathbb E[\sqrt{\kappa_0}\,\mathbf1_E]\),          (1)

where the square root is taken only on E. As ε↓0,

\(\mathbb P(R\le\varepsilon)\sim C_\alpha\sqrt{\varepsilon},
\qquad f_R(\varepsilon)\sim C_\alpha/(2\sqrt{\varepsilon}).\)                 (2)

The density statement holds for an exact right-derivative version of the cdf density (and for the ordinary derivative wherever it exists). The distribution has no atom at zero. This proves the α>5 portion of the source's conjectural exponent Eq. (65), with an explicit positive conditional-curvature constant.

**Theorem B.** For each even N take the source's finite Fourier modes up to N/2 sampled at the N equally spaced grid points; denote the corresponding real values in decreasing order by \(X_{N,(1)},...,X_{N,(N)}\). Use any conventional real Nyquist coefficient with variance bounded by a fixed constant times (N/2)^−α; the other mode laws are the above. Let \(M_N\) be the continuous maximum of the stationary interpolation described below. Then, jointly for every fixed finite set of positive integer ranks,

\(N^2(M_N-X_{N,(k)})\ \Rightarrow\ (\kappa/2)\,d_k(U)^2,\)                 (3)

with convergence of all joint moments, where U is uniform [0,1], independent of κ, and \(d_k(U)\) lists the increasing distances from U to the integers. Specifically with V=min(U,1−U), \(d_{2j+1}=j+V,\ d_{2j+2}=j+1−V\) for j≥0. Hence all fixed-rank sampled gaps have explicit joint limit

\(N^2(X_{N,(k)}-X_{N,(k+1)})\Rightarrow(\kappa/2)\,[d_{k+1}(U)^2-d_k(U)^2].\) (4)

More broadly, for every deterministic sequence \(1\le k_N<N\) with \(k_N=o(N)\), including fixed ranks,

\(\frac{N^2}{k_N}\mathbb E[X_{N,(k_N)}-X_{N,(k_N+1)}]\ \longrightarrow\ \mathbb E\kappa/4.\)             (5)

And if \(k_N\to\infty\), \(k_N=o(N)\),

\(\frac{N^2}{k_N^2}(X_{N,(1)}-X_{N,(k_N)})\ \Rightarrow\ \kappa/8,\)          (6)

with convergence of every moment. For (5), the gap expectation in the unit-period normalized model is asymptotic to \((E\kappa/4)k_N/N^2\). The source's fixed sampling interval T/N with T growing therefore gives the additional height factor \(T^{(\alpha-1)/2}\), precisely its phase exponent \(N^{(\alpha-5)/2}k_N\) up to the fixed normalization constant. We state (3) using M_N, not the maximum of the infinite process; a truncation-induced common height shift need not be negligible on the N^−2 scale. Differences (4)–(6) are the actual source grid order statistics and independent of that common shift.

## 2. C² regularity, support and uniqueness

For dyadic frequency blocks 2^j≤l<2^{j+1}, the second-derivative partial sums have pointwise variance at most \(C 2^{-j(\alpha-5)}\), since the summands have variances O(l^{4-\alpha}). A trigonometric polynomial of degree ≤2^{j+1} has its uniform norm bounded by twice its maximum on a deterministic grid with O(2^j) equally spaced points: use the classical Bernstein derivative inequality \(\|p'\|_\infty\le2\pi\deg(p)\|p\|_\infty\) and a sufficiently fine grid. Taking also a union over the at most 2^j possible prefixes within the block, Gaussian tail bounds give

\(\|\max_{\text{prefix}}\|\text{block second derivative}\|_\infty\|_{L^q}
\le C_q\sqrt{j+1}\,2^{-j(\alpha-5)/2}\)

for each q≥1 (use a union bound over O(2^{2j}) centered Gaussian values and integrate its tail). The same bound or better holds for first and zeroth derivatives. The right sides are summable in j. Hence the full Fourier series and its first two differentiated series converge uniformly almost surely and in every fixed L^q, with arbitrary partial sums also converging; the sum of dyadic maximal uniform block norms has finite q-moment by Minkowski. Uniform termwise integration gives a C² version with these derivatives. This argument supplies finite moments for \(\|X''\|_\infty\) and for sup norms of the corresponding partial series, without requiring differentiability beyond C².

The distribution has full support near its first cosine in C²: for every δ>0, finitely many Gaussian coefficients can be put in a small neighborhood of the deterministic vector giving cos 2πt (remaining finitely many near zero), and independently the sup C² norm of the tail is less than δ with positive probability, since it goes to zero in probability as cutoff grows. The same holds near zero. This is an elementary support argument from independent Fourier modes.

Uniqueness of the global maximum (both infinite process and every stationary truncation containing the first sine and cosine mode) follows from convex differentiability. Condition on all coefficients except A_1,B_1, so the function \(F(a,b)=\max_t[Y_1(t)+a\cos 2\pi t+b\sin 2\pi t]\) is finite convex and Lipschitz in (a,b). It is differentiable Lebesgue almost everywhere by Rademacher's theorem. At a differentiability point, all maximizers give the same gradient (cos 2πt,sin 2πt), because evaluation at each maximizing point supplies a supporting affine function. This pair is injective on the circle, so the maximizer is unique. The independent first-mode coefficients have a density, proving almost-sure uniqueness. Nondegeneracy follows from Bulinskaya's lemma applied to the C¹ process X': its marginal laws are nondegenerate Gaussian with constant bounded density, so there is almost surely no simultaneous zero of X' and X''. For completeness, this no-double-zero lemma on a compact interval follows by considering nearest grid points on mesh h. On the event that some f=f'=0, continuous derivative implies the nearest grid function value is at most ηh once derivative modulus on h-scale is at most η; union bound using uniformly bounded marginal densities gives probability at most Cη and then η↓0. Thus the maximum has X''<0 almost surely. The same reasoning applies to each finite stationary polynomial.

## 3. Exact near-zero CDF via derivative regression

Gaussian stationarity implies \(D=X'(0)\) is nondegenerate, and the regression field Y is independent of D, with C² sample paths and a deterministic C² function a having a'(0)=1. Indeed covariance derivatives exist up through the needed mixed orders, as the Fourier sums with factors up to j³ converge absolutely for α>5. Independence is the standard joint Gaussian orthogonality of the residual with D (extend from finite-dimensional vectors to the continuous path random element by a countable dense set). In fact a is odd around zero and a(0)=a''(0)=0, though only a'(0)=1 is needed. We have Y'(0)=0.

Conditional on the residual process Y, if it has a global maximum at zero, it is almost surely unique and nondegenerate. To see uniqueness on this event, for t≠0 modulo one the Gaussian \(Y(t)-Y(0)\) has strictly positive variance, bounded below on every compact subset away from zero. The first cosine coefficient is independent of D and contributes \(A_1(\cos 2\pi t-1)\), nonzero for all such t. Thus apply the same Bulinskaya lemma to the C¹ process Y(t)−Y(0) on compact intervals away from zero, ruling out a simultaneous zero and derivative zero, which would be necessary for another equal global maximum. A countable exhaustion covers all nonzero t. Also Y''(0) is nondegenerate because it includes the independent first cosine coefficient, hence is nonzero almost surely. On E it must be negative.

For a fixed C² residual path on E define the perturbed function \(X_d(t)=Y(t)+d a(t)\). Since zero is the unique strict nondegenerate maximum of Y, all maximizers of X_d for d→0 approach zero by uniform convergence. In a sufficiently small neighborhood of zero the curvature remains uniformly negative for sufficiently small d. Hence the perturbed maximizer t_d is unique there and solves \(Y'(t_d)+d a'(t_d)=0\). Taylor expansion and a'(0)=1 give \(t_d=d/\kappa_0+o(d)\). The corresponding height above its initial value is

\(\max_t X_d(t)-X_d(0)=d^2/(2\kappa_0)+o(d^2).\)           (7)

If E fails, the unperturbed gap \(M_Y-Y(0)>0\), so the same gap remains bounded away from zero for small d by continuity of the maximum functional.

We may integrate this expansion uniformly by a deterministic inequality. For any C² periodic function f with derivative d=f'(0) and K=\|f''\|_\infty, its gap R_f=max f−f(0) satisfies

\(d^2\le 2 K R_f.\)                                       (8)

If K=0 then d=0 by periodicity. Otherwise f' has a zero somewhere (its integral is zero); the circular distance to such point is at most 1/2, so |d|≤K/2. Taylor's lower bound along the sign(d) direction at distance |d|/K thus applies within half a period and gives R_f≥d²/(2K). For X_d its K is at most \(K_0+K_a |d|\), with \(K_0=\|Y''\|_\infty\), \(K_a=\|a''\|_\infty\). On the event R_{X_d}≤ε, substituting d=√ε z into (8) gives \(z^2\le2 K_0+2K_a\sqrt\varepsilon |z|\), hence for 0<ε≤1

\(|z|\le C(1+\sqrt{K_0})\).

The residual bound \(K_0\le\|X''\|_\infty+K_a|D|\) has all finite moments. Therefore independence and the bounded density p_D yield an integrable dominating function on the product of residual paths and Lebesgue z for

\(\varepsilon^{-1/2}\mathbb P(R\le\varepsilon)
=\int_\mathbb R p_D(\sqrt\varepsilon z)
\,\mathbb E[\mathbf1\{R_{X_{\sqrt\varepsilon z}}\le\varepsilon\}]\,dz.\)

For almost every residual path on E and for almost every z, (7) makes the indicator converge to \(\mathbf1_{\{|z|\le\sqrt{2\kappa_0}\}}\); on E^c it tends to zero. Dominated convergence proves the first asymptotic in (2) with (1). The constant is finite because κ_0≤K_0 on E. It is strictly positive: a sufficiently small C²-neighborhood of cos 2πt within the subspace Y'(0)=0 has a unique maximum at zero and curvature bounded away from zero. This follows by uniform strict curvature near zero, where zero is a critical point, and a strict height gap outside that neighborhood. That residual neighborhood has positive probability since X has positive C² support near the cosine and the map \(X\mapsto X-X'(0)a\) is continuous in C², fixing the cosine. Thus E has positive probability with positive κ_0.

## 4. From CDF regular variation to the actual density

A CDF asymptotic alone would not imply a pointwise density estimate; Gaussian log-concavity supplies the missing regularity. For a fixed finite grid of times, the event that \(X(t)-X(0)\le\varepsilon\) at all those times is a convex system of affine Gaussian inequalities in the Gaussian vector and ε jointly. Prékopa's theorem (or Gaussian log-concavity) makes its probability a log-concave function of ε; degenerate Gaussian vectors can be represented as linear images of standard Gaussians so no nonsingularity is required. Along nested finite grids with dense union, these CDFs decrease to \(F(\varepsilon)=\mathbb P(R\le\varepsilon)\) by path continuity. The defining log-concavity inequality persists under pointwise limits. Since F∼C_\alpha√ε, F>0 on (0,∞); hence \(\log F\) is finite concave there and has locally bounded one-sided derivatives, with ordinary derivative almost everywhere. In particular F is locally absolutely continuous on (0,∞), and its right derivative gives a legitimate density version (there is no atom at zero by its CDF asymptotic).

For any fixed 0<η<1, concavity bounds both right and left derivatives of log F at ε between its respective forward and backward secant slopes over \([\varepsilon,(1+\eta)\varepsilon]\) and \([(1-\eta)\varepsilon,\varepsilon]\). Multiplying the slopes by ε and using regular variation gives limits \(\log(1+\eta)/(2\eta)\) and \(-\log(1-\eta)/(2\eta)\). Let η↓0; then each one-sided derivative of log F is asymptotic to \(1/(2\varepsilon)\). The chain rule for the right derivative yields \(f_R(\varepsilon)=F(\varepsilon)(\log F)'_+(\varepsilon)\sim C_\alpha/(2\sqrt\varepsilon)\). This proves the actual density singularity for a well-defined density version and at every differentiability point, rather than merely an integrated exponent.

By stationarity, the same law is the ensemble mean normalized measure of locations whose height lies within ε of the maximum (the source's exact near-extreme occupation identity). Hence (2) resolves its density in the smooth phase as well.

## 5. Stationary Fourier interpolation and local grid law

For each even N, use the truncated series through j=N/2. If the discrete convention uses a real Nyquist coefficient (only the cosine at N/2, with possible different bounded variance multiple), add an independent Gaussian sine with the identical variance to that coefficient. Its sine vanishes at every sample point t=i/N, so the original discrete vector is unchanged in law; this supplies a continuously stationary trigonometric interpolation. Couple all ordinary Fourier coefficients consistently with X, and the Nyquist coefficient as a bounded factor times the corresponding infinite coefficients (or independent new Gaussians; either works). The ordinary partial sums converge in C² almost surely and all finite L^q by §2. Any bounded Nyquist-factor alteration or added mode has C² size \(O(N^{2-\alpha/2})(|A|+|B|)\), which tends to zero almost surely by Gaussian tails (union/Borel–Cantelli over N) and in every fixed L^q, since α>5. Thus \(X_N\to X\) in C² almost surely and in every finite L^q; sup over N of the C² norms has all moments, by dyadic maximal bounds and Gaussian maximum bounds for the single-mode alterations. The finite stationary interpolations have unique, nondegenerate maxima as in §2.

Let \(t_N^*\) be their maximizer, \(\kappa_N=-X_N''(t_N^*)\). Almost surely t_N^*→t_* in circle distance (unique infinite maximum and uniform convergence), and κ_N→κ by C² convergence. The centered-shape process \(Z_N(s)=X_N(t_N^*+s)-M_N\) is invariant under rotating the original process, while \(t_N^*\) rotates by the same amount. Therefore stationarity implies \(t_N^*\) is uniform on the circle and independent of the entire centered shape \(Z_N\) (in particular κ_N): for every bounded measurable function of Z_N restricted jointly with t_N, rotation invariance and averaging over Haar measure yield factorization. Set \(U_N=\{N t_N^*\}\), uniform [0,1] independent of Z_N and κ_N for every N.

For each common sample path, local C² convergence and strict unique limiting maximum give a fixed neighborhood of relative zero in which all sufficiently large N have strict negative curvature, and a positive fixed height gap outside that neighborhood. More precisely, \(M_N-X_N(t_N^*+s)=\kappa_N s^2/2+o(s^2)\) as s→0 uniformly in all sufficiently large N; this follows from uniform convergence of shifted second derivatives to the continuous limiting derivative and its uniform continuity. Also the deficit is bounded below by c s² near zero and bounded away from zero outside, with positive constants depending on the sample path but uniform in large N. The k nearest grid points have distances \(d_1(U_N)/N,\ldots,d_k(U_N)/N\) and give deficits O(k²/N²). Thus for fixed k, all top k sampled values occur within O(k/N) of the maximum, and their deficits are their quadratic approximations plus o(N^−2), uniformly over this finite window. Sorting finitely many values is Lipschitz in their maximum absolute error, even if two quadratic distances are close; hence for every fixed rank

\(N^2(M_N-X_{N,(k)})-(\kappa_N/2)d_k(U_N)^2\to0\)

almost surely in this coupling. The scaled deficits are bounded by \(C_k\|X_N''\|_\infty\) using the k nearest points and Taylor from the exact continuous maximum, so all joint moments are uniformly integrable. With (κ_N,U_N) marginal law product and κ_N→κ in all moments, this proves (3); differences give (4).

For fixed k=2j+1, the difference \(d_{k+1}^2-d_k^2=k(1-2V)\); for k=2j+2 it is \(2kV\). Since V has uniform density 2 on [0,1/2], each gap limit has marginal distribution \((\kappa k/2)W\), where W is uniform [0,1] independent of κ, but successive normalized gap factors alternate W and 1−W, not independent. Their expectation is \(k E\kappa/4\).

## 6. Sharp mean gaps for every sublinear rank

Fixed-rank convergence alone does not imply the uniform k_N=o(N) mean-gap law, so we prove a separate exact random-phase calculation.

Condition on a centered shape Z_N and let L_N(h) be the arc length of the set \(\{s:-Z_N(s)\le h\}\). For each sample path as above and sufficiently small positive h this set is one interval around zero (on the circle), with endpoints on the two strictly monotone branches of the local maximum. There are no other points in the set because of the positive far-gap. In that small range \(L_N\) is strictly increasing and differentiable for h>0, with inverse \(q_N(l)\). The local Taylor and derivative asymptotics uniformly in large N imply

\(q_N(l)=\kappa_N l^2/8\,[1+o(1)],\qquad
q_N'(l)=\kappa_N l/4\,[1+o(1)]\)                           (9)

as l↓0, uniformly for all sufficiently large N along each sample path. To see the derivative, the two branch distances s_±(h)>0 satisfy \(s_±(h)\sim\sqrt{2h/\kappa_N}\) and derivative of the corresponding deficit in that branch \(\sim \kappa_N s_±\). Thus \(L_N'(h)=\sum_\pm 1/|X_N'(t_N^*\pm s_\pm)|\sim \sqrt{2/\kappa_N}h^{-1/2}\). Inverting gives (9), with uniformity from C² convergence and κ_N→κ>0.

Because U_N is conditionally uniform, the number of grid points falling in an arc of length l around this shape is floor(Nl) or ceil(Nl), with exact probability of the latter the fractional part of Nl (a single contiguous interval evaluated on a uniformly shifted unit lattice). Therefore for kth deficit \(\varepsilon_{N,k}=M_N-X_{N,(k)}\), conditionally on Z_N,

\(\mathbb P(\varepsilon_{N,k}\le h\mid Z_N)=\min(1,\max(0,N L_N(h)-(k-1)))\)

whenever the sublevel set is this single interval. For every large N along the path and k=k_N=o(N), choose a fixed sufficiently small local h_0 (for all large N) with \(N L_N(h_0)>k+1\); for h≥h_0 both the kth and (k+1)st sampled deficit CDFs are one even if further sublevel components arise, since the arc already includes at least floor(NL_N(h_0)) points for every phase. Hence the conditional expected adjacent gap is exactly the integral of the difference of these two CDFs, supported where \(N L_N(h)\in[k-1,k+1]\):

\(\mathbb E[X_{N,(k)}-X_{N,(k+1)}\mid Z_N]
=\frac1N\int_{k-1}^{k+1} (1-|u-k|)\,q_N'(u/N)\,du.\)

Using (9) uniformly for u≤k+1=o(N), and integrating the symmetric triangular kernel of mass one and first moment k, gives

\(\frac{N^2}{k}\mathbb E[X_{N,(k)}-X_{N,(k+1)}\mid Z_N]\to\kappa/4\)

pathwise along every such k_N sequence. This includes k=1 (integral begins at zero; derivative estimate holds on positive values and endpoint has measure zero).

We justify dominated convergence of these conditional quantities with a deterministic gap bound, valid even on atypical shapes with many near-maxima. For any periodic C² f, derivative bound at any point with deficit δ follows from (8) translated to that point: \(|f'|\le\sqrt{2K\delta}\), \(K=\|f''\|_\infty\). Its kth grid deficit is ≤C K k²/N² by considering the k closest grid points to any continuous global maximum and Taylor (all distances ≤k/N along the circle). Take the set of the k highest sampled grid points (ties broken arbitrarily, harmless for zero gap). Since k<N, some grid edge has a top-set endpoint and an outside endpoint. Its top point is within the kth deficit, so its derivative is at most C K k/N in magnitude. Taylor across this edge of length 1/N bounds the height difference by C K k/N²; that difference is ≥the kth adjacent gap. Therefore

\(0\le\frac{N^2}{k}(X_{N,(k)}-X_{N,(k+1)})\le C\|X_N''\|_\infty\)

for every phase and shape. The right side is invariant under centering/translating the shape, and sup_N has all finite moments by §2 and interpolation. Thus the conditional mean limit is dominated and gives (5).

For k_N→∞, k_N=o(N), the kth nearest grid distance is \((k_N/2+O(1))/N\) uniformly over phase. Local two-sided parabolic bounds and the sorting argument (or exact count floor/ceil inversion) give

\(\frac{N^2}{k_N^2}(M_N-X_{N,(k_N)})\to\kappa/8\)

almost surely along the coupling; the top sampled deficit is O(K/N²), negligible on this scale. The uniform bound by C K gives all-moment convergence, proving (6). No joint distribution of growing-rank gaps is asserted, only their exact expectations and the spectrum law.

## 7. Scope

These results require α>5 so the limiting process has genuinely continuous second derivative. They establish the smooth-phase density exponent and order-statistic powers with stronger constants and actual finite-truncation/grid control. We do not claim the marginal α=5, where logarithmic corrections may occur, nor the full \(1<\alpha<5\) rough-phase predictions. The weak α<1 maximum relative to average is a separate already studied problem. The explicit prior α=∞ sinusoidal and α=2,4 results and heuristic scaling predictions from the two original sources are credited throughout. No physical hardware or novelty certainty claimed.