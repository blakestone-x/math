# A corner calibration for the four equal chambers of a square

**Scope.** Work in the closed unit square and count only the length L of internal interfaces, once each. First suppose the interfaces form a finite embedded network of simple piecewise smooth rectifiable arcs, with degree-three interior junctions, degree-one tips on open sides of the square, and no other contacts with the square boundary. Bends of degree two can be suppressed, and disjoint simple closed curves are allowed. The open faces inside the square have labels from 1 to 4, distinct across each interface. Connectivity means connectivity of these faces, not adjacency at isolated points. In this note each label occupies just one face of area 1/4. No symmetry, no curvature condition and no angle condition are imposed.

Write θ=π/12, t=sin θ, K=cos θ+θ/t−t−√2 and C=2√(tK). Then

    L ≥ L* := √2+C = 1.97559288478… .

Equality is attained only by the [double-Y candidate](candidate.md) up to square isometries and relabeling.

## Why just this tree?

We use the [sharp relative isoperimetric inequality in the square](https://www.numdam.org/item/CRMATH_2021__359_9_1191_0/): the perimeter inside the square of a region of area a is at least min(1,√(πa),√(π(1−a))). Write p=√π/2. We may assume L<2 by the candidate. Every chamber costs at least p in relative perimeter; one entirely off the walls would cost at least 2p by the planar isoperimetric inequality. This gives 2L≥5p>4, impossible. Hence the interface graph contains no cycle: a simple cycle would enclose an off-wall chamber.

A tree with b wall tips cuts the square into b faces, by the planar Euler formula applied after adding the square boundary. For several disjoint trees the numbers b−1 add to 3, since each new tree increases the face count by b−1. Each face of a single tree considered alone is a union of full chambers, up to boundaries, so has area 1/4, 1/2 or 3/4 and relative perimeter at least p. Each tree therefore contributes length at least bp/2. If there were two or more trees, the total would be at least 5p/2>2. The one tree has four tips and two trivalent interior vertices.

With four boundary intervals and four chambers touching the wall, each face has one interval. An interval with no square corner lies on just one side: reflecting its chamber in that side and applying planar isoperimetry gives relative perimeter at least √2 p. Two such intervals already imply 2L≥2(1+√2)p>4. One would require a two-corner interval as well, which costs at least 1: the internal path between its endpoints joins opposite walls. Thus 2L≥(2+√2)p+1>4 in this case too. Each interval therefore contains one corner. Each trivalent vertex carries two tips, and those tips are consecutive on the boundary by planarity. The two corner cells cut off by these pairs of tips are at opposite corners.

## A cap estimate allowing varying area

For one such terminal cell choose the corner as origin and coordinates along the two adjacent sides. The two arms T,B run from the horizontal and vertical walls respectively to the junction (x,y). Put s=(x+y)/2. Let A be the area of the cell, and let a satisfy 0.11 ≤ a ≤ min(A,1−A,1/4). The lower bound we need, also valid for unequal areas in this range, is

    length(T)+length(B) − √2 s ≥ C√a.                            (1)

If s<t, the two arms have combined length at least √(πa) by square isoperimetry. Since (√π−C)√0.11 > √2 t, this is strict in (1).

For s≥t put λ=t/s≤1 and G(z)=∫₀ᶻ √(1−λ²u²) du, defined on [0,1]. Use the unit field (−λv,√(1−λ²v²)) at (u,v) along T, and the swapped field (√(1−λ²u²),−λu) along B. Dot product with the unit tangent is at most 1. Integrating by parts and using
A=∫_T u dv + ∫_B v du − xy by Green's formula gives

    length(T)+length(B) ≥ G(x)+G(y)+λ(A−xy).

Neither arm has been assumed to be a graph. On the interval between x and y we have λz≤2t<1/√2, so G''(z)=−λ²z/√(1−λ²z²)>−λ. Thus G(z)+λz²/2 is strictly convex there. Midpoint convexity implies

    G(x)+G(y)+λ(A−xy) ≥ 2G(s)+λ(a−s²),

with equality only when x=y and A=a. Since 2G(s)=(cos θ+θ/t)s, subtracting √2 s leaves at least Ks+ta/s≥2√(tKa), proving (1).

## Assembly and equality

Let s₁,s₂ refer to the opposite corner cells. Projecting the connecting edge onto their common diagonal bounds its length below by √2(1−s₁−s₂), even if that number is negative. Applying (1) twice with a=1/4 proves L≥√2+C.

Equality forces each s to be H=√(t/(4K)), with x=y=H. This is the H of the candidate since 2(cos θ−t)=√2 gives K/t=1+tan(θ/2)+(θ−t)/t². The connecting arc must be a straight segment along the diagonal. Each wall arm must follow its unit field in the indicated direction almost everywhere. At equality λ=t/H<1, and for T we have du/dv=−λv/√(1−λ²v²). This uniquely gives the circular arc of radius 1/λ between the horizontal wall and (H,H) with the specified endpoint tangent; similarly for B. The construction in the companion note realizes equality.
