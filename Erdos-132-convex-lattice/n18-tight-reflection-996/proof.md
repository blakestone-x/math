# Tight n18: reflection perpendicular to the unique diameter

Assume the tight nine-distance profile (1,19,19,19,19,19,19,19,19), with unique diameter AB of length D and second length d. Suppose a reflection interchanges A and B. Its axis is the perpendicular bisector of AB.

1. No reflected pair other than AB has length d. Otherwise its two points have signed axis-normal coordinates plus/minus d/2, while A and B have signed coordinates plus/minus D/2. An opposite-side cross pair between these two mirror pairs then has length at least (D+d)/2>d. It cannot equal D because AB is the unique diameter, contradiction.

2. Reflection acts on unordered pairs of length d, whose number 19 is odd, so at least one such pair is fixed. A fixed unordered pair either consists of two axis points or a reflected pair. The second possibility was excluded. Thus the extreme axis sites C,E are separated by d: an axis-fixed pair has length d, and no distance among axis sites can exceed d (AB is off-axis). There is exactly one fixed unordered d pair, namely CE.

3. The remaining 18 d pairs are nine exchanged pair-orbits. Put A=(-D/2,0), B=(D/2,0), C=(0,u), E=(0,v), u<v. Then v-u=d. Since all four cross distances AC,AE,BC,BE are at most d,
   |u|,|v| <= sqrt(d^2-D^2/4).
   Consequently D<=sqrt(3)d. Also u<0<v, because sqrt(d^2-D^2/4)<d and v-u=d. Thus the two fixed segments AB and CE cross orthogonally in their relative interiors.

4. Equality D=sqrt(3)d forces u=-d/2,v=d/2, so AC=AE=BC=BE=d. The four-point anchor is the two-equilateral-triangles rhombus. For D<sqrt(3)d the axis interval may be vertically displaced but remains in the displayed exact window.

5. Let k be the number of fixed set points. The preceding symmetry and collinearity result gives k in {2,4,6,8}. The fixed unordered pairs are exactly the choose(k,2) axis pairs and (18-k)/2 mirror pairs. All nine distance multiplicities are odd, so every distance is represented an odd number of times in this fixed-pair ledger. The number of fixed pairs is 9+k(k-2)/2; beyond one per distance there are respectively 0,4,12,24 additional fixed pairs, grouped into 0,2,6,12 parity-preserving pairs for k=2,4,6,8. For k=2, each distance has exactly one fixed pair; CE is the sole axis pair, all eight other distances are the eight distinct mirror-pair lengths.

These are exact necessary conditions, not an exclusion of all remaining reflection configurations. No n17 theorem is invoked.

## Stronger k=2 bound
If the reflection swaps AB and fixes exactly two sites, then

    1 < D/d < rho = 1.30437923044014...,

where rho is the unique real root of x^3-8x^2+21x-16=0.

Normalize d=1 and write t=D, q=2-t. Every inactive point lies in both unit disks around A=(-t/2,0),B=(t/2,0); hence its absolute horizontal coordinate is at most 1-t/2. Its mirror-pair length is at most q. By the k=2 fixed-pair ledger, every distance other than 1,t is such a mirror length and is therefore at most q.

First t>=4/3 is impossible. An axis site (0,u) has distance sqrt(t^2/4+u^2) from both A and B. For t>4/3 this exceeds q, so both axis sites have distance1 from A and B. They are the two circle intersections, forcing t=sqrt(3). Then every other inactive point P satisfies AP,BP>=t-1>q, so AP=BP=1, impossible since the two circle intersections are already occupied. At t=4/3, an axis site not at coordinate0 must similarly have distance1. If both do, their separation is 2sqrt(5)/3, not1; if one is at0, the other must be at coordinate plus/minus1, outside the lens. Thus t<4/3.

Set R=sqrt(1-t^2/4), r=sqrt(q^2-t^2/4), both real. Each axis coordinate has absolute value either R (if its distance from A is1) or at most r (otherwise). Both cannot have absolute value R, since two distinct such sites separated by1 would force t=sqrt(3). Therefore their separation1 is at most R+r. Both R and r strictly decrease for 1<t<4/3. The equation R+r=1 has a unique solution in this interval; squaring, with nonnegative sides, reduces to t(t^3-8t^2+21t-16)=0. The cubic derivative 3t^2-16t+21 is positive throughout (1,4/3), and its endpoint signs differ. Thus t<=rho.

Equality t=rho is also impossible. It requires the two axis coordinates to be R and -r (up to reversal). The latter site's distance q from A must occur as a mirror-pair length, so some inactive point P has horizontal coordinate q/2, saturating the lens bound. This forces its vertical coordinate to be0. Its squared distance to the axis point (0,R) is q^2/4+R^2=2-t=q. But 0<q<1 implies q<sqrt(q)<1. This distance belongs neither to the permitted lower palette (all at most q) nor to {1,t}, contradiction. Hence t<rho strictly.
