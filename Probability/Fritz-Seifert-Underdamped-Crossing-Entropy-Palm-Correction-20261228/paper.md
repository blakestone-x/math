# Under-damped crossing-frequency entropy estimation: exact unbounded-overestimate obstruction and Palm correction

Two independent internal mathematical/source audits passed; priority provisional. This is an exact stationary stochastic model, not an asserted property of an experimental device.

## 1. Primary source and priority scope

Jonas H. Fritz and Udo Seifert, *Waiting-time based entropy estimators in continuous space without Markovian events*, [arXiv:2603.05170](https://arxiv.org/abs/2603.05170); direct abstract confirms current v2 September 4, 2026, published Physical Review E 114, 034109 (2026), DOI [10.1103/zj2b-w93z](https://doi.org/10.1103/zj2b-w93z). In [v2 full text](https://arxiv.org/html/2603.05170v2), Section III.1 Eq. (18) is the transition-frequency relative entropy per physical time between observed continuous-space boundary events and their reversed counterparts. The source proves its lower-bound property for overdamped diffusion. Section V final sentence suggests investigating this coarse-graining for underdamped dynamics and multi-particle systems. We answer negatively the unrestricted direct transfer of the *same Eq. (18)* to underdamped crossings, identify an exact Palm correction and determine its sharp divergence. We do not contradict the stated overdamped theorem or rule out other underdamped estimators.

Important prior: Ellen Meyberg, Julius Degünther, Udo Seifert, [arXiv:2402.18155v1](https://arxiv.org/html/2402.18155v1), concluding paragraph, J. Phys. A (2024), DOI 10.1088/1751-8121/ad508a, explicitly asks about underdamped milestones with the sign of velocity observed and warns that without its value the non-Markovian event cannot generally guarantee an entropy bound. This qualitative warning is prior, not new. Source 2026 Eq. (34) and §V already separate general path/local terms; that conceptual separation is prior. The results below establish an explicit obstruction with arbitrarily large error, exact dense-milestone coefficient for sign and waiting-time data, and phase-resolved Palm identity, not the general qualitative warning. Related odd-variable entropy estimators (Phys. Rev. Research 4, 023051, DOI 10.1103/PhysRevResearch.4.023051), earlier kinetic hysteresis/milestoning and Seifert's thermodynamic inference reviews are not claimed new. Direct conventional searches for exact source ID and underdamped crossing pair estimator divergence / Palm correction did not find the present formula; indexed specialty search exact ID (LTS, clopen, WRS, Hexagon, AI Proof Watch, certXiv, aiXiv) no matching result surfaced, not an exhaustive catalog gate. Live blakestone-x/math default branch exact ID search returned no hit; FLN transport lines entirely separate. Priority provisional.

## 2. Statement

Fix L>0 and constant nonzero f. Consider the stationary, dimensionless, free underdamped Langevin particle on the ring of circumference L:
    dX_t = V_t dt mod L,
    dV_t = (f-V_t) dt + sqrt(2) dB_t.                        (1)
Mass, viscous coefficient and thermal energy are one; standard physical reversal sends (x,v) to (x,-v). The stationary position is uniform and independent of velocity V~N(f,1). Its physical entropy-production rate is sigma=f^2.

Place N>=2 equally spaced observation sections x_j=j L/N mod L. At each transverse crossing record the section label, direction S=sign V, and time. Define pair intensity measures m_N(i,j,dt) per unit physical time for consecutive crossings with starting and ending observed labels i,j (each includes direction) and elapsed duration t. Let the reversed label flip direction at the same section, and reversed pair interchange the endpoints and flip both directions, preserving duration. Write m_N^R for this involutive pushforward. The source Eq. (18) in measure notation is
    B_N = D(m_N || m_N^R)
        = sum_{i,j} integral m_N(i,j,dt) log [dm_N(i,j)/dm_N^R(i,j)].
Both finite measures have equal mass; equivalently this is mass times probability-level KL. (When the measures have densities this is exactly Eq. (18).)

Let A_+=E[V_+], A_-=E[(-V)_+] and C_f=E[V|V|] under V~N(f,1), so A_+-A_-=f. Then the following hold:

(a) For all N, B_N >= (N/L) f log(A_+/A_-). In particular the ratio B_N/sigma can be arbitrarily large at every fixed f!=0.

(b) The complete phase-marked pair intensity M_N, which records the full path segment from one crossing to the next and its endpoint velocities, satisfies the exact identity
    D(M_N||M_N^R)= f^2 + (2fN/L) C_f.                        (2)
The same value is obtained by retaining only full endpoint velocities, section labels and duration, since the likelihood ratio depends on those endpoints and the lifted net displacement determined by the pair (for N=2 one may explicitly retain the adjacent arc label; it is immaterial for the full path form, for N>=3 no additional label is needed). The correction is the relative entropy per time of the stationary crossing velocity intensity versus parity reversal. Thus, for any coarsening of these pairs commuting with reversal,
    D(m_N||m_N^R) - (2fN/L) C_f <= sigma.                   (3)
No assertion that the correction is observable from a sign-only experiment at a fixed N; it can be computed from full velocity crossing marks or the specified model.

(c) Let delta=L/N. As N->infty at fixed f,L,
    delta B_N -> 2 f C_f
      = 2f[(f^2+1)(2 Phi(f)-1)+2f phi(f)],                  (4)
where phi,Phi are standard normal density and distribution. This remains true if the section indices are entirely forgotten, retaining only directions of consecutive crossings and their duration. Thus the excess is not merely a single coarse sign-frequency lower bound: the sharp divergence coefficient is the full odd-parity velocity log-likelihood, reconstructed asymptotically from waiting times. At f=0 all measures are reversal invariant, all these rates are zero.

## 3. Crossing process and Palm law

Construct (1) with two-sided stationary OU velocity, an independent uniform ring phase X_0, then X_t=X_0+integral_0^t V_s ds mod L. Uniformity conditional on the entire velocity trajectory gives stationarity. The process is ergodic: its Gaussian OU transition law is mixing, and its integrated increment has variance growing linearly, yielding convergence of all nonzero ring Fourier modes (or positive smooth transition density on compact positions and OU confinement). The position has continuously differentiable paths with derivative V. On any compact time interval, the lift of its position has critical values of Lebesgue measure zero (the one-dimensional C^1 area formula/Sard theorem). Conditional on the whole velocity trajectory, a uniform X_0 ensures almost surely no section coincides with a critical value. Thus every crossing has nonzero velocity and is isolated; on a compact interval only finitely many occur, since an accumulation would force a zero derivative at a section by continuity. Countable intervals and finite sections extend this globally.

The coarea formula applied to the C^1 lifted position, integrating its uniform starting phase, gives for any bounded nonnegative test b on velocity
    E sum_{crossings in (0,T]} b(V_cross)
       = (N/L) integral_0^T E[|V_t| b(V_t)] dt
       = (NT/L) E[|V| b(V)].
For a particular section this is divided by N. Hence total intensity r_N=(N/L) E|V|; positive and negative intensities r_N^+=(N/L)A_+, r_N^-=(N/L)A_-. The Palm initial velocity probability has density
    p_f(v)=|v| phi(v-f)/E|V|,
independent of N. Each section has equal Palm weight. The strong Markov property at successive transverse crossing times gives the future stopped-segment law of (1) from that point and velocity. This is also directly justified through the stationary marking identity by decomposing crossings after a deterministic time into successive stopping times, using the strong Markov property for each crossing, and then the intensity formula. Almost sure recurrence of crossings in both time directions follows from the ergodicity of the stationary process and positive crossing intensity. The marked stationary point process is integrable, so empirical pair intensities converge to these intensity measures in the usual ergodic sense (test continuous functions of marks or Borel frequency bins). Beginning/end cut segments affect only O(1) counts.

Both the start and end marginals of the pair intensity equal the single-crossing intensity, by shift along successive crossings (equivalently, stationary point process mass transport). In particular, after projecting onto starting sign, the reversed-pair intensity has reversed sign marginal. The log-sum inequality then gives
    B_N >= r_N^+ log(r_N^+/r_N^-)+r_N^- log(r_N^-/r_N^+)
        = (N/L) f log(A_+/A_-).
Since A_+-A_-=f, this coefficient is strictly positive. This is already the unbounded-overestimate result, without any delicate limit or Girsanov argument.

If the waiting-time formulation requires density rather than measures, the positive-duration next-crossing distribution is absolutely continuous: restricted to t>=epsilon, the joint Gaussian wrapped law of position and velocity conditional on initial phase and velocity has a smooth density with nonsingular covariance. The Rice occupation formula bounds the expected number of crossings in a time set by the integral of the absolute-velocity weighted joint density over that set and the sections. The law of the first later crossing is dominated by this count measure. One may use smooth approximation of the coarea formula on intervals separated from zero; crossing tangencies have zero stationary probability as established above. Let epsilon decrease to zero; no immediate crossing occurs from nonzero initial velocity. The measure-level entropy proof does not require this extra density argument. Consecutive returns to the same section with opposite direction are self-reversal pairs, give exactly zero to the source estimator and may be discarded without changing it (even when other section labels are forgotten).

## 4. Exact path and segment likelihood ratios

Let P_0 be the stationary process with f=0. It is invariant under time reversal with velocity parity: the stationary OU velocity is reversible and centered Gaussian, hence { -V_{T-t} } has the same law as { V_t }; conditional uniform starting position implies the same for the integrated ring trajectory. Its full segment intensity M_{N,0}, as a finite measure on segment trajectories between consecutive crossings, is invariant under this reversal. This follows from equilibrium path invariance on a finite time window and the fact that the list of complete consecutive-crossing segments is carried into itself under reversal; stationarity and the intensity identity give the segment measure. Alternatively use Campbell formula for stationary marked crossings with beginning/end interchanged.

With initial velocity v_0 fixed, finite deterministic-time Girsanov relative to f=0 gives
    log L_t = (f/2)(V_t-v_0 + integral_0^t V_s ds) - (f^2/4)t.
This is the stochastic exponential with constant drift change f and Brownian variance 2 in the velocity coordinate. At a next crossing time tau the same formula gives the stopped segment density on {tau<=K} by optional sampling of the finite-horizon exponential martingale. Let K increase to infinity; the next crossing is finite under both Palm laws, so use the increasing union of finite-horizon measures, with no assumption of uniform integrability at an unbounded random time. The starting crossing intensity ratio (not normalized Palm probability ratio) is
    [|v_0| phi(v_0-f)]/[|v_0| phi(v_0)]=exp(f v_0-f^2/2).
Multiplying by the stopped-path likelihood gives
    dM_{N,f}/dM_{N,0}(gamma)
       = exp[f v_0-f^2/2+(f/2)(v_1-v_0+Delta x)-(f^2/4)tau].
Here Delta x is the continuous lifted displacement over the segment, not the difference of arbitrary ring-coordinate representatives. Under reversal the endpoint velocities become -v_1,-v_0, duration stays the same, endpoint velocity difference stays v_1-v_0, and Delta x becomes -Delta x. Since M_{N,0} is reversal invariant, division yields the exact identity
    log(dM_{N,f}/dM_{N,f}^R)(gamma) = f Delta x + f(v_0+v_1).       (5)
This argument uses the actual Palm starting flux and avoids an unaccounted crossing Jacobian or treating a crossing position as a Markov event without velocity.

For the full fixed-time stationary path, the analogous Girsanov argument uses initial velocity ratio phi(v_0-f)/phi(v_0) rather than flux ratio; it is numerically the same. Thus log path reversal density at time T equals f integral_0^T V_s ds + f(V_0+V_T). Expected value divided by T tends to f^2; this verifies sigma directly in the source path-entropy convention, including the odd-parity boundary term. It also agrees with stationary work f E[V] in unit thermal energy.

For segments, Delta x lies in [-delta,delta] (a same-section return has zero, adjacent crossing has signed distance delta), so its integral against the pair intensity is integrable. The sum of lifted segment displacements over a long interval differs from total displacement by at most 2delta, except if no crossings occur, in which case the total displacement is still at most delta. Divide by time and use stationary expectation or ergodic theorem: integral Delta x dM_{N,f}=f. Start and end velocity marginals each have the single-crossing intensity, so integral (v_0+v_1) dM_{N,f}=2(N/L)E[V|V|]. Equation (5) integrated gives (2). The parity reversal of the single-crossing velocity intensity has log density ratio 2fv; its KL is exactly (2fN/L)E[V|V|]. Coarsening by observed marks is a measurable mapping commuting with reversal, so data-processing gives (3). One could subtract this local term in a phase-resolved estimator; the uncorrected pair frequency is not the entropy rate.

## 5. Sharp fine-milestone asymptotic

Discard section indices, retaining initial and final direction and scaled time tau/delta. Under the probability measure M_{N,f}/r_N the initial velocity has density p_f, for all N. Its future velocity evolves according to (1), independently of which section starts the segment, because the ring is translationally invariant. Couple all N by the same initial V and velocity trajectory with X_0 at zero. Almost surely V_0!=0. By continuity of V, for some strictly positive random interval V keeps its initial sign and is bounded away from zero. For all sufficiently small delta the next crossing is at displacement sign(V_0)delta within this interval. Thus the endpoint directions both tend to sign V_0 and
    tau/delta -> 1/|V_0|
almost surely. The corresponding probability laws q_N on {-,+}^2 times (0,infty) converge weakly to q, the law of (sign V, sign V,1/|V|) with V~p_f. Reversal on this observation space is continuous (interchange and flip signs, preserve the time), so q_N^R converges to q^R. Relative entropy is jointly lower semicontinuous for weak probability convergence on this Polish space, by the bounded continuous variational representation. The limiting map V -> (sign V,sign V,1/|V|) is a measurable bijection to its image, under which sign reversal corresponds to V->-V. Therefore
    liminf D(q_N||q_N^R) >= D(p_f||p_f(-.))
                         = 2f E[V|V|]/E|V|.
The original sign-and-section pair entropy B_N is at least r_N D(q_N||q_N^R), and by (2) is at most f^2+2f(N/L)E[V|V|]. Multiply both bounds by delta=L/N. They have identical limits, giving (4). The same squeeze works for the estimator discarding section indices. By splitting the Gaussian second moment on each half-line, E[V|V|]=(f^2+1)(2Phi(f)-1)+2f phi(f); this coefficient has the sign of f (strict for f!=0). The exact divergence is solely a mathematical effect of counting highly correlated inertial crossings, not increasing physical dissipation with sampling density.

## 6. What remains open

This is an exact obstruction and correction for a fully specified stationary underdamped ring, at every nonzero force, all N and sharp dense-sampling asymptotics for sign/duration observations. It does not prove that no corrected general underdamped estimator exists, or recover the full entropy rate from sign-only waiting-time data in arbitrary potentials. The 2026 overdamped result is unaffected. The phase-marked correction explicitly involves the stationary *crossing* velocity distribution, not the ordinary stationary velocity density, a distinction responsible for the factor E[V|V|]. This is mathematically relevant for interpreting resolution-dependent event statistics in models with odd-parity variables. 
