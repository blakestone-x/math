# Exact irregularity spectrum under every fixed smooth time perturbation: critical-point order determines the gain

Two independent mathematical audits passed; companion to exact 17232B Catellier-Gubinelli-Galeati-RhoIrregularity-SmoothAdditivePerturbation-Conjecture-Exact-GenuineRough-Counterexample-SharpHalfExponentLoss-TimeChangedBrownian-FourierResolvent-Review-20261229.md and exact2072B source editorial. Both antecedent mathematical audits PASS. This companion's broader nonaffine theorem was independently audited; no separate named-solve count.

We use the same Brownian clock path z as the parent, with any fixed a∈(0,1), w(y)=1+Σ_{j≥1} c N_j^−a cos(N_j y), N_j=4^j, c chosen Σ cN_j^−a<1/2. Write w=Σ_{m∈Z}w_m exp(i m y), r0=||w−1||_l1<1/2, Σ_{|m|≥L}|w_m|≤C L^−a. Let A(s)=∫_0^s w(B_u)du, C=A^−1, z_t=B_{C(t)}. Then z is a continuous time-changed Brownian local martingale with d[z]_t=dt/w(z_t), and each sample path is eta-Hölder for every eta<1/2. The parent proved exact rho-irregularity exponents for z equal (0,a] and for each nonzero affine perturbation z+vt equal (0,min(1,a+1/2)), simultaneously all slopes. We now classify the nonaffine smooth shifts.

## 1. Theorem and quantifiers

For every fixed deterministic real phi∈C∞([0,1]) (including one-sided endpoint derivatives; equivalently smooth extension to a neighborhood), define its critical order K(phi) as follows:
- If there is any t0∈[0,1] with phi^(l)(t0)=0 for every integer l≥1, put K=∞ (a flat point). This includes constants, plateaus, and any accumulation of critical points on the compact interval.
- Otherwise let k(t)=min{l≥1:phi^(l)(t)≠0}, and put K=max_{t∈[0,1]} k(t), a positive finite integer. If phi' never vanishes, K=1.

For this fixed phi, almost surely, the exact set of rho>0 for which x=z+phi is rho-irregular (some time exponent gamma>1/2, in the exact Catellier–Gubinelli sense) is
   (0, min(1, a+1/(2K)))                 if K<∞,
   (0, a]                                if K=∞.                (1.1)
For finite K and 1/2<gamma<1 the (gamma,rho) sufficient region is
   0<rho<min(2(1−gamma), a+(1−gamma)/K).
Necessary inequalities are rho≤2(1−gamma), and rho≤a+(1−gamma)/K when a+1/(2K)<1. The general both-parameter equality lines are not classified; (1.1) includes the exact supremal rho endpoint for each case. In the flat case the sufficient region includes all 0<rho≤a with rho<2(1−gamma), and necessary inequalities rho≤a and rho≤2(1−gamma). For any fixed countable family of deterministic smooth phi these statements hold simultaneously almost surely, by countable intersection. We do NOT assert one exceptional null set covers every uncountable family of paths phi or every random/adapted perturbation, unlike the special affine slope family in the parent.

No flat point implies K finite: each zero of phi' is isolated in [0,1], since Taylor about that zero gives a first nonzero derivative of phi of finite order. If zeros were infinite, compactness would yield an accumulation zero by continuity, contradicting isolation. Thus finitely many zeros, each of finite order, and K is their maximum order plus first derivative nonzero case. Conversely any accumulation zero must be flat. This establishes stated dichotomy for all smooth functions, not just polynomials.

For a fixed nonconstant polynomial of degree d, K is the maximal multiplicity of a critical zero of phi' on [0,1] plus one, or1 if none, always ≤d. One may choose shift phi(t)=t^K to realize every positive integer K. Any constant shift is K=∞ and preserves exactly the baseline spectrum. Example a=1/4 gives maximal exponents .75 for nonzero linear drift, .50 for quadratic t² with its critical endpoint, 5/12 for cubic t³, tending toward .25 as K grows. These are exact mathematical occupation-measure statements, not claims about ODE well-posedness for a specified drift.

## 2. High Fourier frequencies: a simplification independent of phi's derivative zeros

Fix |xi|≥2, let
 f_H(y)=Σ_{m:|xi+m|≥|xi|/2} w_m exp(i(xi+m)y),
 f_L(y)=Σ_{m:|xi+m|<|xi|/2} w_m exp(i(xi+m)y).
Then f_H+f_L=w(y)e^{i xi y}, ||f_H||_l1≤1+r0, ||f_L||_l1≤C|xi|^−a (all latter m exceed |xi|/2). Define
 J_H,L(s,t;xi)=∫_s^t exp(i xi phi(r)) f_H,L(z_r)/w(z_r) dr.
Their sum equals I_x(s,t;xi). Both have deterministic bounds |J_H|≤C h and |J_L|≤C |xi|^−a h, h=t−s.

For the high Fourier forcing one needs no time-dependent resolvent. Set U_H by Fourier coefficients −2 times the corresponding f_H coefficient divided by (xi+m)^2; then U_H''/2=f_H pointwise, ||U_H||∞≤C |xi|^−2, ||U_H'||∞≤C |xi|^−1. This series and its first two differentiated series converge absolutely. Itô on exp(i xi phi(t)) U_H(z_t) gives high J_H as endpoint difference minus a martingale increment with integrand exp(i xi phi) U_H' against dz and minus the explicit drift i xi ∫_s^t phi'(r) exp(i xi phi(r)) U_H(z_r)dr. The latter is bounded by C_phi |xi|^−1 h. The martingale bracket density in either real component is ≤ C |xi|^−2.

For each epsilon>0 sufficiently small, on the polynomially fine dyadic frequency grids discussed in §4, martingale Hölder norms of exponent 1/2−epsilon are ≤ C_omega,phi,epsilon |xi|^−1+epsilon. Hence throughout each grid all intervals obey
 |J_H|≤C_omega min(h, |xi|^−2 + |xi|^−1+epsilon h^(1/2−epsilon) + |xi|^−1 h).         (2.1)
From the interpolation min(h,U+V+W)≤min(h,3U)+min(h,3V)+min(h,3W), it follows that for rho<2(1−gamma) and gamma>1/2, high contributes ≤C h^gamma |xi|^−rho after choosing epsilon small. The explicit drift term does not limit this because rho<1 and h≤h^gamma. In the flat case, indeed for any fixed C^1 phi, the low deterministic bound already gives ≤C h^gamma |xi|^−a. Therefore all rho≤a, rho<2(1−gamma) hold for every fixed C^1 shift, no need of low resolvent.

For any sample path x eta-Hölder for each eta<1/2, the elementary upper obstruction rho≤2(1−gamma) follows by taking xi proportional to h^−eta over [0,h], keeping phase oscillation ≤1/2 so |I_x|≥h cos(1/2). Let eta→1/2. In particular no gamma>1/2 permits rho≥1, irrespective of phi.

## 3. Low frequencies and finite critical order: time-dependent Wiener resolvent

Assume K finite. There are finitely many critical points t_l of orders k_l∈{2,…,K}, meaning phi'(t_l)=…=phi^(k_l−1)(t_l)=0 but phi^(k_l)(t_l)≠0. Choose small deterministic disjoint (one-sided if needed) neighborhoods of fixed radius δ, so by Taylor and continuity
 |phi'(t)|≥c_l |t−t_l|^(k_l−1),  |phi''(t)/phi'(t)|≤C_l / |t−t_l|
for 0<|t−t_l|≤δ. Off these neighborhoods |phi'|≥c>0 and |phi''/phi'|≤C, by compactness. If no critical points K=1 all domain already satisfies the latter. Constants depend on phi only. For a dyadic frequency band |xi|∈[Q,2Q], Q=2^j, put r=Q^−1/K. For Q large, partition [0,1] into (A) central critical intervals |t−t_l|≤r, (B) on either side dyadic annuli D≤|t−t_l|≤2D, D=2^m r up to δ, with last truncated, and (C) remaining intervals. Number is O_phi(log Q). Each noncentral interval has a parameter D (1 off neighborhoods), length≤C D, and
 |phi'|≥c D^(K−1),  |phi''/phi'|≤C/D.                 (3.1)
Indeed k_l≤K and D≤1. In particular |xi phi'|≥c Q^(1/K) there; no inverse at a critical zero is used.

On each noncentral interval solve at current time t the spatial equation
 U_t''/2+i xi phi'(t)w(y)U_t(y)=f_L(y).                (3.2)
Exactly as parent, work in the l1 coordinate system xi+Z. For kappa=xi phi'(t)≠0, R_kappa multiplier (-eta²/2+i kappa)^−1, with norm≤1/|kappa|, first derivative multiplier norm≤C/|kappa|^1/2, second derivative ≤2. Since r0<1, the inverse of (partial_y²/2+i kappa w) is (I+R_kappa i kappa(w−1))^−1 R_kappa of l1 norm ≤[(1−r0)|kappa|]^−1. Thus
 ||U_t||_l1≤C Q^−a/(Q D^(K−1)),
 ||U_t'||_l1≤C Q^−a/(Q D^(K−1))^1/2.                    (3.3)
The differentiated-series argument gives C² spatial regularity. Since kappa stays nonzero, R_kappa is continuously differentiable in l1 operator norm and Neumann inverse is continuously differentiable on this time interval. Differentiating the equation in the algebra gives
 ∂_t U_t=−(partial_y²/2+i kappa w)^−1 i xi phi''(t) w U_t.
Taking l1 norm and using (3.1) yields
 ||∂_t U_t||∞≤C |phi''/phi'| ||U_t||_l1
             ≤(C/D) Q^−a/(Q D^(K−1)).                    (3.4)
This is a genuine time derivative of the solution; no derivatives of the merely continuous w are taken. The equation itself supplies continuity of second spatial derivative and thus standard C^{1,2} time-dependent Itô applies on each closed annulus portion away from critical zero.

Multiplying by exp(i xi phi(t)) and applying Itô on any subinterval [s,t] of this noncentral interval, low J_L equals endpoints minus a martingale and minus ∫ exp(i xi phi) ∂_r U_r(z_r)dr. Since h≤C D, the last term is bounded by C Q^−a/(Q D^(K−1)), same scale as endpoints. The martingale derivative scale is Q^−a/(Q D^(K−1))^1/2 with deterministic bracket bound by factor2. After the uniform stochastic step §4, for all subintervals in all these shells, the low estimate is
 |J_L|≤ C_omega Q^−a min(h, 1/(Q D^(K−1)) + Q^epsilon/(Q D^(K−1))^1/2 h^(1/2−epsilon))
        ≤ C_omega Q^−a min(h, Q^−1/K + Q^−1/(2K)+epsilon h^(1/2−epsilon)).           (3.5)
The exponent notation in final term means Q^{−1/(2K)+epsilon}. This bound includes remaining intervals D=1. Interpolation as in parent gives spatial exponent approaching a+(1−gamma)/K as epsilon↓0: first term uses power1−gamma, second term uses theta=(1−gamma)/(1/2+epsilon), giving respectively a+(1−gamma)/K and a+(1/(2K)−epsilon)(1−gamma)/(1/2+epsilon). Hence every strictly smaller exponent is valid uniformly on each noncentral piece.

On a central interval length≤2r, use only |J_L|≤C Q^−a min(h,2r) ≤ C Q^−a−(1−gamma)/K h^gamma; the notation is Q^{−a−(1−gamma)/K}. For an arbitrary [s,t], split across the finite deterministic partition for that Q, sum the estimates, and use Σ h_i^gamma≤m^(1−gamma) h^gamma where m=O(log Q). The logarithmic factor is absorbed by any strict exponent slack. Thus the low bound holds for all intervals with any rho<a+(1−gamma)/K. Combined with §2 it yields the asserted strict sufficient region.

## 4. Full grid and martingale quantifiers

For completeness, fix phi and epsilon>0. For each dyadic frequency band take a grid including positive and negative frequencies with mesh at most Q^−4 and cardinality O(Q^5). Include every N_j amongst the grid frequencies where applicable (N_j=4^j endpoints of dyadic bands) for resonance lower bounds. The time partition of §3 depends only on dyadic Q, not individual frequency gridpoint; for all each frequency and noncentral component, extend the low martingale to [0,1] by integrating its bounded integrand on this deterministic interval only and zero outside. For high use entire interval. The number of such martingales in band is O_phi(Q^5(1+log Q)); in the flat case only high is needed. Normalize each martingale by its deterministic derivative bound (3.3) or C Q^−1 high; the resulting real and imaginary processes have uniformly bounded bracket density. BDG gives E|Delta M|^p≤C_p h^{p/2}, and dyadic chaining gives uniform p-th moment of C^eta seminorm for eta<1/2−1/p. Taking eta=1/2−epsilon and p epsilon>7, union Markov plus summability over Q=2^j gives almost surely uniform seminorm ≤C_omega,phi,epsilon Q^epsilon over all gridpoints and all components, including finitely many exceptional bands. This is exactly the estimate used in (2.1),(3.5). Constants need not uniform over all smooth phi.

The high/low split jumps when |xi+m| crosses |xi|/2; we do not extend the parts separately across these cutoffs. The sum I_x is continuous in xi and
 |I_x(s,t;xi)−I_x(s,t;xi')|≤h sup_{r≤1}|x_r| |xi−xi'|.
Hence nearest grid gives a term O_omega(h Q^−4), negligible in all stated bounds (rho<1). For bounded frequencies use |I_x|≤h. Take countable epsilon→0 and countable rational intermediate gamma,rho to obtain all strict exponents simultaneously on a probability-one event for this fixed phi; exact rho=a unshifted/flat case needs only choose b and epsilon with strict high bounds, so included. Countable collections of phi are allowed by intersecting events. The proof uses no stochastic estimate for a random selected perturbation phi.

## 5. Resonant obstruction and exact endpoints

Let t0 be any time of order k≥1 (first nonzero derivative phi^(k)) or flat point, in which latter case choose any integer k. There is an adjacent one-sided interval [s_j,t_j] of length h_j=q N_j^−1/k inside [0,1] with t0 as one endpoint, such that
  sup_{t in [s_j,t_j]} N_j |phi(t)−phi(t0)|≤1/2
for suitably small fixed q>0 and all sufficiently large j. This is the Taylor bound |phi(t)−phi(t0)|≤C |t−t0|^k on that side; flat point admits every k. At xi=N_j, low forcing f_L is exactly the constant (c/2)N_j^−a, since all other shifted Fourier frequencies ≥3N_j/4. After rotating by exp(−i N_j phi(t0)), the real part of J_L is at least C N_j^−a h_j = C' N_j^−a−1/k (meaning N_j^{−a−1/k}), using w≤3/2. This lower bound is deterministic.

For high term apply (2.1) at N_j and interval length h_j. The endpoint, bracket and explicit drift bounds give respectively O(N_j^−2), O_omega(N_j^{−1−1/(2k)+epsilon(1+1/k)}), O(N_j^{−1−1/k}). If a+1/(2k)<1, choose epsilon sufficiently small so all are o(N_j^{−a−1/k}), since a<1 and 2>a+1/k (the latter automatic from a+1/(2k)<1). Thus along these deterministic intervals
  |I_x(s_j,t_j;N_j)| ≥ C'' N_j^{−a−1/k}
for all sufficiently large j almost surely. A (gamma,rho)-bound then forces rho+gamma/k≤a+1/k, i.e. rho≤a+(1−gamma)/k.

If K finite with a+1/(2K)<1, choose t0 with order K (including arbitrary regular point when K=1). The necessity just proved excludes rho≥a+1/(2K) for every gamma>1/2. Conversely for every smaller rho choose gamma>1/2 sufficiently close to1/2 in the sufficient region; this proves exact open endpoint. If a+1/(2K)≥1, the universal Hölder obstruction excludes rho≥1 and all smaller rho are reached by strict sufficient region. In the flat case, all sufficiently large k satisfy a+1/(2k)<1; apply necessity simultaneously on a countable sequence k→∞ to force rho≤a for any gamma>1/2. The lower C¹ bound §2 gives rho=a itself because a<1 and one can take gamma>1/2 with a<2(1−gamma). Hence the closed flat endpoint (0,a]. The argument requires no differentiability of the path z, only the explicit smooth perturbation.

## 6. Source and limitations

Same exact sources as parent and its editorial: Catellier–Gubinelli arXiv1205.1735v4 Def1.3 and introductory smooth additive-shift conjecture: https://arxiv.org/html/1205.1735v4; Galeati–Gubinelli arXiv2004.00872v2 §5.4 Lemma83 and following discussion: https://arxiv.org/html/2004.00872v2. Their positive known half-loss and stronger polynomial-phase irregularity assumptions remain credited, as do standard Wiener algebra multiplier, stochastic time-change, Itô, and BDG machinery. The current theorem is a classification of this exact path family's smooth perturbations, not a universal classification of all irregular paths. The scope is each fixed deterministic smooth phi; no claim of simultaneous uncountable phi, measurable selection of random phi, or exact solution behavior of perturbed ODEs.

The direct parent priority gate found zero matching source exact and additive perturbation paper terms in WRS13937, Diderot330 and Luminary807. Parent's broad source result already audited, novelty remains provisional. A distinct search for finite-order smooth perturbations, stationary critical point and time-changed Brownian frequency phase should be run independently before release. This is a same-program companion only, no additional named problem count. 
