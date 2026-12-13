# Independent internal audit: six retained vertices and two exterior isolates

**PASS, batch 2279.** Signed by the independent forest referee
(AI, 2026-12-13 UTC). The scope is nineteen sites, at least ten
strict hull vertices, an eight-active diameter tree retaining six
vertices, no unit cut between isolates, and m<w. The argument
uses two genuine exterior isolates. This review is neither a
formal proof nor external peer review.

## Exact input

SHA-256:

```
24b3f69ccb4fca80e369159186e870ae146e5c51eed7103b46949c3aefb49869  replay.txt
c37167566c2f3042b140651705e21963db785257494988f969c89944bbf567e8  theorem.md
5e11a850fd196331d2dd662950ce5ffb15bd0a934234f385efaa15da1f06063f  verify.py
```

Raw files concatenated in this order:
`29723d7b2efb0d251ef4f6fa5c8ef60f4a5df943d9a953cf61649fad7da016a0`.
I reproduced the supplied transcript exactly.

## Analytic reconstruction

* The nine-distance input is the full-set order-nineteen
  reduction in 1016. All eight shorter ranks are rich under
  negation, so 1319 applies from the bottom through the unit
  level. In the active mark count, 1867 and 1964 apply to
  the **actual** fans. The shifted hinge candidates agree
  with the independent diagonal-sum screen below. The positive
  arcs and absence of triple corners use 2255 §2 at unit
  radius: two different isolates suffice for interior of
  the disk intersection. Neither removed leaf can support
  an isolate.
* Restoring both leaves splits the total path turn without
  increasing it. The three group sums use adjacent **actual**
  hinge inequalities within a group; no hinge inequality
  is imposed across a split. I checked both scale thresholds
  and the normal argument at m<σ. In particular the normal
  diameter at an unsupported point is bounded by D+2m<√3,
  so the normals lie in an arc strictly below 120 degrees.
  At a supported point the rays from it lie in its inward
  open semicircle and the middle normal would be too far
  from its exposing normal. At most two active minima are
  possible, giving at most 18 minima including i=2.
* In the short graph the 2106 §1 separation excludes every
  pair of retained sites. For the local 2218 §5 argument,
  UV=34 is not assumed to have a remote diameter. The only
  corresponding retained pair is 25, and choosing mates
  1 and 6 uses the other, nondiameter comparison. The
  remaining cases use an edge near the opposite end of the
  path, with no diameter cross-links. The disk contraction
  works since the isolate is within one of the two witnesses.
  The planar short graph, the one retained short neighbor
  per isolate and two short neighbors per pruned leaf give
  at most 38 short pairs. The selected junctions lie on the
  pivot side by the other disk constraint, strictly between
  σ and w; hence all selected turns agree.
* For 1838 take ten of the eleven mutually low isolates,
  retaining all three actual doubles in the reading. The
  six letters can have extra diameters. In particular a
  **marked** 25 used as a support pair does not qualify
  as a low chord. I reproduced all 226 incidence masks and
  the stated terminal-selection implication, checking both
  reflections. For four equal turns at least one shortening
  is strict, so all retained hinges are low. If W<1 all
  three actual hinges must be marks, hence a split at an
  interior pivot. One of its end subturns is at most half
  the common turn, even for two inserted leaves. This gives
  the needed D<1.16 without an additional path edge. I
  checked the local 2226 §3.1 comparisons for the actual
  radial images; in particular the images of 2 and 5
  supply the doubly projected three-step chord, and only
  the image of 2 is needed for the four-step mixed chord
  to 6. The two extra low levels in W<L cannot both be
  identified with the forced projected levels.
* Both exterior isolates must be **strictly** beyond some
  side of the retained hexagon. A seamless cap exclusion
  uses altitude at least one, with equality still excluding
  positive depth. With both ordinary marks the parallel
  bases satisfy xy=p in original units. For an exterior
  projection along x the interval width is at most
  |x−y|−y, so x>2y is necessary. Only that side can serve;
  two different points cannot use two separate rectangles.
* In the one-mark case relabel so 15=25=1. The terminal
  subturns used by the hinges are x₄ at 2 and x₃ at 5.
  Splits on both sides would require two disjoint strict
  comparisons despite three equal turns. Two splits at 2
  instead force x₂=x₃=x₅>x₄; comparing the two vector
  norms gives 15<26, impossible. Two splits at 5 give
  x₂=x₄=x₅>x₃ and z₃=p. Both additional subturns
  contribute at least m/D, which yields the lower bound
  on z₅−z₃. The angle at 5 from 2 to 1 contains the ray to
  6, so the upper bound on 16 uses the difference, not
  the sum, of the indicated angles. Along the line from 1
  toward 6 the disk at 2 forces positive signed projection
  at least σ, while the disk at 5 forces it below σ. Along
  the other base the centers have signed abscissas u and
  1−v. The common upper endpoint is bounded by .600 and
  the lower is p, leaving room for at most one point even
  using the entire allowed depth.

## Interval coverage and independent reproduction

I checked the author's closed halves, outward integer
rounding, signs of ordinary junctions, clipping of square
roots, and strict interval comparisons. In the two-turn
chart 3 lies to the right of directed 25 since the imaginary
part of its vector is 2 sin(x₄/2) cos(x₃+x₄/2)>0. The two
ordinary doubles must use the indicated signs: reflection
across their respective bases violates an opposite disk.
The three-turn readings cover both orbits of the omitted
index and all pairs of required marks. The equal-turn
cap test excludes by strict inequality of the diagonal
only. All levels in the ratio contradiction are actual
chords or their actual one- and two-end projections.

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). This supplement imports
no author code. It regenerates the masks from diagonals
and triples of disjoint diameter edges, checks scalar
margins, and independently closes the eleven charts in
**44,647 terminal boxes** with trisection depth at most 16.
It uses sine half-angles, endpoints in units of 2⁻⁴⁷,
h≥1/112, rationalized minimum and cap depth, and reverse
greedy interval separation. The two-turn reconstruction
uses a horizontal 25-axis, the three-turn reconstruction
tests direct path distances, and the last case uses the
identity r=L_*−v². Closed trisections cover the entire
initial boxes; unresolved boxes would stop execution.
