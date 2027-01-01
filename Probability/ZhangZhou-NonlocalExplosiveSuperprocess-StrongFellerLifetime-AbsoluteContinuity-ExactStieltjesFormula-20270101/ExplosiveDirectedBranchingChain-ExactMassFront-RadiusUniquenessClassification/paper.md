# The exact post-explosion mass front and complete uniqueness criterion for a directed non-local branching chain

Blake Stone — January 1, 2027

## Abstract

Zhang and Zhou's explicit explosive non-local superprocess on the positive integers gives nonuniqueness of the cumulant equation even for one strictly positive bounded initial function. We determine the exact almost-sure high-level mass profile of its monotone cutoff limit, uniformly in the sense of a common event for all times. The factorial-normalized mass at level \(j\), raised to power \(1/j\), converges to the time elapsed since explosion (zero before and at explosion). This yields a complete criterion for every bounded nonnegative initial function: uniqueness is governed by the radius of convergence of an explicit weighted power series. If that radius is positive, the extremal cumulants differ at every site and every positive time; if it is zero they coincide everywhere. We characterize precisely which exploding paths contribute to the difference at any deterministic deadline. No claim is made about other non-local branching kernels.

## 1. Precise source and model

W. Zhang and X. Zhou, *Right realizations of non-local superprocesses with possible explosion*, December 30, 2026, [actual primary arXiv:2612.48443v1](https://arxiv.org/html/2612.48443v1), Theorem 2.2 and Eq. (2.11) characterize the separation of the least and greatest cumulant solutions using the monotone cutoff limit \(S_t(f)\). Their Example 5.7 and Proposition 5.8, §5.2, take \(E=\mathbb N=\{1,2,\ldots\}\), trivial spatial motion, \(b=c=\eta=0\), and the branching kernel
\[
 H(k,d\nu)=\delta_{2^k\delta_{k+1}}(d\nu).
\tag{1}
\]
Every unit of mass at site \(k\) produces a birth of mass \(2^k\) at site \(k+1\) at rate one, leaving the entire mass of the parent unchanged. Thus every family keeps its mass forever; all births are uncompensated and exceed one. For the source's cutoff \(n\), births of mass larger than \(n\) and their descendants are suppressed. The uncut total mass explodes almost surely in finite time from any unit atom. Source Proposition 5.8 proves strict separation of both solutions for the specific positive bounded function \(f(k)=2^{-k(k-1)/2}\), and its exact large-site gap. Our result concerns **all** bounded nonnegative functions in this exact same kernel and the mass profile behind the separation; it does not claim the original example, its explosion result, or its general characterization (2.11) as new.

Fix an initial site \(k\ge1\), start from \(\delta_k\), and let \(\zeta\) be the explosion time in their common family construction. For \(j\ge0\) define the fixed-level monotone cutoff mass
\[
 Z_j(t):=\lim_{n\to\infty}X_t^{(n)}(\{k+j\}),\quad
 M_j=2^{k+j-1}\ \ (j\ge1),\quad
 P_j=\prod_{i=1}^j M_i=2^{kj+j(j-1)/2},\quad P_0=1.
\tag{2}
\]
The usual absorbed process is not a finite measure after \(\zeta\); \(Z_j(t)\) always refers to the coupled truncations, not to coordinates assigned to the absorbing state. Each fixed coordinate is finite at every finite time, including after total-mass explosion, as proved below.

**Theorem 1 (mass-front law).** Almost surely, on one event simultaneously for every real \(t\ge0\),
\[
 \lim_{j\to\infty}\left(\frac{j!\,Z_j(t)}{P_j}\right)^{1/j}
       =(t-\zeta)_+ .
\tag{3}
\]
If \(\zeta=\infty\) the right side is interpreted as zero at every finite \(t\). In particular before explosion only finitely many levels are occupied, while after explosion the ratio in (3) is strictly positive and is exactly the elapsed time since explosion.

For bounded nonnegative \(f:\mathbb N\to[0,\infty)\), define
\[
 R_f=\left(\limsup_{j\to\infty}
     \left(\frac{P_j f(k+j)}{j!}\right)^{1/j}\right)^{-1}
     \ \in[0,\infty],
\tag{4}
\]
with inverse zero equal to infinity and inverse infinity equal to zero. This radius is independent of \(k\), despite the notation \(P_j=P_j(k)\).

**Theorem 2 (complete uniqueness classification).** For every deterministic \(t>0\), from every initial site \(k\), almost surely
\[
 \{S_t(f)<\infty\}
     =\{\zeta>t\}\ \cup\
       \{\max(0,t-R_f)<\zeta\le t\}.
\tag{5}
\]
If \(R_f=\infty\), use \(\max(0,t-R_f)=0\); if \(R_f=0\), the second event is empty. Equality of events is modulo probability-zero sets. In particular the source cumulant equation (2.7) with the kernel (1) has a unique solution in its specified bounded-on-compacts nonnegative solution class if and only if \(R_f=0\). If \(R_f>0\), its extremal solutions are strictly different at every \(k\) and every positive \(t\). The cutoff Laplace discrepancy comes exactly from exploding paths with explosion time in the second interval in (5):
\[
 e^{-\underline V_t f(k)}-e^{-V_t f(k)}
  =\mathbb E_{\delta_k}\!\left[e^{-S_t(f)};
          \ \max(0,t-R_f)<\zeta\le t\right].
\tag{6}
\]
We assert (5) for each deterministic time, not a pathwise decision at the random boundary \(t=\zeta+R_f\) or at \(t=\zeta\). Formula (3) itself does hold there.

## 2. Exact coordinate process and explosion time

In the directed kernel (1) no offspring ever returns to the same or an earlier site. Consequently the dynamics of a finite set of the first \(j+1\) levels does not depend on any subsequent levels. On a probability space with independent rate-one Poisson processes \(N_i\), \(i\ge1\), construct the entire countable array recursively:
\[
 Z_0(t)=1,\qquad
 A_i(t)=\int_0^t Z_{i-1}(r)\,dr,\qquad
 Z_i(t)=M_i N_i(A_i(t)),\quad i\ge1.
\tag{7}
\]
Every fixed level is finite, nondecreasing and càdlàg at each finite time, by induction, since the preceding level is bounded on compact intervals.

To justify that (7) is the actual monotone truncation field of the source in this model, note that at site \(k+i-1\) the currently present families have total mass \(Z_{i-1}\), each retaining its mass and giving birth at that mass as Poisson rate. Their summed conditional birth intensity to the next site is exactly \(Z_{i-1}\). No feedback from any later site occurs, and a birth adds exactly \(M_i\). The usual independent Poisson-clock representation of a finite pure-birth chain therefore gives (7) jointly for every finite initial segment (alternatively construct successively, conditioning on the previous full coordinate path, and use superposition of independent Poisson clocks of the newly born constant-mass families). Each finite cutoff retains exactly an initial segment of the edges in (7), since \(M_i\) strictly increases, and any larger cutoff produces the same preceding paths when the clocks are shared. Thus this single construction is a version of the coupled cutoff array in this model. It has the same finite-dimensional and full countable path law as the source family construction. In particular \(\zeta\) is the first accumulation time of births in the entire array, by their Theorem 2.1 and §3.

Every fixed level has finitely many births on a compact time interval, as follows from (7). Before \(\zeta\) there have been only finitely many births, so only finitely many levels can be occupied. If \(\zeta<s\), infinitely many births have occurred by \(s\), and their levels must be unbounded. Reaching level \(i\) entails reaching each predecessor, so
\[
 Z_i(s)\ge M_i\quad\text{for every }i\ge1
             \quad\text{on }\{\zeta<s\}.
\tag{8}
\]
We only need this assertion at \(s>\zeta\). The source proves \(\zeta>0\) almost surely, \(\mathbb P_{\delta_k}(\zeta<\infty)=1\), and \(\mathbb P_{\delta_k}(\zeta<t)>0\) for each \(t>0\), by the sum of first-child waiting times with finite expected tail (Example 5.7, proof of Proposition 5.8). These facts also follow directly by following one succession of descendants in the family construction: its successive independent exponential waiting times have means \(1,M_1^{-1},M_2^{-1},\ldots\) with finite sum. A finite prefix has positive chance to fit in any positive allotted duration, and a sufficiently late tail fits in the remaining duration with positive probability by Markov's inequality. The total explosion occurs no later than that succession's accumulation. There is additionally a positive chance of no initial birth before any given finite time, as the root birth clock has rate one.

## 3. Upper bound in the mass-front law

Fix rational \(0\le s<t\) and integers \(m,K\ge1\). Let \(E_{s,m,K}\) be the event that at time \(s\) the occupied levels are contained in \(0,\ldots,m\) and their masses are at most \(K\). This event depends only on the first \(m+2\) levels: requiring \(Z_{m+1}(s)=0\) excludes every higher level because births only move upwards. On \(\{s<\zeta\}\) some \(E_{s,m,K}\) occurs, by finiteness of the visited levels and of every coordinate.

For each \(j>m\), the initial \(j+1\) levels form a finite-dimensional pure-birth Markov process. Its conditional future expectations from the time \(s\) state satisfy the upper-triangular linear equations with derivative of the expected level \(i\) mass equal to \(M_i\) times the expected level \(i-1\) mass. These follow by (7), or the birth intensities and integration; all expectations at a single fixed level are finite for any finite initial configuration, by induction. Solving these equations, or iterating the integrals, gives exactly
\[
 \mathbb E[Z_j(t)\mid\mathcal F^{[j]}_s]
 =\sum_{i=0}^j Z_i(s)\frac{P_j}{P_i}\,
                         \frac{(t-s)^{j-i}}{(j-i)!},
\tag{9}
\]
where \(\mathcal F^{[j]}_s\) is the filtration of the finite chain through level \(j\). This uses only finite chains, so makes no invalid global Markov assertion after explosion. On the stated event, (9) and \(j!/(j-i)!\le j^i\) yield
\[
 \mathbb E\!\left[{\bf1}_{E_{s,m,K}}\frac{j! Z_j(t)}{P_j}\right]
 \le K(t-s)^j\sum_{i=0}^m\frac{j^i}{P_i(t-s)^i}
 \le C_{s,t,m,K}\,j^m(t-s)^j.
\tag{10}
\]
For any fixed \(\delta>0\), Markov's inequality now bounds the probability of having \(E_{s,m,K}\) and \(j!Z_j(t)/P_j>((1+\delta)(t-s))^j\) by \(Cj^m(1+\delta)^{-j}\). This is summable over \(j\). Borel–Cantelli and countable intersections over rational \(s,t,\delta>0\), integers \(m,K\), followed by \(\delta\downarrow0\), give
\[
 \limsup_j (j!Z_j(t)/P_j)^{1/j}\le t-s
 \quad\text{for all rational }0\le s<t,\text{ whenever }s<\zeta .
\tag{11}
\]
The case \(s=0\) is included by the same expectation calculation. For real \(t\ge\zeta\), use rational \(t'>t\) and \(Z_j(t)\le Z_j(t')\), then rational \(s<\zeta\) approaching \(\zeta\). This proves the upper bound \(t-\zeta\), including zero at \(t=\zeta\). At \(t<\zeta\) all sufficiently high levels are identically zero at that time, so the limit there is zero. The argument is pathwise on the single countable-intersection event and covers every real time.

## 4. Lower bound in the mass-front law

Fix rational \(s\ge0\) and rational \(0<\delta<1\). For a standard rate-one Poisson process \(N\), Chernoff's inequality at integer times gives constants \(c_\delta,C_\delta>0\) such that for large \(a\)
\[
 \mathbb P(\exists u\ge a:N(u)<(1-\delta)u)\le C_\delta e^{-c_\delta a}.
\tag{12}
\]
Indeed impose \(N(i)\ge(1-\delta/2)i\) at all integers \(i\ge\lfloor a\rfloor\); the probabilities of failure are bounded by a geometric sum of \(e^{-c_\delta i}\). For \(u\in[i,i+1]\), monotonicity and sufficiently large \(i\) imply \(N(u)\ge N(i)\ge(1-\delta)u\).

For each \(i\ge1\) the random clock origin \(A_i(s)\) depends only on lower-level Poisson processes \(N_1,\ldots,N_{i-1}\), so is independent of \(N_i\). Conditional on those lower clocks, the shifted increments \(N_i(A_i(s)+u)-N_i(A_i(s))\) are a rate-one Poisson process in \(u\). Consequently (12) applies to them with the same constants, including on realizations where the total mass at time \(s\) has already exploded (the fixed preceding coordinates and \(A_i(s)\) remain finite). Choose \(a_j=K_\delta\log j\) with \(K_\delta\) sufficiently large. By a union bound over all \(1\le i\le j\), the probability that at least one of those shifted clocks fails its lower bound for some \(u\ge a_j\) is at most \(C_\delta j e^{-c_\delta a_j}\). Pick \(K_\delta\) so that this is summable over \(j\). Borel–Cantelli gives, almost surely for all sufficiently large \(j\),
\[
 N_i(A_i(s)+u)-N_i(A_i(s))\ge(1-\delta)u
 \qquad (1\le i\le j,\ u\ge a_j).
\tag{13}
\]
No independence between the failure events for different levels is asserted or needed. Intersect these probability-one events for all rational \(s\ge0,\delta\in(0,1)\).

Now work on one such realization with \(\zeta<s\). For each large \(j\), take the seed level \(m=m_j=\lceil5\log_2 j\rceil<j\) and the small positive time delay \(h=j^{-2}\). By (8) the seed at time \(s\) has mass at least \(M_m\). For every \(i\ge m\), \(M_i h\ge M_m h\ge 2^{k-1} j^3\), which exceeds \(a_j\) and eventually makes \((1-\delta)M_i h\ge1\). Write \(\sigma_i=s+(i-m)h\) for the successive level onsets.

We first show by induction that \(Z_i(\sigma_i)\ge M_i\) for \(m\le i\le j\). This is true at the seed. If it holds for \(i-1\), the compensator increment
\[
 A_i(\sigma_i)-A_i(s)=\int_s^{\sigma_i}Z_{i-1}(r)\,dr
 \ge h M_{i-1}\ge a_j
\]
by nondecrease over the last interval of length \(h\). Equation (13) thus produces at least one new birth at level \(i\) by \(\sigma_i\). This proves the induction, and also ensures that for every \(t\ge\sigma_i\), \(A_i(t)-A_i(s)\ge a_j\), so the Poisson lower bound applies **throughout** the subsequent time interval, not just at a single observation.

Therefore for all \(t\ge\sigma_i\), \(i>m\), equations (7),(13) give
\[
 Z_i(t)\ge (1-\delta)M_i\int_s^t Z_{i-1}(r)\,dr
 \ge (1-\delta)M_i\int_{\sigma_{i-1}}^{t-h}Z_{i-1}(r)\,dr .
\tag{14}
\]
Here \(t-h\ge\sigma_{i-1}\); dropping the last \(h\) is simply a useful deterministic loss in the comparison. Starting from \(Z_m(t)\ge M_m\) for all \(t\ge s\), iterate (14). One obtains exactly the lower profile
\[
 Z_i(t)\ge
 M_m(1-\delta)^{i-m}\frac{P_i}{P_m}\,
          \frac{(t-s-(i-m)h)^{i-m}}{(i-m)!},
 \qquad t\ge\sigma_i.
\tag{15}
\]
The induction step integrates the preceding power over \([\sigma_{i-1},t-h]\), whose length is \(t-s-(i-m)h\), increasing the power by one and dividing by the next integer.

Fix any real \(t>s\). Since \((j-m)h\to0\), for all sufficiently large \(j\) we have \(t\ge\sigma_j\) and can apply (15). Divide by \(P_j/j!\) and take the \(j\)-th root:
\[
 \left(\frac{j!Z_j(t)}{P_j}\right)^{1/j}
 \ge \left(\frac{M_m}{P_m}\,\frac{j!}{(j-m)!}\right)^{1/j}
        (1-\delta)^{(j-m)/j}
        (t-s-(j-m)h)^{(j-m)/j}.
\tag{16}
\]
The first prefactor tends to one. Indeed \(|\log(M_m/P_m)|=O_k(m^2)\), \(0\le\log(j!/(j-m)!)\le m\log j\), and \(m=O(\log j)\). The second tends to \(1-\delta\), the third to \(t-s\). Hence the limiting lower bound is \((1-\delta)(t-s)\). The lower induction (14)–(16) is pathwise and valid for every \(t>s\) on the same event for the rational \(s,\delta\); no additional exceptional event depending on \(t\) was used. Send \(\delta\downarrow0\) over rationals, and \(s\downarrow\zeta\) through rationals \(s>\zeta\). This proves
\[
 \liminf_j (j!Z_j(t)/P_j)^{1/j}\ge t-\zeta,\qquad t>\zeta.
\]
Together with §3 and nonnegativity at the boundary, this proves (3) simultaneously for all times.

## 5. Power-series radius and extremal uniqueness

For every \(k\) the coefficient sequence in (4) is nonnegative. Its radius is independent of \(k\): if \(a_{k,j}=P_j(k)f(k+j)/j!\), then
\[
 a_{k,j+1}=\frac{2^k}{j+1}a_{k+1,j}.
\]
Taking limsup of the respective roots gives the same value, because the factor \(2^k/(j+1)\) has \(j\)-th root tending to one and changing \(1/j\) to \(1/(j+1)\) preserves the limsup in the extended interval \([0,\infty]\). The latter assertion also holds for values zero and infinity, by taking subsequences realizing any positive finite lower and upper bounds, with the elementary monotonic bound for the root powers. Induction proves independence of the starting site.

The source's weighted cutoff variable is exactly
\[
 S_t(f)=\sum_{j\ge0} f(k+j)Z_j(t),
\tag{17}
\]
by monotone convergence and the triangular stabilization at fixed levels from §2. It is finite before explosion because finitely many coordinates are occupied. For \(t>\zeta\) the root growth (3) is strictly positive, so
\[
 \limsup_{j\to\infty}(f(k+j)Z_j(t))^{1/j}
   =(t-\zeta)/R_f .
\tag{18}
\]
The conventions are natural when one of the factors \(R_f^{-1}\) is zero or infinity; the finite factor \(t-\zeta\) is positive here. The ordinary root test for a positive series now gives finiteness in (17) when \(t-\zeta<R_f\), and divergence when \(t-\zeta>R_f\). For a fixed positive time \(t\) the exceptional cases are \(\zeta=t\) and, if \(0<R_f<\infty\), \(\zeta=t-R_f\). The actual source Theorem 5.5 in this no-motion model gives a continuous density of \(\zeta\) on positive finite times, and Theorem 2.1 gives \(\zeta>0\) almost surely. Thus both exceptional equalities have probability zero (also when \(t-R_f\le0\)), proving (5). A pathwise classification at the random critical time is not needed or claimed.

The original source Eq. (2.9) identifies the least cumulant with the limit of the truncation Laplace transforms, so
\[
 \exp[-\underline V_t f(k)]
       =\mathbb E_{\delta_k}\exp[-S_t(f)].
\]
The greatest cumulant is the Laplace transform restricted to \(\{t<\zeta\}\), where \(S_t(f)=X_t(f)\), again by their Eq. (2.9). Subtract, using \(e^{-\infty}=0\) and (5), to obtain (6).

For every \(0\le a<b<\infty\),
\(\mathbb P_{\delta_k}(a<\zeta<b)>0\). Indeed the event of no initial birth before \(a\) has probability \(e^{-a}\), and conditional on this event the process is still just \(\delta_k\) at time \(a\), with fresh exponential root birth clock. The positive probability of explosion in the next \(b-a\) units of time was recalled in §2. This also follows directly from memorylessness in the family construction. Therefore if \(R_f>0\), the interval in (6) has strictly positive probability at every deterministic \(t>0\), and the integrand is strictly positive on it by (5). The right side of (6) is then strictly positive. Since the two finite cumulants are ordered, this means strict inequality at every \(k,t>0\). If \(R_f=0\), (6) is zero for every \(k,t\); the least and greatest solution coincide as functions, and all solutions in the source class lie between them by Theorem 2.2. This is the stated complete classification.

The radius condition is nonvacuous for positive bounded data. The constant function \(f\equiv1\) has \(R_f=0\). The source function \(2^{-k(k-1)/2}\) has \(R_f=\infty\), since the factorial remains in the denominator. For any \(r\in(0,\infty)\), the everywhere positive bounded function
\[
 f_r(k)=r^{-k}k!\,2^{-k(k-1)/2}
\]
has \(R_{f_r}=r\). Indeed its superexponential Gaussian-in-\(k\) decay gives boundedness, and inserting it in (4) leaves the factor \(r^{-j}\) times a fixed constant and the factorial ratio \((k+j)!/j!\) whose \(j\)-th root tends to one. Thus every critical radius occurs, and (5) describes its sharp dependence on the deadline relative to the random explosion time.

## 6. Source and priority scope

The full realization and cumulant extremal-solution machinery, including the exact model (1), nonlocal explosion, the displayed particular positive example and the no-motion lifetime density, are due to Zhang and Zhou, [primary arXiv:2612.48443v1](https://arxiv.org/html/2612.48443v1), Theorems 2.1–2.2, Eqs. (2.9), (2.11), Theorem 5.5, Example 5.7 and Proposition 5.8. Their explicit expected weighted mass in the proof of Proposition 5.8 is an antecedent to the elementary triangular expectation in (9); we do not claim a new finite-level first-moment model.

The new claim is the exact almost-sure mass-front limit (3), whose dependence on the random explosion time is not determined by the expectation formula, and its resulting full weighted radius classification (5)–(6). Classical Poisson superposition, time changes, finite pure-birth expectation equations, Chernoff and Borel–Cantelli arguments, and the ordinary power-series root test are standard tools. Targeted current searches for this directed explosive chain, factorial mass growth controlled by explosion and weighted initial-function uniqueness found the actual original source and unrelated multitype/age-dependent explosion models, not the exact mass-front and radius criterion. No generic front law for arbitrary superprocesses, no general classification of the full source class, and no claim about the random critical boundary of (5) is asserted.
