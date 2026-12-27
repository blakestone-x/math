# Open-cylinder MFT: sharp nonnegative power mobility threshold

27 December 2026. Three independent internal mathematical/source audits passed. Companion to the separately audited quadratic calculation. No microscopic LDP, hardware, or priority claim.

## 1. Domain, action, and source

Use the continuum geometry of C. Pérez-Espigares, P. L. Garrido and P. I. Hurtado, PRE 93 040103 (2016), arXiv:1511.08373v2, https://arxiv.org/pdf/1511.08373, source pp.2–4, equations (2)–(5): open longitudinal interval and periodic transverse directions, vector current integrated in space and time, diffusivity and mobility functions. Their KMP example is D=1/2, sigma=rho^2, with positive finite reservoir densities. The present theorem is broader formal mathematics with constant D>0 and arbitrary smooth strictly positive scalar mobility on (0,infinity), not a claim that the paper asserts the result for arbitrary exponents or that these coefficients are all realizable by microscopic models.

Let Omega=(0,1) x T^{d−1}, d>=2, with volume one, TL,TR>0, r(x)=TL+(TR−TL)x and q0=−D r'. Define

E_T(rho,j)=(1/(2T)) integral_0^T integral_Omega |j+D grad rho|^2/sigma(rho).

Admissible histories are smooth strictly positive densities and smooth currents on the closed space-time cylinder, satisfy partial_t rho+div j=0, rho=TL at x=0 and TR at x=1, periodicity in every transverse coordinate, rho(0)=rho(T)=r, and space-time mean current Q=(q,J). There is no common upper bound on density or mass across competitors. Each individual history is bounded and bounded away from zero on this compact domain. Reservoir fluxes are not prescribed. Set a_T(Q)=inf E_T over this class.

The equal-time-endpoint requirement is essential to the lower-bound and averaging proofs. They also apply with any common smooth positive endpoint profile, or bounded endpoint contribution tending to zero after division by T, where specifically indicated. They are not claimed for completely unconstrained, arbitrarily T-dependent initial masses without a cost.

## 2. Main theorem

(A) If sigma(u)/u -> infinity as u->infinity, then for every finite transverse vector J,
lim_{T->infinity} a_T((q0,J))=0.

(B) If sigma(u)<=C(1+u) for all u>0 with finite C>0, then for every J!=0 and every real q,
inf_{T>0} a_T((q,J))>0.
An explicit constant is given in §4.

(C) If sigma is concave on (0,infinity), then for all (q,J), the actual long-time limit exists and equals the static x-only weak-additivity infimum
W(q,J)=inf_p [(1/2) integral_0^1 (q+D p')^2/sigma(p) + |J|^2/(2 integral_0^1 sigma(p))],
where p is any smooth positive profile with the reservoir boundary values. The static minimizer need not be attained. This part is a direct Jensen/time-averaging argument, credited as standard convexity-based additivity machinery, not an independent novelty claim.

Hence for power mobilities sigma(u)=c u^p, c>0 and p>=0, and all strictly positive baths, the long-time transverse action on the typical longitudinal line is zero for every J iff p>1 (for J!=0; J=0 has zero deterministic cost for every p). For 0<=p<=1 the exact long-time action is the static weak-AP value and is strictly positive for J!=0, including the critical linear endpoint. A mathematical aside in §6 describes p<0, if one elects to permit a singular low-density mobility; the stated sharp threshold is for nonnegative powers.

No classification is claimed for arbitrary oscillatory mobility functions failing both hypotheses (A) and (B).

## 3. General high-density mechanism, proof of (A)

Let psi be a smooth nonnegative function on [0,1], symmetric around x=1/2, vanishing near both ends and equal to 1 on a nonempty interval. For K>=1 set v_K=K psi^2 and rho_K=r+v_K. Put I_K=integral sigma(rho_K). Since r is bounded, on the plateau rho_K=r+K, and sigma(rho_K)/rho_K->infinity uniformly as K->infinity. Consequently I_K/K->infinity.

For J!=0 write s=|J| and e=J/s. Take the static field
j_K=(q0,K e sigma(rho_K)/I_K).
It is divergence free and has spatial mean (q0,K e). Its action per unit time is
C_K=(D^2/2) integral v_K'^2/sigma(rho_K) + K^2/(2 I_K).
We claim C_K/K->0, with no monotonicity hypothesis on sigma.

Indeed, m=min(TL,TR)>0, and positivity and continuity of sigma on compact intervals, together with sigma(u)/u->infinity, imply C_*>0 with sigma(u)>=C_* u for all u>=m. The longitudinal integrand after division by K, excluding the fixed coefficient D²/2, is
v_K'^2/[K sigma(rho_K)] = 4 K psi² psi'^2 / sigma(rho_K)
<= (4/C_*) psi'^2,
using rho_K>=K psi². If psi(x)>0 then rho_K->infinity and K psi²/sigma(rho_K)<=rho_K/sigma(rho_K)->0. If psi(x)=0 the integrand is exactly zero. Dominated convergence proves the claim for the longitudinal term, and K/I_K->0 proves it for the transverse term. In particular this covers every p>1, including p>=2, without a derivative growth condition on the mobility.

For each fixed K>s, concatenate the stationary zero-cost history (r,(q0,0)) with a finite ramp, a high-density interval with current amplitude K, and a reverse ramp. On a duration-one ramp let theta be smooth, changing from 0 to 1 and constant near its time endpoints, and use
rho=r+theta(t)v_K,
j_x=q0−theta'(t) integral_{1/2}^x v_K(z) dz,
j_perp=0.
The centered primitive is antisymmetric, so the longitudinal spatial mean is always q0; its derivative gives exact continuity. The reverse ramp is analogous. Density stays at least m and the reservoir values are unchanged. The total ramp cost before division by T is finite at fixed K.

On the high-density interval take a smooth time multiplier w_T(t) multiplying the transverse component of j_K, with 0<=w_T<=1 and integral w_T=sT/K. Construct w_T using two fixed duration-one smooth rise/fall segments and a constant-one middle of length sT/K minus their combined integrals. The total high interval duration is sT/K+O(1), and for T large the ramps and this interval fit inside T because s/K<1. All joints are smooth. Exact transverse integral is T J and longitudinal integral is T q0. Cost is at most (sT/K+O(1)) C_K plus fixed ramp cost. First let T->infinity at fixed K, then K->infinity. This yields limit zero by nonnegativity. For J=0 the deterministic path suffices.

## 4. Arbitrary-history lower bound under at-most-linear mobility, proof of (B)

Write F=j+D grad rho, M=(1/T) integral_0^T integral_Omega rho, E=E_T. Let w(x)=x(1−x). Average continuity implies
div F=−partial_t rho+D Delta rho.
Testing against w, integrating by parts in space and time, and using its zero boundary values gives

(1/T) integral F · grad w = 2D M−D(TL+TR).

The time term vanishes because rho(T)=rho(0). Explicitly, integral w Delta rho=integral rho Delta w−integral_boundary rho partial_nu w=−2 integral rho+(TL+TR); partial_nu w=−1 at both fixed boundaries. The periodic boundaries cancel. These signs use the outward normal in the standard integration-by-parts formula. If endpoints differ, there is an additional term (1/T) integral w [rho(T)−rho(0)] on the right, so a lower bound on all free endpoints does not follow.

By weighted Cauchy-Schwarz, |grad w|<=1 and sigma(rho)<=C(1+rho),

|2D M−D(TL+TR)|² <= 2 C E(1+M).

Similarly, periodicity gives integral grad_perp rho=0, so the space-time mean of F_perp is exactly J. Applying weighted Cauchy-Schwarz (or projection onto J/|J|) gives

|J|² <= 2 C E(1+M).

Let S=TL+TR and M_*=max(1,S,4C/D²). If E<=1 and M>=max(1,S), then 2DM−DS>=DM and 1+M<=2M. Hence D² M²<=4CM, giving M<=4C/D². In all cases E<=1 implies M<=M_*.

It follows for every admissible history at every T that
E >= min{1, |J|²/[2 C(1+M_*)]}.
When J!=0 this lower bound is strictly positive, uniform in T, regardless of q. In particular it excludes rare high-density time sharing even though no common density or mass cap is assumed. This is a quantitative global coercivity statement, not a local linear-stability test.

For sigma(u)=c u^p, 0<=p<=1, u^p<=1+u for all u>0. Thus the endpoint p=1 is included, not a limit statement. For p=0 one can also directly obtain the exact value a_T((q,J))=((q−q0)^2+|J|²)/(2c) by constant stationary density r and constant current (q,J), with matching Jensen lower bound, since mean grad rho=(TR−TL,0) from the fixed boundary values.

## 5. Exact concave-mobility additivity, proof of (C)

Let a bar denote average in t and transverse y holding x fixed. The averaged density p(x)=bar rho is smooth and positive with the original boundary values. The averaged current bar j has longitudinal component identically q: integration of continuity gives partial_x bar j_x=−(1/T) average_y(rho(T)−rho(0))=0. Its transverse spatial average remains J. Also bar F=bar j+D p' e_x.

For concave positive sigma, weighted Cauchy-Schwarz at each x gives
average |F|²/sigma(rho) >= |bar F|² / average sigma(rho) >= |bar F|²/sigma(p).
The second inequality uses Jensen concavity. This is equivalent to joint convexity of |F|²/sigma(rho); it does not follow for convex superlinear mobility. Integrating in x and applying the same weighted Cauchy-Schwarz to the transverse mean gives
E >= (1/2) integral (q+D p')²/sigma(p) + |J|²/(2 integral sigma(p)) >= W(q,J).

The static optimum for a fixed p is realized by
j^p=(q,J sigma(p)/integral sigma(p)).
To upper-bound long-time endpoint-constrained costs, fix any such p, use its static pair on [1,T−1], and connect r to p and back by smooth duration-one ramps. Let v=p−r, H(x)=integral_0^x v, and Hbar=integral_0^1 H. Put on the first ramp
rho=r+theta v,
j_x=q−theta'(H−Hbar),
j_perp=(1−theta)J+theta j^p_perp.
This yields exact continuity, fixed boundary densities, spatial mean current identically (q,J) even if p is asymmetric. The reverse ramp uses reversed theta. Every field is smooth at the joints; rho remains positive because it is a convex combination of two strictly positive profiles. Both ramp costs are finite and independent of T. Thus limsup a_T <= W(p), the static cost of this p. Infimize over p; the lower bound previously proved gives equality and existence of the limit.

This proof is standard variational convexification in the regime where the integrand is already jointly convex; the distinct threshold mechanism is the collapse under superlinear growth and the global coercivity bound for the broader at-most-linear class, which need not be concave.

## 6. Optional negative exponents (singular mobility at vacuum)

For completeness, in the purely mathematical family sigma(u)=c u^p for p<0, with no common positive density floor, the transverse action on (q0,J) also collapses to zero by a near-vacuum rather than high-density construction. Let psi as before, but chosen with values in [0,1]. Define rho_K=(1−psi)r+psi epsilon_K, epsilon_K=K^{-2/|p|} for K>=1. On a fixed plateau psi=1, sigma(rho_K)=c K², so I_K>=c' K². The densities are bounded above by max(1,TL,TR); hence sigma(rho_K) is uniformly bounded below by a positive constant because p<0. Their longitudinal derivatives are uniformly bounded, yielding uniformly bounded longitudinal costs, and the transverse cost K²/(2I_K) is bounded. Take j_K=(q0,K e sigma(rho_K)/I_K). The ramp construction from §5 with v=rho_K−r and centered primitive (which does not require symmetry) preserves the longitudinal mean, using zero transverse current on ramps and smooth scalar amplitude on the hot plateau as in §3. For fixed K the positive minimum epsilon_K guarantees finite ramp costs; send T->infinity before K->infinity. Therefore all nonzero J have zero rate for p<0 as well. This aside is not a physical mobility assertion. For all real powers on (0,infinity), the positive-rate set on this line is precisely p in [0,1].

## 7. Prior and limitations

Direct source arXiv:1511.08373v2 inspected as above. Standard MFT current-history action and time-sharing/convexification are prior, e.g. Bertini et al., Rev. Mod. Phys. 87, 593 (2015), arXiv:1404.6466. García and coauthors' various current fluctuation papers, periodic WASEP (arXiv:1212.4640), KMP ring traveling-wave phase transitions (Zarfaty–Meerson arXiv:1512.02419, DOI10.1088/1742-5468/2016/03/033304), and convex-mobility instability literature must be distinguished from this open-reservoir no-common-mass-cap setting. Recent related primary work on boundary-driven zero-range current fluctuations, DOI 10.1007/s00023-025-01582-y, identifies exact continuum rate functionals for its own constitutive coefficients and compares microscopic and macroscopic networks; it is not asserted to be subsumed here, and its usual zero-range D depends on density. Source prior credit for static weak AP is mandatory. Concave additivity is standard prior-derived mathematics, not claimed original: Bertini et al. arXiv:1404.6466v2 §VI.A Eq.6.1 p.29, and higher-dimensional discussion p.31, gives the more general condition D χ''≤D'χ'. For constant D, concavity is its special case.

Targeted current conventional searches for open-cylinder superlinear mobility transverse zero rate and same-source weak additivity produced MFT reviews, known ring transitions and zero-range work, not an exact matching sharp growth threshold. Direct specialty archive completeness not established; priority remains provisional. Related internal repo gates for the parent paper were clear at source freeze; broad new same-family check remains appropriate on release.  No actual physical experiment, stochastic finite-size law, arbitrary diffusivity, arbitrary reservoirs/topology, or pointwise dynamical LDP asserted.
