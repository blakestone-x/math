# Seven centers and two unsupported sites require an inactive hull vertex

**Theorem.** In a nineteen-point exactly-nine-distance counterexample to
Erdős–Pach #132, suppose nine points are strict hull vertices, exactly
seven hull vertices have contacts at the second-largest distance to the
other ten points, and exactly two of those ten points have no such contact.
Suppose all seven junctions of the center-disk intersection are occupied.
Then **at least one strict hull vertex is diameter-inactive**.

There is no hypothesis on the number of second-length hull pairs.
In particular this applies to the t=2,j=7,one-single row at five marks and
fifteen spokes. Neither the one-inactive nor two-inactive row is excluded.

## Contact and graph setup

Normalize the second length to one, and write D for the diameter and m
for the minimum. Let H be the nine strict hull vertices, C the seven
centers with contacts, V=H minus C the two noncenters, Y the eight
supported off-hull sites and Z,W the two unsupported sites. Seven sites
of Y are the occupied junctions and one is a single on an open arc.
Every pair touching an off-hull site has length at most one; all pairs
of off-hull sites are below one. At least twenty pairs have length m.

The seven unit disks at C intersect in K, with positive short arcs in
cyclic center order. Each occupied junction has exactly its two specified
unit contacts. Every noncenter is strictly within one of all these actual
junctions. Disk absorption, as in
[1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md), puts K in both
noncenter disks: on each center circle the minor arc between its occupied
endpoints lies in either disk, and convexity completes the inclusion.
Thus every center has a diameter partner in C. Otherwise it would belong
to K and have no diameter partner anywhere, impossible for a center.

Suppose all nine hull vertices are diameter-active. Write G for their
diameter graph, N(i) for its partner sets and B for the vertices with two
center partners (pivots). The usual crossing/fan rules give at most two
center partners at each vertex and no center in an intermediate position
of a radial diameter fan. The two center partners of each pivot are
consecutive centers. At least one center is a pivot by parity in the
seven-vertex induced graph, which has minimum degree one and maximum
degree two.

Every pivot flank has length below one. A flank cannot be a diameter
by the triangle obstruction. If it were one, the marked-flank argument of
[1400](../n19-h9-sixteen-spoke-seven-center-one-pivot-1400/theorem.md)
would put all seven active center endpoints in the ends of the flank
and their center diameter neighborhoods, at most six vertices. That
argument uses crossing and the fan bound, not a mark count or a gap.

The occupied flank junction at a pivot of flank h is the unique nearest
point of the two partner disks, at distance

    w(h)=sqrt(D^2-h^2/4)-sqrt(1-h^2/4).

Therefore m<=w(h)<w(1), so

    D^2-1 > m^2+sqrt(3)m,      D-1>sqrt(3)m/2.             (1)

A pivot with a minimum to an off-hull site uses its own junction and
satisfies w(h)=m. Since w is strictly increasing, all such pivot flanks
have the same length.

## Exact graph certificates and bounds

Label the hull cyclically 0 through 8. Up to rotation and reflection put
V={0,v}, 1<=v<=4. Enumerate diameter edges in increasing order under the
crossing/fan conditions, all nine vertices active and every center having
a center partner. There are 305 graphs. The checker verifies in all of them:

* no diameter triangle or four-cycle;
* no diameter is a consecutive-center pair;
* both open hull chains between each diameter's ends contain a center;
* pivot flanks are distinct consecutive-center pairs;
* if a center pivot has all partners in B, it has exactly two partners,
  both centers.

These finite assertions are necessary-condition checks, not realization
claims. Among the graphs, 301 contain three disjoint diameters inducing
at most one extra diameter on their six ends. With

    delta=2 acos(1/D),    epsilon=2 acos((D+1)/(2D)),

their three direction gaps modulo pi give 2 delta+epsilon<=pi. Also the
usual three-disjoint-edge bound gives D<1.37. Taking cosines and squaring
the first inequality gives

    D^2(D+1)^2 >= 16(D^2-1).

The left side minus the right decreases on [1,1.37] and is negative at
1.19656, by exact rational arithmetic. Thus D<1.19656 in these 301 graphs.

The other four graphs induce the step-three seven-cycle on the ordered
centers. Apply the directed-chord calculation of
[1385](../n19-h9-sixteen-spoke-seven-center-one-unsupported-excluded-1385/theorem.md)
to this center polygon alone: its seven pivot turns sum to pi. Adjacent
turns sum to at least epsilon, whence 7 epsilon<=2pi and D<5/4. The smallest
turn is at most pi/7, giving a flank h<=2D sin(pi/14); since its junction
is occupied, substitution into w gives m<.26. Extra diameter edges to
noncenters do not enter this center-only calculation.

In every case we therefore have

    D<5/4,    m<.26.

For the noncycle graphs the weaker D<1.2 gives m<w(1)<.23, already sufficient.
The inherited seven-cycle arithmetic is repeated in the verifier.

## Mixed minima and unsupported neighbors

Use the injective-mixed-pair theorem
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md), whose
hypotheses follow from (1), D<4/3 and the checked graph conditions.
Every active hull vertex has at most one off-hull minimum neighbor, and
these mixed minima form a matching. A leaf with a supported minimum uses
a single on its partner's arc. With two or more partners, the support
restriction forces every support to be a diameter partner: a different
support would form a diameter four-cycle. Thus only a pivot can use a
junction, and it must use its own flank junction.

We need the following slightly wider version of 1434's unsupported bound,
**without any inactive hull neighbor included**: under (1), D<=5/4 and
m<.26, an unsupported site has at most three minimum neighbors in H union Y.

Here is a proof. For a Y-neighbor y with support R use q_R=Z-R, of length
at least 1-m>.74. Two such representative directions make angle below
120 degrees, because their endpoints differ by at most D and
3(.74)^2>(5/4)^2. There is at most one active neighbor by mixed injectivity.
If there is none, all four hypothetical representatives lie in the angular
cells of their own rays from Z: y is farthest from R among the four
neighbors, since every one is in R's unit disk. Pairwise angles below
120 degrees put the representatives in one arc of width below 120 degrees.
Indeed otherwise three of them would surround the circle with all three
cyclic gaps below 120 degrees, an impossibility. Four cells whose rays
are separated by at least 60 degrees require at least two complete
60-degree cells between their representatives. This is a contradiction.

If there is an active neighbor, choose its diameter partner P. Its
representative q_P has length r>=D-m>1-.14m>.96. For a Y-representative,
the cosine of its angle with q_P is greater than -.1, by

    .96^2+.74^2-(5/4)^2 > -.1*(2*.96*.74).

In particular that angle is below 110 degrees. The other three neighbor
rays lie within 100 degrees of -q_P, since their cosine against -q_P is
at least (r^2+m^2-1)/(2rm)>-.14/.96>-1/6. In their order within this
interval, the middle one's angular cell lies within 70 degrees of -q_P
by the two 60-degree separations. Its representative is in that cell
(using only these three Y-neighbors), so makes angle above 110 degrees
with q_P, again impossible. This proves the bound.

Apply it separately to Z and W, and allow ZW once: at most seven minimum
pairs meet the unsupported sites.

## A new adjacent-mixed-pivot side loss

The following local estimate is valid for 1<D<=5/4. Put

    b(x)=2 asin(x/2),   beta(x)=2 asin(x/(2D)),
    delta(x)=asin(x/2)-asin(x/(2D)).

Suppose a center pivot i and its center pivot partner j both have minima
to their occupied junctions. Their flank lengths equal h, with m=w(h).
If i has no single on its arc, that arc's side has length **greater than m**.

If i has a partner outside B, use Loss 1 below. Otherwise the checked
local graph rule gives exactly two center pivot partners. Their junctions
are the endpoints of i's arc. The three-edge path through i,j has disjoint
outer diameter edges. Its line-angle bound yields
beta(h)>=acos((D+1)/(2D)), hence h>=h0:=sqrt(D(D-1)). The arc span is at least

    beta(h)-delta(h)-delta(1)
      =3 asin(h/(2D))-asin(h/2)-delta(1).                    (2)

It suffices to show that (2) exceeds b(w(h)). This is an explicit scalar
inequality, not a numerical fit. For 0<=h<=1, w(h)<.3, and

    b(x)<=x+.043x^3<1.004x  (0<x<=.3),      b'(x)<1.02.

The derivative of the difference in question with respect to h is at
least 6/5-1/sqrt(3)-1.02/(2sqrt(3))>0, since
w'(h)<=1/(2sqrt(3)). It is enough to use h=h0. Write e=D-1,
r0=sqrt(1-De/4). Using asin u>=u, asin u<=u/sqrt(1-u^2),
delta(1)<=e/(D sqrt(3)) and w(h0)<=e/r0, the required inequality follows from

    3/(2D)-1/(2r0)
       > sqrt(e/D)*(1/(D sqrt(3))+1.004/r0).                (3)

The left side decreases on [1,5/4]. Each term on the right increases
there; for its first term use that e/D^3 increases for D<3/2.
At D=5/4, r0=sqrt(59)/8>.96 and sqrt(e/D)<.448. Thus (3) follows from

    6/5-25/48 > .448*(.8*.578+1.004*25/24),

an exact rational inequality, using 1/sqrt(3)<.578. The derivative and
cubic b-bounds are likewise certified by rational polynomial inequalities
in the checker. This proves the new side loss.

## Other side losses used

A regular arc here means one with no single; its two junctions give one
Y-side. Different regular arcs give distinct sides.

* **Loss 1 (1377):** if its center has a partner outside B, that partner
  has just one center partner. Its radial unit projection lies in the
  center arc with angular margin at least pi/3-acos(D/2) at both ends.
  The endpoint chord exceeds w(1)>m. This does not require the partner
  to be a leaf of the entire graph.
* **Loss 2 (1377):** a regular center pivot all of whose partners are
  mixed pivots loses its side. The proof uses D<=1.315, satisfied here.
* In the 301 noncycle graphs, use the somewhat stronger span rules of
  [1438](../n19-h9-five-second-pairs-eight-center-two-unsupported-excluded-1438/theorem.md):
  a regular center pivot with a mixed pivot partner loses a side;
  and a one-single center pivot loses a side when it has two loose
  **center** partners or a loose center partner and a mixed center
  pivot partner. These are the scalar estimates of 1423, valid for
  D<1.19656. All flanks are occupied here, so their w>=m conditions
  hold. No eight-center or particular-mark assumption is used.
* In the four cycle graphs use only Loss 1, Loss 2 and the new
  adjacent-mixed-pivot loss (2). No one-single loss is used there.

The noncycle estimates requiring D<=1+m are applicable: otherwise no
active-to-off-hull minimum exists, leaving at most three hull hinges and
eight Y-sides in addition to the seven unsupported edges, fewer than twenty.
No insertion or vacant junction occurs in any of these tests.

## Minimum census

Let M be the actual minimum hull pairs, L the minima from H to Y and
R the minima within Y. By the strict-cone rule, M is a subset of the hull
sides with equal singleton diameter neighborhoods. Every minimum in Y is
a polygon side by the supporting-normal test, as D+m<sqrt(3).
The unsupported bound therefore requires

    |M|+|L|+|R| >= 13.                                    (4)

The checker tries the single on each center arc, every hinge subset M,
every matching L satisfying the exact support/pivot conditions, and
every Y-side subset R large enough for (4). If M contains a pivot flank,
then m<=w(m); any mixed pivot must have its flank in M and w(m)=m,
by strict monotonicity. This is imposed before matching enumeration.

Every arc charged by the rules above must touch a side not in R.
For a charged one-single arc either of its two sides can pay for it.
The check is a relaxed necessary ledger; no assignment of unsupported
neighbors or positions is presumed.

| Graph family | Graphs | Minimum trials | Survivors after side losses |
|---|---:|---:|---:|
| Noncycle center graph | 301 | 25,433 | 0 |
| Center seven-cycle | 4 | 15,910 | 0 |
| Total | 305 | 41,343 | 0 |

The trials arise from 5,978 graph/single/hinge layouts. This contradicts
(4), excluding the all-active hull.

## Replay

Run Python 3 with assertions enabled:

    python3 verify.py | diff -u receipt.txt -

The graph generator is the usual crossing/fan enumeration on nine cyclic
labels. No mark lists, prior residual receipts or interval computations
are inputs. The new ingredients are the wider unsupported-degree estimate
(with no inactive hull vertices counted), the adjacent-mixed-pivot side
loss and this one-single exact ledger. All other geometric inputs are
identified above. The result leaves configurations with one or two
inactive hull vertices open.
