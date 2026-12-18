# Global pressure-variance obstruction from the support stress and Dido

Depends on the [companion support-normal stress theorem](theorem.md). Normalize K to unit area and let D denote the unit-area disk. Suppose (K,a), 0<a<1/2, locally maximizes I_K(a)−I_D(a) jointly over K and a. Set L=I_K(a), L_D=I_D(a), P and P_D the wall lengths, and k_D=I_D'(a). Let mu be the companion joint stress probability on the proper one-arc minimizers. Its pressure k has E_mu k=k_D. Define lambda=L/2−a k_D>0. There is an explicit universal positive finite constant C_* such that
```
 a C_* Var_mu(k) ≥ (P_D/2)(L−L_D)+lambda(P−P_D).
```
In particular, at a nonround joint local maximizer tying or beating the disk, every joint stress measure must have nonzero pressure variance large enough to pay the ordinary perimeter deficit. This is independent of analytic walls, and does not solve the global conjecture. If the pressure spectrum lies in [u,v], the left side is further at most a C_*(k_D−u)(v−k_D), by integration of (k−u)(v−k)≥0.

## 1. A sharp cap wall-length lower bound at fixed area and pressure

For any one-arc minimizer with k>0, let u=kL/2∈(0,pi/2), d=2sin(u)/k the chord length and A_f=(u−sin(u)cos(u))/k² the free circular segment area. Proper orthogonality and convexity put the occupied wall portion on the opposite side of the chord from that free circular segment: its tangent along the oriented cap boundary turns pi−2u∈(0,pi), and both wall and free arcs belong to the convex cap, on opposite sides of the chord. Thus the wall segment has area a−A_f>0. To lower-bound the wall length for its given chord d and area, choose the unique circular segment on the wall side with chord d and that area. Its angular half-turn beta lies in (0,pi) and radius R=d/(2sin beta). The function (beta−sin beta cos beta)/(4 sin² beta), giving area divided by d², increases strictly from zero to infinity (its derivative has the sign of 1−beta cot beta). Paste the complementary circular arc, which lies strictly on the other side of the chord, to the original wall arc. Its enclosed area is the full circular area pi R². By ordinary planar isoperimetry the resulting loop has length at least 2pi R. Subtracting the known complementary arc proves the Dido lower bound ell_wall≥2R beta.

Regard this lower bound ell_Dido=2R beta as a function of the free length L while holding k and a fixed. We range over those L with 0<u<pi/2 and 0<A_f<a. For the circular wall segment, differential identities from d=2R sin beta and A_w=a−A_f=R²(beta−sin beta cos beta) give
```
 d(2R beta)=cos beta dd+R^{-1} dA_w.
```
Substitution gives ell_Dido'(L)=cos(beta+u), since d'=cos u, A_w'=−sin²(u)/k and R^{-1}=k sin beta/sin u. The sign is negative if beta>pi/2−u (beta+u<3pi/2), positive if beta<pi/2−u. Let t=tan u. The combined area of orthogonal free and wall circular segments is h(t)/k² with
```
 h(t)=atan(t)−t+t² atan(1/t).
```
It is strictly increasing from 0 to pi/2 as t goes from 0 to infinity, because h'(t)=2t[atan(1/t)−t/(1+t²)]>0. Also a k²<pi/2 by the strict sector bound and kL<pi from 3528. Hence as L increases there is exactly one orthogonal cut-parameter L_orth with h(t)=a k², and beta passes from larger than pi/2−u to smaller there, by monotonicity in the area parameter at each L. This crossing is inside the allowed interval since the orthogonal wall segment has positive area. Then ell_Dido is minimized at that unique L_orth, yielding
```
 k ell_wall ≥ g_a(k)=2t atan(1/t), where h(t)=a k².
```
For k=0 define g_a(0)=0, so the inequality extends exactly. For a disk cut of area a and pressure k_D, equality holds by construction.

## 2. Universal bound and the joint stress

Write g_a(k)=g_1(k sqrt(a)). The function g_1 is C² on [0,sqrt(pi/2)], by its analytic parameterizations. At t=0, h(t)=t²(pi/2+O(t)) with analytic h/t² and leading positive coefficient, so sqrt(h) is locally analytic with nonzero derivative. At infinity use the variable v=1/t: h=pi/2−(4/3)v+O(v³) and 2t atan(1/t)=2−(2/3)v²+O(v⁴), both analytic with removable singularities. Thus C_*=1+max_(0≤x≤sqrt(pi/2)) max(0,−g_1''(x)/2) is positive finite and explicit by this one-variable definition. Taylor's inequality gives
```
 E_mu[k ell_wall] ≥ E_mu[g_a(k)] ≥ g_a(k_D)−a C_* Var_mu(k).
```
The f≡1 test of the joint stress yields 2=lambda P+E_mu[k ell_wall]. For the disk the same f≡1 identity is 2=(L_D/2−a k_D)P_D+g_a(k_D), either by exact circular formulas or by homothetic preservation of its normalized fence length. Subtract the identities and use the Taylor bound to obtain the assertion. The exact dependence is on the stationary mean pressure, not the min or max active pressure in general.

The intended value is a global barrier: any proof that genuinely bounds the variance on this compact stress class can combine it with perimeter or disk deficits. A scalar average estimate alone is insufficient, since g_a is already concave near k=0 by its series. No numerical certificate, novelty, or full conjecture claim.
