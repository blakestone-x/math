# The asymmetric branch of two-disk stationary annuli

## Abstract

Consider a double bubble made of two curvilinear quadrilateral disks whose common closure is an essential annulus. We classify the stationary configurations that are **not** symmetric across the periodic direction in the cylinder of their homology class. Their shape is given by two angles. One determines the ratio of the chamber areas, strictly monotonically; the other scales both areas by the same factor. For each prescribed pair there is at most one asymmetric shape. Whenever it exists, exactly one symmetric shape also exists on the cylinder, and the asymmetric shape has strictly **less** perimeter than that symmetric shape. Neither minimizes globally. The sharp lower bound for the asymmetric perimeter divided by the axis-length is \(2\pi/\sqrt3\), not attained.

Corneli, Holt, Lee, Leger, Schoenfeld and Steinhurst [C, Lemmas 5.2.12–5.2.13][C] exclude asymmetric chains from global perimeter minimization. Our question instead concerns the geometry and relative costs of stationary configurations. The argument is analytic; it uses no numerical root searches.

## 1. Definitions and classification

On the infinite cylinder of circumference one, let the horizontal coordinate be \(u\) and the vertical coordinate \(s\) modulo one. Take two chambers with closed disk closures, meeting along two disjoint edges and forming a compact annulus of primitive winding, with exterior on the two ends. Each disk has four sides, alternating between exterior edges and separators. Assume the regular stationary conditions: embedded circular or straight edges, three distinct labels at each of the four triple junctions with angles \(120^\circ\), and constant label pressures such that an interface has signed curvature equal to the pressure difference, bending into the lower-pressure side. Write the exterior pressure as zero. Shapes are compared up to cylinder isometry and interchange of tied labels.

Call a shape symmetric if reflection across a vertical closed geodesic preserves it. We classify the other shapes, called asymmetric here; the term refers **only** to this reflection, not the absence of all symmetries. For a flat torus of axis-length \(\ell\) in a fixed primitive class, first lift the annulus to the cylinder of that class and divide lengths by \(\ell\) and areas by \(\ell^2\). This lift is injective since the annulus fundamental group is carried by the class and the lift projects back to the inclusion. Symmetry in this note concerns the lift, not a global isometry of the torus that could act on the lift by a glide.

Put
\[
 \beta=\pi/6,\quad c=\sin(2\beta)=\sqrt3/2,\quad
 Q(v)=v/\sin v,\quad M(v)=\frac{v-\sin v\cos v}{2\sin^2v}
\]
with \(Q(0)=1,\ M(0)=0\). For \(0\le d<\beta\) write
\[
 a=\beta-d,\qquad b=\beta+d,\qquad
 U(v)=2v+\sin(2v).
\]
Define
\[
\begin{aligned}
 B_0(d)&=\frac{\cos^2 b}{4c^2}\left[U(a)+4\cos^2 a\,M(d)\right],\\
 A_0(d)&=\frac{\cos^2 a}{4c^2}\left[U(b)-4\cos^2 b\,M(d)\right],\\
 S_0(d)&=A_0(d)+B_0(d),\qquad S_1(d)=S_0(d)/\cos^2 a,\\
 \rho(d)&=\frac{A_0(d)-B_0(d)}{S_0(d)}.
\end{aligned} \tag{1}
\]

**Theorem.** Given two areas \(A\ge B>0\) and \(S=A+B\), an asymmetric shape exists on the cylinder exactly when
\[
 \rho(d)=(A-B)/S\quad\text{for some }0\le d<\beta,\qquad
 S_0(d)<S<S_1(d).
 \tag{2}
\]
The function \(\rho\) increases strictly from zero to the excluded endpoint \(\rho(\beta)\), defined by continuity. Both \(d\) and the angle \(e\in(0,a)\) solving \(\cos^2 e=S_0(d)/S\) are unique, and they determine a unique asymmetric shape. Its perimeter is
\[
 P_{\rm asym}=\frac{(2\pi/3)\cos d+\sqrt3\,Q(d)}{\cos e}>
 \frac{2\pi}{\sqrt3}.
 \tag{3}
\]
The constant is best possible, approached with \(d\uparrow\beta,\ e=(\beta-d)/2\). Whenever (2) holds there is also exactly one symmetric shape for the prescribed pair on the cylinder, with perimeter strictly greater than (3).

The torus fit test is in §6. The cylinder comparison does not presume that both shapes fit a particular torus.

## 2. Reduction to two angles

Every disk has positive pressure: if a disk had least pressure, its curved edges would have nonpositive signed turning, whereas the four \(120^\circ\) corners leave \(2\pi/3\) of positive smooth turning. Call the higher-pressure disk chamber 1 and let the pressures be \(2k_1\ge2k_2>0\), choosing the numbering arbitrarily in a tie.

The two outer boundary loops each consist of one arc from each disk. On an outer loop oriented with the annulus at the left, each of the two junctions contributes signed turn \(-\pi/3\). The total signed turn vanishes by Gauss–Bonnet between the loop and a distant vertical geodesic. Thus the two half-angles of the exterior arcs sum to \(\pi/3\). Their chords are parallel and codirected: each chord direction is its midpoint tangent direction, so the angular difference is the sum of these half-angles minus \(\pi/3\). They therefore run vertically, since their sum is one vertical period. The right loop is traversed upward, the left downward.

Write the half-angles on the right and left for chamber 1 as \(a-e,\ a+e\), respectively. By exchanging left and right by a half-turn if necessary take \(e\ge0\). Chamber 2 then has angles \(b+e,\ b-e\) on the right and left, where \(a+b=\pi/3\). The two exterior edges of chamber 1 contribute \(4a\) of positive turning, and its separators have nonnegative turning by the pressure order. Hence \(4a\le2\pi/3\), i.e. \(a=\beta-d,\ b=\beta+d,\ 0\le d<\beta\). Positivity of the shorter angle gives \(e<a\).

For clarity, lift chamber 1 to the plane, and orient its boundary counterclockwise. The bottom separator travels left to right. Its initial tangent angle from the positive horizontal is \(e-d\), and its final one is \(e+d\), by the \(120^\circ\) junctions. Indeed the right outer arc starts at direction \(\pi/2-(a-e)\), following a corner turn of \(\pi/3\); the left outer arc ends at direction \(-\pi/2+(a+e)\), preceding such a turn. On the top separator, traveled right to left, the initial and final angles are \(\pi-d-e,\ \pi+d-e\). There is no extra turn: their combined smooth turning is \(2\pi/3-4a=4d<2\pi/3\) and neither turn is negative. Thus both half-angles are \(d\). The chord slopes in left-to-right coordinates are respectively \(\tan e,-\tan e\), and their positive horizontal span is a common \(x\). In particular the two chamber-1 exterior chords are centered at the same height in this lift; take it to be zero.

Write the chamber-1 chord lengths as \(z_R,z_L\) on the right and left; the other chord lengths are \(y_R=1-z_R,\ y_L=1-z_L\). Then
\[
 z_R=\frac{\sin(a-e)}{k_1},\quad z_L=\frac{\sin(a+e)}{k_1},\quad
 y_R=\frac{\sin(b+e)}{k_2},\quad y_L=\frac{\sin(b-e)}{k_2}.
 \tag{4}
\]
At \(e=0\) the matching chords, angles and bows give reflection symmetry; conversely reflection in a vertical geodesic exchanges the loops and preserves each chamber. Indeed the fixed geodesic lies in the annulus since the loops are exchanged and the annulus meets it by connectedness, and the two disjoint separators cannot contain that entire circle. Thus a chamber contains a fixed point. The two chords of that chamber must agree, giving \(e=0\).

Now take \(e>0\). Subtract and add the two equations \(y_i+z_i=1\) from (4). This gives
\[
 \frac{\cos a}{k_1}=\frac{\cos b}{k_2},\qquad
 k_1=\frac{c\cos e}{\cos b},\quad
 k_2=\frac{c\cos e}{\cos a}.
\]
Since \(z_L-z_R=2x\tan e\),
\[
 x=\frac{\cos a\cos b}{c},\qquad
 \frac{z_L+z_R}2=\frac{\sin a\cos b}{c},\qquad
 \frac{y_L+y_R}2=\frac{\sin b\cos a}{c}.
 \tag{5}
\]
These relations also specify the limiting **symmetric** branch at \(e=0\), not every symmetric shape.

Conversely (4)–(5) construct the shape for all \(0\le d<\beta,\ 0<e<a\). Both outer chords in each column are positive and sum to one. The outer arcs are graphs over their respective height intervals outside the columns. The two separators have chord length \(x/\cos e\), and their prescribed half-angle \(d\) realizes the pressure difference since
\[
 k_1-k_2=\frac{\cos e\sin d}{x},
\]
using \(2\sin\beta=1\). The tangent formulas give the correct junctions. All separator tangents taken from left to right are within \((-\beta,\beta)\), so these arcs are graphs between the columns. The upper separator is a positive height graph, concave and above or on its chord, and the lower is its negative. It remains to verify that the upper graph stays below \(1/2\).

If \(e\ge d\), it is nonincreasing, starting at \(z_L/2<1/2\). For \(e<d\), its maximum above \(z_L/2\) is \(x(1-\cos(d-e))/(2\cos e\sin d)\), by the initial tangent and radius. This is less than \(y_L/2\) by (4)–(5), since
\[
 \frac{\cos b(1-\cos(d-e))}{\sin d}
 \le \tan(d/2)<1/2\le\sin(b-e).
\]
Thus the two disks embed with no contact. Uniqueness up to the stated isometries follows from the formulas; the choice of numbering in a pressure tie gives the same construction after translation and a half-turn if needed.

## 3. Area, length and sharp bounds

The areas between an arc and its chord of length \(q\) and half-angle \(v\) are \(q^2M(v)/2\) [C, (7.1)][C]. For chamber 1 we start with the trapezoid of area \(x(z_L+z_R)/2\), add both outer segments, then add both separating segments. Its outer radius is \(r_1=1/(2k_1)\). The outer segments together have area \(r_1^2(2a-\sin(2a)\cos(2e))\), while the trapezoid has area \(2r_1^2\sin(2a)\cos^2 e\) by (5). Their sum is \(r_1^2U(a)\). The two separating segments add \(x^2 M(d)/\cos^2 e\). For chamber 2 replace \(a,r_1\) by \(b,r_2=1/(2k_2)\) and subtract the separating segments. This yields exactly
\[
 B=B_0(d)/\cos^2 e,\qquad A=A_0(d)/\cos^2 e .
\]
Adding all arc lengths gives
\[
 P=4(ar_1+br_2)+2xQ(d)/\cos e .
\]
Use \(a\cos b+b\cos a=\sqrt3\beta\cos d+d\sin d\) and \(\cos a\cos b=3/4-\sin^2d\) to obtain (3).

The identities
\[
 M'(v)=\frac{\sin v-v\cos v}{\sin^3 v},\qquad
 Q'(v)=\sin v\,M'(v)
\]
hold with continuous limits. The derivative \(M'\) is positive and increasing on \([0,2\beta]\), because \(M''(v)\sin^4v=v(1+2\cos^2v)-3\sin v\cos v\) starts at zero with derivative \(4\sin v(\sin v-v\cos v)>0\) for positive \(v\). In particular \(M'(\beta)=4-2\pi\sqrt3/3<.38\). The numerator in (3) decreases strictly to \(2\pi/\sqrt3\) as \(d\uparrow\beta\), since its derivative is \(\sin d\,(-2\pi/3+\sqrt3 M'(d))\). Taking \(e=(\beta-d)/2\) proves sharpness. This already exceeds the parallel-band competitor of cost three in the same class.

For the area ratio, \(U'=4\cos^2 v\) gives
\[
\begin{aligned}
 4c^2 B_0'/\cos^2 b
 &=-2\tan b\,U(a)+4\cos^2 a\,\big[M'(d)-1+2(\tan a-\tan b)M(d)\big]<0,\\
 4c^2 A_0'/\cos^2 a
 &= 2\tan a\,U(b)+4\cos^2 b\,\big[1-M'(d)+2(\tan b-\tan a)M(d)\big]>0 .
\end{aligned}
\]
Both areas are positive and equal at \(d=0\). Thus for \(d>0\) the higher-pressure chamber 1 has strictly smaller area, while equal pressure and equal area are equivalent on this branch. Hence \(A\ge B\), and \(\rho\) is strictly increasing with positive derivative. The allowed range of \(e\) now proves (2).

For later use, \(S_0\) increases strictly and \(S_1\) decreases strictly. Indeed
\[
 S_0'=\frac{b\sin(2a)-a\sin(2b)}{2c^2}>0\quad(d>0),
\]
by strict decrease of \(\sin v/v\) on \((0,\pi)\). In
\[
 4c^2 S_1=U(b)+(\cos b/\cos a)^2 U(a)
\]
the terms from differentiating \(U\) cancel, leaving a strictly negative derivative. Write
\[
 \mu=M(\beta)=\pi/3-\sqrt3/2,\quad \nu=M(2\beta)=2\pi/9-\sqrt3/6,\quad
 g=\pi/6+\sqrt3/4 .
\]
The endpoint values are \(S_0(0)=g,\ S_1(0)=4g/3\) and \(S_0(\beta)=S_1(\beta)=1/\sqrt3+\nu\). In particular all totals in (2) lie in \((g,4g/3)\subset(.95,1.28)\). Decimal inequalities here and below follow from \(3.1415<\pi<3.1416\) and \(1.732<\sqrt3<1.733\).

## 4. Coexistence with a unique symmetric shape

We include the needed range of the symmetric inverse to make the proof independent of any global multiplicity calculation. In the symmetric chart of [C, §7.2][C] take \(z=(1-t)/2,\ y=(1+t)/2,\ 0\le t<1\) and
\[
 \delta=\arctan\frac{t}{\sqrt3+2yz/x},\qquad v_\pm=\beta\pm\delta .
\]
This is (4)'s symmetric geometry with \(e=0,\ a=\beta-\delta,\ b=\beta+\delta\), and \(x\) a free positive parameter: the formula for \(\delta\) is precisely the pressure balance. The two areas and half-perimeter are
\[
\begin{aligned}
 A&=xy+y^2 M(v_+)-x^2 M(\delta),\\
 B&=xz+z^2 M(v_-)+x^2 M(\delta),\\
 D&=xQ(\delta)+yQ(v_+)+zQ(v_-).
\end{aligned} \tag{6}
\]
For \(g\le T=A+B\le4g/3\), \(x<T<1.28\), and every such parameter gives an embedded chain: the two separators' combined sagitta \(x\tan(\delta/2)\) is below \(1.28\tan(\beta/2)<1/2\le y\).

At fixed \(t\), \(T\) increases from \((y^2+z^2)\mu\) to infinity. Indeed \(T_x\ge1\) and \(T_t\ge0\) because \(\delta_x\ge0,\delta_t>0\), and both
\(y^2 M'(v_+)-z^2 M'(v_-)\) and \(y M(v_+)-z M(v_-)\) are nonnegative. Thus for every \(t\) there is a unique positive \(x\) at fixed \(T\) in this range. Also
\[
 B_x=z+2xM(\delta)+(x^2M'(\delta)-z^2 M'(v_-))\delta_x>0,
 \qquad
 B_t=-x/2-zM(v_-)+(x^2M'(\delta)-z^2 M'(v_-))\delta_t<0.
\]
Use \(z^2\delta_x\le tz/(2y)\le z/2,\ x\delta_t\le x/\sqrt3+t^2/3\), and \(.38(1.28/\sqrt3+1/3)<1/2\). Hence \(B\) at fixed \(T\) decreases strictly from \(T/2\) to the excluded limit \(\mu(T-\nu)^2\) as \(t\uparrow1\), since \(x\ge T-\nu>0,\ \delta\to\beta\). The symmetric inverse is nonsingular and unique on this range.

Fix a ratio in (2). At \(S_1\), let \(B_1=B_0/\cos^2 a\). We claim
\[
                        B_1>\mu(S_1-\nu)^2 .
\]
In fact \(B_1-S_1=-U(b)/(4c^2)+\cos^2 b\,M(d)/c^2\), so
\[
 B_1'-S_1'=\frac{\cos^2 b(M'(d)-1)-\sin(2b)M(d)}{c^2}<0 .
\]
Since \(S_1'<0\) and \(0<2\mu(S_1-\nu)<1\), the difference \(B_1-\mu(S_1-\nu)^2\) decreases strictly, with limit zero at \(d=\beta\). This proves the claim. The function \(\mu(S-\nu)^2/S\) is increasing for \(S>\nu\). Therefore \(B/S=B_1/S_1\) clears the symmetric lower endpoint throughout \(S_0\le S\le S_1\), as asserted.

## 5. The asymmetric shape costs strictly less than its symmetric partner

Fix \(\rho=\rho(d)\) and follow the symmetric inverse from \(S_0(d)\) up to \(S_1(d)\) at that fixed ratio. Direct differentiation of (6) gives
\[
 dD=p_A\,dA+p_B\,dB,\qquad
 p_A=\sin(v_+)/y,\quad p_B=\sin(v_-)/z,
\]
by \(Q'=\sin v\,M'\), \(Q-2\sin v\,M=\cos v\) and \(p_B-p_A=\sin\delta/x\). Thus at fixed ratio,
\[
 \frac{d}{dS}\frac{2D}{\sqrt S}=-\frac{W}{S^{3/2}},\qquad
 W=D-2Ap_A-2Bp_B=(\sqrt3/2-x)\cos\delta-\tfrac t2\sin\delta .
\]
Using the tangent formula for \(\delta\), the sign of \(W\) is the sign of
\[
 2x-2\sqrt3\,x^2+\sqrt3(1-t^2)/2 ,
\]
whose only positive root is \(x_*(t)=(1+\sqrt{4-3t^2})/(2\sqrt3)\). Its \(x\)-derivative there is strictly negative.

This zero curve is exactly the limit \(e=0\) of (5): substitute \(t=\sin(2d)/c\) and obtain \(x_*=\cos a\cos b/c,\ \delta=d\). The ratio there increases with positive derivative in \(t\) by (1) and §3. Hence our fixed-ratio path meets the zero curve only at its starting point. To check the direction of crossing let \(\xi=(A-B)/T\) on the symmetric chart. Its Jacobian with \(T\),
\[
 J=T_x\xi_t-T_t\xi_x ,
\]
is positive by the strict fixed-\(T\) derivative in §4 and \(T_x>0\). At \(x=x_*(t)\),
\[
 \left.\frac{\partial W}{\partial S}\right|_{\xi}
 =\frac{W_x\xi_t-W_t\xi_x}{J}
 =\frac{W_x}{J}\,\frac{d}{dt}\xi(x_*(t),t)<0 .
\]
Here \(W_x<0\) at the root by the positive-factor sign formula, and \(W_t=-W_x x_*'(t)\). The same identities hold at \(t=0\) by smooth extension. Consequently \(W<0\) for \(S_0<S\le S_1\), and \(2D/\sqrt S\) increases strictly.

By (1) and (3) the asymmetric perimeter divided by \(\sqrt S\) is constant along this ray, equal to the symmetric value at the common limiting shape \(S=S_0\). The desired strict comparison follows throughout the asymmetric branch.

## 6. Fitting a fixed torus

After normalization take lattice generators \((0,1),(H,\phi)\) with \(H>0\). The preceding cylinder calculation bounds the asymmetric count by one on this torus too: reversal of the sign of \(e\) was effected by a half-turn, always an isometry of this lattice, and translations descend. At height \(s\), the annulus occupies exactly the interval \([-q_L(s),x+q_R(s)]\), because the separators stay between the columns and the exterior boundaries are graphs. In each column, for the chord interval of midpoint \(s_i\), length \(l_i\) and angle \(\theta_i\) from §2, use the circular sagitta function
\[
 q(s)=\sqrt{r_i^2-(s-s_i)^2}-r_i\cos\theta_i,\qquad r_i=l_i/(2\sin\theta_i)
\]
with heights developed on that interval. Use chamber-1 midpoint \(0\) on each side and chamber-2 midpoint \(1/2\) modulo one. The exact test is
\[
 x+\max_s \{q_R(s)+q_L(s-\phi)\}<H .
\]
It is precisely disjointness from the adjacent translate, which by the ordering of slices implies disjointness from all further translates. Contact is not allowed for an embedded closed annulus. The maximum is a finite comparison: on an overlap interval of two translated pieces with centers \(s_i,s_j'\), the concave sum is maximal at \((r_j s_i+r_i s_j')/(r_i+r_j)\) clamped to that interval. The same test applies to the symmetric partner with the corresponding symmetric data. Taking a sufficiently long rectangular torus embeds both.

## Reference and scope

[C] J. Corneli, P. Holt, G. Lee, N. Leger, E. Schoenfeld and B. Steinhurst, [*The double bubble problem on the flat two-torus*](https://doi.org/10.1090/S0002-9947-04-03551-2), Transactions of the American Mathematical Society **356** (2004), 3769–3821; numbering of [arXiv:math/0308262v1][C]. See especially §5.2 for the exclusion of asymmetric minimizers and §7.2 for the symmetric chart.

The equal-pressure subfamily has a reflection in the horizontal coordinate combined with a half-period shift in \(s\), exchanging the chambers. On a half-sheared torus such a glide can descend to an ambient reflection; this does not change the cylinder-symmetry convention used here.

This is about stationary two-disk annuli, not arbitrary networks with more components, and not a stability or historical-priority claim.

[C]: https://arxiv.org/pdf/math/0308262
