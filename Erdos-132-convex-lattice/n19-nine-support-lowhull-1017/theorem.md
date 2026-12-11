# N19 nine-distance support boundary and low hull reductions

Let X be a nineteen-point planar counterexample to Erdős–Pach132 with exactly nine distances. Write D for the diameter and d for the second-largest distance. Hopf–Pannwitz makes D rare, so every non-D distance, including d, has multiplicity at least20. Let H be the strict hull vertices, I=X\H the nonextreme sites, A⊆H the diameter-active sites, and S⊆I the sites with a distance-d neighbor.

## Farthest points and the support boundary

A farthest point p from q in a finite set of positive diameter is a strict hull vertex: the whole set lies in the closed disk centered at q through p, and strict convexity of the disk prevents p being a convex combination of other distinct sites.

If p∈I and |p-q|=d, then q∈A. Otherwise all distances from q are at most d, making p a farthest point and contradicting p∈I. In particular no pair of sites in I has length d. No pair has length D either, because diameter endpoints are strict hull vertices. Thus I determines at most seven distances.

Each p∈S lies at distance d from some a∈A, while every point in I lies in the closed radius-d disk about a (nonextreme sites are never diameter endpoints). The strict convexity argument again shows that p is a strict vertex of conv(I). Hence every subset of S is in strictly convex position. Equivalently, all supported sites lie on the boundary of the intersection of the radius-d disks about A; the disk proof also covers degenerate intersections.

## Strong bound: |S|<=13

If |S|>=14, choose fourteen supported sites. They are all strict vertices of their own convex hull and determine at most seven distances. Altman–Fishburn's equality classification forces the regular14-gon or a regular15-gon with one vertex removed. We use the precise formulation in Theorem9 of Amit–Claude, *The largest planar seven-distance sets*, v3,6 December2026, page7, https://hexagonmath.org/pdf/2610.00534v3 .

Neither core can belong to a nineteen-point set with at most nine distances. The following exact saturation checks prove stronger bounds: a regular14-gon permits only its center, giving at most15 sites; a regular15-gon minus one vertex permits only that missing vertex and the center, giving at most16 sites. A redundant full regular15-gon check also gives at most16 sites.

Normalize circumradius1. Each core has seven old lengths, so at most two new lengths are allowed. Among seven fixed circle anchors, an added point either has at least three old distances or has three equal new distances. In the latter case it is the circle center. In the former, assign the three old squared values in all7^3 ways, subtract the circle equations, and solve the nonsingular two-variable linear system. All35 triples of the chosen seven anchors are noncollinear. This gives12005 assignments plus the center.

The scripts use circular coordinates(P,Q), squared distance(P-a)(Q-b), and exact finite-field necessary checks. For R14, p=113 and primitive14th root4 give105 candidate residues and15 survivors, all original vertices plus center. For R15-minus-one, p=151 and primitive15th root2 give83 candidates and16 survivors, precisely original vertices, missing vertex, and center. The full R15 replay has the same83 candidates and16 survivors.

The seven old squared residues are pairwise distinct and nonzero. Radius1 is not old in either polygon, since neither14 nor15 is divisible by6. Anchor determinants are checked nonzero. Every genuine old-triple candidate belongs to the cyclotomic field and reduces to an enumerated residue. A surviving residue equal to an original or missing polygon vertex lifts to that same actual vertex: all its anchor distances are old or zero, so residue injectivity determines the assigned true values, then nonsingular trilateration determines the point. The center cannot arise from an old assignment because radius1 has a non-old residue; its circumcenter construction gives the unique actual center. Thus distinct actual points cannot hide as repeated surviving residues.

This proves |S|<=13. In particular, if h=|H|, at least max(0,6-h) of the19-h nonextreme sites are unsupported at distance d.

## Three hull vertices are impossible

Suppose h=3. For any two diameter-active hull vertices a,b, their radius-d circles have at most one common point in the triangle: their centers lie on the hull side ab, and the two possible intersections lie on opposite sides of its line. Tangency gives at most one as well.

Write r_p for the number of d-neighbors of p∈I. For a supported point, r_p-1<=binom(r_p,2). Summing and counting common neighbors by active pairs gives
 sum_{p∈I}r_p <= |S|+binom(|A|,2).
There are no d-edges within I, and at most3-m_D hull d-edges. If m_D=1, then |A|=2 and m_d<=13+1+2=16. If m_D=2, then |A|=3 and m_d<=13+3+1=17. If m_D=3, then |A|=3 and m_d<=13+3=16. Each contradicts m_d>=20. Therefore h>=4.

Collinear hulls are already impossible: nineteen distinct collinear points have at least18 distinct positive distances by taking differences from an endpoint. Thus this indeed excludes every h<=3 case.

## Four hull vertices with a single diameter pair are impossible

Let the sole diameter pair be AB and the other hull sites be C,E. Only A,B can support a nonextreme d-edge. Let u be the number of common nonextreme d-neighbors of A,B, and c the number of C,E that are common d-neighbors. Two radius-d circles have at most two intersections, so u+c<=2. Consequently d-incidences to I total at most |S|+u.

For v∈{C,E}, let k_v∈{0,1,2} count its d-edges to A,B. The hull d-edge count e_H is at most k_C+k_E+1, the last possible edge being CE. Also c=1_{k_C=2}+1_{k_E=2}. Hence e_H-c<=3, since each k_v-1_{k_v=2} is at most1.

Therefore m_d<=|S|+u+e_H<=13+2+3=18, again below20. If AB is a hull side, one circle intersection is available in the polygon and the bound improves further, but that is not needed.

## Scope and replay

Proved: at most13 d-supported nonextremes; h>=4; if h=4 then at least two diameter pairs. The general h4 and h5 cases remain open.

Run `python r14.py`, `python r15minus.py`, and optionally `python r15.py`. The checkers use Python's standard-library integer arithmetic only; all12005 assignments per core are exhausted. This packet never assumes the n18 unique-diameter conclusion and is separate from the n19 eight-distance lane.
