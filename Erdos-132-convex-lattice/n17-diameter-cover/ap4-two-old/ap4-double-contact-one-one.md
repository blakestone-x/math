# AP4: two contacts with one old nonunit hit at each endpoint

**Proposition.** In the seventeen-point AP4 degree-four residual, a true crossing cannot have both far-anchor contacts and one old nonunit hit at each endpoint. The possible noncentral supports in this branch admit at most eight total points.

Normalize diameter one and anchor angles \(-3u,-u,u,3u\), \(0<u<\pi/18\), and let \(S_j=4\sin^2(ju)\). The [contact rotor restriction](five-old-hit-profiles.md) says an old nonunit hit \(S_j\) at near-to-far slot \(i\) must have \(j>i\). The last slot is already diameter. Thus each endpoint chooses one of six profiles: \(S_1,S_2,S_3\) at slot zero, \(S_2,S_3\) at slot one, or \(S_3\) at slot two, together with \(1\) at slot three. Identical profiles give the same prescribed two-circle branch on the two sides after reflecting one endpoint, hence a central reflection and are already excluded at seventeen points. Reflection interchanges the two sides, so exactly fifteen unordered distinct pairs need testing.

For each such pair, apply the two-old-circle [midpoint formula and double norm](ap4-both-two-old.md#physical-square-root-branch-and-eliminant), with the unit value supplying the second known assignment at each endpoint. The negative root is forced on each side by the outer-ray condition and radius below one. The standalone checker forms all fifteen nonzero polynomial conditions, removes only phase factors with no zero in \(0<t<9/100\) for \(t=\tan(u/2)\), and retains every real phase row in this interval. There are 28 real rows. It then evaluates the physical branches with outward integer intervals on the \(2^{-150}\) grid using exact rational root isolators, requiring the short arc, radii below one, correct outer rays, unit crossing, and both selected unit anchor contacts. Finally it counts disjoint interval groups of support squared distances; nine or more groups contradict the eight-distance hypothesis.

| Outcome | Rows |
|---|---:|
| Short-arc bound | 1 |
| Radius at least one | 6 |
| Physical branches not at crossing distance one | 6 |
| Nine distinct levels required | 6 |
| Ten distinct levels required | 3 |
| Remaining support rows | 6 |

In each of the six remaining support rows there are eight disjoint known label intervals, so the global palette is complete. For every proposed additional point, run all eight-slot four-anchor squared-distance tuples through the AP4 linear angular consistency/reconstruction identity of the [complete reflected proof](../ap4-reflected/reflected-complete.md#exact-extension-test), then test its radius and distances to the two crossing endpoints against the same palette. At a fixed true phase every specified tuple gives at most one point. The caps are zero in five rows and one in the sixth. Thus \(|S|\le7+1=8\) in every such eligible noncentral support.

There is no claim here about the separate both-contact zero-one case or exactly-one-contact crossings.

**Replay.** `python ap4-double-contact-one-one.py | diff -u ap4-double-contact-one-one-replay.txt -`, Python 3 with SymPy 1.14.
