# Two final angular exclusions

We use the assumptions and notation of [theorem.md](theorem.md), specifically rows 0 and 2. In cyclic order the polygon is P Q [X] A (C) U V [Y] B, with PU=UQ=QV=BL=D, where L=A or C. Below X,Y without subscripts mean the first cut endpoints. Thus XY=1. Write J=J(PQ), J′=J(UV), p=D²−1, δ=1−d²≤p. Recall p+2δ≤1 and D<6/5. Adjacent H sides are <1. Unit rays to E lie in the open polygon angles.

## 1. Linked ends

**Lemma.** Suppose PV=BU=QY=VX=1, and J,J′ are selected. The following contacts cannot occur together:

    UX=YJ′=BJ=PC₀=XC₀=d,     QC₀=1, C₀ a single,

and either (a) QJ(BP)=d with J(BP) selected or (b) LP=1 with a U-single W satisfying VW=LW=d.

Use complex coordinates

    U=0, Q=D, P=D exp(iα), V=D−D exp(−iβ).

Locally put a=α/2, b=β/2, x=PQ=2D sin a, y=UV=2D sin b, t_s=asin(s/2)−asin(s/(2D)). Then 0<α,β<π/3, p=2xy cos(a+b) by expanding PV², and 0<t_y<α/2, 0<t_x<β/2 by [2206 (3)](../two-components-hinge-star-both-jumps-2206/theorem.md). Write C₀=Q−exp(−iθ) with |θ|<π/2 since UC₀≤1. The P disk forces sin(θ+a)≥x/2>sin a, so θ>0.

First VY=y. At V the two unit rays VJ′,VX are inside the angle UVY, the former nearer VY and the latter nearer VU by their strictly smaller crossed distances. Their separation ψ lies strictly between 0 and π/3 since X and J′ are distinct and within d. Comparing the two cross ties gives

    δ=4s sin(ψ/2) sin(acos(s/2)−ψ/2)   for each of s=y,VY.

Indeed the angle against the length-s side on its unit contact is acos(s/2); on the d-contact it is smaller by ψ. The product s sin(acos(s/2)−ψ/2)=sin(2 asin(s/2)+ψ/2)−sin(ψ/2) strictly increases on (0,1), as in [2210 §4](../two-diameter-stars-one-occupied-jump-2210/theorem.md). Likewise in (a) BP=x by applying this at P with the unit rays to J and J(BP).

Measure rays at V from VQ, i.e. rotate by β. VU has angle −π/2+b. By hull order VY has positive angle, which is π/2−α−b by the cosine rule and sin(α+b)=(p+y²)/(2Dy). Subtracting acos(y/2) gives the angle of VX as −α+t_y=−φ, with φ>0. The reflection of X across the perpendicular bisector of UV is the unique point on the polygon side of that line segment UV at unit distance from U and d from V. Its angle at U from UQ is φ (the reflecting line makes angle −b with the real axis, and VX has absolute direction −β−φ). In (b) this is W, by the same-side condition at U.

The ray VP has angle λ∈(0,π/2) from VQ by polygon order and the cosine law. In fact λ>φ. Since sin(λ−b)=(p−y²)/(2y) by UP=D, subtraction of sin(α−asin(y/2)) gives

    [√(D²−y²/4)−√(1−y²/4)] sin α − y(1−cos α)>0.

For positivity the bracket exceeds y tan a: rationalize with p=2xy cos(a+b), denominator <2D cos b, and use 2 cos a cos(a+b)>cos b since cos(2a+b)>0. Both angle arguments are in (−π/2,π/2), proving the comparison. Now VP=VX=1 and PC₀=XC₀ force VC₀ along the bisector of VP,VX and with positive VQ component, since in these coordinates it is D−exp(−i(θ−β)). Its angle is (λ−φ)/2>0. Thus θ>β.

In fact BP=x would force θ=β−t_x, impossible. To see this without assuming a selected junction at BP, reflect J across the internal angle bisector of BPQ. The reflected point Z has BZ=PZ=1 and QZ=BJ=d. Relative to PU, the rays PQ and PB have angles π/2−a and −π/2+β+a respectively: use BU=1 and sin(β+a)=(p+x²)/(2Dx). So PZ has angle −π/2+β+a+acos(x/2)=β−t_x from PU. Reflecting Z in the perpendicular bisector of PQ (a line at angle a) gives precisely C₀, by the equal distances and the same-side choice at PQ. This gives the claimed value of θ. It settles (a) and reduces (b) to proving BP=x.

Write l=UL. Since UB=LP=1, PU=BL=D, the vacant trapezoid gives l·BP=p: indeed in coordinates on BP subtracting squares puts U,L at opposite projections ±p/(2BP) about its midpoint and equal positive heights. Use axes at U along UP and toward V. The coordinates of V,L are

    ((y²+p)/(2D), g(y)),    ((l²+p)/(2D), −g(l)),
    g(s)=√(s²−(s²+p)²/(4D²)).

Their signs are opposite by hull order. W has coordinates (cos t_y,−sin t_y). Write H₁=√(D²−y²/4), h=H₁−√(1−y²/4). Then sin t_y=yh/(2D), D−cos t_y=H₁h/D. Subtracting VW²=LW² gives

    (l²−y²) cos b = y(g(l)+g(y)).

In particular l²>y². Isolate g(l), square and use

    g(l)²−g(y)²=(l²−y²)(1−(l²+y²+2p)/(4D²)).

Cancel l²−y² and use g(y)=y cos(α+b) to get

    l²/y²=2−(y²+p)/(2D²)+2 cos b cos(α+b)
         =2+2 cos(α+2b)=4 cos²(a+b).

Thus l=2y cos(a+b)=p/x, whence BP=x as claimed.

## 2. Mixed vacant legs

**Lemma.** Suppose BU=1, LP=d and both vacant junctions Z=J(BP), W=J(LU) are selected. Then k=δ/p<.58. In particular BJ=QZ=d with J selected is impossible.

For the bound only, let x=BP≥y=LU after interchanging B↔U, P↔L if needed and exchanging the two junctions as well. Write B,P=(∓x/2,0), U=(−z,u), L=((1+k)z,v), z=p/(2x), u,v>0, by subtracting squares. Then u²=1−(x/2−z)², v²=d²−(x/2−(1+k)z)². Therefore

    η=(u−v)/((2+k)z)=k(z+x/(2+k))/(u+v),
    y=(2+k)z√(1+η²).

Write t=z/x≤1/(2+k). Since δ≤1/3 and x≤1, we have u>.86, v>.64. Thus η<4/9 and √(1+η²)<1.1, using k≤1. With F(s)=√(1−s²/4), Z=(0,F(x)); project Z−W onto the upward normal (η,1)/√(1+η²) to LU. Both junctions are inward by their support angles. Thus

    d≥ZW≥F(y)+(F(x)−u+ηz)/√(1+η²).

Using 1−d≥δ/2=kxz and u−F(x)=z(x−z)/(u+F(x)), divide by xz to obtain

    k ≤ (2+k)²t(1+η²)/(4(1+F(y)))
       +[(1−t)/(F(x)+u)−k(t+1/(2+k))/(u+v)]/√(1+η²)
      < .162(2+k)²t+.582(1−t)−.45k(t+1/(2+k)).

Here F(x),F(y)>.86, u+v≤2 and (1+(4/9)²)/(4·1.86)<.162. If k≥.58 then at t=0 the last expression is <k and at t=1/(2+k) it is

    .162(2+k)+.582−(.582+.90k)/(2+k)<k.

The latter holds already at k=.58 and the difference decreases. Affinity in t proves the bound.

Return now to the original letter names. With BU=1 and BQ≤d the paired-flank calculation of 2210 §4 after (6) uses only k≤.58, not a second unit leg. Explicitly BJ=QZ=d would give BP=PQ by the same angle comparison as in §1. In the PQ seam frame, put H₁=√(D²−PQ²/4), H₀=√(1−PQ²/4). The height of B above PQ is (1−k)(H₁+H₀)/2 by subtracting BU²−BJ². Since BP=PQ, expanding BU²=1 gives

    (1−k)H₁(H₁+H₀)=p+BQ²/2≤p+(1−kp)/2.

But H₁(H₁+H₀)≥1.5+1.39p by H₀²≥3/4 and H₀/(H₁+H₀)>.39. The lower bound on the left minus the upper bound on the right is decreasing in k and at .58 equals .13−.1262p>0. This proves the exclusion.
