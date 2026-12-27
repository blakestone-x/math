# KMP weak additivity principle: transverse zero-cost degeneracy of the unrestricted action

Mathematical theorem, 2026-12-27. Two independent internal mathematical/source audits passed. No numerical evidence, microscopic large-deviation theorem, hardware claim, external submission, or settled priority assertion.

## 1. Exact source and scope

C. Pérez-Espigares, P. L. Garrido and P. I. Hurtado, "Weak additivity principle for current statistics in d dimensions," Physical Review E 93, 040103 (2016), DOI https://doi.org/10.1103/PhysRevE.93.040103, arXiv:1511.08373v2, https://arxiv.org/pdf/1511.08373. The source p.2 defines the domain [0,1]^d, two fixed density boundaries at x=0,1, periodic transverse directions, conservation law (2), empirical vector current (3) integrated over time and space, and maximization of the history action I_tau with negative sign. The weak AP restricts both density and current to time-independent fields depending only on the longitudinal variable x; source (4)-(5) identifies optimal transverse current proportional to local mobility. Source p.4 gives KMP diffusivity D=1/2 and mobility sigma=rho^2, the case of different reservoir temperatures TL=2 and TR=1, and raises the question of stability against general space-time perturbations. In the source the allowed KMP density is positive and unbounded above.

We consider exactly the nonnegative cost -I_tau in this KMP continuum variational problem, not a finite-system stochastic process or the actual microscopic LDP. No global upper bound on density, fixed integrated mass, uniform-in-competitor energy bound, or restriction to time-independent or uniformly bounded-amplitude histories is added. Each of our individual competing histories is smooth, strictly positive and bounded. Furthermore both time endpoints are fixed to the deterministic stationary density. This is stronger than the formal unrestricted history problem without endpoint constraints. The result does not contradict the source's proven comparison of its weak and strong *static* additivity ansätze, nor its finite-size numerical observations.

## 2. Theorem

Let d>=2, Omega=(0,1) x T^{d-1} with unit volume, D>0 constant (source D=1/2), sigma(rho)=rho^2, and arbitrary fixed positive boundary densities TL,TR. Let

r(x)=TL+(TR-TL)x,     q0=-D r'(x).

For an empirical current Q=(q0,J), J in R^{d-1}, define

A_T(rho,j)=(1/2) integral_0^T integral_Omega |j+D grad rho|^2/rho^2,

and a_T(Q)=inf A_T over smooth positive densities and smooth currents satisfying
partial_t rho + div j=0,
rho(0,y,t)=TL, rho(1,y,t)=TR,
periodic transverse directions,
rho(t=0)=rho(t=T)=r,
(1/T) integral_0^T integral_Omega j=Q.

Then for every finite J,

lim_{T->infty} a_T((q0,J))/T=0.

In contrast, the time-independent x-only weak-AP restricted infimum W(q0,J) is strictly positive whenever J!=0. Thus the literal unrestricted MFT variational value is strictly greater (with the source's negative-action sign) than its weak-AP value at every such transverse current on the typical longitudinal-current line. It is not necessary to take J large. The conclusion holds for the source's actual unequal temperatures TL=2,TR=1, and for equal positive temperatures.

The statement persists for sigma=c rho^2 with c>0 by rescaling the action.

## 3. Static high-current construction

Choose a fixed smooth function phi:[0,1]->[0,1], symmetric under x->1-x, zero in neighborhoods of 0 and 1, and identically 1 on a nonempty interval of positive length. For K>=2, set h=log K and v_K=exp(h phi)-1. Let rho_K=r+v_K and I_K=integral_0^1 rho_K^2.

The stationary field rho_K has the correct boundary values and is strictly positive. Put m=min(TL,TR) and c=min(1,m)>0. Since r+z-1>=c z for z>=1, rho_K>=c exp(h phi). On the plateau of phi, rho_K>=c K. Hence I_K>=C_0 K^2 with a fixed C_0>0.

If J!=0 define s=|J| and e=J/s. Choose the static current
j_K=(q0,K e rho_K(x)^2/I_K).
This current is divergence free (longitudinal component constant; transverse components independent of the corresponding periodic coordinates), and its spatial average equals (q0,K e). Its action per unit time is

C_K=(1/2) integral_0^1 (q0+D rho_K')^2/rho_K^2 + K^2/(2 I_K).

Because q0+D r'=0,
|q0+D rho_K'|/rho_K = D h exp(h phi)|phi'|/rho_K <= D h |phi'|/c.

Consequently C_K <= C(1+log^2 K), with C independent of K. In particular C_K/K->0. The same sublinear bound holds for any fixed longitudinal current q by replacing q0 by q in j_K and adding the bounded term |q-q0|/c to the estimate; this observation is not needed for our main theorem.

## 4. Exact endpoint and empirical-current constraints

For fixed K>max(2,s), make a duration-one smooth ramp from r to rho_K, using a smooth nondecreasing theta on [0,1], zero near 0 and one near 1. On the ramp put
rho(x,t)=r(x)+theta(t)v_K(x),
j_x(x,t)=q0-theta'(t) integral_{1/2}^x v_K(z) dz,
j_perp=0.

Then partial_x j_x=-theta' v_K, so the conservation equation holds. Symmetry of v_K implies the centered primitive is antisymmetric and integrates to zero; thus the spatial mean of j_x is exactly q0 at all times. The reverse ramp is constructed identically with reversed theta. Both ramps have finite action R_K independent of total horizon T, because density stays bounded below by m, profiles and derivatives are smooth and bounded for fixed K. The boundary density is unchanged, and reservoirs permit the boundary normal flux to vary. This last point matters: there is no fixed mass constraint in the source. At both ends of each ramp, longitudinal current is q0 and fields are constant in time in neighborhoods.

Between the two ramps hold rho_K for length b_T to be specified. To make j_perp smooth, use a nonnegative scalar time window w_T: ramp from 0 to 1 in duration one with a fixed smooth cutoff psi constant near both ends, hold 1 for length L_T, ramp down in duration one with reversed psi. Let a=integral_0^1 psi(t) dt. Set L_T=s T/K-2a, positive for sufficiently large T, and b_T=L_T+2. On the hot interval choose j_perp=w_T(t) K e rho_K^2/I_K and j_x=q0; then exact integrated transverse current is (L_T+2a)K e=T J. No derivative of w_T enters continuity, and its spatial divergence vanishes. Its cost on the hot interval is at most b_T C_K since 0<=w_T<=1. Total remaining duration T-b_T-2 is positive for sufficiently large T, since s/K<1; fill it with r and j=(q0,0), a zero-cost segment. Place this interval before the ramp, or split before and after. All joints smooth, both time endpoints equal r, and the longitudinal spatial mean equals q0 throughout. Hence

0 <= a_T(Q)/T <= (b_T/T) C_K + R_K/T.

Let T->infty with fixed K, yielding limsup <= (s/K) C_K. Then let K->infty. This proves the actual limit zero. For J=0 the deterministic stationary history suffices exactly.

The order of choices is important: for each fixed K every history is bounded uniformly in T, and the total transition cost is finite. Only after taking T arbitrarily large is a different, hotter admissible competitor chosen. This is not an assumption of a singular density path. Any global density cap common to *all* competing histories would change the problem, and the conclusion is not asserted under such a cap.

## 5. Strictly positive weak-AP action

In the source's x-only ansatz, continuity forces j_x=q0. For any positive density p with p(0)=TL,p(1)=TR and any transverse current with spatial integral J, Cauchy-Schwarz gives

integral |j_perp|^2/p^2 >= |J|^2 / integral p^2,

with equality exactly when j_perp=J p^2/integral p^2. Consequently the weak-AP infimum is that of

W(p)=(1/2) integral_0^1 (q0+D p')^2/p^2 + s^2/(2 integral_0^1 p^2).

Both terms are nonnegative. Expand the first:
(D^2/2) integral |(log p)'|^2
+ (q0^2/2) integral p^-2
+ D q0(1/TL-1/TR).

Here the last term is a fixed finite constant C_b, since the primitive of p'/p^2 is -1/p. If W(p)<=1, then
||(log p)'||_2^2 <= 2(1+|C_b|)/D^2.
The one-dimensional fundamental theorem of calculus and Cauchy give
p(x)<=TL exp(sqrt[2(1+|C_b|)]/D)
uniformly in x. In this sublevel set the transverse term is bounded below by
s^2/(2 TL^2 exp(2 sqrt[2(1+|C_b|)]/D))>0 when s>0.
All other profiles already cost >1. Thus the minimum of 1 and this explicit positive constant is a global lower bound on W(p), proving strict positivity of its infimum. This argument applies equally to locally Sobolev positive admissible profiles with finite action and positive boundary traces: on each connected interval of positivity, the integral expansion with endpoints controlled yields the log-gradient bound, or one first restricts to the classical positive profiles in the actual source and then takes their infimum. No existence of a static minimizer is required.

The same expansion proves positivity for all real fixed longitudinal q whenever J!=0.

## 6. Interpretation and prior context

The mechanism is temporal intermittency: an arbitrarily small fraction of a long observing time carries the prescribed transverse current in a high-density region. In KMP quadratic mobility, its expensive longitudinal connection to finite reservoirs costs only a squared logarithm of the high density while the attainable transverse current grows linearly. Time-sharing therefore destroys any positive transverse cost on the deterministic longitudinal-current line. This is a statement about the literal unrestricted, unbounded-density formal macroscopic action, not about the validity of the hydrodynamic large-deviation limit for unbounded microscopic energies, its speed, exponential tightness, the order of microscopic/temporal limits, or physical thermal transport.

Credit standard convexification/time-sharing and dynamical phase transitions in MFT: Bertini, De Sole, Gabrielli, Jona-Lasinio, Landim, "Macroscopic fluctuation theory," Rev. Mod. Phys. 87, 593 (2015), arXiv:1404.6466. The periodic fixed-mass KMP traveling-wave prior is Zarfaty–Meerson, JSTAT 033304 (2016), [DOI 10.1088/1742-5468/2016/03/033304](https://doi.org/10.1088/1742-5468/2016/03/033304). Pérez-Espigares et al. arXiv:1212.4640 concerns periodic WASEP, and arXiv:1807.10235 open WASEP. Bertini et al. arXiv:1404.6466v2 §IV.F p.19 Eqs.4.28–4.30 prove long-time convexification by gluing, an essential prior mechanism. Those results concern different regimes and do not constitute novelty of a general dynamical violation of AP. The specific claim here is zero unrestricted transverse cost for the open cylindrical KMP variational problem with any strictly positive reservoir densities, including its unequal-bath numerical example, and even with stationary time endpoints. Earlier source weak-vs-strong static inequality remains true.

Direct source was inspected; targeted conventional searches for KMP transverse zero action, unbounded density, weak AP nonstationary and same authors found known dynamical-transition papers but no exact matching theorem. Current user repository exact IDs 1511.08373, 1810.10778 and same author/KMP terms were checked, with no duplicate; broad weak-additivity search surfaced a distinct heat-transmission model and SSEP. Specialty registry access not established in this pass; novelty is provisional, not asserted as first. Two independent internal mathematical/source audits passed; speciality screening remains provisional.
