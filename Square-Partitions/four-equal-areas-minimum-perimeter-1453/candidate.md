# The symmetric four-cell square partition: an exact upper bound

The unit square is centered at the origin. Count every internal boundary once, so the sum of the perimeters of the four cells is 4 plus twice the internal boundary length. This is an exact equal-area realization of the known numerical candidate, not a global optimality claim. Cox and Flikkema computed candidates in their [2010 paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v17i1r45).

Put θ=π/12, R=H/sin θ, and set

    H = 1 / (2 sqrt(1 + tan(θ/2) + (θ−sin θ)/sin² θ)),
    a = 1/2 − H,
    U = (−a,a), V = (a,−a).

Join U to V by a segment; from U to the top wall draw a circular arc of radius R, with tangent angle increasing from π/2−θ at U to π/2 at the wall. Its vertical increment is R sin θ=H and its horizontal increment is R(1−cos θ)=H tan(θ/2). The left arc is obtained by reflection across y=−x, and the two arcs meeting V by half-turn. These arcs meet the walls orthogonally and the two triple angles are all 2π/3.

In coordinates u=x+1/2, v=1/2−y based at the northwest corner, the top trace is (W,0) with W=H(1+tan(θ/2)), U is (H,H), and the left trace is (0,W). The four points defining the chordal northwest cell cut out area WH. Each arc lies outside its respective chordal cut and adds circular segment area R²(θ−sin θ)/2. Thus the northwest area is exactly

    WH+R²(θ−sin θ) = 1/4.

Here H<1/2 and W<1, and the two arcs lie in u+v<1: along the top arc from the wall to U, d(u+v)/dv≥1−tan θ>0, and the maximum is 2H<1. The left arc follows by symmetry. They meet each other only at U, since the top arc has v≤H≤u and the left arc has u≤H≤v; no other intersections occur with their half-turn images or the open segment UV. The southeast cell likewise has area 1/4, and reflection across y=−x exchanges the remaining two cells. All four therefore have area 1/4.

The internal length is `4Rθ+2 sqrt(2) a = 1.9755928847815005…`, and the summed perimeter is `7.951185769563001…`. A separate elementary strict improvement over eight requires no trigonometric bounds: use straight spokes from the northwest-based junction (H,H) to (W,0),(0,W), where H=23/50 and W=25/46 so WH=1/4. Half-turn and join the junctions as above. The resulting length is

    4 sqrt((23/50)²+(25/46−23/50)²) + 4 sqrt(2)/50 < 2.

For instance, the first square root is below 47/100 and sqrt(2)<3/2, giving a strict bound of 2. This also demonstrates why a right-angled cross cannot be optimal, even in the piecewise-linear class.
