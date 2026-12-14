# The four-label H incidence at the strip comparison width (2992)

Put
\[
g=\pi/6+\sqrt3/4,\qquad W=6-4g,\qquad a=W/4,\qquad Q=(0,W)\times(0,1).
\]
Prescribe four labels of area \(a\), count each internal interface once, and do not charge the walls. Let an actual global BV minimizer have exactly two interior triple junctions \(U,V\). Assume they belong to one tree component with a connector \(UV\), each vertex having one other arm to the lower horizontal wall and one to the upper horizontal wall. Assume the pair of tips incident to \(U\) is on the left at both walls and the pair incident to \(V\) is on the right at both walls. Equivalently, in the network consisting of this component alone, the two caps \(C,D\) contain the left and right vertical sides respectively, and its two other chambers \(A,B\) touch the top and bottom respectively and share the connector. These letters initially name geometric chambers, not necessarily distinct labels.

**Theorem.** Under exactly those incidence hypotheses the minimizer has no other component. Up to the indicated labeling of its four chambers, its geometrical interfaces are
\[
 x_L(y)=a+g-\sqrt{1-\min(y,1-y)^2},\qquad
 x_R(y)=W-x_L(y),\quad 0\le y\le1,
\]
joined by a horizontal segment at \(y=1/2\). Its length is exactly three. Disconnected labels are allowed a priori; all possible auxiliary corner fragments in the stated incidence are excluded. No other two-junction wall word, exact strip onset, or unrestricted four-label optimum is asserted.

## 1. Regular geometry and turning constraints

Use the regular finite representative and stationary label pressures of [2673]. Drawing four equal vertical strips gives total length \(L\le3\). Every other interface component is unbranched and meets two distinct sides by [2693]. It is therefore one perpendicular spanning straight segment, or one proper quarter-circle corner crosscut. In fact a nonzero circle perpendicular to two walls has its center on each supporting wall; opposite walls are impossible, and adjacent walls force the inside quarter-circle. A straight perpendicular crosscut necessarily joins opposite walls. No whole circle is eligible by the two-side condition. The four specified arms have combined length at least two, since each pair incident to one triple joins the horizontal walls at distance one. Adding a positive connector and an extra span of length at least one would give \(L>3\). Thus only corner crosscuts can be additional components.

Consider first the H component alone, filling any auxiliary pockets. Its three-arm vertices and four tips form a tree. It cuts the rectangle into four Jordan faces: the two disjoint paths from their own top to bottom tips bound the two end caps \(C,D\) and a middle Jordan region; the central arc is a proper crosscut of that middle region. Along every H interface the label pressure is the pressure of its original neighboring chamber. These pressures attach to \(A,B,C,D\) even if some original labels coincide. In this section pressure and turning are for the filled H geometry (the additional components never meet the H component).

Orient each face boundary to put that face on the left and use signed curvature \(p_i-p_j\) on its directed interface, positive for counterclockwise turning. In \(A,B\) the two triple corners contribute \(\pi/3\) each and the two wall tips \(\pi/2\) each. In \(C,D\) there is one triple, two tips and two rectangle corners. Subtract these corner turns from \(2\pi\), so the summed signed smooth interface turns are \(+\pi/3\) on \(A,B\) and \(-\pi/3\) on \(C,D\); straight wall pieces contribute zero. For a set of faces above a strict pressure threshold, sum the signed-turn identities. Internal turns cancel, and each cut turn is the positive pressure difference times its length. If \(p_C>p_A\), take a threshold leaving \(C\) in and \(A\) out; the sum of defect turns of the faces above the threshold is at most zero (\(B\) can at most cancel \(C\)), whereas their \(CA\) arc has strictly positive turn in this sum. Repeat for the other three pairs to obtain
\[
 p_C,p_D\le\min(p_A,p_B).
\]
A threshold between \(p_A,p_B\), if distinct, gives absolute connector turn strictly below \(\pi/3\): only one of \(A,B\) can contribute a positive defect to the cut, and a second arc across the cut exists via the two-edge route through \(C\), and contributes strictly positively. Thresholds can avoid all four pressures.

Each arm going from an interior vertex to a wall has turn in \((-\pi,\pi)\): its positive normal displacement to that wall is \(\ell\sin\tau/\tau\) with the limit at zero, because its final unit tangent is the outward wall normal. Simplicity of a circular arm gives \(|\tau|<2\pi\), which makes positivity the asserted restriction. At \(U\), measured in the outgoing directions, the arm to the upper wall has nonpositive turn, the arm to the lower wall nonnegative turn, by the pressure signs. Their difference is the cap's turn defect \(-\pi/3\), since the lower arm is traversed in reverse around \(C\); hence each has absolute turn at most \(\pi/3\). For the central arc oriented \(U\) to \(V\) with \(A\) on its left, write its endpoint bearings \(\theta_U,\theta_V\) measured from positive horizontal. At \(U\), the outgoing top and bottom bearings are \(\theta_U+2\pi/3\) and \(\theta_U-2\pi/3\), respectively, by the cyclic order of labels at the triple. The top bearing is in \([\pi/2,5\pi/6]\), so \(\theta_U\) has a lift in \([-\pi/6,\pi/6]\), and the top and bottom turn formulas in that lift are \(-\theta_U-\pi/6\) and \(-\theta_U+\pi/6\). Reflect horizontally at \(V\), replacing the local left bearing by \(-\theta_V\), to get \(\theta_V\in[-\pi/6,\pi/6]\) and the analogous two formulas. These are the actual lifts along the central arc: the just-proved bound on its turn excludes any other lift differing by \(2\pi\) (for identical pressures it is straight). The arms are strictly monotone in the vertical coordinate, and the central arc strictly monotone in the horizontal coordinate. In particular
\[
 0<d=x_V-x_U\le\ell_{UV}\le L_H-2\le1
\]
where \(L_H\) is the H length. Each cap is a genuine left or right wall-side graph in the vertical coordinate.

The additional corner crosscuts, if any, lie inside one of \(C,D\), and the quarter disks they cut off contain no H arc: crossing the outer arc is impossible, and the whole connected H component cannot lie in a corner disk of radius \(<1\) because it joins top and bottom. Disks at the same corner nest, and maximal ones at distinct corners are disjoint in the open rectangle. For the latter assertion only two corners sharing a vertical side can be less than twice the radius bound apart; if their disks overlapped their circle intersections would include a point on the interior side of that wall, strictly between its endpoints, contradicting disjoint arcs. Let \(Q_0\) be the total area of the maximal disks, and \(P_0\) the total auxiliary arc length, including any nested arcs. The maximal outer arcs alone give
\[
 P_0\ge\sqrt{\pi Q_0},\qquad
 Q_0<1/\pi<a
\]
since \(L_H>2\) and \(L\le3\). Each of the four filled H faces has one main actual geometric chamber outside these disks: this is immediate for \(A,B\), and on each cap wall-side graph the disks only remove a wall-anchored interval from each slice, leaving a positive gap to the H curves because the components are disjoint. These are distinct labels, since otherwise an absent label of area \(a\) would be entirely contained in the disks of total area \(Q_0<a\). Write \(|A|,|B|,|C|,|D|\) for the filled areas. If \(z_i\) is the area of label \(i\) in the disks, then \(z_i\ge0,\sum_i z_i=Q_0\) and
\[
 |A|=a-z_A,\quad |B|=a-z_B,\quad
 |C|+|D|=2a+z_A+z_B\le2a+Q_0,\quad
 \big||B|-|A|\big|\le Q_0.                                      \tag{1}
\]

## 2. Exact equalization of the two junction heights

Let \(k=p_A-p_B,\ a_0=\sqrt3/2\). Write \(\delta_\xi=y_\xi-1/2,\ s_\xi=\sin\theta_\xi,\ c_\xi=\cos\theta_\xi,\ t_\xi=\tan\theta_\xi\) at each triple \(\xi=U,V\). For a wall arm with normal rise \(h\), signed curvature is \(\sin\tau/h\). The two arm equations at \(U\) give
\[
 k=\frac{\sin(\theta_U+\pi/6)}{1-y_U}
       -\frac{\sin(\pi/6-\theta_U)}{y_U},
\]
and reflection at \(V\) gives the formula with \(\theta_U\) replaced by \(-\theta_V\). Equivalently, putting \(f_\xi=y_\xi(1-y_\xi)/c_\xi\),
\[
 \delta_U=-a_0t_U+k f_U,\qquad \delta_V=a_0t_V+k f_V,\qquad
 s_V-s_U=kd.                                                     \tag{2}
\]
The last identity is \(d(\sin\theta)/dx=k\) along the central arc. For \(k=0\) the central arc is straight of tangent slope \(t=t_U=t_V\). Comparing \(d t=y_V-y_U\) with \(2a_0t\) from (2) forces \(t=0\), since \(d\le1<2a_0\). Then \(y_U=y_V=1/2\).

Reflection across the horizontal midline exchanges \(A,B\). It suffices to analyze \(k>0\). Both \(s_U,s_V\) cannot be nonnegative: \(t(s)=s/\sqrt{1-s^2}\) is convex for nonnegative \(s\), hence
\[
 0<y_V-y_U\le \frac d2(t_U+t_V).
\]
Since \(c_V\le c_U\) and \(y_V\ge y_U\), we have
\[
 f_U-f_V\le(\delta_V^2-\delta_U^2)/c_U\le(y_V-y_U)/c_U .
\]
Subtract (2) and rearrange to get \(a_0\le d/2+kd/(2c_U)\le1/2+1/(2\sqrt3)<a_0\), using \(kd=s_V-s_U\le1/2\) and \(c_U\ge\sqrt3/2\). Horizontal-coordinate reflection \(x\mapsto W-x\) rules out both nonpositive, since it exchanges the endpoints and negates their bearings while preserving the \(A,B\) pressure difference. Thus \(s_U<0<s_V\). At each endpoint, (2) gives
\[
 \delta_\xi>a_0|s_\xi|/c_\xi.
\]
The descent from that endpoint to the point of horizontal tangent is \((1-c_\xi)/k\le d|s_\xi|/(1+c_\xi)\), since \(|s_\xi|\le kd\). This is strictly less than \(\delta_\xi\) by \(d\le1\) and \(a_0(1+c_\xi)>c_\xi\). Thus the entire connector lies above \(y=1/2\).

Put \(r_U=-s_U,\ r_V=s_V\), so \(r_U+r_V=kd\le k\). Both \(r_\xi<1/2\): equality at one endpoint would make \(\delta_\xi c_\xi\le c_\xi/2=a_0r_\xi\), contradicting (2) and \(k f_\xi>0\). For every \(r\) between the two endpoint values, put \(c=\sqrt{1-r^2}\). The equation
\[
 (y-1/2)c=a_0r+k y(1-y)
\]
defines a unique differentiable \(y(r)\) in \((1/2,1)\); the left side minus right side is strictly increasing there and has opposite signs at the endpoints, because \(r<1/2\). Put \(\delta=y-1/2\) and \(H(r)=k y(r)+c(r)\). Along the central arc \(k y+\cos\theta\) is constant by differentiating in \(x\), so \(H(r_U)=H(r_V)\). Direct differentiation, however, gives
\[
 H'(r)=\frac{k a_0-r-k\delta r/c}{c+2k\delta}
       \ge\frac{k/\sqrt3-r}{c+2k\delta},\qquad
 (c+2k\delta)'=\frac{2ka_0-r}{c+2k\delta}>0 .
\]
The first inequality uses \(\delta<1/2,\ r/c\le1/\sqrt3\); the second uses \(r\le k\). Over a nonempty endpoint interval the inverse-denominator-weighted mean of \(r\) is at most its midpoint, by pairing each \(r\) with its reflection about the midpoint against the decreasing positive weight. That midpoint is \(kd/2\le k/2<k/\sqrt3\), so integration would give a strict \(H\)-increase. Therefore \(r_U=r_V=:r\) and both junctions have a common height \(h=1/2+\delta\). The cap profiles are translated/reflected copies (not necessarily centered in the rectangle), with lower angle \(b>\pi/6\) and upper angle \(b'<\pi/6\); their lengths in height are \(h\) and \(1-h\). The width formulas below extend continuously to a zero angle. The connector sag below the endpoints is exactly \(dr/[2(1+c)]\) by \(2r=kd\).

## 3. A cap area debit bounds the off-midline loss

Still take \(k>0\), and write \(q_0=\tan(\pi/12)=2-\sqrt3\). At height at least \(h\), the middle region has width at most \(d+2(1-h)q_0\): each cap's horizontal setback from its junction to its upper tip is \((1-h)\tan(b'/2)\). The latter formula follows from the chord of a circular or straight arc ending perpendicular to the horizontal wall, with turn \(b'\). Below \(h\), the top chamber is contained between \(x_U,x_V\) and its height extent is at most the connector sag, since the two upper arms are above \(h\). If \(\delta\ge21/50\), this gives
\[
 |A|\le(1-h)\bigl(d+2(1-h)q_0\bigr)
            +d\cdot\frac{dr}{2(1+c)}
       < .08+.003456+.135<.22 .
\]
Here \(d\le1,\ q_0<.27,\ c\ge\sqrt3/2\) and \(r\le1/2\). But \(|A|\ge a-Q_0 >27/50-8/25=.22\) by (1). Hence \(0<\delta<21/50\).

For a cap, let \(f(y)\) be its horizontal width at height \(y\). Its lower curvature magnitude \(\kappa_b=\sin b/h\) satisfies \(\kappa_b\ge1/2\), and its upper curvature magnitude is \(\kappa_t=\kappa_b+k\) by the pressure differences. Use width measured from the cap wall (reflect for the right cap). On \(0\le y\le1-h\) the upper-minus-lower reflected width \(f(1-y)-f(y)\) is
\[
 D(y)=\int_y^h \frac{\kappa_b s}{\sqrt{1-\kappa_b^2s^2}}\,ds
     -\int_y^{1-h}\frac{\kappa_t s}{\sqrt{1-\kappa_t^2s^2}}\,ds .
\]
This follows by parametrizing the circular graphs by the normal rise \(s\) from their respective perpendicular tip walls, increasing away from either wall toward the junction. The integrands are valid on their whole ranges since the turns are at most \(\pi/3\), and the zero-curvature limit is zero. Since the upper curvature is larger, \(D'\ge0\), and its wall value
\[
 D(0)=h\tan(b/2)-(1-h)\tan(b'/2)\ge 2\delta q_0 .
\]
On \(1-h\le y\le1/2\), both \(y\) and \(1-y\) use the lower branch and the width difference is at least
\(\int_y^{1-y}\kappa_b s\,ds\ge (1/2-y)/2\).
Thus the upper area minus the lower area of each cap is at least
\[
 2\delta q_0(1/2-\delta)+\delta^2/4.
\]
The connector is entirely above \(1/2\), and so is the rest of the boundary of \(A\) away from the top wall. The area of the middle region below the midline therefore all belongs to \(B\), and any of its upper area in \(B\) can only increase \(|B|-|A|\). Subtracting equal rectangle half-areas shows that \(\Delta=|B|-|A|\) is at least the sum of the two cap imbalances. Using \(q_0>4/15\), \((1/2-\delta)/\delta>4/21\), and (1),
\[
                    Q_0\ge\Delta\ge\frac{443}{630}\delta^2>0.     \tag{3}
\]

## 4. Length comparison and equality

For \(h\) the common junction height, put
\[
 g(h)=\int_0^h\sqrt{1-y^2}\,dy+\int_0^{1-h}\sqrt{1-y^2}\,dy
\]
so \(g(1/2)=g\). Apply divergence separately below and above height \(h\) in the left filled cap, using the unit vector field \((\sqrt{1-y^2},-y)\) below and \((\sqrt{1-(1-y)^2},1-y)\) above, relative to the same wall coordinates. The total bulk divergence is \(-|C|\), the left wall flux is \(-g(h)\), the top and bottom wall flux is zero, and the flux on the two copies of the horizontal cut is \(-x_U\). Thus the arms have total length at least \(-|C|+g(h)+x_U\), because the unit-field flux on them is at most their length. Reflect this field in the right wall's coordinate system to get \(-|D|+g(h)+W-x_V\) for those arms. Adding the connector length at least \(d\) proves
\[
 L_H\ge W+2g-(|C|+|D|)-2(g-g(h)).
\]
For \(0\le\delta\le21/50\) we have
\[
 g-g(1/2+\delta)=
 \int_0^\delta
 \frac{2s}{\sqrt{1-(1/2-s)^2}+\sqrt{1-(1/2+s)^2}}\,ds .
\]
The denominator decreases with \(s\ge0\), since \(z\mapsto\sqrt{1-z^2}\) is concave. At \(21/50\) it is \(>.99+.39=69/50\). Consequently \(2(g-g(h))\le(100/69)\delta^2\le(21/10)\Delta\) by (3) in the \(k>0\) case. For \(k<0\) reflect across the horizontal midline and replace \(\Delta\) by its absolute value; for \(k=0\) the loss is zero. With (1) and \(W+2g-2a=3\), in all cases
\[
 L_H\ge3-\tfrac{31}{10}Q_0 .
\]
If \(Q_0>0\), the additional length is \(P_0\ge\sqrt{\pi Q_0}\ge\pi Q_0>(31/10)Q_0\); this contradicts \(L\le3\). Thus there are no corner pockets. Formula (3) and reflection now force \(k=0\); the two junctions are at height \(1/2\), the connector is horizontal, and each arm has turn magnitude \(\pi/6\) over height \(1/2\) and hence radius one. The wall graphs in the statement follow by integrating each cap area \(a\), because \(2\int_0^{1/2}\sqrt{1-y^2}\,dy=g\). They have positive wall margins and central separation by the arithmetic below. Four arms have total length \(2\pi/3\) and the connector has length \(W-2(a+g-\sqrt3/2)\), giving exactly three. This concludes the scoped comparison and equality.

The proof is analytic. The standard-library companion verifies its strict rational inequalities and the angle/length constants by Machin's alternating series and rational square bounds. Run **python3 -IB verify.py** and compare stdout with [replay.txt](replay.txt).

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
