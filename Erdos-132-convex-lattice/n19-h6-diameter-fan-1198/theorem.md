# Angular obstructions to second-distance spokes

Let X be a nineteen-point, exactly-nine-distance counterexample to Erdős–Pach
132. Write D>d for the two largest distances. Let H be its h strict hull
vertices and I=X minus H (including any other sites on hull sides). Write
G for the union of the two distance graphs, and call a distance-d pair from
a hull vertex to I a spoke.

The nonlocal input is the [batch 1024 cover theorem](../n19-nine-core14-unrestricted-1024/README.md):
every vertex cover of G has size at least six. No completeness assumption
on the thirteen-point seven-distance catalogue is used.

A farthest point from a fixed site is a strict hull vertex, by strict
convexity of its enclosing disk. Thus D-pairs have both ends in H. A
d-pair with one end in I must have a diameter-active other end: otherwise
the site in I would be farthest from that other end. In particular I is
independent in G and H covers G.

## 1. Six hull vertices: a diameter path forest

**Claim.** If h=6, the diameter graph on H is one of
3P2, P2 + P4, 2P3, P6, where Pk denotes a path on k vertices. In
particular no diameter is a hull side. This applies for every number
of hull d-pairs, not just one. It removes the diameter-side alternatives
in the [ordered-length reduction](../n19-nine-h6-ordered-length-1032/theorem.md).

Each B in H must have a spoke Bp: otherwise H minus B would be a
five-site cover. Hence every vertex of H is diameter-active.

If U has at least three diameter neighbors, choose three A,B,C in their
angular order about U. Since U is a strict hull vertex, all directions
to other sites lie in an open semicircle. Directions to distinct other
strict vertices are distinct (a nearer collinear site would not be
extreme). Translate U to zero. For the spoke Bp we have p nonzero,
since p belongs to I, not H. Both X=A,C satisfy
```
    p · X >= (|p|² + D² - d²)/2 > 0,
```
because p cannot be a diameter endpoint. On the circle of radius D the
points satisfying this inequality form a closed arc strictly shorter
than a semicircle. Since A,C are distinct, its interior contains the open
short arc from A to C, including B. The inequality is strict at B,
contradicting |p-B|=d. Thus the maximum diameter degree is at most two.

Disjoint diameters must cross: otherwise the two diagonals of their
strict convex quadrilateral have sum greater than 2D by the triangle
inequality at their intersection. A cycle of diameters must be odd:
for one edge of the cycle, the path remaining after deleting both its
ends alternates sides of the line of that edge, because all its edges
cross that edge. Its first and last vertices are on the same side,
since the two cycle edges incident to opposite ends of the chosen edge
must themselves cross if the cycle has at least four vertices.
The path therefore has an odd number of vertices. Triangles are
already odd. An odd cycle permits no disjoint diameter edge, whose
line would have to separate the ends of every cycle edge. Since degrees
are at most two, a cycle would consequently have to use all six active
vertices, impossible. The graph is a path forest without isolated
vertices, giving the four stated partitions of six. A diameter side
would meet every diameter edge, so its two ends of degree at most two
could account for at most two additional active vertices, not four.

## 2. A separate fan bound at arbitrary hull size

At any U in H form the angularly ordered list of other hull vertices
at distances D or d from U. Define F to comprise:

* each D entry strictly between two D entries;
* each d entry strictly between two entries of either radius.

The strict angular range and distinctness facts used above still apply.

**Claim.** F has no spokes and is independent in G. Consequently
```
    |F| <= h-6,    deg_D(U) <= h-4,    deg_D(U) + deg_{d,H}(U) <= h-2.
```
Indeed, H minus F is then a cover. At most two D entries and at most
two d entries are omitted from F. These bounds supplement rather than
replace other degree restrictions.

An inner D entry has no spoke by the circle argument of part 1. For
an inner d entry B between flanks L,R suppose Bp is a spoke. Replace
each flank by the point at distance d on the segment from U to that
flank. Both replacements are in the closed radius-d disk about p by
convexity, as are U and both original flanks. With U again at zero the
replacements therefore satisfy p · X >= |p|²/2 > 0. They lie on the
radius-d circle about U. The same short-arc argument gives |p-B|<d,
impossible.

To prove independence, take any two members A,B of F in order. Choose
flanks L before A and R after B. If A has radius D choose L of radius
D; if B has radius D choose R of radius D. These choices are always
available by the definition of F. All four directions are distinct and
their full angular span is less than pi. At fixed positive radii the
chord length increases strictly with angle in this range, by the cosine
law. At fixed positive angle theta a d,d chord becomes strictly longer
with radii D,D by dilation, or with D,d because the difference of
squared lengths is
```
    (D-d)(D+d-2d cos(theta)) > 0.
```
We do not assume that a D,d chord grows when changed to D,D.

* For A,B of radii D,D, the lengths AB, LB, LR are strictly increasing.
  Thus AB<d, since only two distance values are at least d.
* For A,B of radii d,d, if either flank has radius d extend first
  toward that flank, then toward the other. For example if L has
  radius d, AB < LB < LR, even if R has radius D by the displayed
  comparison; if only R has radius d use AB < AR < LR. If both flanks
  have radius D, AB >= d would force angle AUB at least pi/3, so
  angle LUR > pi/3 and LR > D. This also is impossible.
* For mixed radii reverse the order if necessary so A has radius D
  and B has radius d. Then L has radius D. If AB >= d, strict increase
  gives LB > AB and hence LB = D. Thus cos(angle LUB) = d/(2D) < 1/2.
  If R has radius d then LR > LB = D; if R has radius D then
  angle LUR > pi/3 and again LR > D. Both contradict the diameter.

This proves the second claim independently of the six-hull conclusion.

## Check and scope

Run `python3 verify.py`. The check enumerates all crossing-compatible
diameter graphs with all six degrees one or two in a fixed cyclic
labelling. It also exhausts the nine radial patterns for L,A,B,R
and the three-level comparisons (<d, d, D) used above. This checks
finite consequences of the elementary geometric inequalities, not a
proof-assistant formalization or a claim of realizability. Neither
claim closes the six-hull case or the full nineteen-point problem.
