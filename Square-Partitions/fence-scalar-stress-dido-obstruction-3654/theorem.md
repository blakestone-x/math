# The scalar fence stress and both Dido bounds admit strict positive deficit

An obstruction to a proof mechanism, December 18, 2026. This is not a counterexample to the longest-shortest fence conjecture and constructs no convex body with such fence data. It tests the scalar normal-stress identity from batch 3647 even with both fixed-length Dido inequalities, not just its weaker pressure envelope.

Normalize the reference disk to area one. Let a be the smaller split, P_D the disk perimeter, L_D(a) its relative isoperimetric profile, and k_D(a)=L_D'(a). For a in a nonempty interval immediately below 1/2 there exist positive scalars L>L_D(a), P>P_D, two different k_i>0 with mean k_D(a), and lengths 0<ell_i<P, indexed by i=−,+, with all of the following properties:
1. Each k_i L<π and k_i<L/(2a). The free segment area is strictly between 0 and a.
2. At each k_i, the assigned cap wall length ell_i obeys the sharp Dido lower bound for the actual common free length L, and P−ell_i obeys the corresponding complementary Dido bound.
3. With lambda=L/2−a k_D(a)>0, the exact averaged scalar stress holds: 2=lambda P+(k_- ell_-+k_+ ell_+)/2.
Thus no contradiction follows from these scalar facts, even supplemented by the perimeter isoperimetric inequality and the known Dido variance obstruction.

## The two fixed-chord lengths

For chord d>0 and segment area A>0, let W(d,A) be the length of the area-matched circular arc on a specified side of the chord, equivalently the sharp Dido lower bound. It is smooth: the angular parameter β∈(0,π) is characterized by
```
d=2R sin β,  A=R²(β−sin β cos β),  W=2Rβ.
```
The ratio A/d² is strictly increasing in β, as proved in batch 3647. Direct differentiation yields
```
W_d=cos β,  W_A=1/R=2 sin β/d.
```
In particular at a semicircle W_d=0 and W_AA=0 (differentiate the sine in β at fixed d).

For u=kL/2 define
```
d=2 sin(u)/k,  A_f=(u−sin(u)cos(u))/k²,
E(L,k,a)=W(d,a−A_f),
S(L,k,a)=W(d,a−A_f)+W(d,1−a+A_f),
D(L,k,a)=k E(L,k,a).
```
These smooth functions extend locally through k=0 using d=L and A_f=0 there. The signs in S are opposite because the free arc lies on the complementary-chord side when describing the smaller cap as its wall segment plus its free segment. The other region's wall arc encloses that side's segment with area 1−a+A_f. Both area arguments are positive in a neighborhood of the disk's orthogonal cut. The two arcs defining S are on opposite sides of their common chord and glue to a simple area-one region, so S≥P_D. At the disk parameter tuple (L_D,k_D,a) they are precisely the two original disk wall arcs, so S=P_D. Hence S_L=S_k=0 there, with a fixed in those derivatives.

Batch 3647's fixed-(a,k) Dido first variation gives E_L=cos(β+u), vanishing at the disk's orthogonal cut (β+u=π/2), so D_L=0 there. For completeness the shape differentiation uses d_L=cos u, (A_f)_L=sin²u/k and W_A=k sin β/sin u, giving E_L=cosβ cosu−sinβ sinu. Thus this vanishing is exact.

## Second derivatives at half

As a↑1/2, the disk cut tends to a diameter, L_D→2/√π and k_D→0. This follows from the disk's exact orthogonal-circle profile ([Wang–Wang, Proposition 4 and Proposition 6](https://arxiv.org/abs/2104.04954)), or from the elementary orthogonal lens parametrization t=k_D/√π: a=[atan t−t+t²atan(1/t)]/(π t²), L_D=2 atan t/k_D, with t↓0. Put L_*=2/√π. At (L_*,0,1/2), d_k=0 and (A_f)_k=L_*³/12 by the Taylor series. Both W arguments describe semicircles. At this point
```
D_kk=2 E_k=−2(2/L_*)(L_*³/12)=−L_*²/3<0.
```
Also S_kk=0: contributions of d_kk vanish because W_d=0; contributions of d_k vanish; contributions of squared opposite segment-area velocities vanish because W_AA=0; and the two remaining terms in (A_f)_kk cancel because they have equal W_A and opposite signs. Therefore, along the disk tuples approaching half, D_kk→−L_*²/3 and S_kk→0.

## Feasible data with positive excess

Fix a sufficiently near but below 1/2. In the remainder D_kk and S_kk without arguments are evaluated at (L_D(a),k_D(a),a). Write lambda_D=L_D/2−a k_D. It is positive for such a and tends to L_*/2. By the preceding limits one can choose s>0 such that
```
S_kk/2 < s < −D_kk/(2 lambda_D).
```
For ε near zero set P=P_D+s ε², k_±=k_D±ε, and solve the single scalar equation
```
(L/2−a k_D) P + [D(L,k_−,a)+D(L,k_+,a)]/2=2.
```
At ε=0 and L=L_D it is exactly the disk's scalar identity. Its L derivative is P_D/2 because D_L=0. The implicit function theorem supplies a smooth even L(ε), and Taylor expansion gives
```
L(ε)=L_D + {−D_kk/2−lambda_D s over P_D/2} ε² + o(ε²).
```
The coefficient is positive. Meanwhile, because S_L=S_k=0 at the disk, both S(L(ε),k_±,a)=P_D+(S_kk/2)ε²+o(ε²)<P for small nonzero ε. Assign ell_±=E(L(ε),k_±,a) and the remaining wall length P−ell_±. Then both cap Dido constraints hold, the second strictly, and ell_i and P−ell_i are positive. For fixed a below half, take 0<ε<k_D and sufficiently small so the strict pressure-sector constraints, positive free segment area less than a, and lambda>0 hold by continuity from the disk. This proves every claimed scalar condition. The pressure-only envelope and its variance consequence from 3647 follow as well since E is the fixed-length Dido bound.

The obstruction does not satisfy or purport to satisfy the full angular stress identity with geometric cap data. It shows that using only its f≡1 test, even adding both sharp Dido comparisons rather than an approximate variance bound, discards information that a global proof needs. The scope also does not conflict with the exactly-half theorem of [Esposito–Ferone–Kawohl–Nitsch–Trombetti](https://cvgmt.sns.it/media/doc/paper/556/EFKNT.pdf). No priority claim.
