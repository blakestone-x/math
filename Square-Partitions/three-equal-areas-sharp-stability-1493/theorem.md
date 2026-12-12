# Three equal areas in a square: uniqueness and sharp quadratic stability

Let L(E) be the internal length counted once of a measurable partition of the unit square into three equal areas. Write M=2/3+π/6+√3/4. Let Y range over labelings and square isometries of the radius-one Y in the [minimum theorem](../three-equal-areas-minimum-perimeter-1468/theorem.md), and set d(E)=min_Y Σᵢ|Eᵢ△Yᵢ|. Then for an absolute constant B,

    d(E)² ≤ B(L(E)−M).

In particular equality in the minimum theorem characterizes the stated Y modulo symmetries, relabeling and null sets. The exponent two is sharp; no best constant B is claimed.

## Repair and slack in the three fields

First work with the exact-area finite networks in the minimum theorem. Write ε=L(E)−M and take ε small enough that L(E)<1.624. Sections 2–3 there use this upper bound alone, not L(E)≤M: they give a satellite area δ<1/40, a repaired connected Y meeting three distinct walls, length L′≤L(E)−√(πδ)/3, and total area deficit of the repaired labels at most δ. Take the left, right and bottom wall tips as there, reflecting left and right if necessary so the junction (x,y) has x≤1/2. Use d₀=1/2−x, k=min(2d₀,1/2), α=1+k, β=1−k, γ=2k, and G_μ as in the minimum theorem's (1).

The lower bound (1) there is the sum of the three integrals of the unit calibration fields along the repaired arms. The error between each arm length and its integral is nonnegative. The horizontal-sum excess

    H(x)=G_α(x)+G_β(1−x)−2G₁(1/2)

and the trunk remainder `J(x,y)=G_γ(y)−(1−2kd₀)y` are nonnegative as proved there. The weighted area part is at least 2/3−(3/2)δ. It follows that

    ε ≥ √(πδ)/3 − (3/2)δ ≥ c√δ

for an absolute c>0, hence δ=O(ε²). Each of H, J and the three arm integral errors is at most ε+1.5δ=O(ε). For an arm with unit tangent v and calibration field F, this gives

    ∫|v−F|² ds = 2∫(1−v·F) ds = O(ε),     ∫|v−F| ds=O(√ε),              (1)

since the total length is bounded. These estimates assume no coordinate monotonicity.

## Centering the junction

The horizontal excess H has zeros on the closed interval [0,1/2] only at 0 and 1/2. Indeed write G_μ(z)=z g(μz) with g(u)=∫₀¹√(1−u²t²)dt strictly decreasing for u>0. Both endpoint products are at most 1/2. If 0<x≤1/4 then αx=(3/2)x<1/2 with positive x weight. If 1/4≤x<1/2 both products equal 1/2−2d₀². Thus H>0 at all intermediate x.

The zero at x=0 cannot be approached by a sequence with ε→0. If x→0 then eventually k=1/2 and d₀≥.4; the estimate `G₁(y)≥y−y³/3`, with y<.624, gives J≥c₀y for an absolute c₀>0, hence y→0. Along the left arm the horizontal component of its field is bounded below by a positive constant, since the same path-length argument as in the minimum theorem gives αu≤.861 along the whole arm. Along the bottom arm the vertical component is bounded below by a positive constant: each of the other two arms has length at least its horizontal projection, summing to one, so the bottom arm itself has length <.624 and its ordinate never exceeds .624. Integrating these components with (1) shows that the lengths of the two arms are at most constants times x+√ε and y+√ε respectively. They tend to zero. The wall tips and these two arms must then lie within distance tending to zero of the bottom-left corner; together with the short corner wall interval they enclose area tending to zero. That contradicts the repaired left area tending to 1/3. This argument includes the case where the arm tangents backtrack. Consequently x→1/2 for every near-minimizing sequence.

For sufficiently small ε we may therefore use d₀≤1/4. The two horizontal products are then equal, and `H(x)=g(1/2−2d₀²)−g(1/2)`. On [3/8,1/2] we have −g′(u)≥u/3≥1/8 by differentiating under the integral. Thus H≥d₀²/4 and

    x=1/2+O(√ε),   α,β=1+O(√ε),   γ=O(√ε).                       (2)

## Location of the three arms

On the bottom arm (1) and γ=O(√ε) imply total absolute horizontal variation O(√ε) and vertical displacement equal to its length up to O(√ε) uniformly along the arm. It is O(√ε) from the corresponding vertical segment when parametrized with normalized arclength.

On either side arm use local horizontal coordinate u measured from its own wall, and μ=α or β. The bound on its maximum u is uniform away from one for small ε: its length is at most L′ minus the other side arm's projection, and its horizontal variation is at least `2u_max−x_end`; the endpoint distance x_end=1/2+O(√ε) by (2). In particular μu stays in a compact subset of [0,1). Define

    Φ_μ(u)=arcsin(μu)/μ,      Ψ_μ(u)=√(1−μ²u²)/μ.

Along an exact integral curve of the side field `(√(1−μ²u²),−μu)`, the derivatives of Φ_μ(u) and `v−Ψ_μ(u)` are 1 and 0. Along the actual side arm the differences have integrals O(√ε), by (1) and uniform bounds on the derivatives. Starting at its wall and using the junction at the other end, this gives uniformly along its arclength r:

    Φ_μ(u(r))=r+O(√ε),      v= y + √(1−u²) − √3/2 + O(√ε).

The replacement of μ by 1 and of x_end by 1/2 uses (2). In particular each side length is π/6+O(√ε).

For the repaired lower-left area A use the exact signed identity from the minimum proof, `A=∫_U v du−∫_T v du`. The bottom contribution is O(√ε) by its total absolute horizontal variation. On U insert the uniform formula for v and integrate the main term by its antiderivative, even if u backtracks. The error is bounded by O(√ε) times the bounded total variation. Since x_end=1/2+O(√ε), we obtain

    A = y/2 + π/12 − √3/8 + O(√ε).

Now A=1/3+O(δ) determines `y=2/3−π/6+√3/4+O(√ε)`. The equations above put all three arms, with normalized arclength and matching orientation, uniformly O(√ε) from their counterparts on the stated Y, including the wall tips. At ε=0 the same inequalities hold by equality in the three field integrals, and the interior junction has x>0.

## Area distance and sharpness

Close each actual face boundary and corresponding Y boundary along their wall intervals, using matching piecewise parametrizations. Wall intervals differ by the displacements of their endpoints, so the whole closed boundary curves are uniformly O(√ε) apart. Away from the O(√ε) neighborhood of the reference boundary, interpolation of these parametrizations preserves the winding number and therefore the label. Such a neighborhood has area O(√ε), for instance by covering each fixed reference arc by O(1/√ε) disks of radius O(√ε). The repaired labels therefore differ in summed area by O(√ε). Undoing repair changes that sum by at most 2δ. This proves the claimed estimate in the finite class for small ε; d≤2 extends it to all ε. The [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) gives finite approximants converging in measure with internal lengths converging to L(E). The minimum of finitely many label distances is continuous in measure, so the inequality and uniqueness pass to all measurable finite-perimeter partitions.

Finally replace an isolated subsegment of length b>0 of the straight trunk by the graph `v=η sin(2πu/b)` in longitudinal/transverse coordinates. It preserves both adjoining areas by the zero integral, changes their summed symmetric difference by exactly `4b|η|/π`, and increases length by at most `π²η²/b`. The reference labeling and orientation stays nearest for small η, since the other distinct labeled configurations are a finite family at fixed positive area distance. No exponent smaller than two can therefore hold.
