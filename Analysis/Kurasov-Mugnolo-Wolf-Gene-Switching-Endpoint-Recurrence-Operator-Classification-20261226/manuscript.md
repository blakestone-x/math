# Endpoint recurrence and operator-norm classification for the two-state gene-switching process

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `115ad6076927fc9d35f59c75b5286d25495b11704cdf9a060602855a0f12b493`; editorial status only, proof unchanged. External acceptance and priority remain provisional.

Candidate proof; no independent expert review, accepted erratum or priority claim. Source: Kurasov, Mugnolo and Wolf, Analytic solutions for stochastic hybrid models of gene regulatory networks, arXiv:1812.07788, https://arxiv.org/pdf/1812.07788, Remarks 3.3(2), 4.7 and 4.10. The stationary formula (3.13) and existence for strictly positive rates (Theorem 3.4) are source prior. Benaïm, Le Borgne, Malrieu and Zitt, Quantitative ergodicity for some switched dynamical systems, and especially their general PDMP paper arXiv:1204.4143, Theorem 4.6, DOI 10.1214/14-AIHP619, already supplies uniform exponential TV convergence for strictly positive rates on compact intervals: the strong bracket condition here holds because the difference of the two vector fields is never zero, and interior points are accessible by flow concatenations from every start. Thus positive-rate exponential convergence is a prior-derived answer, not a first such theorem. The direct argument here also identifies the exact endpoint criterion with possibly vanishing rates and gives the complete regenerative classification.

## Model and conclusions

Affinely rescale the source inward interval (a/b,c/d), b,d>0 and a/b<c/d, to (0,1), with modes 1 and 2 having velocities F_1(x)=-bx and F_2(x)=d(1-x). Assume the switch rates λ (1 to 2), μ (2 to 1) are continuous on [0,1], nonnegative there and strictly positive in (0,1). Endpoints may have zero rates. Define
\[
A(x)=\frac{\lambda(x)}{bx},\quad B(x)=\frac{\mu(x)}{d(1-x)},\quad
H(x)=\exp\left(\int_{1/2}^x (A-B)\right),
\]
\[
L=\int_0^{1/2}A,\quad R=\int_{1/2}^1 B,\qquad
Z=\int_0^1 H(x)\left(\frac1{bx}+\frac1{d(1-x)}\right)dx.
\]
The semigroup T_t is the forward probability evolution on the direct sum of the two L1 spaces, using total variation mass norm (range 0 to 2 for distances of probabilities). For this open-interval model:

(a) T_t preserves the mass of nonnegative densities for every finite t; it is never eventually operator-norm continuous and never maps every L1 initial density to continuous functions at any t>0. The usual backward Feller property on continuous functions on the compact closed state space nevertheless holds.

(b) If λ(0)>0 and μ(1)>0, there is a unique invariant density and T_t converges to its rank-one mass projection in operator norm at a uniform exponential rate. In particular the semigroup is quasi-compact. If either λ(0)=0 or μ(1)=0, the essential norm of T_t is exactly one for every finite t, hence no quasi-compactness. If an interior invariant probability exists in that case, the operator-norm distance to its mass projection equals two at every finite t.

(c) If either L or R is finite, there is almost surely eventual trapping in a mode without further switches, and approach to its endpoint. No interior stationary probability exists. If exactly one hazard is finite, trapping is at that endpoint. If both are finite, the explicit probability of left trapping is given below. Finite-time endpoints are never reached.

(d) If L=R=∞, all dwell times are finite almost surely, and every interior level is crossed in both directions infinitely often. An interior invariant probability exists iff Z<∞. It is then unique with densities H/(bx Z), H/(d(1-x) Z), and TV convergence holds from every interior start (and hence L1 strong convergence of all densities). If Z=∞, empirical occupation of every compact interior set tends to zero almost surely despite these infinitely many crossings; there is no interior invariant probability.

(e) The hazard-only criterion in Remark 3.3(2) does not ensure a normalizable stationary density. In particular the log-vanishing model λ(x)=c/log(e/x), μ(x)=c/log(e/(1-x)) with b=d=1 has L=R=∞ for every c>0 but Z<∞ iff c>1. The e in the denominator gives a bounded continuous extension and does not change the critical asymptotic. Also the strong convergence to zero stated in Remark 4.7 for vanishing endpoint rates cannot hold in the stated mass-preserving inward L1 model.

## Proof

### Markov construction and identification

Use a dominating Poisson clock of rate M=max(||λ||∞,||μ||∞)>0, independent uniform marks and thinning. There are finitely many switches on every bounded time interval. Each deterministic segment is affine, with nonzero positive derivative in the starting coordinate, and preserves the open interval at finite times. For each fixed finite switching sequence and times, the composite affine map has positive derivative. The conditional path weights depend continuously on the initial point. Integrating over the ordered switch-time simplices, including the no-switch term, therefore preserves absolute continuity of a starting density, as well as total mass. This is the forward source transport system by characteristics: the deterministic transport is a strongly continuous L1 semigroup by affine change of variables, and the transition operator is a bounded multiplication/matrix perturbation. Its integral Duhamel series agrees termwise with the ordered-switch expansion, proving identification and uniqueness. For the backward semigroup on the closed interval, couple nearby starts by the same dominating clock and marks. For almost every clock/marks realization up to t, the finite threshold decisions at the reference start are strict; inductively decisions agree locally and final positions vary continuously. Dominated convergence gives ordinary Feller continuity. This does not imply smoothing of forward L1 densities.

### Exact uniform mixing criterion

Suppose λ(0)>0 and μ(1)>0. Choose ε>0 satisfying e^{-d}-e^{-2d}>εe^{-(b+d)}, and T_1≥2+b^{-1}log(1/ε). For any start in mode 1, the event of no switch until T_1 has probability at least e^{-MT_1} and final coordinate at most ε. From mode 2, require no switch until time 1, exactly one switch during [1,2], and no more switches before T_1. During [1,2] before this switch the coordinate lies in [1-e^{-d},1], where m_2=min μ>0. The one-switch density is at least m_2 e^{-MT_1}; integrating over a time interval of length one gives probability at least that constant. After the jump there are at least T_1-2 units of mode 1 flow, so again the final point is in mode 1 at x≤ε. Both starts therefore enter the left strip with a uniform lower probability p_1=min(1,m_2)e^{-MT_1}.

From that strip use another time interval of length two. Require exactly one jump to mode 2 at s∈[0,1], then no more. The density in s is at least m_1 e^{-2M}, where m_1=min_{[0,ε]}λ>0 (choose ε sufficiently small). The final coordinate is
\[
z_x(s)=1-(1-xe^{-bs})e^{-d(2-s)}.
\]
This is strictly decreasing in s, with absolute derivative
\[
e^{-d(2-s)}\{d(1-xe^{-bs})+bxe^{-bs}\}\le\max(b,d).
\]
It is increasing in x. Every x∈[0,ε] therefore gives the common range J=[z_ε(1),z_0(0)] of strictly positive length by the chosen inequality. Thus at T=T_1+2 every starting law has a common absolutely continuous minorizing part, uniform on J in mode 2, of mass at least η=min(1/2,p_1 m_1e^{-2M}|J|/max(b,d))>0. Subtraction of this common component yields a contraction factor ≤1-η for zero-mass signed measures. The fixed point on probability densities exists by the Banach contraction theorem, since that space is complete in L1. Uniqueness for T_T implies invariance under every T_t by semigroup commutation. Hence for each t≥0,
\[
\|T_t-\Pi\|_{1\to1}\le 2(1-\eta)^{\lfloor t/T\rfloor}.
\]
Here Πf is the unique invariant density multiplied by the total mass of f. As Π has rank one, this is quasi-compactness.

Conversely suppose λ(0)=0 (the other endpoint is symmetric). For each finite t a probability density in mode 1 supported on (0,ε) undergoes no switch with probability at least e^{-t\sup_{[0,ε]}\lambda}, tending to one as ε→0. Its no-switch image still lies in (0,ε). Any interior invariant probability has mass there tending to zero, so testing this event gives the operator distance to Π at least 2 in the limit; it is at most 2 by contractivity. For essential norm, choose disjoint intervals I_n tending to zero and normalize their indicators f_n in mode 1. The no-jump images have pairwise disjoint supports e^{-bt}I_n and mass tending to one. The other terms have norms tending to zero. Therefore ||T_t f_n-T_t f_m||_1→2 as distinct n,m→∞. For any compact operator K, pass to a subsequence on which Kf_n is Cauchy. By triangle inequality 2≤2||T_t-K||. The opposite bound for the infimum over compact K follows by K=0. This proves exact essential norm one, and excludes quasi-compactness.

### No eventual norm continuity or smoothing

Fix interior x_0 in mode 1. The no-switch probability p_t is at least e^{-Mt}>0, and yields an atom at y_t=x_0e^{-bt} in the transition law from that point. Every term with at least one jump is absolutely continuous in the final coordinate: conditional on all jump times except the last, its derivative with respect to the last time s is the derivative of the last deterministic flow times F_previous(z)-F_next(z), which is nonzero since bx+d(1-x)>0. Ordered jump times have a joint density and the derivative stays nonzero in the interior; Fubini and change of variables prove the claim. At t+h for any h>0, the only possible atom is at the distinct point y_{t+h}. Approximate the initial point by L1 probability densities supported in shrinking neighborhoods. The ordinary Feller property gives weak convergence of both final laws to the point-start laws. Test by continuous functions supported in shrinking neighborhoods of y_t in mode 1, equal to one at that point and between zero and one. By dominated convergence the difference of the two point-start expectations tends to p_t. It follows that ||T_t-T_{t+h}||≥p_t, for every h>0. This holds at every finite t.

For smoothing, start in mode 1 with an integrable nonnegative density having a |x-x_0|^{-1/2} singularity near x_0. At time t the no-switch part alone is bounded below by e^{-Mt}e^{bt} times this density evaluated at e^{bt}y on its image. Thus the full density, whose remaining contributions are nonnegative, is essentially unbounded in every neighborhood of y_t. It cannot have a continuous representative there.

### Finite endpoint hazards and exact trapping probabilities

From mode 1 and x, the probability of no further switch is exp(-∫_0^x A), and from mode 2 it is exp(-∫_x^1 B), by integrating along the flow. The opposite-boundary integrals of A and B are finite since rates are bounded. If L<∞, the first expression has a strictly positive global lower bound, uniformly over all mode 1 entries. If R<∞, the analogous assertion holds in mode 2. Since modes alternate until trapping, at least one finite hazard gives eventual trapping almost surely by a conditional geometric bound on the number of attempts. On a never-switch trajectory the position converges to the corresponding attracting endpoint but remains interior at every finite time. If only one hazard is finite, only that mode can trap. Dominated convergence proves weak convergence on the compact closure to the distribution of the trapping endpoint; in particular it rules out an interior invariant probability by its interior mass. No nonnegative initial density loses mass at finite times, so no strong convergence to zero occurs.

When L,R<∞, H extends positively continuously to both endpoints and define
\[
C^{-1}=H(0)^{-1}+\int_0^1 B/H
       =H(1)^{-1}+\int_0^1 A/H,\qquad
u_1(x)=1-C\int_0^x A/H,\quad u_2(x)=C\int_x^1 B/H.
\]
The equality follows by integrating (1/H)'=(B-A)/H. Thus u_1-u_2=C/H. Both functions are in [0,1], since their endpoint values and monotonicities give these bounds. Their derivatives satisfy the backward stationary equations F_1u'_1+λ(u_2-u_1)=0 and F_2u'_2+μ(u_1-u_2)=0. For interior starts apply the bounded martingale identity on compact subintervals and localize: over any finite time horizon every trajectory stays bounded away from the endpoints by deterministic bounds x_0e^{-bt} and 1-(1-x_0)e^{-dt}. Thus the expected value of u at any time equals its initial value. Under eventual trapping, its limit is one for left (u_1(0)=1) and zero for right (u_2(1)=0). Dominated convergence establishes the claimed probabilities.

### Infinite hazards and regeneration

Suppose L=R=∞. Each dwell ends almost surely, and alternation continues forever; bounded rates exclude explosion. For every mode entry, its conditional probability to persist for at least a fixed T is at least e^{-MT}. Choose T such that mode 1 reaches below 1/4 and mode 2 above 3/4 after T from every start. In successive pairs of alternating dwell intervals the conditional chance of both long dwells is at least e^{-2MT}. Iterating this bound shows infinitely many such blocks almost surely. Replacing 1/4,3/4 by any two interior positions proves each interior level is crossed infinitely often.

Regenerate at upward crossings of 1/2 after an intervening downward crossing. They are stopping times, with state always (1/2,2); they define iid cycles by the strong Markov property. The initial delay from arbitrary interior state is finite almost surely. In any block of four complete alternating dwells a suitable pair of long consecutive dwells produces a downcrossing and then upcrossing. Its probability is bounded below uniformly; hence the number of dwells in each cycle has a geometric tail (one may simulate complete uncensored dwells even when a regeneration occurs during a dwell). On any compact interior set, a monotone segment spends at most a deterministic finite time, since both speed magnitudes have a positive lower bound there. Expected cycle occupation of every such set is finite, even if the expected full cycle duration is infinite.

Let ν be expected complete-cycle occupation measure. The monotone-segment occupation formula gives densities ν_i(x), with bx ν_1(x) and d(1-x)ν_2(x) the respective expected downward and upward crossing counts. Each cycle starts and ends at the same coordinate; for a.e. x its numbers of upward and downward crossings coincide, so these two weighted densities equal a locally integrable h(x). Apply the generator identity to compactly supported C^1 test functions through a full cycle. Expectations of integrals of the generator exist by the compact-reward bound; stopping first at deterministic time N and then letting N→∞ uses this integrable bound and bounded test functions. The endpoint difference is zero. Taking a test only in mode 1 gives the distributional equation h'=(A-B)h. Its unique local solutions are C_0H, with a common constant C_0>0 since the cycle crosses interior levels and has positive occupation. Hence the expected duration is C_0 Z.

If Z<∞, normalizing ν gives a probability π. Its invariance can be checked directly for bounded measurable test f using the regenerative property: ν P_t f=E∫_0^τ f(X_{s+t})ds, where τ is the cycle length and {s<τ} is measurable at s. Subtract ν f. The difference is E[∫_τ^{τ+t} f -∫_0^t f]=0 by strong Markov at τ. Therefore π has the stated densities.

The cycle-length distribution is spread out. Start at (1/2,2). Choose a first switch time s_1 in a fixed positive compact window, so x_1=1-(1/2)e^{-ds_1}>1/2. Choose the second dwell length s_2 in a compact interval sufficiently long that x_2=x_1e^{-bs_2}<1/2 for all chosen s_1. Require no further switch until the next upcrossing. Both switch densities and the final survival probability are positive on this compact rectangle. The resulting cycle duration is
\[
s_1+s_2+d^{-1}\log(2(1-x_2)),
\]
strictly increasing in s_2 with derivative 1+bx_2/[d(1-x_2)]>0. This event produces a nonzero absolutely continuous component of cycle lengths. The standard delayed-regenerative TV convergence theorem (Asmussen, Applied Probability and Queues, 2nd ed., Springer 2003, Chapter VII Corollary 1.4, p.188) applies to these spread-out finite-mean cycles. It permits the almost surely finite initial delay and gives TV convergence to π from every interior start. Integrating over initial probabilities by bounded convergence yields the same for densities and uniqueness; extend by linearity to all L1. This step imports the classical regenerative convergence theorem, not a new general Markov convergence theorem.

If Z=∞, complete cycles have iid infinite-mean durations τ_i and iid integrable compact-set rewards R_i, jointly within cycles. Truncation and SLLN show (τ_1+...+τ_n)/n→∞ a.s., hence the number N(t) of completed cycles satisfies N(t)/t→0. The compact reward accumulated by time t is bounded by the sum through N(t)+1 plus the finite initial-delay reward. The SLLN for rewards (or sum through N(t)+1 directly) implies it divided by t tends to zero. This holds from every interior start. Under any hypothetical interior invariant probability, dominated convergence would force each compact interior set to have zero probability, impossible because a countable compact exhaustion covers the state space. The process is null recurrent in the indicated regenerative sense. We make no assertion of pointwise-in-time compact occupation decay or limiting endpoint mixture in this case.

### Source counterexamples and thresholds

For b=d=1 and λ(x)=c/log(e/x), μ(x)=c/log(e/(1-x)), both endpoint hazards diverge for c>0. At x↓0,
H(x) is bounded above and below by positive constants times (log(e/x))^{-c}, because the integral of B is finite there. The integral of H/x near zero is finite exactly for c>1; symmetry gives the same at one. Thus for 0<c≤1, the divergent-hazard condition fails to give a normalizable stationary probability, including the literal unit-coefficient logarithmic asymptotic suggested in the source. For c>1 there is pointwise total variation convergence but never uniform convergence, according to the preceding results. For polynomially vanishing attraction-endpoint rates, corresponding hazards are finite and eventual endpoint trapping occurs; there is still no finite-time mass loss nor strong L1 convergence to zero. More generally with b,d arbitrary and exact respective log-rate coefficients c_L,c_R, the thresholds are c_L>b and c_R>d, since H has powers c_L/b and c_R/d. At equality, a mere leading-order asymptotic is not sufficient for a decision; the exact integral Z is the criterion.

## Scope and priority

All statements concern the inward two-mode continuous-rate mathematical PDMP on the original open interval, not experimental gene networks. The ordinary backward Feller property must be separated from the forward density smoothing property used in source Remark 4.10. The failure of eventual norm continuity and density smoothing, the exact one-endpoint criterion for uniform mixing/quasi-compactness, and the divergent-hazard counterexample answer precise source questions or correct precise statements. General PDMP exponential convergence (Benaïm et al. above), occupation density formula (KMW), and regenerative convergence and renewal theory (Asmussen) are explicitly prior. Conventional direct source and related-literature checks did not locate exact combined endpoint classification or these particular source corrections; this is provisional and not a claim of first priority or an accepted erratum.
