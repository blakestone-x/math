# Seven equal areas in a square: isolating the minimizing wheel

For a measurable partition of $Q=(0,1)^2$ into seven regions of area $1/7$ each, write $L=\frac12\sum_i P(E_i;Q)$ and let $L_7$ be its infimum. The outside wall does not contribute. All decimal bounds below are rational.

**Wheel theorem (computer-assisted).** There is exactly one embedded pressure-balanced hexagonal wheel with the prescribed areas and $L\le3.2808$, up to square symmetries, relabeling and null sets. Its double-tip walls are opposite. It is invariant as an unlabeled network under reflection in each of the two center lines parallel to the walls. Its length satisfies
$$
 3.280726464272935999978909165
 <L<
 3.280726464272935999978909166 .
$$
Its exact twelve lengths are the first twelve entries of the unique root specified below.

**Conditional global corollary.** Given the [all-minimizer topology theorem, 2418](../seven-equal-area-square-minimizer-topology-2418/theorem.md) and its [dependency 2406](../seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md), this wheel is the unique minimizing partition in the stated sense and the displayed interval contains $L_7$. The wheel theorem itself uses neither upstream theorem. It makes no classification of longer equilibria or other graphs.

[Cox and Flikkema, *The minimal perimeter for N confined deformable bubbles of equal area* (2010), Fig. 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) report the numerical seven-cell candidate; see also [Cox's table, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). Their length convention counts the boundary once with each bubble of unit area; the wheel here gives $\sqrt7(4+L)$, consistent with the tabulated 19.263. We credit the candidate geometry, not an optimality proof, to that work. The certificate adapts the [six-area wheel method](https://github.com/blakestone-x/math/blob/e74b5e049f5171f1604efac8c2ab8da55a7c8d26/Square-Partitions/six-equal-area-square-exact-wheel-2387/theorem.md) with different graph, angular system and certificates. No previous square stability or uniqueness result is required.

## 1. Coverage is separate from local analysis

The [wall lemma](walls.md) defines embedded wheels and checks all sixteen wall-word orbits. The [coverage theorem](coverage.md) defines pressure balance and proves **every** such short wheel, after normalization, gives a zero in the same 36-variable box $\mathcal B$. In particular the turn equations are exact real equations from total turning, and bounds excluding long arcs are proved before any local analysis.

Use the notation and numbered equations of [coverage](coverage.md). Define $\mathcal F$ by the six area residuals (6), six width residuals (5), then $w_j-x_jK_j$, $f_i+t_i-t_{i+1}-\delta_i$ and $k_i-q_i+q_{i-1}$, in order. In (3) the chord uses the two arm turns even off the constraint surface, while the area correction uses the cycle turn. This defines a smooth map on all of $\mathbb R^{36}$.

We prove separately that there is at most one zero on $\mathcal B$, that a much smaller cube contains a zero, and that this zero is physically realizable.

## 2. A Jacobian test and an existence test

Let $Z$ be the vector of integers in [unique.py](unique.py) divided by $10^{36}$ and $\rho=10^{-31}$. Its first twelve entries to ten decimal places are repetitions of the two triples
$$
 (0.3433190531,0.3433190531,0.2274319590),\qquad
 (0.3286534068,0.1988198800,0.1988198800),
$$
first the arm triple twice, then the cycle triple twice. The checker uses the exact $Z$ and verifies that the closed maximum-norm cube of radius $\rho$ about $Z$ lies in $\mathcal B$.

For the Jacobian check enlarge $\mathcal B$ to a box centered at $Z$ with each radius the greater distance to the two corresponding endpoints. Use the value bounds (7) in the coverage proof at this center. The variation of any nonzero unit-feature first derivative from its midpoint evaluation is bounded, in the same five-block order, by
$$
 \frac{r_i}3,\qquad
 \frac{r_i+r_{i+1}}2,\qquad
 \frac{r_i+r_{i+1}}2,\qquad
 \frac25(|c_i|+r_i)r_i,\qquad
 \frac1{40}(|c_{6+i}|+r_{6+i})r_{6+i}.
$$
Here $c,r$ are the turn centers and radii. These follow from the second-derivative estimates there, and for the chords from (4): the derivative weights $s$ and $1-s$ each integrate to $1/2$. The checker includes all potentially nonzero partial derivatives, even if their center value is zero. Add $10^{-36}$ for the approximation to each center derivative as justified in coverage §4.

Propagate values and derivatives by addition and the product rule. The product of balls with centers $a,b$ and radii $r,s$ is enclosed by a ball of center $ab$ and radius $|a|s+|b|r+rs$. Let $C$ be the rational inverse of the matrix of centers of the Jacobian enclosure, rounded entrywise to multiples of $10^{-12}$ before inversion. Nonzero pivots are checked by rational elimination. For each entry of $I-C D\mathcal F$ take the absolute value after multiplying the interval centers and subtracting from the identity, then add all radii with entrywise absolute weights from $C$. The maximum absolute row sum gives the matrix infinity norm. For the second test use zero input radii to evaluate the residual at $Z$.

The [replay](unique.txt) gives
$$
 \sup_{z\in\mathcal B}\|I-C D\mathcal F(z)\|_\infty<1/4,\qquad
 \|C\mathcal F(Z)\|_\infty<5\cdot10^{-32}.
$$
For $G(z)=z-C\mathcal F(z)$ the first bound implies a Lipschitz constant at most $1/4$ on $\mathcal B$ by integration on line segments. Hence two distinct zeros in $\mathcal B$ are impossible. We do not need $G(\mathcal B)\subseteq\mathcal B$.

On the smaller closed cube the second test gives $\|G(z)-Z\|_\infty\le\rho/4+\rho/2<\rho$. The contraction principle therefore gives a fixed point there. Since $C$ is invertible it is a zero. This proves existence of the algebraic and trigonometric solution, before any assertion that it is an embedding.

## 3. Symmetries of the root

The half-turn acts on all six blocks by index shift three. Vertical reflection acts by $i\mapsto1-i$ on arms and $i\mapsto-i$ on cycle edges, and negates arm turns and arm curvatures only. Both preserve the zero set. For the shift this follows by periodicity of the cap and corner pattern. For reflection, (1) is preserved, the arm heights are permuted and the arm area corrections negate. The cycle area corrections are permuted. At reflected corner indices $\gamma$ is unchanged and $\beta$ becomes $\pi/2-\beta$, so $X,Y$ exchange, as do $m,N$. At reflected caps $X$ stays fixed and $Y$ changes sign. These substitutions preserve all equations (5) and (6).

The checker verifies that $Z$ is fixed by both transformations. They preserve the smaller cube, so its unique root is fixed as well. In particular $t_2=t_5=k_2=k_5=0$. Here symmetry is a consequence of uniqueness; the earlier use of symmetry to cover entire orbits of bounds did not assume invariance of any individual solution.

## 4. Reconstructing the embedding

All twelve lengths are strictly positive throughout the small cube. In the unit square take
$$
 V_0=(1/2-X_0/2,h_0),\quad
 V_1=(1/2+X_0/2,h_0),\quad
 V_2=(1-h_2,1/2),\qquad V_{i+3}=(1,1)-V_i\quad (i=0,1,2).
$$
Indeed reflection gives $m_5=N_1$ and the two symmetries together give $m_1=N_2$, so (5) yields $N_1=(1-X_0)/2$ and $m_1=1/2$. Thus the displayed placements give exactly the chord vectors (3) for edges 0 and 1; the reflected and rotated placements realize the rest. They are the only placements for those data by the corner coordinates of coverage §3.

Put each tip at the foot of $V_i$ plus $d_i(1-\cos t_i)/t_i$ along the positively oriented wall, with zero shift at zero. Integrate the inward wall normal rotated through $s t_i$ along the arm, and use angle (4) in the corresponding local frame along the cycle edge. These constant-speed arcs have the prescribed endpoints, lengths and signed curvatures. In the next wall frame the incoming cycle angle at $V_{i+1}$ is $-\pi/6+t_{i+1}$, because the frame changes by zero for a cap and $\pi/2$ for a corner. The outgoing angle is $\pi/6+t_{i+1}$. Together with the reverse arm this gives exactly three $120^\circ$ sectors. The wall condition is built in. Taking $p_F=0$ and $p_i=-q_i$ realizes all pressure differences by (1).

For the nonintersection check [unique.py](unique.py) certifies
$$
 \begin{aligned}
 .333<h_0<.334,\qquad .227<h_2<.228,\qquad .328<X_0<.330,\\
 .108<X_1<.109,\qquad .166<Y_1<.167,\qquad -.415<t_0<-.414.
 \end{aligned}
$$
Thus $V_{0,x}\in(.335,.336)$, $V_{2,x}\in(.772,.773)$. The bottom left tip has coordinate strictly between $.26$ and $V_{0,x}$ since the shift is negative with magnitude at most $d_0|t_0|/2$. The bottom right tip is its mirror, the opposite pair are half-turn images, and the two remaining tips are wall midpoints. All are distinct and on open sides.

The tangent angles of cycle edges 0 and 1 from the positive horizontal stay respectively in $(-.109,.109)$ and $(.938,1.048)$. The checker verifies endpoints; the angles are affine in arc length. Edge 0 runs strictly right, starting with positive angle and ending at its negative by (1) and symmetry. Its height stays between $h_0$ and $.334+.109 l_0<.37$. Edge 1 runs strictly up and right from $V_1$ to $V_2$. Its interior therefore lies strictly to the right of edge 0 and below the horizontal midline. The reflected lower arcs and their upper images have disjoint interiors by these same coordinate ranges. They form a simple cycle.

Arm 0 runs strictly up and, after its initial vertical tangent, rightward to $V_0$, remaining below $h_0$ until its endpoint. Its reflections meet only the corresponding cycle endpoints. The two remaining arms are horizontal from the side midpoints to the outermost vertices. Thus the only intersections are those prescribed, all non-tip points are interior, and the stated seven faces exist.

The signed areas in (6) now give the actual six exterior areas, each $1/7$. The center is the remaining $1/7$. Summing the first twelve coordinates of $Z$ with error at most $12\rho$ proves the length enclosure in the theorem. Conversely every short pressure-balanced wheel gives that same root by coverage and injectivity, and the signed tangent integration and placement formulas leave no second embedding. This proves the wheel theorem, including exclusion of equality at the cutoff.

## 5. Scope of the global corollary

The only additional inference is this: the constructed partition has $L<3.2808$, so any unrestricted minimizer has length below that cutoff. Given existence and the [2418 conclusion](../seven-equal-area-square-minimizer-topology-2418/theorem.md) that **every** such minimizer is an embedded pressure-balanced hexagonal wheel up to null sets and relabeling, the wheel theorem identifies it. That inference depends on 2418 and in turn [2406](../seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md), including their finite-perimeter and topology reductions. The calculation here alone says nothing about a hypothetical better disconnected or non-wheel competitor.

## 6. Reproduction

From this directory in Bash, using Python 3 with assertions enabled and only the standard library:

~~~
set -e -o pipefail
for f in walls lengths contract unique; do
  python3 -B "$f.py" | diff -u "$f.txt" -
done
~~~

The last command reruns the earlier checks internally. The [wall words](walls.json), [edge polygons](edges.json) and [row indices](supports.json) are plain text. Approximate optimizers suggested points and rows; no optimizer, raw dual data or numerical convergence status is needed for the proof. The [wall lemma](walls.md) and [coverage theorem](coverage.md) explain how every inequality is verified. For the global corollary the separate 2406 and 2418 proofs and replays must also be verified against their manifests.

The dependency pins for that final inference are the SHA-256 digests of the manifests: `ff6c41c60c734fc090d3d0dec4e355c6dcc22fe4041d18c68b4d755f8b567757` for 2406 and `96bb2af0ac92f305532b5fb06c6af34b70c9c8dee64759a017740b8115733eb9` for the corrected 2418. Neither file is read by the wheel checker.
