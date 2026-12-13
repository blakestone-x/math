# Independent audit: P5 and P3, strict gap with a cut

**PASS** for the scope in the theorem: nineteen sites, at least
eleven strict hull vertices, these two nontrivial diameter
components, a unit cut and $m<w$. This is an internal audit, not
formal verification, external peer review or a claim about a
specified rare rank.

Exact source SHA-256 pins:

    theorem.md 1d917a200680280e526dd8ea24a0a40f2621f4c28cc1c712df72a2338cec43d5
    verify.py  17df083b879afbba0c007feab8f1196ca8ae04abd6f5dbdb04c5836eab92dadd
    replay.txt 8438b42d8aeed66f98edb0ec82d35e7bed498db38cee0bca42679dd78c9d36aa

The author's replay matches exactly. I checked the relevant
statements at [dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
In particular 1030 allows the other inactive witness, 1960's
crossing rule is for disjoint units, 2106's local comparison
leaves just the sibling pair $67$ potentially short, and 2221's
mixed theorem (a) allows inactive supports and gives its closed
threshold bound once $m\ge D-1$. The computer-assisted local
claim of 1838 is used as input, not recomputed.

## Geometry and witnesses

* The three matching edges $04,25,36$ have no other diameter on
  their six ends. Direction exchange gives $D\le2/\sqrt3$ and
  $w<.18$. The six diameter pairs and richness of every other
  distance allow at most seven low labels. The consecutive
  ratio condition from 1319 also allows prepending halves to
  obtain the low list of 1838.
* The unit and minimum ledgers independently give $i\le3$,
  $q>0$ and hence $m\ge D-1$. At the closed threshold the simple
  planar bound $30-b\le22$ on the eleven inactive sites, the
  one possible active short edge and sixteen possible mixed
  edges total at most 39. Edges of length at most $w$ cannot
  cross or pass through a third site. Thus a selected seam pairs
  its actual double to its pivot at $m$; two occupied seam spans
  agree, which removes $67$ as an active minimum if selected
  along with any other seam.
* The six cyclic readings use actual matching triples of
  diameters (extra diameters permitted). Their support spans are
  consecutive and low. At $c=3$ omitting the singleton shore
  deletes every cut. At $c=2$ either end may supply its opposite
  gap if both arms exist, **only while the other end is omitted**.
  This leaves ten mutually low sites within one of all six
  letters. Their designated doubles have the exact required
  contacts. A conflict at each of the two possible endpoints
  indeed costs two different missing arms. No such witness test
  is applied at $c\ge4$.

## Final comparisons and independent reproduction

For the opposite-ray tilt test the cleared numerator of
$\cos(2t)-\cos\alpha$ is $(p-m^2)^2-3m^2>0$, so $2t<\alpha$,
including $t=0$. The maximum of the angular separation used
in the chord estimate is bounded by $\lambda+2t<\lambda+\alpha$,
irrespective of either sign. Expanding the signed square
difference gives exactly $2(P-V)\cdot(Q-U)$, bounded above
by $2PV\cdot UQ$. Dividing the strict upper bound on that product
by $m$ gives a value below $2(2.16)^2(.18)=1.679616<\sqrt3$,
whereas $p/m>\sqrt3$.

The separate [diagnostic](independent.py) reconstructs the
cyclic and gap tests, uses just the six specified readings,
enumerates the actual arm subsets at $c=2$, and assigns each
available active either no single or a single at one of its
mates. It then chooses the **intact** boundary edges and uses
breadth-first search for step distances. The hinge check uses
literal graph edges, both membership tests at each common
support, and four actual matches, not adjacency in a word
with an intervening break. Results:

    17 masks; 553 words; 5,375 step forests
    528 after cut separation; 19 after support separation
    8 fail only 0415; 8 fail only 4152; 3 fail both
    0 survivors

Run **python3 -IB independent.py** and compare to
[independent.txt](independent.txt). The counts concern necessary
assignments and do not assert realizability.
