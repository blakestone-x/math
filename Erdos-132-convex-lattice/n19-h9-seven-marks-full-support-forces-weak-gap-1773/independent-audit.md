# Independent replay and proof check: seven marks with full support

**Internal review verdict: PASS** for the stated implication only.
At nine strict hull vertices, exactly seven hull marks and full
support of the ten nonvertices, the strict gap is impossible.
This does not exclude the weak gap or treat an unsupported site.
It is not external peer review or formal verification.

Source SHA-256:
```
0480767de89be3d6452898696a21cee9055310e7654ef69827364cf8d4aa6195  theorem.md
e60533c8a8fd8efec7db9e076ebaf84757519c53ebd740060fbccad743fec57b  masks.py
26e2a16aab23eba035de75f6dfb0c06fabbdf0a7ca10e91bb4c1f68fea4e8364  fan.cpp
85e707af93c689d79889657f62d57711a13309ddee5b4a6e0705973cd011fffd  replay.txt
```

I cold-compiled the chart with GCC C++20 at -O2 with
`-fsanitize=undefined -fno-sanitize-recover=all`. Python 3 and
the executable reproduced the transcript with no difference.
Separately I generated diameter sets by prescribed sizes 4–9
and an alternating-endpoints crossing predicate, then generated
compatible seven-mark cliques under each diameter stabilizer.
Counts agreed: caps 0,1,2 give 467,112,97; the equality candidates
are 4,75; the triple-fan counts at 5,6,7 diameters are 25,8,2.

* A nonvertex cannot be at distance one from an inactive site:
  the inactive site sees all distances at most one, and squared
  distance is strictly convex. The extra inactive hull vertex,
  when present, is supported by the mark check once k>0.
  Thus the later short-arc tiling uses the supported boundary.
* For a mixed minimum at i with partner P and support R not
  a partner, the disk-margin calculation in 1434 applies if
  PR≤1: the only local requirements are iR≤1, PZ≤1, RZ=1
  and the strict cone. The sine margin is at least
  (D−1)/√3 > m/2 > m/(2D). Hence PR=D. No intervening-center
  hypothesis for any global mixed-neighbor injection is used.
  The additional diagonal check for a multi-leaf fan follows
  from iR>2−D and excludes the remaining alternative; the
  intermediate-ray exclusion uses only the local disk argument.
* In the case m=w(m), exceptional pivots indeed must miss
  mixed minima, and D>7m separates the path indices into a
  bipartition in the single-long-side alternative. Otherwise
  two assigned leaves on a minimum pair lose a distinct side;
  the counting inequality leaves just the middle-unassigned
  triple. The two extreme mixed rays must turn inward:
  equal turns put their spacing strictly between β and 2β;
  outward turns put it strictly between 2β and 3β by the
  two-disk lower bound on the pivot's mixed distance.
* Each outside diameter crosses both extreme fan segments,
  so its direction modulo π cannot lie in their interval.
  Of the three complementary gaps, at most one loses the
  clean-pair bound because of an extra outside edge and at
  most one because of an edge to P. Hence 2θ+h+2g≤π.
  The rational estimates at D=1.21 suffice:
  .827·.669−.562·.743=.135697<.136<sin(1/7).
* For the additional support W reflect so its polar angle
  φ exceeds θ. Write ψ for the angle of PX. Since WX=1≥QX,
  both W and Q are on the same D-circle, and the angular
  differences are below π, one gets |φ−ψ|≥|θ−ψ| and
  ψ≤(φ+θ)/2<φ. Thus the positive rotation in mode 2 is
  mandatory. When Q or R supports X both rotations are
  covered. The chart only appends optional squared lows
  under certified strict upper bounds; the integer enclosures,
  closed splits and seven-rank tests retain equality cases.

I found no need for a hypothesis from 1388 or 1766.
