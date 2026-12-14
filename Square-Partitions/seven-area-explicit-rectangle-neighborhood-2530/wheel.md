# Uniform wheel calculation with perturbed sides, areas and curvatures

We prove the two wheel estimates in [theorem §2](theorem.md), using the region (1) there. We distinguish three issues: constructing exact branches at **every** parameter, covering every admissible approximate equilibrium by a larger box, and converting that coverage into geometric estimates. Local invertibility alone would not settle the second issue.

The systems, interval rules and row-index data are pinned in [2425 coverage](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/coverage.md), [2425 root](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/theorem.md) and [2453 sensitivity](https://github.com/blakestone-x/math/blob/acef0180b472aa852054f7b2184734e29fb4ac90/Square-Partitions/seven-equal-area-square-quadratic-stability-2453/sensitivity.md). The [checker](verify.py) uses exact rational arithmetic, importing these routines after hash verification. We specify the changes for rectangles and varying volumes.

## 1. Equations

Rotate if needed so both double-tip walls are horizontal; write $W,H$ for width and height in this frame. Both signs of the log width are in (1). Index tips $T_i$ in counterclockwise order, starting with the leftmost bottom tip. The walls are bottom, bottom, right, top, top, left. The six vertices $V_i$ attached to these tips have the same cyclic order, by disjointness of arms in the annulus. The slot $i$ is the face on the wall interval $T_i$ to $T_{i+1}$, the center is slot 6, and the prescribed masses here are in slot order. Orient arms inward and cycle edges $V_i\to V_{i+1}$. Peripheral indices are modulo six.

Write $z=(x,w,K)$, $x=(d,l)$ for lengths, $w=(t,f)$ for actual total signed turns and $K=(k,q)$ for pressure differences. Each list gives the six arms first and then cycle edges. The signs are $k_i=p_{i-1}-p_i$, $q_i=p_6-p_i$. Put
$$
 \alpha_i=g_i\pi/2,\quad g=(0,0,1,2,2,3),\qquad
 \delta_i=\tfrac\pi6(-2,1,1,-2,1,1)_i .
$$
The $i$-frame is rotated by $\alpha_i$, so its first axis follows the counterclockwise wall and its second points inward. The turn identity $f_i+t_i-t_{i+1}=\delta_i$ follows from positive Jordan turning around each peripheral face with its two triple angles, two perpendicular tips and any corner. It is a real equality, not a congruence. Thus no turn is discarded by choosing an inverse-trigonometric branch.

For $j=i+1$ use the model features
$$
\begin{aligned}
 h_i &=d_i\,{\rm sinc}(t_i),\quad {\rm sinc}(u)=\sin(u)/u,\quad
 A(u)=(u-\sin u\cos u)/(2u^2),\\
 (X_i,Y_i)&=l_i\int_0^1 (\cos\theta,\sin\theta)\,ds,\quad
 \theta=\pi/6+s\delta_i+(1-s)t_i+s t_j,\\
 a_i&=d_i^2 A(t_i),\qquad b_i=l_i^2 A(f_i/2)/2,\qquad
 M_i=h_i+Y_i,\qquad N_i=h_j+X_i,\\
 D_i&=\begin{cases}
 (h_i+h_j)X_i/2,&i=0,3,\\
 M_iN_i-X_iY_i/2,&\text{otherwise}.
 \end{cases}
\end{aligned}
$$
Use the entire extensions $\operatorname{sinc}(0)=1$, $A(0)=0$. The system $\mathcal F_{W,H,m}(z)=0$ is written as left minus right in this row order:
$$
\begin{aligned}
 D_i+a_j-a_i-b_i&=m_i &&(0\le i<6),\\
 M_0=h_1,\quad M_3&=h_4,\\
 M_5+X_0+N_1=W,\quad M_1+N_2&=H,\quad
 M_2+X_3+N_4=W,\quad M_4+N_5=H,\\
 w_e&=x_e K_e &&(0\le e<12),\\
 f_i+t_i-t_j&=\delta_i &&(0\le i<6),\\
 k_i-q_i+q_{i-1}&=0 &&(0\le i<6).
\end{aligned} \tag{8}
$$
Thus only **constants** in rows 0–5 and 8–11 of the nominal square system in `unique.jets` change. The chord expression above uses $\delta_i+t_j-t_i$ even off the turn constraint. For a circular equilibrium these features are its actual heights, cycle displacements in the $i$-frame and signed corrections to perpendicular arms and straight chords. Indeed integrate the arm tangent of angle $\pi/2+s t_i$ in that frame, and the outgoing cycle tangent of angle $\pi/6+t_i+s f_i$. The chord baseline area is the trapezoid at a cap or the polygon at a corner with vertices $(-N_i,h_i),(-h_j,M_i)$ relative to that corner. Integrating the inward arm displacement from the perpendicular against its vertical differential gives $a_i$; arc minus chord gives $b_i$. The traversal goes inward on arm $j$, backward on the cycle, outward on arm $i$, fixing the three signs. These are the calculations of 2425 coverage §3, involving no assumption on the masses.

### Interval rules

For a coordinate box with midpoint the pinned rational `unique.Z`, denoted $Z$, the pinned jets give entrywise Jacobian balls $J^0\pm R^J$ of (8). They use the elementary integral bounds and Taylor enclosures in 2425 coverage §4 and root §2. Machin's series verifies $|\widehat\pi-\pi|<10^{-41}$; the first 23 terms of the sine, cosine, sinc and area series and their first derivatives are used with the stated $10^{-36}$ allowances. The remaining variation of each derivative is charged by the stated second-derivative bounds. Rational ball products retain the cross term. For separate sinc or cosine evaluations at $y=c\pm h$ here, `trig` requires $|c|+h<2$, adds $h$ since both functions are 1-Lipschitz, and adds $10^{-36}$ to cover the series tail $\sum_{j\ge46}2^j/j!<10^{-42}$ and rounding to $10^{-39}$.

Invert the center matrix rounded at $10^{-12}$ by rational operations to obtain $C$. Throughout the box, entrywise,
$$
 |I-C D\mathcal F|\le B:=|I-CJ^0|+|C|R^J.
$$
The checker uses the **unrounded** center and all radii in this bound. Each use of `linear_data` below recomputes $C,B$ for the indicated box.

## 2. Exact branches and embedding

On the local box with six block radii
$$
 R=10^{-7}(33,41,16,28,78,52)
$$
(repeated six times per block in order $d,l,t,f,k,q$), $\|B\|_\infty\le .000263327$. To show $z\mapsto z-C\mathcal F(z)$ maps this box strictly into itself, the nominal preconditioned defect at $Z$ is $<10^{-30}$ in each coordinate. Add $BR$ and the following two charges for row $i$ of $C$:

* For mass changes, append zero to $(C_{i0},\ldots,C_{i5})$ and subtract the median from all seven entries. Zero sum of changes permits this subtraction. The charge is at most $\varepsilon$ times the difference between the sum of the largest three original entries and the sum of the smallest three.
* For $u=C_{i8}+C_{i,10}$, $v=C_{i9}+C_{i,11}$ the side charge is at most $\varepsilon(|u-v|+\varepsilon|v|)$, since $H=1/W$ and $H-1=-(W-1)/W$.

The six block maxima of all charges combined, rounded up in units $10^{-9}$, are
$$
 3268,\quad4011,\quad1494,\quad2742,\quad7680,\quad5104.
$$
They are strictly below the radii. The contraction principle gives a unique root in this box for each assignment and side choice. Since $D\mathcal F$ is nonsingular throughout, the root is real analytic near each parameter including endpoints, and the local definitions agree on (1) by uniqueness. The two midline reflections take one assignment to the reflected assignment. They preserve the prescribed box (the symmetries of $Z$ are exact, as checked in 2425, and radii are constant per block), hence take each reconstructed root to the corresponding root.

### Reconstruction, not just a zero

For a corner face $i$ take its corner as origin and the $i$-frame, and put
$$
 V_i=(-N_i,h_i),\qquad V_j=(-h_j,M_i).
$$
Every vertex occurs. The two vertical matching equations make the duplicated side vertices agree; the remaining four equations match both end heights and the chords at the caps. In the $i$-frame relative to $V_i$ take
$$
 T_i=\left(d_i t_i\,{\rm sinc}^2(t_i/2)/2,\ -h_i\right).
$$
This lies on the wall line. Integrate the arm and cycle tangents of §1 with these positions. Equations (8) ensure both endpoints match and the pressure jumps are the signed curvatures. At $V_i$ the incoming and outgoing cycle tangent angles relative to this wall are $-\pi/6+t_i,\pi/6+t_i$ modulo $2\pi$; the arm leaves the vertex at $-\pi/2+t_i$. Thus the three outgoing rays have $120^\circ$ separations and tips are orthogonal. In the central-pressure-zero gauge, $p_i=-q_i$.

The routine `geometry` checks positive lengths $<.35$, turns of magnitude $<.42$, all $|K_e|<2$ and the following coordinate bounds. Each tip or vertex is within $.004$ **in each coordinate** of the corresponding column, all table entries divided by 1000:
$$
\begin{array}{c|rrrrrr}
 &0&1&2&3&4&5\\\hline
 T_x&266&734&1000&734&266&0\\
 T_y&0&0&500&1000&1000&500\\
 V_x&336&664&773&664&336&227\\
 V_y&333&333&500&667&667&500
\end{array}
$$
Thus all six tips are distinct and in the prescribed order on open sides. Each arc in fractional arc length has acceleration bounded by $.35\cdot .42$, so its distance from linear interpolation of its endpoints is at most $.35\cdot .42/8$ by the zero-endpoint second derivative estimate. Including coordinate error gives $<.023$ deviation per coordinate from its template chord. For all 48 nonincident edge pairs the template chord boxes are separated in at least one coordinate by $\ge .167$. Edges incident at a common vertex lie away from that vertex in disjoint outgoing tangent cones of half-angle $.42$ by integration of tangents. Each arc is simple by strict projection in its initial tangent direction. All cycle edges and all tangential coordinates along arms stay away from unintended walls by the template bounds. The normal coordinate along any arm increases strictly from its own wall since $|t_i|<.42$, by a total of at most $.35$. Thus there are no other contacts.

The cycle is positively oriented by its six $\pi/3$ turns and $\sum_i f_i=\sum_i\delta_i=0$. The embedded arms in cyclic order give six peripheral Jordan faces. Their actual signed areas are exactly those in the first six equations of (8); the seventh area is the remainder since $WH=1$. This proves feasibility at every parameter. The two orientations in physical coordinates are obtained by using $(W,H)$ and $(H,W)$ in the normalized frame and rotating the second solution back. Include every permutation of the seven labels.

### First variation and length

Write $\mathscr H(r,m)$ for the analytic length of the branch with horizontal double tips in fixed slot order. For a parameter variation,
$$
 d\mathscr H=\sum_i p_i\,dm_i+
 \left(\sum_e\int_e (\tau_x^2-\tau_y^2)\,d\ell\right)dr, \tag{9}
$$
where $\tau$ is the unit tangent. Subtract the affine velocity $(x,-y)dr$, which has zero area derivative and the indicated length derivative. The remaining velocities agree at junctions and move the tips tangentially to fixed walls. Integration by parts cancels the triple terms and gives no tip term, leaving exactly the curvature jumps times normal speeds, which give the first sum. This argument works also at straight arcs.

On the local box the checker verifies $\sum_e x_e<3.281$ and
$$
 .661<p_i<.662\ \text{on caps},\qquad
 -.547<p_i<-.546\ \text{on corners},\qquad p_6=0.
$$
The nominal root is the 2425 one by local uniqueness and its $10^{-31}$ enclosure. Integrate (9) on the segment from $(0,\mathbf a)$, using the pressure span, $\frac12\sum|m_i-a|\le3\varepsilon$ and $|r|\le\varepsilon$. This gives
$$
 L(A_j)<3.280726464272935999978909166+
 1.21\cdot3\varepsilon+3.281\varepsilon<3.280734.
$$

## 3. Coverage of all perturbed wheels

Assume all hypotheses of [theorem (7)](theorem.md) on $P$, with $\eta\le10^{-4}$. We make no closeness or symmetry assumption about it. Use its actual lengths, integrated turns and pressure jumps. We show why the wider outer contraction check of 2453 remains valid, **without** applying the equal-area square conclusion to a different problem.

### Eight changed support inequalities

The [2425 wall inequality](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/walls.md) applies in physical coordinates with $2\sqrt{|P_i|m_i}$ for each body $P_i$ and actual wall lengths multiplying the wall supports. In this paragraph $P_i$ denotes a polygon, not a chamber. For each of the eight signed polygon witnesses of 2425 coverage §2, put $D=10^6$, let $b$ be its common capacity and $s=\pm1$ the sign on the distinguished length $x_i$. For the nominal integer floor $C_*$ from that witness we have
$$
 bL+sD x_i\ge C_*-80 .
$$
Indeed each body is contained in $[-4D,4D]^2$ by the replay, so $\sqrt{|P_i|}\le8D$ and every axial support has absolute value at most $4D$. Pay only for mass decreases, of total at most $3\varepsilon$, using $\sqrt{m_i}+\sqrt a> .75$ since $a-3\varepsilon>(3/8)^2$. The total charge is at most $16D(3\varepsilon)/.75+16D\varepsilon=80$, including all four wall changes by absolute value, valid even for negative supports. Capacities are unchanged since the lengths are physical Euclidean lengths. The checker verifies the resulting minimum signed margin $1572429/1250$ over the thresholds in 2425 coverage (2), using $bL\le bT$ and both signs at indices $0,2,6,7$. Transport by the vertical reflection and half-turn of the entire class in (1), not by assuming one physical wheel is symmetric. Thus
$$
\begin{aligned}
 (28,28,16,28,28,16,\ 24,8,8,24,8,8)&\le100x,\\
 100x&\le (42,42,32,42,42,32,\ 39,30,30,39,30,30).
\end{aligned} \tag{10}
$$
The nominal square word exclusion called separately by `initial` is not used for the rectangle. Only the specified opposite-double-tip incidence is under consideration here.

### Perturbed exact identities and the outer inequalities

Let $A_0$ be the matrix with columns $\mathbf e_i-\mathbf e_{i-1}$ followed by $\mathbf e_i$ in $\mathbb R^6$. Then
$$
 A_0w=\delta,\quad K=A_0^T q,\quad
 w=\operatorname{diag}(x)K+v,\quad |v_e|\le x_e\eta ,
$$
where $\delta=(\delta_i)$ denotes the turn constants in §1. For the electrical comparison with the same lengths and $v=0$, the matrix $A_0\operatorname{diag}(x)A_0^T$ has diagonal excess at least $.08$. By 2453 sensitivity §1 the deviations in $K,w$ are bounded by $31\eta,14\eta$ respectively. Indeed $\|A_0v\|_\infty\le(2\cdot.42+.39)\eta$ and the inverse has norm at most $1/.08$. The 4096 corner evaluations of (10) enclose the electrical quantities by the positive-denominator multiaffine argument of 2425 coverage §2. The checker expands these intervals by $31\eta_0,14\eta_0$ respectively with $\eta_0=.001$, and checks $|K_e|<3$, $|w_e|<1$ throughout. In particular no long-turn restriction was imposed at the outset.

For an edge of length $x$ and turn $w$, the tangent angle in fractional arc length differs from its constant-turn model by at most $2\eta x s(1-s)$. This follows by subtracting $s$ times the total integrated curvature error from its integral up to fraction $s$. The true and model displacements differ by at most $\eta x^2/3$. The signed corrections to arm and cycle areas differ by at most $\eta d_i^3/3$ and $\eta l_i^3/6$, respectively, by the bilinear integrals of 2453 sensitivity §2. These estimates concern displacements, not the container or the mass targets. Matching and area identities hold exactly for the **actual** features, with right sides as in (8). At $x_e\le .42$ the residuals for each of the first twelve model equations of (8) are therefore at most $\eta/2$ in magnitude, by the product counts in that section. Relative instead to the **nominal** square equations each is at most
$$
 \eta/2+\varepsilon <\eta_0/2 .
$$
The twelve product residuals are at most $.42\eta<\eta_0/2$, while the final twelve linear equations are exact.

Consequently all 477 inequalities of `robust` in 2453 sensitivity §3 hold unchanged for the model variables, including the same 72 widened rows: 48 product envelopes, both signs for the six side matches and both signs for the six areas. The other feature and product inequalities are for exact model values, and all 132 variables have absolute value at most four with unused slots zero. In seven rounds `outer` replays the same support lists. Integer elimination is only a proposer; for $Ry\le b$ and signed coordinate $v$, the bound actually used is
$$
 v\cdot y\le\lambda^Tb+4\|v-R^T\lambda\|_1,\qquad\lambda\ge0
$$
with all residuals paid rationally. The 22 signed bounds reach all 72 by the same whole-class symmetries as in 2425 coverage §5: half-turn shifts by three, vertical reflection sends arm indices to $1-i$, cycle indices to $-i$ and negates exactly arm turns and arm jumps. These transformations preserve (1) with masses reassigned. Thus induction through the rounds covers every actual vector, with no claim about its individual symmetries.

The final bounds include
$$
 d_i<.35,\quad l_i<.34,\quad |t_i|<.42,\qquad
 l_i<.21\quad(i=1,2,4,5).
$$
Enlarge the terminal box by centering it at $Z$, using the greater distance to either endpoint in each coordinate as radius. Its smallest radius is at least $.00178465$, so it contains the entire local box of §2 as well. On this enlarged box the interval check yields $\|B\|_\infty\le .29758971$. Thus two roots at a common right side in that box agree, by integrating the derivative along their segment. This is an **outer uniqueness** estimate, distinct from the inner self-map and existence proof.

## 4. Actual residuals, displacement and quadratic energy

Let $z_*$ be the root of §2 at the same assignment, dimensions and target masses as $P$. Compare now to (8), **not** the nominal equations. By 2453 sensitivity §4 the refined residual bound is
$$
 |\mathcal F_{W,H,m}(z)|\le\eta u,\qquad
 u=(.06\,\mathbf1_6,\ .09\,\mathbf1_6,\ .35\,\mathbf1_{12},\ 0_{12}).
$$
For clarity, the height error is at most $.009\eta$ since the arm angle relative to the normal is bounded by $.421s$ and the cosine derivative by the same quantity. The cap and corner displacement errors are at most $.039\eta,.015\eta$ respectively by the length bounds. The matching sum costs at most $(2\cdot.009+2\cdot.015+.039)\eta$. With $x=.35,y=.34,b=.21$, the cap and corner baseline errors divided by $\eta$ are bounded by $x(.039)+y(.009)$ and $2x(.009)+2(b(.009)+x(.015))+b(.015)$; add $2x^3/3+y^3/6$ to either for the signed corrections. No side or mass allowance is added: the actual identities have exactly the same targets as $z_*$. At $\eta=0$ these are zero-error statements.

Componentwise in the outer box,
$$
 |z-z_*|\le B|z-z_*|+\eta |C|u .
$$
The checker verifies $\||C|u\|_\infty<12(1-\|B\|_\infty)$, so one may start at $v=12\mathbf1$ and iterate $v\gets Bv+|C|u$ twelve times rounded upward to multiples of $10^{-8}$. The inequality $|z-z_*|\le\eta v$ persists. The [result](verify.txt) gives block bounds $.75\eta,.89\eta,1.20\eta$ respectively for the differences of arm lengths, cycle lengths and arm turns.

Compare actual geometries as in 2453 sensitivity §5. The heights differ by at most $(.75+.35(1.20)/2+.009)\eta=.969\eta$, corner displacements by at most $(.89+.21(1.20)+.015)\eta=1.157\eta$. These use the angle formulas of §1 and the just-stated deviations. Each vertex is in a corner pair with the **same** physical corner for the two drawings. Their Euclidean distances are therefore bounded by $\sqrt{.969^2+(.969+1.157)^2}\,\eta<2.34\eta$ for $\eta>0$. Along an edge measured by fractional arc length $s$ from a cycle vertex, let $V$ be the difference between the position in $P$ and in the exact branch $A$. Length and angle differences give
$$
 |V'|\le b_0\eta,\qquad |V|\le(2.34+b_0 s)\eta,\qquad
 b_0=.89+.35(1.20+.35/2)<1.4 .
$$
Here the extra $.35/2$ in the angle bound uses the actual-to-model estimate of §3. In particular $|V|\le4\eta$. If $\eta=0$ the drawings coincide.

For each corresponding arc use the straight homotopy between its two parametrizations. The Jacobian is bounded by $(2.34+b_0 s)\eta$ times the convex interpolation of the two lengths. Interpolate the wall pieces on their own walls, subdividing at fixed corners, so they sweep zero area. Every point outside the swept images has constant winding number for each oriented face boundary, hence unchanged label. Intermediate embeddedness is not needed. Sum swept areas over the twelve edges once each; both total lengths are at most $T$. This gives $d(P,A)\le (2.34+b_0/2)T\eta\le10\eta$.

For the second assertion use convexity of the Euclidean norm on the derivative of each curve:
$$
 L(P)\ge L(A)+\ell'_A[V].
$$
The endpoint velocities $V$ agree at triples and are tangential at the walls. The branch is stationary, so integration by parts gives $\ell'_A[V]=\sum_i p_i^A\,\dot m_i[V]$, with $\dot m_i[V]$ the derivative of signed area along this same straight homotopy at $A$. Indeed on each positively oriented face Green's formula has linear term equal to the integral of outward normal speed, since endpoint terms cancel on the closed walk. Because both endpoint areas equal $m_i$, the **exact** quadratic expansion of that formula gives
$$
 \dot m_i[V]=-\tfrac12\sum_{\partial i}\int_0^1\det(V,V')\,ds
$$
in the face orientation. The wall terms vanish since both displacements and their derivatives are tangential. Summing with $p_i^A$ combines opposite traversals into the branch pressure jumps, of magnitude $<2$, one per edge. Therefore
$$
 |\ell'_A[V]|\le \tfrac12\cdot12\cdot 2\cdot 4\cdot1.4\,\eta^2<70\eta^2
$$
for $\eta>0$, with zero error at zero. This proves (7) without presuming that the branch of comparison is globally minimizing.
