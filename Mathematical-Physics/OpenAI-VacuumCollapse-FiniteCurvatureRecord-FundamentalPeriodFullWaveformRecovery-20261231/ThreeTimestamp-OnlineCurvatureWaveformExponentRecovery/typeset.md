# Three-timestamp online recovery of the fundamental curvature period, profile, and exponent

Blake Stone — January 1, 2027

## Abstract

For a continuous scalar record with an unknown finite endpoint and a nonconstant \(C^1\) log-periodic profile perturbed by a power-small remainder, we construct a parameter-free online sampler. It requires only three absolute-curvature threshold times, plus \(O(e^{\sqrt{\log Y}}(\log\log Y)^4)\) additional exact signed curvature values, to estimate the growth exponent, least scalar period and normalized signed waveform modulo phase with error \(O(e^{-\sqrt{\log Y}})\). The observations need not be taken before the middle threshold. This replaces the dense exponent-timestamp mesh and full-history curvature mesh in our earlier observation theorem by a local clock estimate and an amplitude-adjusted shift test. Constants are record dependent and the result is conditional for the geometric emitters in OpenAI vacuum-collapse family 390; no physical detector, bounded noise, remote clock, or spacetime echo-period claim is made.

## 1. Model and antecedents

OpenAI, *Vacuum gravitational collapse V: Stable attractors and curvature growth in vacuum collapse*, December 30, 2026, family 390, [immutable primary PDF](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-V-Stable-attractors-and-curvature-growth-in-vacuum-collapse-December-30-2026/paper.pdf), Theorem A(2), Eq. (5.9), Remark 5.2, gives the reported scalar law
\[
 k(t)=A(t_*-t)^{-\nu}\{F(B+\log(t_*-t))+R(t_*-t)\},\qquad
 |R(\rho)|\le C\rho^\epsilon,
\tag{1}
\]
for all sufficiently late times, where \(t_*<\infty\), \(A,\nu,\epsilon>0\), \(B\in\mathbb R\), and \(F\) is a nonconstant real periodic \(C^1\) function. Here \(k\) is continuous on \([t_0,t_*)\); no smoothness of \(R\) is assumed. The source's \(F\) changes sign, but our mathematical theorem needs only nonconstancy. Let \(P>0\) be the least positive period of \(F\), and \(\mathcal O_F\) its unit-\(L^2([0,1])\) signed phase orbit:
\[
 \mathcal O_F=\{x\mapsto F(Px+\phi)/\|F(P\cdot)\|_2:\phi\in\mathbb R\}.
\]
The source Proposition 1.1 provides a two-timestamp logarithmically accurate exponent estimator, while Theorem 5.5 and Corollary 5.6 provide power accuracy from weighted record durations and a dense threshold log-level mesh. Our earlier finite-record waveform recovery theorem [1] uses that power-accurate input and an extraordinarily fine whole-history mesh. The new construction needs neither input nor pre-middle signed samples. Shift/covariance analysis, normalized correlation and log-periodic signal analysis are classical; we claim neither their invention nor a first exponent estimator.

**Theorem.** Fix any continuous record satisfying (1). For every sufficiently large integer \(n\) let \(Y_j=e^{2j+2}\), \(m=\lfloor n/2\rfloor\), \(L=\log Y_n\), \(H=\sqrt L\) and \(e_0=e^{-H}\). There is a deterministic finite online observation procedure knowing none of the unknown parameters in (1) and using only the first crossing timestamps at levels \(Y_{m-1},Y_m,Y_n\) of absolute curvature and at most \(O(e^H(\log L)^4)\) further signed exact readings. It returns \(\widehat\nu,\widehat P>0\) and unit waveform \(\widehat f\) such that
\[
 |\widehat\nu-\nu|+|\widehat P-P|+\inf_{f\in\mathcal O_F}\|\widehat f-f\|_\infty=O(e_0).
\tag{2}
\]
All constants in (2) and acquisition bounds may depend on the fixed record. An explicit deterministic cap \(\lceil e^H(\log L)^5\rceil+1\) never binds for all sufficiently large \(n\). The three threshold-trigger times are exact first-passage timestamps, not evaluations inferred from a finite discrete sample. No count of the conceptual continuous threshold monitoring effort is asserted. Finite numerical operations after observation may be much more numerous than curvature readings; no optimal acquisition or runtime claim is made.

## 2. Three timestamps and a local physical clock

Let \(t_j\) be the first time \(|k(t)|=Y_j\) and \(\delta_j=t_*-t_j\). Exactly as in source Theorem 5.5, running maxima satisfy \(M(t)\asymp (t_*-t)^{-\nu}\): upper bounds use bounded \(F\), bounded early history, and the remainder; the lower bound follows by selecting an earlier point in \([\rho,e^P\rho]\) with \(|F|\) maximal, and the small remainder there. Continuity and unbounded running maximum give finite first crossing times and
\[
 \delta_j\asymp Y_j^{-1/\nu}.
\tag{3}
\]
The unknown endpoint does not enter the observed difference \(D=t_m-t_{m-1}=\delta_{m-1}-\delta_m\). We prove the stronger comparison
\[
 D\asymp\delta_m.
\tag{4}
\]
The upper bound follows from (3) and \(Y_m/Y_{m-1}=e^2\). For the lower, if \(D\ge\delta_m\) there is nothing to show. Otherwise \(\delta_{m-1}/\delta_m=1+D/\delta_m\in[1,2]\). On this range the leading term of (1), multiplied by \(\delta_m^\nu\), is uniformly Lipschitz as a function of \(\rho/\delta_m\), since \(F,F'\) are bounded. At the two crossings the absolute difference in values of \(|k|\) is exactly \((1-e^{-2})Y_m\). By the reverse triangle inequality for absolute values and the uniform remainder bounds at these two times,
\[
 (1-e^{-2})Y_m\delta_m^\nu\le C_1D/\delta_m+C_2\delta_m^\epsilon .
\]
The left side is bounded away from zero by (3), proving (4). In particular no derivative of the remainder and no sign agreement of the crossings is used.

At \(t_m\), define
\[
 S=-\log D,\quad \nu_0=\frac{\log Y_m}{S},\quad
 J=\log L,\quad W=\log\log L .
\]
For early records when these are not positive use a default. By (3),(4),
\[
 S=\frac{\log Y_m}{\nu}+O(1),\quad
 \lambda:=\nu-\nu_0=O(L^{-1}),\quad
 \delta_n/D=O(e^{-cL})
\tag{5}
\]
for a record-dependent \(c>0\). Thus \(S\asymp L\), and \(C_n:=Ae^{\lambda S}\) is bounded above and bounded away from zero, uniformly eventually.

## 3. Online acquisition and the proxy

From \(t_m\) start recording the exact signed \(k\) at \(t_m+jh\), \(j=0,1,\ldots\), where the physical mesh
\[
 h=D e_0 e^{-3W}/J=D e_0/(\log L)^4
\tag{6}
\]
is determined at that time. Stop at \(t_n\) or stop extra readings at the deterministic cap in the theorem (continue waiting for the threshold; output a default if the cap bound). Since \(0<t_n-t_m=\delta_m-\delta_n\le\delta_m=O(D)\), the number of readings is at most \(1+O(D/h)=O(e^H(\log L)^4)\), and the cap is eventually nonbinding. Nothing prior to \(t_m\) other than the two timestamps is needed.

After \(t_n\), work on the log window \([S+W,S+3W]\). If a requested time lies outside the stored interval give a default. For all large \(n\), every \(t_n-e^{-s}\) in this window lies strictly in \([t_m,t_n)\), since \(e^{-s}\le D e^{-W}=o(D)\) and \(t_n-t_m\asymp D\). Use the latest stored sample before each requested time. Its true remaining time is
\[
 \rho=e^{-s}+\delta_n+u,\qquad 0\le u<h.
\]
Uniformly on the window,
\[
 (\delta_n+h)e^s=O(e^{-cL}e^{3W})+e_0/J=O(e_0/J).
\tag{7}
\]
Here and below a possibly smaller positive \(c\) is acceptable. Applying (1) directly at the stored time, without differentiating its remainder, gives
\[
 e^{-\nu_0s}k(t_*- \rho)
 = C_n e^{\lambda(s-S)} F(B-s)+O(e_0/J).
\tag{8}
\]
Indeed \(\log\rho=-s+O(e_0/J)\), \(\rho^{-\nu}e^{-\nu s}=1+O(e_0/J)\), the leading profile is Lipschitz, the normalized remainder is exponentially small in \(L\), and \(C_n e^{\lambda(s-S)}\) is bounded above and below from (5).

Take log mesh spacing \(b=W/N\), \(N=\lceil WJ/e_0\rceil\), including both endpoints and midpoint. Linearly interpolate the values in (8) to produce \(Q\). The leading function
\[
 G(s)=C_ne^{\lambda(s-S)}F(B-s)
\]
has a uniformly bounded Lipschitz constant on the entire window (from (5)), so
\[
 \|Q-G\|_\infty=O(e_0/J).
\tag{9}
\]

## 4. Amplitude-adjusted shift test and rigidity

Use the common interval \(I=[S+W,S+2W]\), and normalized root mean square norm \(\|v\|_I=(W^{-1}\int_I|v|^2)^{1/2}\). For \(0\le a\le W\) let
\[
 c(a)=\frac{\|Q(\cdot+a)\|_I}{\|Q\|_I},
 \quad
 E(a)=\frac{\|c(a)^{-1}Q(\cdot+a)-Q\|_I}{\|Q\|_I}.
\tag{10}
\]
All needed norms are positive and bounded above and below uniformly in \(a\) for sufficiently large \(n\): every shift window has length \(W\to\infty\) and contains full periods of the nonzero \(F\), with the weight in \(G\) bounded above and below, and (9) negligible. If a denominator is zero earlier, use a default.

On candidate shifts \(a=jb\in[e^{-H/2},W]\) take the **first** with \(E(a)\le e_0\), or default if none exists. The exact piecewise-linear norms and cross products can be computed by integrals of quadratic polynomials between knots; the finite comparisons also tolerate error \(O(e_0/J)\) in \(E(a)\) and in later recorded values of \(c(a)\), since their denominators stay uniformly separated from zero and the true passing candidate has margin. We prove with exact arithmetic for clarity.

First take the grid point \(a\in[P,P+b]\), which exists inside the candidate range eventually. Lipschitz periodicity gives \(\|G(\cdot+a)-e^{\lambda a}G\|_I=O(b)\). By (9) and norm differences, \(c(a)=e^{\lambda a}+O(e_0/J)\) and \(E(a)=O(e_0/J)<e_0\) eventually. Thus a candidate passes and \(\widehat P\le P+b\).

Conversely for any passing \(a\), (9) and the uniform bounds on \(c(a)\) yield \(\|c(a)^{-1}G(\cdot+a)-G\|_I=O(e_0)\). Divide both terms by the common positive weight \(C_ne^{\lambda(s-S)}\), bounded below. Writing \(r=e^{\lambda a}/c(a)>0\), this yields
\[
 \|rF(B-\cdot-a)-F(B-\cdot)\|_I=O(e_0).
\tag{11}
\]
The common window contains \(\lfloor W/P\rfloor\) whole periods; their contribution to the mean squared discrepancy loses at most fraction \(P/W\). On a single full period both unscaled \(F\) functions have the same positive \(L^2\) norm. The reverse triangle inequality therefore gives
\[
 |r-1|=O(e_0),\qquad
 B_F(a):=\left(P^{-1}\int_0^P|F(x+a)-F(x)|^2dx\right)^{1/2}=O(e_0).
\tag{12}
\]
The second bound is triangle inequality using the first. This argument removes the drifting amplitude exactly; it does not confuse \(O(W/L)\) with the much smaller \(e_0\). It works even for a sign-changing or nearly harmonic profile.

As in [1], \(B_F\) vanishes precisely at integer multiples of the least period, and \(B_F(a)/|a|\to \|F'\|_{L^2(0,P)}/\sqrt P>0\) at zero by the uniform difference quotient. Consequently \(B_F(a)\ge c_F\min(a,P-a)\) on \([0,P]\). For the earliest passing \(a=\widehat P\), the lower cutoff \(e^{-H/2}\gg e_0\) rules out the zero-shift branch, while the first comparison point gives \(\widehat P\le P+b\). Hence \(|\widehat P-P|=O(e_0)\).

The first equation of (12) gives also
\[
 \widehat\lambda=\frac{\log c(\widehat P)}{\widehat P}
 =\lambda+O(e_0),
 \qquad \widehat\nu=\nu_0+\widehat\lambda,
\tag{13}
\]
since \(\widehat P\to P>0\). The estimated exponent is eventually positive. Thus the original source dense threshold-level precision is not needed even for a stretched-log exponent rate: the waveform itself supplies the correction to the coarse local clock.

## 5. Waveform and scope

For \(x\in[0,1]\) put \(v=\widehat P(1-x)\) and define
\[
 f_{\rm raw}(x)=e^{-\widehat\lambda v}Q(S+W+v).
\]
By (9), (13), boundedness of \(v\) and Lipschitz continuity of \(F\),
\[
 \|f_{\rm raw}-C_ne^{\lambda W}F(Px+B-S-W-P)\|_\infty=O(e_0).
\]
The comparison norm is uniformly bounded away from zero. Divide by the positive \(L^2([0,1])\) norm of \(f_{\rm raw}\) to obtain \(\widehat f\). The ordinary norm difference estimate proves the remaining assertion of (2), with a default unit waveform if earlier data are degenerate. The orientation is reversed relative to increasing \(s\) to retain the original logged-remaining-time orientation; the sign is preserved.

The same proof permits \(W=\log L\) instead, giving the simpler acquisition bound \(O(e^H L^3\log L)\subset O(e^H L^4)\) and deterministic cap \(1+\lceil e^H L^4\log L\rceil\). A wider log window may give earlier success on fixed long periods. The smaller choice in the theorem still tends to infinity, so eventually covers every fixed least period. Neither schedule depends on that period. No universal finite success index over all records is claimed.

The theorem is independent of geometric collapse, but conditional on the source Eq. (5.9) for those emitters. It recovers only the scalar law, not necessarily the geometric spacetime period, and exact intrinsic time and fixed-unit curvature are assumed. The ideal threshold-trigger mechanism is not a claim about detectors, discrete detection of threshold crossings, bounded varying gains, noisy remote observations, causal access, or numerical precision of a physical measurement. In particular the source's bounded varying gain exponent result does not give waveform recovery under those changes.

[1] Blake Stone, *Recovering the entire log-periodic curvature waveform from a finite record with unknown endpoint*, December 31, 2026, [previous finite-record result](https://github.com/blakestone-x/math/blob/76ac9ff2676a310e40599a5a39fa50462f44aa28/Mathematical-Physics/OpenAI-VacuumCollapse-FiniteCurvatureRecord-FundamentalPeriodFullWaveformRecovery-20261231/paper.md), §§2–5. The previous proof's unadjusted discrepancy and reversal/normalization are direct antecedents; the clock comparison (4), post-trigger grid (6), amplitude-adjusted test (10) and simultaneous exponent refinement (13) provide the distinct result here.


## 6. Related methods and numerical replay

D. Rairan and M.H. Garzon, *Period estimation for adaptive reconstruction of (quasi-)periodic signals*, [DOI 10.1002/acs.2458](https://doi.org/10.1002/acs.2458), gives model-free adaptive ordinary periodic-signal period estimation with error on the order of sampling spacing. This is a direct antecedent to generic period estimation from sampled data, not the unknown-terminal-time, singular-envelope, three-threshold observation setting of this theorem.

The accompanying synthetic numerical diagnostic, `waveform-online-replay.py`, and its receipt `waveform-online-replay.txt`, evaluate a positive profile with dominant second harmonic, a sign-changing profile with dominant second harmonic, and a longer least period 3.9, each with a continuous nonsmooth power-small remainder. They solve the synthetic threshold-crossing equations with a fine search and root refinement, use a translated time coordinate solely to avoid catastrophic cancellation, fetch exactly the stored-grid indices needed by the reconstruction (without allocating billions of redundant synthetic readings), and use a rectangle-quadrature FFT approximation to the shift integrals rather than exact piecewise-linear integration. Among seven diagnostic cases, six produce estimates with period errors less than twice the prescribed threshold, normalized waveform errors less than 1.34 times that threshold, and exponent errors less than 0.17 times that threshold; one explicit earlier sign-changing case returns the allowed default. The longer period uses the wider log-window option. This replay is a finite diagnostic, not a proof or a measurement experiment.

SHA-256 of the supplied replay script: `f1f0f379f9ac51aa85f42587734bff17c9f5d517875e9f02cc0c7306389f096a`. SHA-256 of its receipt: `c921b9fb727cce333423ed5bc5e7997768eca229fefe2e04fcc77be4ad68e617`.
