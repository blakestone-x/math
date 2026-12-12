# A four-neighbor unsupported site is necessary at seven centers

**Theorem.** In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, suppose there are nine strict hull vertices, seven
centers of second-length contacts, seven occupied center-disk junctions,
one supported single and two unsupported sites Z,W. Suppose the two
noncenter hull vertices T,T' are diameter-inactive and interrupt
**different** sides of the eight-point supported polygon Y.
Then at least one of Z,W has at least four minimum-distance neighbors
in H union Y, where H is the nine-point hull.

These are external neighbors: the possible minimum edge ZW is not part
of either external degree. No number of second-length hull pairs is
assumed. This is a necessary reduction; cases with an external degree
at least four remain open.

In fact the established four-neighbor bound in this setting says that
such a site has exactly four external neighbors: T,T' and two supported
sites. The proof below only needs the assumed upper bound three on each
site in the contradiction branch, not this additional classification.

## Geometry and bounds inherited without a mark count

Normalize the second length to 1, write D for the diameter and m for the
minimum. Let C be the seven centers. Every pair involving an off-hull
point has length at most one; an off-hull pair is below one. There are
at least twenty minimum pairs.

Use the full-junction setup of
[1455](../n19-h9-seven-centers-seven-junctions-inactive-hull-1455/theorem.md)
and the inactive-insertion geometry of
[1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md).
Their inputs here are seven occupied junctions, positive short center
arcs and two inactive noncenters, not the number of supported singles
or unsupported sites. Disk absorption makes every center have a center
diameter partner. Induced center degrees are one or two, with at least
one pivot. Every pivot flank h is a consecutive-center pair below one,
and its occupied junction is uniquely nearest to the pivot at distance

    w(h)=sqrt(D^2-h^2/4)-sqrt(1-h^2/4).

Consequently m<=w(h)<w(1), and

    D^2-1>m^2+sqrt(3)m.                                  (1)

A pivot with a supported minimum uses its own junction and has w(h)=m.
Since w is strictly increasing, all such ordinary pivots have equal
flanks. Supported mixed minima form a matching with supports among the
active vertex's diameter partners, exactly as in 1455/1434.

The exact crossing/fan census with only C active consists of 144 graphs.
Of these, 140 have the three-disjoint-edge angular certificate of 1455,
so D<1.19656 and m<.23. The four remaining center seven-cycles have
D<5/4 and m<.26 by the center-only turning calculation of 1385.
The checker verifies these graph certificates, distinct pivot flanks,
consecutive-center flanks, and absence of diameter triangles/four-cycles.
It also verifies that at most **one** full-hull consecutive pair has
identical singleton diameter neighborhoods. By (1), every minimum pair within C
is one of those candidate hinges.

There is no active minimum to T or T': a pivot's unique nearest junction
is already occupied; for a leaf the radial projection to its partner's
unit circle and the two occupied arc endpoints contradict a global
exposing normal at T or T', as in 1385's no-active-minimum lemma.
The polygon J=Y union {T,T'} is strictly convex. All minima within J
are sides except possibly the diagonal TT'. This is the supporting-normal
side test in 1385; all Y-Y and inactive-Y minima are covered.

## Assume neither unsupported site has four external neighbors

Then at most seven minimum pairs touch Z or W: at most three external
pairs at each site, and the edge ZW counted at most once. This bound
does not use or transfer the stronger same-insertion-side cap.

An active-to-off-hull minimum must exist. Otherwise the one possible
hull hinge, at most ten J-sides, the possible TT' diagonal, and the seven
unsupported pairs give at most nineteen minima. The diameter partner
of an active mixed vertex gives D<=1+m. Thus the span estimates below
which require that additional inequality are justified in this branch.

Let M be the actual hull hinges, L the supported mixed matching,
and R the minimum Y-sides before insertion. Use all the support and
ordinary-pivot flank restrictions of 1455. If M contains a pivot flank,
then m<=w(m); any ordinary pivot must have its flank in M and w(m)=m,
by monotonicity. This implication is checked before enumerating matchings.

Use precisely 1455's side losses: for noncycle graphs, the stronger
1438 regular and one-single losses; for cycles, Loss 1, Loss 2 and the
adjacent-mixed-pivot loss. All the relevant junction endpoints are
occupied. These are losses among the original Y-sides, before either
insertion. No unstated restriction on the locations of T,T' is imposed.

## Every insertion and every minimum-edge choice is included

Choose the single on each center arc, every allowed hinge subset,
every exact supported matching and every Y-side subset R. An insertion
side must be absent from R, since its chord becomes a diagonal of J.
Try every pair of **distinct** absent sides and both assignments of T,T'
to them. For each placement try every subset Q of the four new incident
polygon edges, and separately test t=0 or 1 for whether TT' is minimum.
The budget necessary for twenty minima is

    |M|+|L|+|R|+|Q|+t >= 13.                              (2)

There is one additional geometric guard. If TT' is a minimum diagonal,
neither insertion can have both its incident Y-edges minimum. This is
1385's local minimum-diagonal lemma: with both adjacent lengths m and
m<.315, the other inactive hull point would lie strictly inside the
triangle of the two adjacent supported sites and their common center,
contradicting its global exposure. It is a local statement about the
selected inactive point, independent of all other unsupported sites.

The enumeration permits |M|+|L|+|R| as low as eight, allowing all four
new sides and the TT' diagonal before this guard. Thus no possible
budget case is silently dropped. After the guard and (2), there are
**14,504** extensions.

If an insertion has both its incident edges minimum and either endpoint
X of its Y-side has a mixed minimum AX=m, discard that extension by the
single-capped exposure lemma. Its common center P satisfies AP=D by the
support restriction. Briefly, write P=(0,0), X=(1,0),
Y=(cos alpha,sin alpha) and T=X+m(-sin tau,cos tau). Then
eta=asin(m/2)<=tau<alpha/2. A globally exposing normal at T has angle

    tau<theta<=alpha/2+eta.

The two minimum edges imply alpha/2<=asin(m). Since m<.26,
asin(m)+eta/2<pi/6, giving theta<pi/6+tau/2. By (1), A-X is
within 30 degrees of X-P. Its projection on the exposing normal is
therefore at least that of T-X, contradicting exposure. This uses no
triangle containment for T and does not require A to be a pivot.
The simple bounds asin u<=u/sqrt(1-u^2),
.26/.96+.065/.99<.5<pi/6 certify the scalar range rationally.

This test removes 14,336 extensions. No stronger double-capped test,
unsupported-neighbor assignment, or mark constraint is used.

## The last 168: a minimum hinge is an ordinary flank

In each remaining extension the checker verifies all of the following:

* the center graph is noncycle, so D<1.19656;
* |M|=1, |L|=2, |R|=6;
* all four inserted incident sides are minima, and TT' is not minimum;
* at least one ordinary pivot exists, and each ordinary flank belongs
  to M, hence has length exactly m.

Thus m=w(m), not merely m<=w(m), and squaring this positive identity gives

    D^2=1+m^2+2m sqrt(1-m^2/4).                            (3)

The right side increases on 0<m<.26. At m0=.198=99/500,
sqrt(1-m0^2/4)>.995=199/200 and

    1+m0^2+2m0*.995 > (1.19656)^2.

Equation (3) therefore forces m<.198<1/5. Moreover throughout this
interval sqrt(1-m^2/4)>.995, so

    D^2-36m^2 > 1-35m^2+1.99m > 0.                       (4)

For the last inequality the quadratic is concave on [0,.198] and
positive at both endpoints. All endpoint inequalities are checked as
exact rationals. Since D,m are positive, (4) gives the strict inequality
D>6m. In particular, no six-edge minimum path can join diameter partners,
and no five-edge minimum path can join a unit pair.

Construct the actual minimum graph on the seventeen vertices H union Y:
the edges are M, L, R and the four inserted sides Q. A breadth-first
search in each of the 168 extensions finds either a path of length at
most six between diameter partners, or a path of length at most five
from a center to one of its actual supported unit contacts. The triangle
inequality contradicts D>6m or 1>5m respectively. No Z/W edge or other
unproved contact is introduced into this search.

All 14,504 extensions are therefore excluded, contradicting the assumption
that both unsupported external degrees are at most three. This proves
the theorem.

## Four-neighbor interpretation and scope

For completeness, the inherited bound is at most four external neighbors,
with four requiring both inactive vertices and two Y-sites. Among four
neighbors with at most one inactive vertex the angular-cell proof of
1455, extended using that vertex's globally exposing normal, rules out
four. With an active center neighbor present, the opposite-support
middle-cell argument rules out four even when both inactive vertices
are allowed; it uses only D<=5/4,m<.26 and the selected neighbors.
These are the same local estimates used in 1385. Thus a four-neighbor
unsupported site has minima to T,T' and two supported sites, but no
active center. This classification does not exclude such a site.

Run `python3 verify.py | diff -u receipt.txt -` with assertions enabled.
The checker is standalone Python 3 with exact rational scalar checks;
it reads no mark lists, residual files or previous receipts.

| Stage | Count |
|---|---:|
| Diameter graphs: noncycle / cycle | 140 / 4 |
| Single/hinge layouts | 1,449 |
| Original minimum ledgers: noncycle / cycle | 1,089,298 / 458,752 |
| Budgeted, guarded insertion extensions | 14,504 |
| Single-capped exclusions | 14,336 |
| Minimum-hinge flank and short-path exclusions | 168 |
| Unresolved under both external degrees <=3 | 0 |

The result is a forced local configuration, not closure of the two-inactive
occupancy, the five-mark branch, or the nineteen-point conjecture.
