# Exact natural-scale speed criterion for one-sided stochastic spikes

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## 1. Source and precise novelty boundary

M. Bauer and D. Bernard, *Stochastic spikes and strong noise limits of stochastic differential equations*, Ann. Henri Poincaré 19 (2018) 653–693, arXiv:1705.08163v1, https://arxiv.org/pdf/1705.08163, printed pp21–27 §6.1, Eq(14), Conjectures A and B. The source proves scale-invariant examples and gives a conjectural general halfline extension. Its obstacle is justifying the limiting averaging in physical time after approximately reflecting the process in the zero-perturbation scale; it states this explicitly at p24. We characterize instead the entire first-passage limit via pushed natural-scale speed measures. Under a sharp weak-convergence criterion, we recover both stated spike laws in a precise graph sense. Its intended regularity condition (16) suffices. The integral (16) printed at p26 has \(P_{\rm inv}(\epsilon,[0,z])^2\) inside an integral over u down to zero; the same occurrence in the bound after (17) is naturally read \(P_{\rm inv}(\epsilon,[0,u])^2\), as follows from the pointwise bound on \(\phi(u)\). Literal fixed z inside the integral contradicts assumption vi) that the scale integral at zero is infinite. We explicitly use the intended u-dependent condition, not alleging an accepted erratum. Our counterexample omits that additional condition and is not a counterexample to the theorem under it.

Mandatory direct prior: M. Kolb and M. Liesenfeld, arXiv:1804.09501v1, https://arxiv.org/pdf/1804.09501, prove passage-time mixtures and Poisson arrival convergence under cycle hypotheses A1–A3/B1–B2; Remark7 explicitly relates their scaling in worked examples to Bauer–Bernard. This is a material prior resolution under different assumptions; no novelty claimed for that mixture distribution or Poisson approximation alone. C. Bernardin, R. Chetrite, R. Chhaibi, J. Najnudel, C. Pellegrini, *Spiking and collapsing in large noise limits of SDEs*, Ann. Appl. Prob.33 (2023)417–446, DOI10.1214/22-AAP1819, arXiv:1810.05629, https://arxiv.org/pdf/1810.05629, Theorem2.1 and §§3.2–3.5 prove coupled Hausdorff graph limits via exactly the shared-Brownian natural-scale/time-change mechanism, chiefly on a bounded interval with two degenerate endpoints; Theorem4.2 handles Rabi oscillations. That proof technology and the graph notion are prior. The present distinct target is the general halfline Eq14 with its own invariant normalizing constant, the necessary and sufficient pushed-speed criterion, arbitrary subsequential first-passage limits, an explicit failure of x-space concentration to suffice, and verification of the corrected technical condition. We do not claim to invent time-change or excursion methods. Exact live repository search 1705.08163 was empty at discovery. Conventional source/title/related direct searches show the two important prior papers above, not the exact general criterion; specialty coverage and priority remain provisional.

## 2. Model and theorem

Fix locally smooth real a,b and c>0 on (0,infinity) (local regularity sufficient for ordinary nondegenerate diffusion theory). Consider the source's SDE for positive starts
\[
 dX_t=\frac{\lambda_\epsilon^2}{2}(\epsilon a(X_t)-b(X_t))dt
       +\lambda_\epsilon c(X_t)dW_t .
\]
Put \(h_0'=b/(2c^2), h_1'=-a/(2c^2)\), \(q(x)=\int_0^x e^{2h_0(u)}du\). Assume:

- \(q\) is finite on (0,infinity), strictly increasing onto (0,infinity).
- For every sufficiently small \(\epsilon>0\), the scale integral of \(e^{2(h_0+\epsilon h_1)}\) diverges at both endpoints, so its anchored primitive is a bijection onto R.
- \(Z_\epsilon=\int_0^\infty c(x)^{-2}e^{-2(h_0(x)+\epsilon h_1(x))}dx\) is finite positive, tends to infinity, and the normalized measure \(\pi_\epsilon(dx)=Z_\epsilon^{-1}c^{-2}e^{-2(h_0+\epsilon h_1)}dx\) concentrates at 0. These are the source's i)–viii) relevant scale and invariant requirements, with its qualitative clauses replaced by precise ones. For instance if the unperturbed speed is infinite near0, finite away0, and \(h_1\ge0\), then \(Z_\epsilon\to\infty\) by monotone convergence and concentration follows from the tail domination; concentration is assumed explicitly here.
- The source time scaling satisfies \(\lambda_\epsilon^2/(2Z_\epsilon)\to J>0\).

Fix a reference \(x_*>0\), and define
\[
 s_\epsilon(x)=q(x_*)+\int_{x_*}^x e^{2(h_0(u)+\epsilon h_1(u))}du,\qquad
 \mu_\epsilon=(s_\epsilon)_\#\pi_\epsilon .
\]
The anchor ensures \(s_\epsilon(x)\to q(x)\) locally uniformly for positive x. Write \(\varphi(y)=q^{-1}(y_+)\), with \(q^{-1}(0)=0\). Then \(s_\epsilon^{-1}\to\varphi\) locally uniformly on R. Indeed for y>0 this follows by monotone inversion about each fixed x; for y≤0 use \(s_\epsilon(\delta)\to q(\delta)>0\) for any δ>0 to bound inverse by δ. Local uniformity follows from monotonicity and continuity of the limit.

**Theorem A (all subsequential first-passage laws).** Take fixed \(0<y<z<\infty\). Along any subsequence for which \(\mu_\epsilon\) converges weakly on the two-point compactification of R to a probability \(\bar\nu\), the restriction \(\nu=\bar\nu|_{\mathbb R}\) is a subprobability supported on (-infinity,0]. For \(T_{y\to z}^{(\epsilon)}\), first passage of the diffusion from y to z,
\[
 T_{y\to z}^{(\epsilon)}
 \ \Rightarrow\ \frac{1}{2J}\int_{\mathbb R} L_{H_{q(z)}}^r\,\nu(dr),       \tag{1}
\]
where \(B\) is standard BM started at q(y), \(H_l=\inf\{u:B_u=l\}\), and \(L_u^r\) is its jointly continuous local time normalized by \(\int_0^u f(B_v)dv=\int f(r)L_u^r dr\). The atom at negative infinity in \(\bar\nu\) contributes nothing. The law in (1) is the mixture with mass q(y)/q(z) at zero and remaining component given by the same integral with BM starting at zero. If that latter component itself has a zero atom (e.g. support away from zero), additional mass at zero is possible. For \(\nu=0\) the limit is identically zero.

**Theorem B (sharp criterion).** The following are equivalent:
(i) \(\mu_\epsilon\Rightarrow\delta_0\) on R.
(ii) For even one fixed pair \(0<y<z\), the source passage limit holds, namely
\[
 \mathbb E e^{-\theta T^{(\epsilon)}_{y\to z}}
 \longrightarrow
 \frac{1+(\theta/J)q(y)}{1+(\theta/J)q(z)},\qquad \theta\ge0.      \tag{2}
\]
In particular (i) implies this for every fixed pair. The source's corrected intended technical condition is sufficient:
\[
 \lim_{\delta\downarrow0}\limsup_{\epsilon\downarrow0}
 \int_0^\delta \pi_\epsilon([0,u])^2\,ds_\epsilon(u)=0.       \tag{3}
\]
It is stronger than needed for distributional conclusions. We do not assert convergence of unbounded moments of the prelimit without additional uniform integrability.

**Theorem C (spike graph under the sharp criterion).** Under (i), for deterministic positive starts \(x_\epsilon\to x>0\) there is a common-Brownian coupling in which the graphs over each fixed physical time horizon \([0,T]\), \(T>0\), converge almost surely as compact subsets of the time-position plane to the image of
\[
 u\mapsto (L_u^0/(2J),\ \varphi(B_u)),
 \qquad B_0=q(x),                                    \tag{4}
\]
restricted to clock times at most T. The graph at time zero contains an initial vertical segment from 0 to the maximum of BM before first hitting zero, mapped by q^{-1}; its maximum has tail q(x)/q(z) for z>=x. This initial spike is distinguished from the later Poisson points. The later nonzero vertical intervals \([0,m]\) at times t>0 are the heights of the positive BM excursions, with point-process intensity
\[
 J\,dt\,\frac{dq(m)}{q(m)^2},\qquad m>0.                \tag{5}
\]
The graph's base lies at zero; the process converges in the sense of time-integrated observations to the zero path. The image (4) is equal in law to reflected BM in q-space parametrized by its regulator/local-time normalization in the source, namely \(Jt=L_{\rm ref}\) where \(L_{\rm ref}\) is the regulator of the reflected standard BM (equal to the local time at 0 of its underlying signed BM in the usual Tanaka convention). Indeed time-deleting the negative excursions of B produces reflected Brownian motion with regulator \(L_B^0/2\). Alternatively positive excursions have half the signed-Brownian absolute excursion intensity, exactly compensated by the clock \(L^0/(2J)\). No Skorokhod J1 convergence to a point-valued spike process is asserted. One may also take positive starts whose natural scales converge to 0, with no initial spike.

## 3. Exact time-change and all subsequential limits

Let \(B^\epsilon\) be Brownian motion of variance rate one started at \(s_\epsilon(y)\), coupled by adding that deterministic starting value to a common zero-start BM. Its occupation clock is exactly
\[
 A_\epsilon(u)=\frac{Z_\epsilon}{\lambda_\epsilon^2}
                \int L_u^{\epsilon,r}\,\mu_\epsilon(dr).
\]
To verify, the scale derivative is \(s_\epsilon'=e^{2(h_0+\epsilon h_1)}\), and by Itô the diffusion \(s_\epsilon(X)\) has zero drift and instantaneous variance \(\lambda_\epsilon^2 c(x)^2 s_\epsilon'(x)^2\). In scale coordinates r, Brownian physical time change therefore has density \((\lambda_\epsilon^2 c(s_\epsilon^{-1}(r))^2 s_\epsilon'(s_\epsilon^{-1}(r))^2)^{-1}\) against dr. Changing r back to x gives exactly \(\lambda_\epsilon^{-2} c(x)^{-2}e^{-2(h_0+\epsilon h_1)}dx\). The occupation formula proves the displayed clock. Its density is positive continuous, making A strictly increasing and continuous. It tends to infinity a.s. by BM recurrence and time spent in any fixed nontrivial compact interval, so the inverse exists for all physical times. This constructs the unique-in-law regular positive diffusion with no finite explosion, in accord with the scale condition. Thus \(X_t\) is represented by \(s_\epsilon^{-1}(B^\epsilon_{A_\epsilon^{-1}(t)})\), and hitting z is exactly \(A_\epsilon(H_{s_\epsilon(z)}(B^\epsilon))\).

For any fixed a>0, choose δ>0 with q(δ)<a/2. Then \(s_\epsilon(\delta)<a\) eventually, and \(\mu_\epsilon([a,\infty))\le\pi_\epsilon([\delta,\infty))\to0\). This proves no positive limiting support and no atom at +infinity in the compactified limit. Joint continuity of local time and pathwise compact spatial range on compact Brownian time horizons give, uniformly for u in each interval [0,K],
\[
 A_\epsilon(u)\to A(u)=\frac1{2J}\int L_u^r(B)\nu(dr).    \tag{6}
\]
Here \(B\) started at q(y). Indeed the epsilon-start local time is the same field translated in the space variable by a vanishing amount. On [0,K] this is uniform in r by continuity and compact support. The family r→L_u^r(B), 0≤u≤K, is compact for sup norm among continuous compactly supported functions (continuous extension by zero to ±infinity). Weak convergence on the compactification and the finite total mass bound hence give uniform convergence in u by a finite net. Compactification is important: x-space concentration alone does not rule out loss of mass at minus infinity in scale.

Brownian first hitting times of positive levels \(a_\epsilon=s_\epsilon(z)-s_\epsilon(y)\to q(z)-q(y)>0\) converge almost surely to that of the limiting level. For level increases this uses immediate crossing above the first-hit level by the strong Markov property; for approach from below, continuity of the path yields the corresponding left continuity (otherwise a limiting earlier hit would contradict first passage). Combine with (6) on a random finite Brownian horizon, using the simultaneous event for integer horizons. This proves (1) even if the limiting clock is identically zero or fails to be strictly increasing. The first-exit probability to q(z) before zero from q(y) is q(y)/q(z). On that event the local times at negative and zero levels vanish; otherwise the fresh BM after first hitting zero gives precisely the other component by strong Markov. This proves the stated mixture with the noted caveat about further zero mass.

## 4. Sharpness from killed Brownian local-time moments

For BM starting at0 and killed at \(H_l\), l>0, the Green density for level r<l is
\[
 G_l(x,r)=2(l-\max(x,r)),\quad x<l.
\]
One derivation: stop also at −M and solve the continuous piecewise linear Dirichlet Green function with derivative jump −2 at r. The result is \(2(\min(x,r)+M)(l-\max(x,r))/(l+M)\) for x,r between −M and l. Increasing M to infinity gives the displayed potential kernel by monotone convergence for nonnegative test functions; Brownian local-time expectation at each point follows by continuity or direct Tanaka/optional stopping on the finite interval. Constants use the occupation normalization above.

For any subprobability \(\nu\) supported r≤0, put \(V=(2J)^{-1}\int L_{H_l}^r\nu(dr)\). Then
\[
 EV=\frac{l}{J}\nu(\mathbb R),\qquad
 EV^2=\frac{2l}{J^2}
       \iint (l-\max(r,s))\,\nu(dr)\nu(ds).          \tag{7}
\]
The second may be infinite. For justification one may use the additive-functional identity \(E_x[C_H^2]=2\int G_l(x,r)G_l(r,s)\nu(dr)\nu(ds)\) with \(C_H=\int L_H^r\nu(dr)\), a direct Markov/occupation formula. Here is a local-time proof avoiding any hidden integrability restriction: approximate each local time by its uniform small-neighborhood occupation density, first in a bounded killing interval [−M,l] and with \(\nu\) supported on a compact subset of that interval. The Kac formula for bounded occupation densities follows by writing the square as the ordered double integral and applying strong Markov. The same formula at fourth order gives a uniform bound \(4!(\sup G_{-M,l})^4\nu(\mathbb R)^4\) for the approximating occupation functionals, since each approximation integrates against a measure of total mass at most one; thus the second moments converge by UI and pathwise uniform continuity of local time. The Green kernels are uniformly continuous on the bounded closed interval, giving convergence on the right. Now increase compact truncations of \(\nu\) and M; local times and Green terms increase, so all displayed identities follow by monotone convergence. Substitution \(G_l(0,r)=2l\) for r≤0 gives (7).

For \(\nu=\delta_0\), \(L_{H_l}^0\) is exponential of mean 2l. This classical fact follows from the positive Brownian excursion measure under local time: \(n_+(\max e\ge l)=1/(2l)\) (equivalently gambler's ruin together with Tanaka normalization), so the first local-time label attaining l is exponential of that rate. It also follows from the Kac moments \(k!(2l)^k\), whose mgf determines the law near zero. Thus V is exponential with mean l/J. Adding the initial gambler's ruin mixture gives (2).

Conversely suppose (2) holds for one y,z. Every compactified subsequence has a further weakly convergent subsequence. By (1), its mixture's law must equal the source target. Subtract the common fixed zero component of weight q(y)/q(z)<1: uniqueness of probability laws implies V itself is exactly Exp(mean l/J), regardless of whether V had extra zero mass. By (7) its mean forces \(\nu(\mathbb R)=1\); then the second moment equals \(2l^2/J^2\) only if \(\int\int[-\max(r,s)]\,\nu(dr)\nu(ds)=0\). If any \(\nu((-\infty,0))>0\), some a>0 has \(\nu((-\infty,-a])>0\), making this integral at least \(a\nu((-\infty,-a])^2>0\). Hence \(\nu=\delta_0\). All compactified subsequences therefore have the same delta0 limit; this entails weak convergence on ordinary R also, since the limit has no boundary mass. This proves the exact necessity without postulating prelimit moment convergence. The moment computation is only on the limiting Brownian functional.

To show (3) sufficient, fix a>0 and choose fixed δ with q(δ)<a/4. Eventually \(s_\epsilon(\delta)\) is close to q(δ), hence larger than −a/2. Since s maps (0,δ] onto (−infinity,s(δ)], the integral in (3) is at least
\[
 \int_{-a}^{-a/2}\mu_\epsilon((-\infty,r])^2dr
 \ \ge (a/2)\mu_\epsilon((-\infty,-a])^2 .
\]
Take limsup ε→0, then δ→0, obtaining vanishing mass below −a. Positive tail already vanishes, yielding (i). The literal printed constant-in-u integrand in source Eq16 would give infinity for each ε because \(F_\epsilon(z)>0\) and the scale primitive diverges; the u-dependent interpretation is forced by surrounding argument (17).

## 5. Graph and spike law

Under (i) the clock convergence (6) is uniform on every compact interval to \(L_B^0/(2J)\). The same argument for varying deterministic starts with \(s_\epsilon(x_\epsilon)\to q(x)\) works. Local uniform inversion of s gives \(s_\epsilon^{-1}(B_u^\epsilon)\to \varphi(B_u)\) uniformly on compact u-intervals. Both are almost sure simultaneous under the single Brownian coupling.

Fix deterministic T>0. The inverse local-time at deterministic label 2JT is a.s. finite and its two one-sided inverses agree. Indeed the intervals on which L^0 is constant off zero are Brownian excursions; their local-time labels form the Poisson excursion process, so a fixed positive deterministic label is a.s. not among them (first restrict to excursions of duration or height exceeding 1/n, then countable union). The initial pre-zero hitting interval has label0 only. Equivalently use continuity in probability and absence of fixed discontinuities of the inverse-local-time subordinator. Consequently \(A_\epsilon^{-1}(T)\to H_T^*=\inf\{u:A(u)>T\}\), by bracketing with clock values strictly below and above T on either side. The compact image of the parameter interval \([0,A_\epsilon^{-1}(T)]\) under the continuous curve \(u\mapsto(A_\epsilon(u),s_\epsilon^{-1}(B_u^\epsilon))\) is exactly its physical-time graph. Uniform convergence on a common finite random compact interval, plus endpoint convergence and uniform continuity of the limiting curve, gives Hausdorff convergence to the image \([0,H_T^*]\). This argument is for each fixed deterministic T (simultaneous for countably many chosen horizons), not for all random spike times as endpoint horizons.

Before B hits zero, its local time is zero; starting q(x)>0 this contributes the entire vertical segment \([0,q^{-1}(\max_{u\le H_0} B_u)]\) at time0. Standard hitting probability to higher q(z) before zero gives the stated initial tail. Afterwards each positive excursion has constant clock label and continuous range from0 to its maximum, hence vertical interval. Negative excursions give only base position 0. Positive excursion maximum intensity under standard symmetric BM local time is \(d\ell\,dh/(2h^2)\); this is the classical normalization from the \(1/(2h)\) hitting tail. Substitute \(\ell=2Jt,\ h=q(m)\) to get (5). Independent stationary excursion law after H_0 gives this Poisson process on t>0 and independent of initial segment. Brownian motion with its negative intervals removed is reflected BM, with regulator \(L_B^0/2\) by Tanaka's formula; its absolute-BM representation gives precisely the source ConjA under its regulator normalization. We have not claimed an ordinary pointwise càdlàg limit graph.

For time-integrated observations, let f(t,x) be bounded continuous on compact time/position rectangles. On the above coupling path range up to T is contained in a finite random compact rectangle for all sufficiently small ε. Physical change of variables yields
\[
 \int_0^T f(t,X_t^\epsilon)dt
 =\int_0^{A_\epsilon^{-1}(T)}
        f(A_\epsilon(u),s_\epsilon^{-1}(B_u^\epsilon))dA_\epsilon(u).
\]
Uniform convergence of integrands on the random compact interval and clocks, plus endpoint convergence and atomless limiting Stieltjes measure dA, gives limiting integral with f(A(u),varphi(B_u)) dA. Since dL^0 supported on B=0, this equals \(\int_0^T f(t,0)dt\). This is convergence of integrated observations, not an unjustified fixed-time almost sure pointwise claim.

## 6. Smooth example showing why ordinary invariant concentration is insufficient

On positive x choose \(b=0,\ c(x)=x\exp[-1/(2\sqrt x)],\ a(x)=2\exp[-1/\sqrt x]\). Extend a,b,c smoothly by zero at0; coefficients are locally smooth and globally at most linear on positive x. Then \(h_0=0,\ q(x)=x\), \(h_1=1/x\). At ε=0, X is a nonnegative local martingale. It converges a.s. to a finite limit; if that limit were positive, the quadratic variation would diverge because c bounded below on a compact neighborhood of the limit, contradicting finite convergence of a continuous local martingale via DDS. Thus it tends to0; there is no positive fixed point. For ε>0, the scale derivative \(e^{2\epsilon/x}\) has integral infinite at 0 and infinity, so the regular positive diffusion never reaches either boundary in finite time, as also follows from the occupation construction. The drift is repulsive throughout positive x, \(b=o(a)\) at0, and \(|dh_1/dq|=x^{-2}\) is bounded on each set x≥δ>0, as required by the source. The endpoint itself remains an absorbing solution if started exactly at0, which is outside the positive communicating class; the source only requires positive trajectories not hit0. No assertion here of approximation for initial x=0.

The unperturbed invariant density is \(x^{-2}e^{1/\sqrt x}\), integrable away from0 and diverging at0. The perturbed invariant density is
\[
 \pi_\epsilon(dx)=Z_\epsilon^{-1}x^{-2}
                  \exp(x^{-1/2}-2\epsilon/x)\,dx .
\]
With \(u=x^{-1/2}\), this becomes the density proportional to \(2u\exp(u-2\epsilon u^2)du\) on u>0. Completing the square leaves a factor \(\exp[1/(8\epsilon)]\) times \(2u\exp[-2\epsilon(u-1/(4\epsilon))^2]\). It is integrable, Z tends infinity, and \(4\epsilon u\to1\) in probability (rescale the last Gaussian; its relative width is order sqrt epsilon; multiplication by u changes neither concentration nor vanishing tails). More explicitly, the Gaussian integrals outside \(|4\epsilon u-1|>\eta\) are bounded by a polynomial in epsilon^-1 times exp[-eta²/(8epsilon)], relative to the central interval of width epsilon^-1/2 with u comparable epsilon^-1. Thus \(x/(16\epsilon^2)\to1\) in probability, in particular ordinary x-space concentration at0 holds.

But \(s_\epsilon(x)=1+\int_1^x e^{2\epsilon/t}dt\). Fix C>16, then with probability tending to1, x<C epsilon². The integral from \(2C\epsilon^2\) to \(3C\epsilon^2\) is at least \(C\epsilon^2\exp[2/(3C\epsilon)]\to\infty\), so \(s_\epsilon(x)\to-\infty\) in probability under \(\pi_\epsilon\). Hence the entire pushed speed mass escapes to minus infinity. Under the prescribed scaling, Theorem A gives \(T_{y\to z}^\epsilon\Rightarrow0\) for every fixed pair, not the source law. This satisfies the scale/invariant hypotheses and qualitative source i)–viii) as quantified on the strictly positive class, but **does not satisfy the intended extra condition (3)**. It confirms that some additional scale-space requirement is indispensable. In particular the sharp criterion is not implied simply by invariant concentration in the original x-coordinate. It is not a disproof under the corrected ix or a claim of alternative physical-device performance.

The direct prior pieces above remain essential; the proposed new mathematical content is the exact halfline speed criterion and classification rather than a new broad principle of stochastic time change. Independent review requested.
