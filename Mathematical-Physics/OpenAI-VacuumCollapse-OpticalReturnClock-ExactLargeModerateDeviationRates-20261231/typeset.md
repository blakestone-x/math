# Large and moderate deviations of the vacuum-collapse optical return clock

Blake Stone — December 31, 2026. Conditional mathematical consequence of OpenAI family 390.

## Abstract

The reported vacuum-collapse family of OpenAI has a backward optical return on a mixing hyperbolic attractor, with a positive Hölder logarithmic frequency cost and a calibrated curvature peak comparable to the inverse cumulative cost. The source explicitly derives the dimension spectrum and an almost sure Brownian approximation. For label laws with density bounded above and below on an interior product chart, we derive an exact large-deviation rate, all real logarithmic moment generating functions, and a moderate-deviation law for the inverse cost. We relate the probability rate to the source's Hausdorff dimension spectrum. The results directly concern the reported optical cost. Their transfer to curvature measurements requires a uniform bounded comparison error on the sampled chart (or the corresponding exponential equivalence), not just the source's linewise bounded error. Arbitrary absolutely continuous label laws need not satisfy the same exponential rate. This is an application of classical Gibbs pressure and inverse-process large-deviation theory, not a new general inverse-process principle or independent verification of the originating collapse construction.

## 1. Precisely stated inputs

Fix the complementary family coordinate in OpenAI, *Vacuum gravitational collapse VI: Black hole formation and the concealment of vacuum singularities*, December 30, 2026 (family 390). See the [immutable primary PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-VI-Black-hole-formation-and-the-concealment-of-vacuum-singularities-December-30-2026/paper.pdf).

We use the following reported inputs, in precisely their stated scope.

- Section 20.2.2, equation (20.1): backward angular maps \(F_n\) and logarithmic frequency costs \(b_n\) converge exponentially to \(F,b_F\), with positive uniform lower and upper cost bounds. For a section-zero address \(z\), let \(z_0=z,z_{i+1}=F_i z_i\) and \(B_n(z)=\sum_{i=0}^{n-1}b_i(z_i)\), with \(B_0=0\). Write \(H_z(d)=\max\{n:B_n(z)\le d\}\).
- Lemma 20.15: outside finitely many exceptional addresses, countably many bi-Lipschitz product charts with labels \((\xi,w)\), where \(\xi\) is on an open unstable arc of a mixing hyperbolic attractor \(\Lambda\) of \(F\), and \(w\) is an interval coordinate. On each chart,
\[
 B_n(z)=S_nb(\xi)+O(1),\qquad S_nb(\xi)=\sum_{i=0}^{n-1}b(F^i\xi),\quad b=b_F|_\Lambda, \tag{1}
\]
with the error uniform in the chart and \(n\). Here \(b\) is positive Hölder. Section 20.9.2.2 reports that the projection of the SRB measure on a sufficiently thin stable rectangle over a compact interior subarc is comparable to arc length there. It also reports that the map from the actual two-dimensional incoming label \(y\) to the address is locally a \(C^1\) diffeomorphism.
- Section 20.9.1: \(j=\log\|DF|_{E^u}\|\) is Hölder, \(j>0\) on \(\Lambda\), and \(P(-j)=0\), where \(P\) is topological pressure. The equilibrium law \(\nu_*=\nu_{-j}\) is the SRB law. The pressure is analytic on finite-dimensional Hölder families and its second directional derivative is the asymptotic variance, positive unless the direction is a constant plus a coboundary on a mixing Markov coding. There are two fixed points with different \(b\) averages, so the variance in direction \(b\) is strictly positive for every finite tilt. The source uses these facts to compute the exponent and dimension spectra.
- Proposition 20.2 and section 20.3.4.1: for the two calibrated experiments \(P_d=P(e^{-d},\infty)\) and \(P_d=P(0,d)\),
\[
 P_d= A H_z(d)+O(1),\qquad A=4L>0, \tag{2}
\]
where \(P_d\) is a logarithmic curvature peak and \(L\) is the chosen long period. The proposition allows the error constants to depend on the incoming line, even though they are uniform in the specified clocks, directions, and cutoff parameters on that line. No uniformity in a random distribution of lines is presumed here.

Choose a single product chart as in (1) and a compact rectangle with nonempty interior in its coordinates, with unstable arc component a compact nondegenerate subarc in the interior of the chart. Take a probability law for the label \(y\) with density bounded above and bounded below by strictly positive constants with respect to area on the image of this rectangle, zero outside it. Equivalently one can take such a law directly in the bi-Lipschitz product coordinates. Its \(\xi\)-marginal is comparable to normalized length on the subarc. All the conclusions below also apply to any distribution of \((\xi,w)\) within that chart having such a marginal; no independence of \(w\) and \(\xi\) is needed. The use of one compact chart avoids any assumption on tails of countably many chart constants.

Define
\[
 V_d=A H_z(d),\quad
 \Lambda_b(q)=P(-j+qb),\quad
 [c_-,c_+]=\left\{\int b\,d\nu:\nu\text{ is }F\text{-invariant on }\Lambda\right\},
 \quad c_*=\Lambda_b'(0),\quad \sigma_b^2=\Lambda_b''(0)>0.
\]
The interval is compact and nontrivial, with \(0<c_-<c_*<c_+\). Set
\[
 J(c)=\sup_{q\in\mathbb R}\{qc-\Lambda_b(q)\},\qquad
 r_*=\frac{A}{c_*},\qquad \sigma^2=\frac{A^2\sigma_b^2}{c_*^3}.
\]

## 2. Main theorem

**Theorem.** Under the above inputs and chart sampling law, \(V_d/d\) satisfies a large-deviation principle with speed \(d\) and good rate
\[
 I(r)=
 \begin{cases}
 \displaystyle\frac rA\,J(A/r), & A/c_+\le r\le A/c_-,\\
 +\infty,&\text{otherwise}.
 \end{cases} \tag{3}
\]
In particular the rate is finite and continuous on its closed effective interval, positive except at \(r_*\), strictly convex and real analytic in the interior, and \(I''(r_*)=1/\sigma^2\). Here a large-deviation principle means the usual upper bound for every closed set and lower bound for every open set, with logarithmic probability divided by \(d\) and minus the infimum of the rate.

For every real \(\theta\),
\[
 \lim_{d\to\infty}d^{-1}\log\mathbb E e^{\theta V_d}
   =\lambda(\theta),\qquad P(-j-\lambda(\theta)b)+A\theta=0. \tag{4}
\]
This implicit equation has a unique real root, analytic in \(\theta\), with \(\lambda'(0)=r_*\), \(\lambda''(0)=\sigma^2\).

If \(a_d/\sqrt d\to\infty\) and \(a_d/d\to0\), then
\[
 X_d=\frac{V_d-r_*d}{a_d}
\]
satisfies a moderate-deviation principle with speed \(a_d^2/d\) and rate \(x^2/(2\sigma^2)\).

If, for a given calibrated curvature observable \(P_d\), the comparison (2) has a uniform constant for all sampled labels and all sufficiently large \(d\), then the identical conclusions hold with \(V_d\) replaced by \(P_d\). More generally each large- or moderate-deviation conclusion transfers under exponential equivalence at its respective scale and speed. A mere almost surely finite, label-dependent comparison constant is not sufficient for this transfer. Thus the assertions about \(V_d\) require only the reported uniform cost chart (1), while the identical probability tails for physical \(P_d\) require the stated extra uniformity or equivalent tail control. No assertion is made that Proposition 20.2 alone supplies this extra uniformity.

## 3. Uniform Gibbs moment bounds on a single chart

We prove the input needed not only for the ordinary large deviations but also for the moderate scale. For every compact \(K\subset\mathbb R\) there are positive constants \(C_-,C_+\), independent of \(q\in K,n\ge1\), such that
\[
 C_-e^{n\Lambda_b(q)}
 \le \mathbb E e^{q B_n(z)}
 \le C_+e^{n\Lambda_b(q)}. \tag{5}
\]

First work under the stationary SRB law on \(\Lambda\). As in source section 20.9.2.1, use a finite-to-one mixing two-sided Markov coding \(\pi:\Sigma\to\Lambda\), lifting the potentials \(-j,b\) to Hölder potentials. Pressure agrees under the coding: the fibers have zero relative entropy and every invariant probability lifts to an invariant one. Write \(\mu_q\) for the Gibbs law of the potential \((-j+qb)\circ\pi\), which projects to its respective equilibrium on \(\Lambda\). The Gibbs cylinder inequality gives, uniformly over length \(n\) admissible words and \(p\) in the cylinder \(C\),
\[
 \frac{\mu_q(C)}{\mu_0(C)}
 \asymp \exp(q S_nb(\pi p)-n\Lambda_b(q)). \tag{6}
\]
For clarity the cylinder fixes coordinates \(0,\dots,n-1\), variation of Hölder Birkhoff sums on it is bounded independently of \(n\), and \(P(-j)=0\). The comparison constants may be taken uniformly over compact \(q\)-sets. This is the classical uniform Gibbs bound on a finite-dimensional compact family of Hölder potentials: by the Ruelle–Perron–Frobenius theorem the positive normalized eigenfunction and its reciprocal are uniformly bounded near each potential, the normalized transition weights vary continuously, and distortion of the Hölder sums is bounded uniformly by a geometric series. A finite compact cover gives the claimed uniformity. Equivalently one may use a one-sided cohomologous lift and its finite-prefix conditional probabilities. The source's Gibbs and pressure antecedents (20.20) and section 20.9.2.1 use exactly this Markov framework.

Integrating (6) over the partition into length-\(n\) cylinders proves the two-sided bound for the stationary expectation of \(e^{q S_nb}\). We also need a lower bound after restricting to any fixed nonempty relatively open subset \(O\subset\Lambda\). Its preimage under the continuous surjective coding contains some allowed cylinder \(C_0\) fixing coordinates \(-m,\dots,m\). Use the refined cylinder partition with indices \(-m,\dots,n+m\), for \(n\) sufficiently large. The two finite end blocks add only \(O(1)\) to the Birkhoff sums and pressure normalization, uniformly \(q\in K\); hence (6) holds on the refined partition with modified uniform constants. Sum over the refined cylinders contained in \(C_0\). The lower bound is a fixed constant times
\[
 e^{n\Lambda_b(q)}\mu_q(C_0).
\]
The latter cylinder mass has positive infimum for \(q\in K\), by the Gibbs bound on this fixed cylinder. Thus the exponential moment under \(\nu_*\), even restricted to \(O\), has a positive uniform lower prefactor.

Next take a small stable rectangle \(R\subset\Lambda\) over our compact interior unstable subarc \(U\) (or over a slightly larger open arc). Let \(\pi_s\) be the stable projection, and restrict \(\nu_*\) to \(R'=\{p\in R:\pi_s(p)\in U\}\). As justified by source section 20.9.2.2 using the Gibbs Bowen-ball estimates, \((\pi_s)_*(\nu_*|_{R'})\) is comparable to length restricted to \(U\). The set \(R'\) contains a nonempty relatively open subset of \(\Lambda\), by local product structure and the nondegenerate interior of \(U\). For \(p\in R'\),
\[
 |S_nb(p)-S_nb(\pi_s(p))|\le C
\]
uniformly in \(n,p\): stable contraction is exponential and \(b\) is Hölder, so the sum of discrepancies is a convergent geometric series. Combining upper bound under full \(\nu_*\) with lower bound under a fixed open subset of \(R'\) proves (5) for \(S_nb(\xi)\) when the \(\xi\)-law is comparable to length. If several small stable rectangles are required to cover \(U\), take a finite cover for the upper and one nondegenerate interior subarc for the lower; all constants remain finite. The uniform error (1) transfers (5) to \(B_n(z)\). This proof explains why ordinary absolute continuity, used for almost sure results in the source, is strengthened here to comparability.

## 4. Deviations of the direct costs

By (5),
\[
 n^{-1}\log\mathbb E e^{q B_n}\to\Lambda_b(q)
\]
for every \(q\in\mathbb R\). The pressure is finite and differentiable everywhere, so the Gärtner–Ellis theorem gives the good large-deviation rate \(J\) for \(B_n/n\) at speed \(n\). Exponential tightness also follows immediately from the bounded costs.

For precise endpoint behavior, write
\[
 J(c)=
 \min_{\int b\,d\nu=c}\left(\int j\,d\nu-h_\nu(F)\right)
 \quad(c\in[c_-,c_+]), \tag{7}
\]
and \(J(c)=+\infty\) elsewhere. In fact the pressure variational principle expresses \(\Lambda_b(q)\) as the supremum of \(qc\) minus the constrained minimum. The latter minimum exists by weak compactness and upper semicontinuity of entropy. It is convex as entropy is affine on invariant probabilities, lower semicontinuous by the same compactness, and bounded on the closed interval (since \(j\) is bounded and entropy nonnegative). By convex duality this is exactly (7); convexity and lower semicontinuity imply continuity also from within at each finite endpoint. Strict positivity of \(\Lambda_b''(q)\) holds for every finite \(q\) as explained in section 1, while \(\Lambda_b'(q)\to c_\pm\) as \(q\to\pm\infty\) by the variational principle and bounded entropy and \(j\). Thus the Legendre function is analytic and strictly convex on the open interval, uniquely minimized at \(c_*\) with value zero and \(J''(c_*)=1/\sigma_b^2\).

A useful stronger local statement follows from the constant-factor bound (5). For any deterministic \(a_n/\sqrt n\to\infty,\ a_n/n\to0\), letting \(q_n=\theta a_n/n\) gives
\[
 \frac{n}{a_n^2}\log\mathbb E
   \exp\left(\frac{\theta a_n}{n}(B_n-nc_*)\right)
 =
 \frac{n^2}{a_n^2}\left(\Lambda_b(q_n)-c_*q_n\right)
 +O(n/a_n^2)
 \ \longrightarrow\ \frac{\sigma_b^2\theta^2}{2}.
\]
Hence by Gärtner–Ellis, \((B_n-nc_*)/a_n\) obeys the moderate-deviation principle with speed \(a_n^2/n\) and rate \(x^2/(2\sigma_b^2)\). The constant-factor uniformity is important: pointwise convergence of the normalized log moment generating functions at fixed \(q\) alone would not establish this moderate law.

## 5. Inverse clock large deviations and the pressure root

The cost increments satisfy \(0<b_{\min}\le b_i\le b_{\max}<\infty\) by (20.1), so \(H_z(d)\asymp d\) uniformly, and
\[
 0\le d-B_{H_z(d)}(z)< b_{\max}. \tag{8}
\]
The elementary inverse process rate transformation below is classical; we supply the short proof to track the present deterministic bounded errors and physical normalization. See P. W. Glynn and W. Whitt, *Large deviations behavior of counting processes and their inverses*, Queueing Systems 17 (1994), 107–128, [actual author PDF](https://www.columbia.edu/~ww2040/LargeDevInverses94.pdf), Theorem 1, equations (14)–(16).

For any closed set \(C\) of possible clock rates \(V_d/d\), use the union over integers \(n\) with \(An/d\in C\). By (8) each event is contained in \(B_n/n\in[d/n-b_{\max}/n,d/n]\). There are \(O(d)\) candidate integers, all uniformly comparable to \(d\) for large \(d\). Choose an integer attaining the largest probability in this union along any subsequence of \(d\to\infty\), passing further so \(An/d\to r\in C\) in a compact interval bounded away from zero. The direct LDP upper bound on every closed neighborhood of \(A/r\), then lower semicontinuity on shrinking compact neighborhoods, gives a limiting upper bound at speed \(d\) of at most \(-rJ(A/r)/A\), including \(-\infty\) if \(A/r\) is outside the effective interval. The factor \(O(d)\) is subexponential. This proves the claimed upper bound.

For an open set \(G\) and \(r\in G\cap[A/c_+,A/c_-]\), choose \(n(d)=\lfloor rd/A\rfloor\). On \(B_{n(d)}/n(d)\) in a sufficiently small open neighborhood of \(A/r\), one has \(|B_{n(d)}-d|\le \epsilon d\) for arbitrarily small fixed \(\epsilon\) at large \(d\). The positive lower step bound and (8) imply \(|H(d)-n(d)|\le (\epsilon d+b_{\max})/b_{\min}+1\). Choosing \(\epsilon\) small ensures \(V_d/d\in G\). Apply the direct LDP lower bound on that neighborhood with \(n(d)/d\to r/A\); its rate infimum is at most \(J(A/r)\). Taking the best \(r\) proves the inverse lower bound. This proves (3), including the closed effective endpoints.

Because \(V_d/d\) is uniformly bounded, the integral version of the large-deviation principle gives the limiting cumulant
\[
 \sup_{r\in[A/c_+,A/c_-]}\{\theta r-I(r)\}
 =\sup_{c\in[c_-,c_+]}\frac{A\theta-J(c)}c. \tag{9}
\]
The unique real \(\lambda\) for which the last supremum equals \(\lambda\) satisfies
\[
 0=\sup_c\{A\theta-J(c)-\lambda c\}
   =A\theta+\Lambda_b(-\lambda).
\]
Strict positivity of the bounded cost makes \(\Lambda_b\) strictly increasing, with limits \(\pm\infty\); the root is globally analytic by the implicit function theorem. Differentiating at zero gives \(\lambda'(0)=A/c_*\) and \(\lambda''(0)=A^2\sigma_b^2/c_*^3\). The strict convexity and analyticity of \(I\) on its open interval follow from the perspective formula: differentiating with \(c=A/r\) gives \(I''(r)=A J''(A/r)/r^3>0\), and at \(r_*\) this is \(1/\sigma^2\). In this differentiation the factor is \(A/r^3\): explicitly \(I(r)=rJ(A/r)/A\), so \(I'=(J-cJ')/A\), \(I''=c^2J''/(Ar)=A J''/r^3\). Thus the variance is exactly the source's Brownian variance coefficient from Proposition 20.16, not a different scale.

## 6. Inverse moderate deviations

Let \(a_d\) satisfy the stated moderate conditions, with \(d\) allowed real. For \(x>0\), set \(n_d=\lfloor d/c_*+x a_d/A\rfloor+1\). The event \(V_d-r_*d>x a_d\) is exactly \(B_{n_d}\le d\). Now
\[
 \frac{d-n_dc_*}{a_d}\to-\frac{c_*x}{A},\qquad
 n_d/d\to 1/c_*.
\]
The direct moderate law proved in section 4 applies along this deterministic integer sequence with scale \(a_d\), since \(a_d/\sqrt{n_d}\to\infty\) and \(a_d/n_d\to0\). Its upper and lower bounds at the moving negative threshold agree, by continuity of the quadratic rate. Converting speeds \(a_d^2/n_d\) to \(a_d^2/d\) yields
\[
 \lim_{d\to\infty}\frac d{a_d^2}\log\Pr(X_d>x)
 =-\frac{c_*^3 x^2}{2A^2\sigma_b^2}.
\]
For the negative tail \(X_d<-x\), use \(n_d=\lceil d/c_*-x a_d/A\rceil\); the event is \(H(d)<n_d\), equivalent to \(B_{n_d}>d\). The moving threshold now tends to \(c_* x/A\) and the same limit holds. Weak inequalities are handled by arbitrarily close threshold shifts, with the same limits.

These two-sided tails give exponential tightness at the moderate speed. They also give the moderate LDP: for an interval strictly on either side of zero, the probability is a difference of tails whose larger endpoint has strictly greater rate; hence its log probability at the speed is governed by the nearer endpoint. Intervals containing zero have probability tending to one. Open-set lower bounds follow by selecting a small interval around any point, and closed-set upper bounds follow from the two tails or, for sets containing zero, from probability at most one. Thus the claimed quadratic rate holds at all scales specified, not merely scales beyond the almost sure error in the source's Brownian coupling.

For (2) with a uniform comparison constant, \(P_d/d-V_d/d\) is deterministically \(O(1/d)\), and at the moderate scale \((P_d-V_d)/a_d=O(1/a_d)\). This gives exponential equivalence at either speed directly; the cumulant bound changes the logarithm by at most \(O(1)\) for fixed \(\theta\). More generally appropriate exponentially negligible comparison errors transfer the respective large-deviation conclusions. For the fixed-\(\theta\) cumulant outside uniform comparison one needs, separately, exponential tail control strong enough for the integral convergence: we make no cumulant claim from mere exponential equivalence alone.

## 7. Probability spectrum versus dimension spectrum

The source gives \(s(r)=1+D_u(c)\), \(c=A/r\), with
\[
 D_u(c)=\max_{\nu:\int b\,d\nu=c}\frac{h_\nu(F)}{\chi(\nu)},
 \qquad \chi(\nu)=\int j\,d\nu.
\]
Let \(0<\chi_{\min}=\min_{\nu}\chi(\nu)\le\chi_{\max}=\max_{\nu}\chi(\nu)\). The rate (3), (7) gives a different variational problem:
\[
 c I(r)=\min_{\int b\,d\nu=c}(\chi(\nu)-h_\nu(F)).
\]
In contrast the dimension deficit \(2-s(r)\) is the minimum of \((\chi(\nu)-h_\nu(F))/\chi(\nu)\) over the same constrained measures. Nonnegativity follows from source pressure \(P(-j)=0\) (equivalently the entropy inequality). It follows without identifying either optimizer that
\[
 \frac{\chi_{\min}}c(2-s(r))\le I(r)\le
 \frac{\chi_{\max}}c(2-s(r)). \tag{10}
\]
These bounds hold also at endpoints. They explain why the dimension loss is not the probability exponent itself; the unstable expansion rate multiplies the relative entropy deficit.

At the typical point the source (20.23) gives \(s''(r_*)=-c_*/(\chi_* \sigma^2)\), with \(\chi_*=\chi(\nu_*)\). Our probability curvature is \(I''(r_*)=1/\sigma^2\), so locally the exact leading ratio is
\[
 \lim_{r\to r_*,\,r\ne r_*}
 \frac{I(r)}{2-s(r)}=\frac{\chi_*}{c_*}.
\]
The dimension and Gaussian variance identity is the source's, not a new dimension computation. The additional conclusion is the finite-sample exponential probability rate under the stated chart law and its relation to the dimension loss.

## 8. Why arbitrary absolute continuity is insufficient

Fix a closed interval \(C\) inside the effective rate interval, away from \(r_*\), with nonempty interior. The law \(\mu\) above gives the events \(E_n=\{V_{d_n}/d_n\in C\}\) positive probability at all sufficiently large \(d_n\) by the ordinary LDP lower bound. Choose \(d_n=n^2\) after discarding finitely many indices. Let \(\widetilde\mu\) be the mixture of the laws \(\mu(\,\cdot\mid E_n)\) with weights proportional to \(1/n^2\). It is a single fixed probability absolutely continuous with respect to \(\mu\), and hence with respect to chart area. But \(\widetilde\mu(E_n)\ge c/n^2\), so
\[
 \limsup_n d_n^{-1}\log\widetilde\mu(E_n)=0,
\]
whereas \(\inf_{r\in C}I(r)>0\). Thus the proposed LDP upper bound is false for this unrestricted absolutely continuous law. A bounded density lower and upper, or suitable alternative exponential comparability, cannot simply be dropped from the statement. This is compatible with the source's almost sure Brownian approximation for arbitrary absolutely continuous laws.

Similarly a linewise bounded random comparison error \(E(y)\), finite for every label, may have tails that are not exponentially small at either deviation speed. The uniform comparison or exponential-equivalence qualification in section 2 is not removable by treating a pointwise big-O as a uniform bound. The theorem is a quantitative statistical consequence for the optical return clock, and a curvature consequence within the specified comparison regime.

## 9. Prior attribution and status

The generic tools are classical. The pressure and Gibbs framework is already set out in source sections 20.9.1–20.9.2.2, which also prove a detailed Brownian approximation, inverse variance, dimension spectrum, and a relation between its Hessian and the Gaussian variance. We use those exact inputs rather than claiming first pressure, first fluctuation theorem, or first dimension spectrum. The inverse-process rate and pressure inversion are specializations of Glynn–Whitt (1994), Theorem 1, explicitly cited above. Gibbs large deviations and analytic log moment generating functions for much more general hyperbolic systems are also developed in L. Rey-Bellet and L.-S. Young, *Large deviations in non-uniformly hyperbolic dynamical systems*, ETDS 28 (2008), 587–612, DOI [10.1017/S0143385707000478](https://doi.org/10.1017/S0143385707000478). We make no generic inverse-clock or dynamical large-deviation novelty claim. The contribution is the exact optical normalization, pressure rate, moderate-deviation scale, dimension comparison, and careful sampling/measurement conditions for the reported vacuum-collapse cost model. The originating geometric construction is used as a reported mathematical input, not independently established here. No actual observation, experiment, or unrestricted statistical assertion about physical vacuum spacetimes is made.


\newpage

# Uniform optical-clock comparison for the unclipped pulse-side curvature peak

Blake Stone — December 31, 2026. Addendum to the conditional optical return clock large- and moderate-deviation law.

## 1. Scope and theorem

The parent note derives large and moderate deviations for the optical return clock \(V_d=4L H_{z(y)}(d)\) on a compact product chart of the reported vacuum-collapse family of OpenAI (family 390, Part VI). It does not infer exponential equivalence of physical curvature peaks from the linewise bounded comparison in Proposition 20.2. This addendum verifies the needed uniform comparison for the particular unclipped experiment \(P_d(y)=P(e^{-d},\infty)\), with no finite stopping clock, on sufficiently small compact incoming-label charts.

Use the [immutable Part VI primary source](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-VI-Black-hole-formation-and-the-concealment-of-vacuum-singularities-December-30-2026/paper.pdf), in particular its actual sections 19.2.2, 19.9.4, 19.10.2–19.10.4 and 20.1–20.3. All geometric existence and comparison inputs are conditional on these reported results.

**Theorem.** Fix the complementary coordinate of the family in section 20.3, so the early core is common to all \((b,y)\). Fix any interior label of the disk satisfying the source's Proposition 19.23. On some relatively compact neighborhood \(Y\) of that label there are \(M<\infty,d_0<\infty\) for which
\[
 |P(e^{-d},\infty;y)-4L H_{z(y)}(d)|\le M
 \qquad(y\in Y,\ d\ge d_0). \tag{A1}
\]
Here the peak is the log of \(1+|K|\) maximized over all visible events, or either sign separately as in section 20.3, and one may also restrict reception to a fixed sky direction. In particular the exact large- and moderate-deviation laws and real cumulant formula in the parent note apply to this physical pulse-side peak for bounded-positive-density label laws on compact product charts contained in \(Y\). We make no corresponding uniform assertion for finite stopping clocks; the parent note's explicit comparison requirement remains for that experiment.

## 2. Uniform contact gap, with no clock

Write \(h=b-C(y)>0\), and use the source's notation on the handoff slice \(G\): \(q_G\) is depth from the edge on the retained side, \(x\) is the gap strictly exterior to the auxiliary horizon, and
\[
 q_G=x+g_{h,y}(\omega).
\]
Proposition 19.23(1) reports the unique nondegenerate maximum of the opposite gap and strict transverse crossing \(\delta'(b)<0\); part (3) gives continuous dependence of \(C(y)\), and the proposition asserts persistence of these strict margins and the phase tests in high norms with first parameter derivatives. Lemma 19.3 states continuous choices of compact slabs and markings in high finite orders and the corresponding first-parameter-derivative result on compact finite-dimensional parameter blocks with a fixed core. Section 19.9.4 gives precisely such fixed-core parameter families, including the contact and rank conditions. Thus on a sufficiently small compact label neighborhood \(Y\), and after choosing a uniform small \(h_0>0\), the contact gap has a uniform positive lower Hessian bound in directions near its unique minimum, with uniformly bounded upper Hessian, and its minimum increases at a rate bounded above and away from zero as \(h\) increases from zero. Away from a fixed small neighborhood of the moving contact direction it is bounded away from zero uniformly by compactness and uniqueness.

In detail, let \(\omega_{*,y}\) be the direction at \(h=0\), and \(\omega_{h,y}\) the continued minimum, with \(\operatorname{dist}(\omega_{h,y},\omega_{*,y})\le C_1 h\) by the implicit function theorem and the uniform inverse Hessian and first mixed derivative bounds. Taylor's formula and transversality give, near this minimum,
\[
 c_1 h+c_2\operatorname{dist}(\omega,\omega_{h,y})^2
 \le g_{h,y}(\omega)\le
 C_2 h+C_3\operatorname{dist}(\omega,\omega_{h,y})^2.
\]
The distance inequality \((a-b)^2\ge a^2/2-b^2\) absorbs the \(O(h^2)\) error into the \(h\) term after shrinking \(h_0\). The away-from-minimum estimate extends this two-sided comparison over the compact sphere (enlarging the upper constant and reducing the lower). We obtain uniformly in \(y\in Y,0<h\le h_0,\omega\),
\[
 g_{h,y}(\omega)\asymp h+\operatorname{dist}(\omega,\omega_{*,y})^2. \tag{A2}
\]
This is exactly the local gap comparison used in source equation (20.4), now with constants uniform on the shrunken chart.

For the unclipped experiment \(D=\infty\), there is no matching to a clock and no first-arrival time estimate needed. At \(h>0\) the full auxiliary future null infinity is retained (Proposition 19.26, \(\delta\le0\)); positive exterior gap \(x>0\) gives timelike access to every receiving generator, as used explicitly at the beginning of section 20.3.1, and not being in the strict exterior excludes such access. Thus on \(G\), eligibility requires \(q_G\ge c(h+\operatorname{dist}(\omega,\omega_{*,y})^2)\), and a sufficiently large constant multiple is sufficient, with the actual strict gap \(x>0\). This is the source's criterion in section 20.3.2 with \(a=h+e^{-D}=h\). Its constants are uniform by (A2); in particular no family-uniform bounds on the distant infalling clock or optical delay are required.

## 3. Uniform transport to the common core

We justify uniformity in the finite transport step rather than assuming it from the linewise conclusion. The proof of (20.5)–(20.6) in section 20.3.2 uses a finite cover of the compact intervening null horizon by regular charts with temporal functions, depth coordinate \(Q\), and transported angular labels \(\vartheta\). It chooses strict ellipticity/temporality margins, a positive quadratic angular cost and bounded transition derivatives. The compact slab and the high-order metrics and markings are continuous in the parameters by the reported Lemma 19.3; the horizon segments are given by finite geodesic dependence in these charts. At the reference line, shrink the charts slightly so that each needed transition, compact segment, and next-section crossing has margin. By this continuity the same finite collection after transport works uniformly on a sufficiently small neighborhood of parameters and therefore on its compact closure. In particular, the uniform strict convexity of the causal velocity ellipsoids and temporal margin give a single inequality
\[
 Q'\le c_3 Q-c_4|\vartheta'|^2,\qquad c_4>0,
\]
on all those charts, with uniformly bounded constants and depths compared by factors bounded above and below. This is the actual strict differential inequality of section 20.3.2; the coefficients arise from the finite-order metric bounds and the strictly positive angular quadratic form. For the null direction maximizing depth velocity the source also obtains \(Q'=O(Q)\) and angular displacement \(O(Q)\); these are uniform by the same finite-order bounds and tangency. Integration over the fixed finite number of bounded coordinate-time intervals yields necessary angular error \(O(\sqrt q)\) and sufficient transported matching with error \(O(q)\), uniformly.

The map following the generators between \(G\) and section zero is a diffeomorphism varying by \(O(h)\) from its \(h=0\) value at fixed \(y\), uniformly by the same compact finite-parameter derivative control and regular crossings. The \(h=0\) map sends \(\omega_{*,y}\) to \(z(y)\); its bi-Lipschitz bounds are uniform by regularity and compactness. Inserting (A2) into precisely the two transport estimates of section 20.3.2 now proves its equations (20.5)–(20.6) uniformly:
\[
 \text{eligible}\ \Rightarrow\ q\ge c_5(h+\operatorname{dist}(\theta,z(y))^2),
 \qquad
 q\ge C_5(h+\operatorname{dist}(\theta,z(y))^2)\ \Rightarrow\text{eligible},
 \tag{A3}
\]
on a uniform small-depth neighborhood of section zero. Here the sufficient constant is chosen large enough to preserve the strict positive gap after the \(O(q)\) angular errors, exactly as in (20.6). This proves the only finite-slab eligibility input needed for the infinite core argument.

## 4. Uniform infinite core comparison and curvature normalization

The source states at the start of section 20.3 that the early core is common to all \((b,y)\) for the fixed complementary coordinate. The phase, section zero, maps \(F_i\), costs \(b_i\), and all core geometric estimates in sections 20.2 and 20.3.3.1 are therefore shared; only the address \(z(y)\) varies. The bounds (20.1), including the positive lower cost, angular Lipschitz bound and uniformly bounded derivatives, are independent of that address. In section 20.3.3.2 (Proposition 20.3), the infinite propagation proof uses (A3) at section zero, estimates (20.7)–(20.8) in the common core, and summation of geometric series with exponents \(\nu<\mu/2\). Since (A3) is uniform, all constants of that proof can be chosen uniformly in \(y\); the geometric sums and the reduction of the fixed small collar depth \(q_*\) do not depend on the address. In particular its necessary estimate (20.9) and sufficient test (20.10), both at \(D=\infty\), hold uniformly:
\[
 h\lesssim q e^{-B_n(z(y))+O(\sqrt q)}
 \quad\text{if a collar point at depth }q\le q_*\text{ is eligible},
\]
\[
 h\le c_6 e^{-B_n(z(y))}\ \Rightarrow\
 (q_*,z_n(y))\text{ is eligible on section }n,
\]
where \(c_6>0\) is fixed.

Set \(h=e^{-d}\). By the uniform positive lower step cost, replacing \(d\) by \(d+O(1)\) changes \(H_z(d)\) by \(O(1)\) uniformly in \(z,d\). The collar comparison therefore gives uniform upper and lower eligible section bounds around \(L H_{z(y)}(d)\). The remaining near-core steps in section 20.3.4 are shared geometry: every sufficiently deep eligible interior or exterior emission must reach a collar section at logarithmic scale within a bounded difference of its emission logarithmic scale; this uses the common one-way overlap, strict radial lower bound, and the periodic convergence (section 20.2.1). Conversely the compact periodic finite-window signal test reaches every angle at fixed small depth on some section with time within a fixed difference of the emission scale; it transfers to every sufficiently deep common translate, independent of the address. Thus the time cutoff bounds of the proof of Proposition 20.2 are uniform. The periodic curvature upper bound and a recurring signed test event bounded away from zero in the rescaled periodic geometry are shared as well (section 20.3.4, final paragraphs and section 29.2.1). The last eligible translate of the signed test has logarithmic curvature \(4L H_z(d)+O(1)\) in the uniform lower bound, while the upper bound for all eligible events near the singularity is \(4L H_z(d)+O(1)\).

Finally, the source's section 19.10.4.3 explicitly states that on the remaining visible set after excluding the core beyond a fixed large depth, the physical curvature bound is **locally uniform in the news parameters \((b,y)\) at fixed complementary parameter \(s\)**. Choose the depth cutoff common to the preceding estimates. On our smaller compact neighborhood and \(0\le h\le h_0\), a finite local cover gives a single bound there. This is the potentially noncompact outside-core part of the comparison; it does not follow merely from local metric convergence and is supplied by the cited specific source statement. Because \(H_z(d)\asymp d\) uniformly, this bounded outside contribution cannot alter the large-\(d\) upper or lower log-peak comparison. Taking \(d_0\) large enough that \(e^{-d_0}\le h_0\) and the common deep tests apply proves (A1).

All receiving directions enter only through the strict-exterior eligibility test and the source's push-up access to every generator, so the same proof includes the whole visible region, with either sign or \(|K|\), and any fixed direction. This reasoning deliberately omits the finite-clock part of Proposition 20.2, in which additional uniform calibration of the varying distant clocks would be required.

## 5. Consequence

Choose the parent note's compact interior product chart inside the local neighborhood \(Y\), possible at any nonexceptional label by Lemma 20.15 and the contact address local diffeomorphism. With its sampling law the deterministic bound (A1) gives exponential equivalence at both deviation scales and changes a fixed-\(\theta\) logarithmic moment generating function by at most \(|\theta|M\). The parent note's exact rate, pressure root, and moderate law are therefore valid for the actual unclipped pulse-side calibrated peak on that family. The result is conditional on the reported family and its geometric inputs; it is not a claim about generic vacuum collapse, actual astronomical measurements, or arbitrary absolutely continuous sampling. No new general Gibbs or inverse-process theorem is claimed.
