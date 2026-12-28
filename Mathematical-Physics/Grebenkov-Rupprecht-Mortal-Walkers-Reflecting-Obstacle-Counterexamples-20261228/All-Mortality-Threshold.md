# For every positive mortality rate a reflecting ball can enhance escape: exact unique radial small-hole phase threshold

Two independent mathematical audits passed; direct specialty priority screening found no matching center-start acceleration theorem. Same original source Grebenkov–Rupprecht arXiv1611.08901v1, J Chem Phys146 (2017)084106 Eq21–22 and Appendix B, and Grebenkov arXiv2005.13279v1, J Chem Phys152 (2020)244108 p6–7 reflecting spherical obstacle conjecture. Our parent manuscript establishes strict counterexample for center-to-sphere mean and sufficiently small mortality with explicit rational sphere, general d≥2. This companion gives exact leading small-hole sign at EVERY fixed mortality parameter μ>0, unique critical location, two asymptotic regimes. It does not assert one fixed sphere improves every μ, nor any finite-radius threshold, nor a temporal stochastic order. Mathematically, the effect on E exp(−μτ) is exactly the effect on exit before independent exponential death. No actual device or biological claim.

Prior context: general insulating-cavity perturbation/polarization is classical (Argatov 2008, https://benthamopen.com/contents/pdf/TOAMJ/TOAMJ-2-20.pdf and earlier small-hole perturbation work cited therein; Ammari et al. small-volume expansion literature for Helmholtz inclusions). Screened Green and Bessel functions classical, no first topological derivative, Bessel ratio monotonicity or Green formula claim. E.g. Segura, arXiv2105.02524, Results Math (2021) DOI10.1007/s00025-021-01531-1 studies Riccati monotonicity of modified Bessel ratios and their products. We prove our precise crossing property directly with elementary differential comparison. Distinct source-specific content is the global unique acceleration/delay location threshold and all-μ conjecture counterexample. Direct original source latest v1 and parent prior gate already recorded; additional indexed exact-search for Grebenkov, reflecting obstacle, mortality, small hole and Bessel threshold found source and generic screened Green/perturbation literature, not this phase theorem. Direct specialist gate required independently before release.

## 1. Statement

Let d≥2, D,R>0, q=μ/D>0. Fix c in B_R, r=|c|∈(0,R), and remove reflecting ball B_a(c) with a→0, a<min(r,R−r). Brownian generator DΔ, killed on entire outer sphere. Write H_a(x)=E_x exp(−μτ_a), H_0(x)=u(|x|) for empty ball (u radial positive). Let G_q(x,c) be the Dirichlet Green function for −Δ+q (delta normalization) in B_R. Then
 H_a(0)−H_0(0)=v_d a^d [q G_q(0,c)u(r)+(d/(d−1))∇_cG_q(0,c)·∇H_0(c)]+o(a^d),       (1)
 v_d=volume unit d-ball. More generally for arbitrary fixed bounded smooth connected domain O with whole absorbing boundary, fixed distinct interior x,c, the same formula holds replacing u(r) by H_0(c) and Green of O. No claims uniform when c approaches x or boundary simultaneously with a, or varying q with a.

Put ν=d/2−1, b=R√q, s=r√q, and
 A(s)=I_{ν+1}(s)/I_ν(s),
 B_b(s)=[K_{ν+1}(s)+κ_b I_{ν+1}(s)]/[K_ν(s)−κ_b I_ν(s)],
 κ_b=K_ν(b)/I_ν(b),
 with I,K standard modified Bessel functions. The denominator positive for 0<s<b. There is exactly one s_b∈(0,b) solving
 A(s_b) B_b(s_b)=(d−1)/d.                          (2)
It is a strict simple crossing from below to above. Consequently (1) strictly positive for fixed 0<r<s_b/√q, strictly negative for fixed s_b/√q<r<R, for all sufficiently small a, respectively: inner holes enhance mortal escape, outer holes impede it. Equality at leading threshold not classified for finite a. For every prescribed μ>0, an interior sphere strictly improves probability of successful escape, answering the 2017/2020 conjectured universal order negatively even at arbitrary mortality.

Full crossover of leading threshold:
 - b↘0: s_b/b→(d−1)^−1/(d−2) for d≥3, or e^−1 for d=2.
 - b↗∞: s_b→s_∞∈(0,∞), unique simple root
 [I_{ν+1}(s)K_{ν+1}(s)]/[I_ν(s)K_ν(s)]=(d−1)/d.
Also s_b strictly increasing in b>0. Thus at large μ the leading enhancement region shrinks on original length scale to radius ∼s_∞√(D/μ). This is a fixed-μ infinitesimal-obstacle expansion followed by μ limits, not a joint a,μ uniform expansion or claim that finite hole radius can exceed its location.

## 2. General screened Green identity and rigorous small-hole dipole trace

Consider general smooth bounded domain O, distinct interior x,c. For sufficiently small a, O_a=O\overline{B_a(c)} connected (prove by rerouting any path through sufficiently small concentric annulus inside O), outer Dirichlet1, inner reflecting. H_a smooth solution
 (−Δ+q)H_a=0, H_a=1 on ∂O, ∂ν H_a=0 on inner.
Standard elliptic weak/coercive problem and regularity, 0≤H_a≤1 by maximum principle. Stopped reflected Feynman–Kac verifies H_a=E exp(−μτ_a): apply Itô to e^−μ(t∧τ) H_a(X_{t∧τ}), boundary term zero, t→∞ killing residual bounded by e^−μt. For H_0 similarly in O. Difference w=H_a−H_0 solves homogeneous screened equation, outer0; on inner x'=c+a e,
 ∂_s w=−∂_s H_0, ν=−e, ∂ν w=+∂_s H_0.           (3)

Let G(y,c)=G_q(y,c)>0 normalized by (−Δ+q)G=δ_c, Dirichlet on ∂O. Near c it splits fundamental Φ_q(|y−c|) minus a smooth homogeneous correction, smooth in both variables locally (Dirichlet data Φ_q on boundary smooth as source remains interior; derivative in c justified by solving differentiated smooth boundary problems). Standard Φ_q(t)=∫_0∞(4πv)^−d/2 exp(−t²/(4v)−qv)dv, t>0. Denote ω_d=d v_d unit sphere area. As t↓0,
 Φ_q'(t)=−1/(ω_d t^{d−1}) + O(t^{3−d}(1+|log t|)),
 Φ_q''(t)=(d−1)/(ω_d t^d)+O(t^{2−d}(1+|log t|)).
These estimates follow directly by differentiating integral, then v=t² u. For first derivative relative leading correction bound by C∫_0∞ u^(−d/2−1)e^−1/(4u) min(1,qt²u)du: split u≤1,1<u<t^−2, then tail; gives O(t²(1+|log t|)) for d≥2. Second derivative is sum of integrals with u powers −d/2−1 and −d/2−2, same error estimate. Leading constants equal derivative of Laplace Newtonian fundamental (direct gamma integration, or radial flux delta normalization). Also Φ_q(a)=O(a^{2−d}) d≥3, O(1+|log a|) d2 from original integral split at a² and1; d2 tail beyond1 converges q>0. These imply uniformly on obstacle surface
 ∂ν G(y,c) ≥ c_d a^{1−d},
 G(y,c)≤C (a^{2−d} if d≥3, 1+|log a| if d=2).  (4)
Constants depend on fixed q,c,O,d, no need uniform limiting q.

Approximate dipole
 w_app(y)=ω_d a^d/(d−1) ∇H_0(c)·∇_c G(y,c).
It solves homogeneous screened equation away from c and vanishes on outer boundary. Leading derivative in source c of singularity is + e/(ω_d t^{d−1}) on y=c+t e; radial derivative is −(d−1)e/(ω_d t^d)+O(t^{2−d}(1+|log t|)); smooth correction and derivatives bounded. Hence on inner sphere
 w_app(c+a e)=a/(d−1) ∇H_0(c)·e+o(a),
 ∂_s w_app(c+a e)=−∇H_0(c)·e+O(a²(1+|log a|)+a^d).
Compare (3), by H_0 smooth Taylor, residual |∂ν(w−w_app)|≤C a. Error h=w−w_app solves homogeneous screened PDE, outer0. By (4), comparison against C' a^d G(·,c) yields |h|≤C' a^d G: indeed each ±h−C'a^d G outer0, inner outward derivative nonpositive, testing screened weak identity with positive part gives ∫|∇positive part|²+q∫positive part²≤0. Thus on obstacle boundary h=O(a²) d≥3, O(a²(1+|log a|)) d2, both o(a). This proves exact uniform trace
 w(c+a e)=a/(d−1) ∇H_0(c)·e + o(a).                (5)
The monopole term can contribute to far-field order a^d yet is negligible relative to a on near boundary. This is why a dipole-only local trace suffices for full coefficient; no omission of screened-volume effect.

Now take unperforated Dirichlet Green G_q(x,y) with observation x fixed outside hole. With outward normal ν to O_a and w outer0, Green's second identity gives
 w(x)=∫_{∂B_a(c)} [G_q(x,y)∂νw(y)−w(y)∂νG_q(x,y)] dσ(y).
Because ν=−e, (3) gives first term ∫ G(x,y) ∂_s H_0(y). Integrate by divergence in deleted ball (G(x,·) smooth there):
 ∫_{B_a(c)} [∇_y G(x,y)·∇H_0(y)+q G(x,y)H_0(y)] dy
 =v_d a^d [∇_cG(x,c)·∇H_0(c)+qG(x,c)H_0(c)]+o(a^d).
Second term is +∫ w ∂_s G(x,y). By (5) and C¹ smoothness at c,
 =a^d/(d−1)∫_{S^{d−1}} (∇H_0(c)·e)(∇_cG(x,c)·e) dσ(e)+o(a^d)
 =v_d a^d/(d−1)∇H_0(c)·∇_cG(x,c)+o(a^d),
since sphere second moment matrix=(ω_d/d)I=v_d I. Add gives (1). This derivation checks sign and delta scaling directly, no invocation of unverified topological expansion.

## 3. Ball radial reduction

At observation0 in ball, G_q(0,c)=g(r) radial by rotation, positive inside, zero at R, standard singularity at0. H_0(c)=u(r)>0 radial, u(R)=1, regular at0. Both satisfy away from0
 f''+(d−1)f'/r=q f.
Thus up to positive constants u(r)=r^−ν I_ν(s) and g(r)=r^−ν[K_ν(s)−κ_b I_ν(s)], s=√q r. The increasing/decreasing Wronskian ensures denominator positive for s<b (also positivity of Green). Use derivative formulas d/ds(s^−ν Iν)=s^−ν Iν+1, d/ds(s^−ν Kν)=−s^−ν Kν+1:
 u'(r)/(√q u(r))=A(s)>0,
 −g'(r)/(√q g(r))=B_b(s)>0.
Both positive also from (r^{d−1}u')'=q r^{d−1}u, regular derivative starts0, and (r^{d−1}g')'=q r^{d−1}g, g'(R)<0 by Hopf so g'<0 for all inner radii. Sign of (1) equals 1−[d/(d−1)]C_b(s), C_b=A B_b. For s↓0, A(s)~s/d, B_b(s)~(d−2)/s if d≥3, or 1/[s log(1/s)] if d=2. Hence C_b→(d−2)/d for d≥3, 0 in d2, strictly below c0=(d−1)/d. For s↑b, B_b diverges to∞ by simple Dirichlet zero and u logarithmic derivative positive. Thus at least one crossing. Infinite-space version B_∞=Kν+1/Kν same small-s behavior, A,B∞→1 at infinity, hence C∞→1>c0.

## 4. Elementary one-crossing Riccati argument (all d≥2)

All derivatives here with respect to dimensionless s except dots denote s d/ds. The logarithmic derivative equations are
 A'=1−(d−1)A/s−A², B'=B²−(d−1)B/s−1.
Hence for C=A B,
 C'=(1+C)(B−A)−2(d−1)C/s.                         (6)
We first show a useful elementary monotonicity of regular A. Let z=s A'/A, m=s A. From Riccati,
 z=s/A−m−(d−1).
Differentiating yields
 dot z=(z+d−1)(1−z)−2mz, dot m=m(1+z).            (7)
The convergent series regular Iν solution gives A(s)=(s/d)[1−s²/(d(d+2))+O(s⁴)], so z=1−2s²/(d(d+2))+O(s⁴), dot z<0 near0, and m>0. At z=0 the derivative dot z=d−1>0; at z=1 it equals−2m<0. Thus 0<z<1 globally by first-crossing argument (functions smooth for all s>0). At any hypothetical point dot z=0, differentiate (7) again:
 ddot z=−2 z dot m<0.
Since dot z initially negative, it cannot have a first zero at larger s with strictly negative derivative; by continuity compact first-contact argument there is no zero. Consequently z strictly decreasing and m strictly increasing (also m→∞ from A→1 as s→∞). No prior Bessel ratio monotonicity assumed.

At any point where C=c0, rewrite (6) as
 C'=[(1+c0)c0/s] F(s),
 F(s)=s/A−s A/c0−2(d−1)/(1+c0)
     =(d−1)+z−(1/c0−1)m−2(d−1)/(1+c0).            (8)
F strictly decreasing, from d/[2d−1]>0 as s↓0 to−∞ as s→∞, so unique zero s0. Formula depends only on regular A, not choice of B/outer b. Every crossing C=c0 at s<s0 has positive derivative; at s>s0 negative derivative. At s=s0 if C=c0 then C'=0 and C''<0, since smooth ODE (6) expressed B=C/A, derivative at C'=0 equals derivative in s with C fixed c0, which by (8) is positive factor times F'<0. Thus possible contact at s0 is strict local maximum touching from below.

With C starting strictly below c0 and terminating strictly above c0 (finite b endpoint or infinity), these sign facts force exactly one simple upward crossing before s0. To detail: any crossing from below to above must have positive derivative (zero-derivative contact is strict local max not crossing; negative derivative would cross opposite). Such a crossing exists by continuity and no flat zero interval (on any zero interval (8) would force F≡0). Two upward crossings would require downward intervening, which cannot precede s0, and no downward crossing after s0 can occur either because would leave C below with no later upward crossing, contradicting endpoint. Finally tangent contact at s0 from below cannot coexist with correct endpoint because no upward after s0 and no downward before s0. This proves unique simple crossing for B_b and B∞.

## 5. Limits and monotonicity of location threshold

For fixed s, Iν(s),Kν(s)>0; Kν(b)/Iν(b) strictly decreases with b by Wronskian derivative. B_b(s) strictly increasing as function of κ_b for 0≤κ_b<Kν(s)/Iν(s): derivative of quotient equals (Iν+1 Kν+Kν+1 Iν)/(Kν−κ_b Iν)²>0. Thus if b2>b1 then on (0,b1) C_{b2}<C_{b1}; evaluated at s_{b1}, C_{b2}<c0, implying s_{b2}>s_{b1} by unique crossing. As b→∞ κ_b→0, C_b(s)→C∞(s) locally uniformly on compact s>0. C_b(s)>C∞(s), so s_b<s∞ and monotone increasing. Evaluate at any s<s∞, C∞<c0, eventually C_b<c0, then s_b>s. Hence s_b→s∞.

For b↓0, consider fixed physical fraction y=r/R∈(0,1) as q↓0 at fixed R. Smooth regular u solution power series (or elliptic expansion) gives u→1, u'/q→r/d uniformly on compact radii. Green g_q(0,r)→g_0(0,r) and derivative converge there; e.g. explicit Bessel small-argument expansions, or resolvent convergence + elliptic regularity away from pole with normalization from delta flux. In d≥3
 g_0(0,r)=(r^{2−d}−R^{2−d})/[(d−2)ω_d],
 and d2 g_0(0,r)=log(R/r)/ω_2.
Consequently C_b(by)=−u'(r)g_q'(r)/[q u(r) g_q(r)] tends, respectively,
 (d−2)r^{2−d}/[d(r^{2−d}−R^{2−d})], or 1/[2log(R/r)].
These limiting functions strictly increase from below c0 at y↓0 to∞ at y↑1, with unique thresholds claimed. Evaluate at fixed bracketing fractions y1<y*<y2 to show s_b/b converges. This links exactly to earlier MFPT leading sign while all q>0 remains distinct. No uniformity needed at endpoints.

## 6. Scope

The result is an exact single spherical Neumann-hole infinitesimal perturbation at fixed mortality q>0, with all-dimensional leading sign and unique threshold; for any prescribed mortality both signs realized by finite sufficiently small holes. It does not claim a finite-size exact threshold, same sphere beneficial for all q, tail stochastic dominance, an optimal material geometry, or empirical efficiency. Underlying model is exactly source. Generic Green polarization and Bessel identities are prior; unique radial phase classification and specific source conjecture consequences await independent screening.
