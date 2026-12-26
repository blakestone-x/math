# Equal interface temperature is not a universal optimum: exact thermal rectifier optimization and sharp additive-one guarantee

**Verification update (26 December 2026):** two independent internal mathematical audits passed. Original audited source SHA256 `d442187bc041aaba83fc8eaf1a50fd8b41f2859f0804b86ef3d3f216a4f6e2d3`; editorial status/credit only, proof unchanged. External validation and comprehensive priority provisional.

**Additional prior credit:** Chenyang Lyu (2026), *Geometry-independent limits of passive thermal rectification: optimal bilayers and gains from material diversity*, DOI10.21203/rs.3.rs-11058050/v1, already proves single-crossing sufficient global optimality and monotone-ratio condition, with exact matched length/temperature. The negative explicit matched local minimum and sharp additive-one/factor-two fallback are the candidate advances; do not claim prior optimality conditions as new.
26 Dec 2026. Two independent cold mathematical reviews passed. Direct primary sources: Mei-Jiau Huang and Hao-Yu Liao, An investigation into the thermal rectification in one-dimensional asymmetric systems, Applied Thermal Engineering 245 (2024) 122856, DOI10.1016/j.applthermaleng.2024.122856, publisher https://www.sciencedirect.com/science/article/pii/S1359431124005246 and author institution https://scholars.lib.ntu.edu.tw/entities/publication/4631827e-4746-4c5b-b604-fb4b77001488. The accessible publisher abstract and conclusion explicitly state equal forward/reverse interface temperatures maximize rectification regardless of temperature dependence of conductivity. Also Weichao Wang, Jin-Cheng Zheng, Hui-Qiong Wang, Generalized thermal rectifier model with optimal thermal rectification ratio and its application to Ga2O3-based semiconductors, J Phys Condens Matter 37(39) (2025), DOI10.1088/1361-648X/ae05e0 publisher https://iopscience.iop.org/article/10.1088/1361-648X/ae05e0, abstract explicitly claims arbitrary conductivities and equal-interface maximum. Full paywalled derivations not inspected and no claim that their specific materials/calculations fail. We directly disprove the literal unrestricted rule stated in those accessible abstracts/conclusion, using their standard ideal two-segment Fourier model; if unseen text imposes additional monotone-ratio restrictions, that narrower theorem is consistent with ours. Earlier Shih et al Sci Rep5:12677 DOI10.1038/srep12677 https://pmc.ncbi.nlm.nih.gov/articles/PMC4523837/ §Nonlinear Thermal Rectifiers uses the same equality rule with favorable conductivity monotonicity as motivation. Their ultimate cross-material bound max κ/min κ is not challenged; their restricted favorable monotonicity is sufficient. Classical thermal Kirchhoff transform and stationary equality are prior. Conventional exact source/phrase/author and indexed archive searches found these sources but no matching counterexample or sharp approximation envelope. Live math repository DOI token ae05e0 and srep12677 returned zero; 122856 only unrelated numeric witness data. Priority provisional, no accepted erratum or external acceptance.

## Model and theorem

Consider two perfectly insulated homogeneous segments A,B in series, no interface/contact resistance, no internal heat source; fixed cold and hot temperatures T_C<T_H. Use normalized temperature t=(T−T_C)/(T_H−T_C)∈[0,1]. Let a(t),b(t)>0 be continuous conductivities of the segments, with cumulative thermal potentials
 A(t)=∫_0^t a, B(t)=∫_0^t b, A_1=A(1)>0, B_1=B(1)>0.
The normalized temperature Jacobian factor cancels all rectification ratios. Let u=L_B/L_A>0 (or effective length ratio if constant cross-sections differ). For forward heat from hot A to cold B, write p=p(u); for reverse heat from hot B to cold A, write q=q(u). The magnitudes of steady currents (up to common positive factor) and junction equations are exactly
 J_f=(A_1−A(p))/L_A=B(p)/L_B,
 J_r=A(q)/L_A=(B_1−B(q))/L_B,
 u(A_1−A(p))=B(p),    u A(q)=B_1−B(q).                  (1)
Each equation has a unique interior solution by strict monotonicity and endpoints. Absolute ratios R(u)=J_f/J_r>0; stronger-direction ratio max(R,1/R). If fixing total length, the common 1/L_A(u) cancels. This is classical integrated Fourier law and no claim of a new physical law.

**Theorem.**
1. There is exactly one length ratio u_*=B_1/A_1 where p=q=s; s is unique solution A(s)/A_1+B(s)/B_1=1. This equal-interface point is stationary, but need not maximize even the stronger-direction ratio. For all u,
 d log R/du = a(q)/(u a(q)+b(q))−a(p)/(u a(p)+b(p)).
 Equivalently its sign is that of a(q)/b(q)−a(p)/b(p).                      (2)
2. If the conductivity ratio a/b is strictly increasing, R has unique global maximum at u_* and is >1 for all u>0. If strictly decreasing, 1/R has unique global maximum at u_*, R<1 throughout. Non-strict monotonicity gives the corresponding weak max and allows flat intervals. For arbitrary continuous positive conductivity, global interior extrema other than u_* occur only at pairs with equal pointwise conductivity ratio; the precise global rule compares these values and endpoint limits 1, not simply p=q.
3. There exist strictly positive polynomial conductivities where u_* is strict local minimum of R and R(u_*)>1, hence also strict local minimum of stronger-direction ratio. Indeed the explicit cubic below gives R(17/16)>R(1)>1 although u_*=1. Thus equal-temperature junction is not a sufficient maximization condition in the literal arbitrary-law setting.
4. There is a universal sharp fallback guarantee. Writing R_*=R(u_*)>0, for every u>0,
          1/(1+1/R_*) < R(u) < 1+R_*.                 (3)
 In particular the equal-interface rule is always within additive 1 of the best *stronger-direction* ratio: max(R,1/R)<1+max(R_*,1/R_*), so its chosen maximum orientation attains at least half the supremal stronger-direction ratio. Both oriented one-sided bounds in (3) are sharp as sup/inf over conductivities with any fixed prescribed R_*, even with strictly positive C∞ conductivities. No physical fabrication claim.

## Proof of exact derivative and monotone theorem

Implicit differentiation of (1) (continuous a,b suffice) gives
 p'=(A_1−A(p))/(u a(p)+b(p))>0,
 q'=−A(q)/(u a(q)+b(q))<0.
Thus p increases from0 to1 as u ranges0 to∞, q decreases from1 to0. This also follows directly by monotonicity of (1). Adding equations at p=q gives u_* A_1=B_1; substitution gives the stated s equation. It follows p<q on (0,u_*), p>q on (u_*,∞). Since R=(A_1−A(p))/A(q),
 (log R)'=−a(p)p'/(A_1−A(p))−a(q)q'/A(q)
 =−a(p)/(u a(p)+b(p))+a(q)/(u a(q)+b(q)).
The function r↦r/(ur+1) is strictly increasing on positive r, so (2) holds. The alternative expression R=B(p)/(B_1−B(q)) yields limit 1 as u→∞; first expression gives limit1 as u↓0. Monotone ratio then gives positive derivative before u_* and negative after for strictly increasing ratio; vice versa for decreasing. This proves theorem1,2, including general critical criterion and existence of any strict maximum above1 in finite interior. No assertion finitely many critical points for arbitrary smooth conductivities.

## Explicit smooth counterexample

Set b(t)=1 and
 a(t)=1+8[(t−1/2)^3−(t−1/2)/16].
For |z|=|t−1/2|≤1/2, |z(z²−1/16)|≤3/32, so a≥1/4. Odd polynomial perturbation integrates to zero on [0,1], giving A_1=B_1=1. Its antiderivative is
 A(t)=t+8[(t−1/2)^4/4−(t−1/2)^2/32−1/128].
Therefore A(1/2)=1/2−1/16=7/16. The exact equation A(s)+s=1 for u_*=1 has s>1/2 and s<9/16 because its left derivative a+1>1 throughout and value at 1/2 is 15/16. Then R_*=s/(1−s)>1. Meanwhile
 a'(t)=8[3(t−1/2)^2−1/16]<0 for |t−1/2|≤1/8,
 since 3/64<1/16. Hence near u=1 both p,q lie in this strict decreasing interval. For u>1 close, p>q and (2) positive; for u<1 close p<q and (2) negative. Equal-interface point is a strict local **minimum**. Moreover p'≤1, |q'|≤1 since A_1=1 and b=1, hence for 1≤u≤17/16 both p,q∈[3/8,5/8] (in fact p≤s+1/16<5/8, q≥s−1/16>7/16). Thus (2) strictly positive on (1,17/16], rigorously R(17/16)>R(1)>1; no decimal computation needed. Since at u=1 orientation is already stronger forward, this also strictly improves stronger-direction ratio. Since both endpoints of u-range give R→1, there is a global optimum at some u≠1, and indeed at least one local maximum on each side (by strict local min). The counterexample stays within all ideal model assumptions, arbitrary law interpreted literally, and can be on any actual positive temperature interval by affine normalization.

## Sharp approximation guarantee

Let α=A(s)/A_1∈(0,1); B(s)/B_1=1−α. Then R_*=(1−α)/α. If u≤u_*, q≥s and hence R=(A_1−A(p))/A(q)<A_1/A(s)=1/α. If u≥u_*, q≤s and hence R=B(p)/(B_1−B(q))<B_1/(B_1−B(s))=1/α. Strict inequalities use p strictly interior. Thus R<1/α=1+R_* everywhere. Swapping the names of segments (or just reversing forward convention) applies the same theorem to 1/R, whose equal-interface value is 1/R_*; this yields other inequality (3). For stronger-direction ratios sup M≤1+M_*, with M*=max(R_*,1/R_*)≥1. Therefore M_*≥M/2; a guarantee not offered by the incorrect exact maximization rule.

To prove sharpness for every prescribed R_*>0, fix α=1/(1+R_*) and β=1−α. Normalize A_1=B_1=1 and choose q0=1/4,s0=1/2,p0=3/4. For ε>0 sufficiently small set the desired cumulative values
 B(q0)=β−ε, B(s0)=β, B(p0)=1−ε,
 A(s0)=α, A(p0)=α+ε,
 u=(1−ε)/(β−ε),
 A(q0)=(α+ε)(β−ε)/(1−ε).
As ε↓0, A(q0)→αβ<α since α,β∈(0,1). All prescribed nodal cumulative values are then strictly increasing from 0 to1 in each segment. Realize them by strictly positive smooth conductivities: choose constant background c>0 sufficiently small that c times interval length is less than all successive increments for both lists. On each open subinterval bounded by consecutive nodes, add a nonnegative smooth compactly supported bump scaled to integral equal its desired increment minus c times length. This is globally C∞ on [0,1] with positive lower bound c and exact cumulative data. For these conductivities, p=q=s0 at u_*=1; R_* exactly β/α. At the displayed u>1, equations (1) hold at p0,q0 since
 u (1−A(p0))=u(β−ε)=1−ε=B(p0),
 u A(q0)=α+ε=1−B(q0).
Uniqueness of the junction equations proves this is the actual pair, not arbitrary independent temperatures. The ratio is
 R(u)=B(p0)/(1−B(q0))=(1−ε)/(α+ε)→1/α=1+R_*.
Thus (3)'s upper oriented bound is sharp as supremum, not attained by strictly positive conductivities. Reverse names and use reciprocal prescribed R_* to show lower oriented bound sharp too. For stronger directions choose R_*≥1 wlog, sharp positive examples achieve M approaching 1+M_*; at M_*=1 this gives supremal ratio 2, so universal factor-two guarantee cannot improve. No bound here on admissible conductivity contrast, derivative magnitude, realizable material class, or fixed profiles; sharpness is over all smooth positive profiles permitted by the literal model.

## Scope
A counterexample to the literal arbitrary temperature-dependent conductivity optimum statement in accessible 2024/2025 primary abstracts (2024 conclusion also accessible). Exact monotone-ratio corrected condition and derivative rule, plus sharp universal ratio-loss guarantee. Source's equal-interface stationary condition correct, prior; specific monotone materials may genuinely be optimized at equal interfaces. We do not assert false numerical experiments, failure of Shih's ultimate material contrast bound, experimentally feasible designed conductivity curves, nanoscopic Fourier-law validity, thermal contact resistance, multilayer networks or accepted erratum. Comprehensive priority not certain; independent audit requested. 
