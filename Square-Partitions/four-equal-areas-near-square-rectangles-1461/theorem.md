# Four equal areas in rectangles close to a square

**Theorem.** The following holds for every real r with |r|≤1/10000. Put W=exp(r), H=exp(−r), so the rectangle [0,W]×[0,H] has unit area. Its least internal length for a partition into four measurable equal-area sets is

    W cos α + H sin α + C(α),
    C(α) = sqrt(π/3 + sin(2α) − √3),

where α is the unique solution near π/4 of

    −W sin α + H cos α + cos(2α)/C(α) = 0.

Here internal length is counted once, i.e. half the sum of relative perimeters. The sum of planar perimeters is 2(W+H) plus twice this minimum. An optimizer has two opposite terminal corner cells, four circular arms, and a straight connector in direction α (or the reflected direction). The theorem determines the minimum value for the explicit near-square range |r|≤1/10000; it does not claim measurable uniqueness or an optimal aspect-ratio range.

This extends the [square minimum proof](../four-equal-areas-minimum-perimeter-1453/theorem.md), including its treatment of disconnected competitors. The argument is analytic.

## Directional corner estimate

Let θₓ=π/3−α and θᵧ=α−π/6, and put X=sin θₓ, Y=sin θᵧ, T=X+Y. For α near π/4 both angles are positive, and T<1/√2. The elementary identities used below are

    cos α=cos θₓ−Y,     sin α=cos θᵧ−X,
    Y cos α−X sin α=−cos(2α)/2.

For a terminal corner cell whose junction has coordinates (x,y) measured from that corner, write A for its area, B for the length of its two arms, and suppose 0.12≤a≤min(A,1−A,1/4). We claim

    B−x cos α−y sin α ≥ C(α)√a.                      (1)

Write M=max(W,H). If x+y<TM, the square relative isoperimetric bound applied after flattening the rectangle gives B≥exp(−|r|)√(πa). The subtracted projection is at most max(cos α,sin α)TM. The strict inequality

    (exp(−|r|)√π−C(α))√0.12 > max(cos α,sin α)TM

holds at r=0, α=π/4 (left side about .4195, right side about .3661). It therefore holds in a neighborhood. This proves the small-sum case.

Otherwise choose λ=T/(x+y)≤1/M and define G(u)=∫₀ᵘ sqrt(1−λ²v²) dv on [0,M]. The same two unit fields and Green identity as in the square proof give

    B ≥ G(x)+G(y)+λ(A−xy).

For fixed x+y, minimize G(x)+G(y)−λxy−x cos α−y sin α. Its second derivative along the constant-sum line is strictly positive: G''(u)>−λ whenever λu≤T<1/√2. This calculation is valid over the full nonnegative interval with that sum, by using the same integral formula up to u=x+y, even if an endpoint exceeds M. The unique minimizer is x=X/λ, y=Y/λ, since the two first partial derivatives there are zero by the displayed identities. This also bounds the expression if this unconstrained minimizer is not in the rectangle. Substitution and A≥a now give

    B−x cos α−y sin α ≥ K(α)/λ + λa ≥ 2√(K(α)a),
    K(α)=π/12−(X cos θₓ+Y cos θᵧ)/2+XY = C(α)²/4.

The last equality follows from θₓ+θᵧ=π/6 and cos(θₓ−θᵧ)=sin(2α). This proves (1).

## Attainment and choice of angle

Let F(r,α)=W cos α+H sin α+C(α). At r=0, α=π/4, F_α=0 and F_αα=−√2−2/C(π/4)<0. The implicit function theorem gives the unique nearby stationary angle α(r), continuous and smooth in r.

Set λ=C(α), x=X/λ, y=Y/λ. Take the first terminal junction at (x,y). The arm to the horizontal wall is the arc

    u(v)=x+[sqrt(1−λ²v²)−cos θᵧ]/λ,  0≤v≤y,

and the other arm is given by exchanging the roles of the coordinates and angles. Their traces and junction are strictly away from the corners and opposite walls at r=0 and remain so for small r. The two arms meet only at their junction, since the horizontal-wall arm has v≤y and u≥x, while the vertical-wall arm has u≤x and v≥y. The opposite terminal cell and arcs are obtained by a half-turn. Their networks remain separated, since the disjoint opposite corner-cell closures at r=0 have positive distance and the formulas depend continuously on r. Connect the two junctions by a segment. Both coordinate increments are positive at r=0 and thus nearby; by the same arm-coordinate inequalities this segment has no other intersection with the four arms. It stays in the rectangle by convexity.

The two terminal areas are 1/4: Green's formula on the first cell gives

    λ²A = XY − X cos θₓ − Y cos θᵧ
           + (X cos θₓ+θₓ+Y cos θᵧ+θᵧ)/2 = K(α),

and K(α)/λ²=1/4. The half-turn exchanges the other two cells, so they too each have area 1/4. The connector displacement is (W−2x,H−2y). Its projection orthogonal to (cos α,sin α) is

    −W sin α+H cos α+cos(2α)/C(α)=0,

and its projection along that direction is positive by continuity. Thus projection in (1) and along the connector is exact; the fields and scalar minimum in (1) also attain equality. The resulting internal length is F(r,α(r)).

## Global lower bound

Start with a finite trivalent network competitor with exact quarter areas and length at most the attained value. Flatten the rectangle by the area-preserving diagonal map to the unit square. Lengths change by factors between exp(−|r|) and exp(|r|). Since F(r,α(r)) tends to the square value, which is strictly below 1.976, the flattened network has length below 1.976 for all sufficiently small |r|.

Perform the satellite-to-core repair in the square proof (or do nothing if already connected). If δᵢ is the removed satellite area for original label i and δ their sum, then δ<.13. The five strict exclusion estimates in the square proof depend only on the bound 1.976 and show that the repaired network must be a double-Y tree with one tip per side and four distinct corner cells. The repair introduced no interface and deleted square length at least √(πδ)/4. In the rectangle it therefore saves length at least exp(−|r|)√(πδ)/4. Each repaired cell has area at least 1/4−δᵢ and at most 1/4+δ. Topology is unchanged by the linear map. If needed reflect the rectangle so the two terminal corners are (0,0) and (W,H).

Apply (1) at the two terminal corners with aᵢ=1/4−δᵢ≥.12 and project the central edge on (cos α,sin α). Each shortened cap term loses at most

    C(α) δᵢ/(1/2+√(1/4−δᵢ)) ≤ .70 δᵢ

near r=0. The other labels cause no loss, and the rectangular repair savings exceed .70δ whenever 0<δ≤.13, since the latter inequality holds with strict margin at r=0. Hence the original length is at least F(r,α(r)). The quantitative checks below hold throughout the stated interval.

For a general measurable finite-perimeter competitor use the [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) after flattening. For length convergence in the original rectangle take the interfacial energy in Braides–Conti–Garroni Corollary 2.4 to be the continuous symmetric weight `|diag(W,H) τ|`, with τ a unit interface tangent, in the initial polyhedral approximation. All subsequent polygonal area corrections and vertex surgeries can be made with the same vanishing upper error, since their added lengths in the rectangle are bounded by exp(|r|) times the added square lengths. Lower semicontinuity of relative perimeter in the rectangle yields convergence, and the finite-network lower bound passes to the limit.

## Explicit range checks

All cutoffs in this paragraph are rational. In |r|≤.0001 we have M<1.000101, exp(2|r|)<1.000201, and min(W,H)>.9998, by comparison of the exponential series with the geometric series. For |α−π/4|≤.001 one has

    F_αα = −W cos α−H sin α−2 sin(2α)/C(α)−cos²(2α)/C(α)³ < −1.

Also |F_α(r,π/4)|<.000202. Hence the stationary solution exists and is unique in that interval by the intermediate value theorem; this is the local choice in the theorem. In the same range `sin(2α)≥1−.000002` implies `.56<C(α)≤C(π/4)<.562`, and `T≤2 sin(π/12)<.518`, `X,Y<.260`. The junction coordinates are each below `.260/.56<.465`; their sum is below `.518/.56=.925`. Since both bend angles are in `(0,.263)`, `tan θₓ,tan θᵧ<.28` and `cos θₓ,cos θᵧ>.965`. Along either first-cell arc the coordinate sum is maximized at the junction, and its wall endpoint lies in `(0,.53)`. The first cap stays in `x+y<.925`; its opposite stays in `x+y>W+H−.925≥1.075`. The junction-to-junction displacement has two positive coordinates. This verifies the placement and connector signs directly.

For the small-sum cap check, the left side of the displayed strict inequality in that check exceeds `(.9998·1.77−.562)·.346>.417` and its right side is at most `.709·.518·1.000101<.368`. The relative area loss coefficient of the repair is at most `.562/(.5+.346)<.70`, whereas the savings per unit δ for δ≤.13 are at least `.9998·1.77/(4·.361)>.70`. Finally, using `W cos α+H sin α≤exp(|r|)√2` and `C(α)≤C(π/4)`, the flattened length is bounded by

    exp(|r|) F(r,α) ≤ exp(2|r|)√2 + exp(|r|) C(π/4)
                   < 1.975593 + .000201·1.415 + .000101·.562 < 1.976.

The square value bound used here follows from the rational checker in the square minimum proof. The elementary sine and cosine cutoffs above follow from `sin z≤z` and the alternating Taylor bounds on [0,.263], or the exact special value for θ=π/12 and the one-Lipschitz bound for sine and cosine. These checks establish the claimed explicit window without relying on an unquantified perturbation bound.
