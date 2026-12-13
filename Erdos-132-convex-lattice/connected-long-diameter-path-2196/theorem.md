# A sharp two-rank sum on a single long diameter path

Suppose the entire diameter graph of n distinct planar sites
is one path v₀,…,v_t with t≥10 edges, together with arbitrary
isolates. Write D>1>d for the largest three distinct distances
after scaling and μ for unordered multiplicities. Let a cut be a
unit pair of isolates, and set ℓ to the number of connected
components of the cut graph **on participating sites**, minus
one, or zero if there are no cuts.

**Theorem.** If δ=1−d²≤p=D²−1, then

    μ(1)+μ(d) ≤ 2n+t−2−ℓ.                                      (1)

There is no richness assumption. For every odd t≥11 equality
occurs at n=2t+5 with both ranks rich. Thus this is a rank-sum
bound, not a rarity conclusion. The example at the end explains
a quantitative obstruction to extending this particular proof by
one more edge.

We use the local proofs in

* [R: path accounts](../path-forest-two-rank-sum-2171/theorem.md),
  [A: adjacent panels](../adjacent-diameter-hinge-account-2146/theorem.md),
  [H: hinge geometry](../low-deficit-diameter-single-hinge-2094/theorem.md)
  and [I §2: retained allowances](../internal-diameter-path-insertions-2189/theorem.md);
* [G §1: opposite-side locality](../low-deficit-single-fan-diameter-2064/geometry.md),
  [C §§1–2: the active scan and cut staircase](../high-deficit-forest-induced-budget-2101/theorem.md),
  [S §3: polygon slots](../high-deficit-arbitrary-diameter-forests-2081/scan.md)
  and [the acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md).

We do **not** apply a path-forest theorem requiring four
components to a connected path. The point is to replace the
component hypotheses in the local tests, in particular the
two-sided ownership rules at what is now a single closing jump.
No high-deficit exclusion of selected seams is used.

## 1. The open path and the closing jump

Call a diameter endpoint active. The active vertices are strictly
exposed by the disks at their mates. C §1's ordered scan uses
only the forest assumption up to the description of turns:
the two coordinate rows are disjoint and successive diameters
advance one coordinate at a time between ordinary jumps. For
a path there are no intermediate leaves, so the advances
alternate. Choose orientation so that polygon order is

    v₀,v₂,v₄,… ;   v₁,v₃,v₅,… .

The sole simultaneous advance in one half-period is the ordinary
jump from the final edge to the transposed initial edge. Thus
the two gaps **between** rows are opposite; all other gaps are
seams joining the two mates of a common pivot. Each cut crosses
every diameter strictly by the unit half-lens argument in C §2.
It cannot split consecutive mates of a common pivot: in the
strict polygon including cut sites, both mates must be on the
same side of the cut and the pivot on the other. Equivalently
the alternation of sides along the path puts the two parities
on opposite sides and therefore puts the cut in the two gaps
between rows.

First obtain the scale. The four edges with pairs of indices

    01,   34,   67,   (t−1)t

induce exactly a matching on their endpoints: there is an
omitted index between each successive pair. Apply the directional
calculation in G §1 to these four diameters. For completeness,
their directions in a projective half-turn have a consecutive
gap ≤π/4 and some two consecutive gaps summing to ≤π/2.
For oriented vectors with separation γ add them and exchange
their heads. The two resulting cross lengths are ≤1 in the
first comparison and ≤d in the second: in the two-step case
the acute scan from each mate passes a nonmate first and
therefore goes strictly below one. All distances here are
bounded by the original labels; there is no assertion that
one or d survives as a rank on this eight-point set. Thus

    D cos(π/8)≤1,    D cos(π/4)≤d,    D<1.084,   p<.172,
    d≥√(1−p)>.909,   D²<1+d².

There is a separate full-order substitute for the row estimates
of R §1. Put k=⌊t/2⌋. The shorter cyclic stride of each
diameter in the displayed order is at least k≥5, for either
parity. Indeed v_{2r} has index r and v_{2r+1} index k+1+r,
starting at zero. Consequently every side and two-step chord
of the active polygon is **strictly** shorter than d. To see
this scan towards its endpoint from the last mate on that side:
there are at least two intervening nonmates (the stride of the
chord is at most two). The first is ≤1 and the second strictly
below one, hence ≤d; continuing is strictly decreasing by
the acute scan, since all rays are acute to a mate and all
active targets have their diameter witnesses. We do not assume
that arbitrary pairs on one long row are subunit.

## 2. Facing lists and supported sites

Use P,U,Q,V=v_{t−3},v_{t−2},v_{t−1},v_t for the last window,
and reflect at the first. In the two gaps after V,Q,
respectively, the next **active** vertices t₀,n₀ have the
following roles:

| parity of t | t₀ after V | n₀ after Q | form in A §2 |
|---|---|---|---|
| even | v₁ (pivot) | v₀ (leaf) | opposed |
| odd | v₀ (leaf) | v₁ (pivot) | parallel |

This follows by continuing the two displayed rows cyclically.
In particular the two lists of four end vertices (indices
0 through 3 and t−3 through t) are disjoint. There is no
extra diameter among them beyond the two three-edge paths.
Use the local names p₀=V, q₀=U, u₀=Q of A. The actual legs
are t₀u₀, p₀n₀. In either form both t₀q₀ and n₀P, for
example, are two-step chords. All ordinary neighbor and
same-row comparisons across the wrap in A §2 are consequently
at the original side and two-step bounds, not bounds obtained
by pretending the ends are distinct components.

We detail why the list tests of R §§1–2 persist.

1. Let K be the common intersection of the active unit disks.
   At each seam the point J of R §1 has height √(1−x²/4)
   in the frame of the two mates at separation x<d.
   The pivot has height √(D²−x²/4). A site seeing both
   supports within one is strictly closer to J than to the
   pivot. The only other active sites to check besides the
   three defining vertices are the one possible extra mate
   of each support. Use H §1's VJ<UV comparison on the
   corresponding consecutive four vertices, with the diagonal
   ≤1. Thus every seam is a transverse junction, strict at
   all other centers, and if selected has precisely its two
   active partners and no inactive unit partner. Each active
   vertex neighbors a pivot and so its support arc on K has
   positive length. The connected arcs, cyclic order and
   absence of triple contacts follow as in R §1. Radial unit
   steps toward terminal leaves are strict at the other disks:
   at the other mate use (D−1)²+x²/D<1, elsewhere convexity
   on the terminal diameter. Hence the central clipping,
   terminal wings and unit-visibility witnesses in R apply.
2. For a junction across an ordinary gap, G §1's locality proof
   uses only the two facing diameters and the witnesses on the
   full active polygon. In the convex-hull case its deleted
   caps use only chords within two steps of a support; in
   the exterior case every side here has either the same
   opposite gap witnesses or the common diameter mate of a
   seam. The height and exceptional comparisons of item 1
   provide seam witnesses including against virtual positions
   in K. Thus a junction tie needs an opposing support.
   For a seam this follows also directly from strict projection
   toward its pivot. Consequently the two-way single test of
   G §1, as transferred in H §1 and R §2, permits two open
   singles to tie only on mate lists or across an ordinary
   leg: the only opposite to a seam is its pivot, and the
   opposite gaps here have the two facing edges and their
   legs. No additional wrap is possible.
3. Use the strict polygon of actives and cut sites. In an
   occupied jump the two cut lists and the four outer arms
   are the monotone staircase of C §2. Both legs are subunit.
   An ordinary junction off the cut lists is impossible there
   by the same half-lens test: its two supports straddle a
   cut while a unit contact would require the opposite side.
   Each cut site has unit visibility from a partner. R §2's
   slots use the immediate polygon neighbor in the indicated
   direction. The side witnesses of items 1–2, the cut partners
   and D²<1+d² give the same acute first-subunit rule and
   capacity one as A §2: from a block of mates or cut partners
   there is at most the first flanking unit and then the first
   subunit in that direction. At a cut the only possible
   flanking unit is an outer contact. For the next polygon
   sites M₀,N after V,Q, the panel comparison needs NQ,NU≤d
   and NV≤1. At vacancy use the first two steps on the Q row
   for NQ and scan at n₀ past the facing V candidate toward U
   for NU; at occupation use the arm order. In particular at
   vacancy n₀ sees U **past V** even when n₀ is the facing
   pivot. The analogous statements hold at the other end.
4. The integer scan S §3 is on the actual lifted polygon. With
   X,Y the two coordinate advances and Z simultaneous, the
   displacements for a nonbasic pair at d are at most (2,2),
   because passing requires a unit. The word starts in X or Z
   and ends in Y or Z up to transpose. Apart from pairs within
   the two closed opposed lists of the one jump, the table is
   exactly A §2 with R §2's additional alternating word:

   | word up to orientation | account |
   |---|---|
   | XY | diagonal of a window |
   | XZ | leaf seam slot |
   | XYZ | one inward slot, not also an outer slot |
   | XYXY | the two inward slots offered by the two passed units; count the pair once |

   Indeed consecutive same-coordinate advances can only occur
   inside the cut strip, and passing through a cut endpoint
   keeps the pair internal as in S §3. XZY would pass a site
   two columns after its only mate, impossible for a unit.
   Two simultaneous advances outside a single strip would
   need a one-edge component between jumps. A word with at most
   four coordinate advances cannot pass around the whole path.
   In particular a passing assignment cannot create a second
   charge by reading the same closing jump from its other end.
   Ordinary-to-polygon pairs use the first subunit on a support
   flank as in R §2.

## 3. Ownership at the sole jump

Write o,g,e for the indicators of an occupied jump or a vacancy
with one or zero unit legs, respectively. Let c be the number of
cut sites, a the number of missing arms among the four possible
at occupation (zero at vacancy), i the number of pins (no unit
or diameter neighbor). Use s for ordinary singles off the polygon,
j for ordinary junctions excluding seams and ε for selected seams.
Write v,χ for the numbers of windows with diagonal one,d.
C §2's unit classification and count, with no high-deficit
selection rule, give

    n    = t+1+c+s+j+ε+i,
    μ(1) = 2+c+o−ℓ−g−2e−a+s+2j+2ε+v.                         (2)

The jump has c−o−ℓ cuts and at occupation 4−a outer arms.
All turn diagonals are distinct from its legs and from one
another.

Apply the following R §2 and A §§2–4 allowances:

    strips, pins, vacancies:   c−o+a+2i+g+2e,
    two terminal panels:       two each, plus their singles.

Here are the checks specific to this use.

* All marks are determined on the original set. At a pin
  mark intermediate d contacts on its short d arc, of span
  at most π/2 since D≤√2 d. The seam is not tight, a cut
  endpoint cannot be marked and a marked leaf has no inactive
  unit neighbor, as in A §3. For active pivot marks use R §2,
  not an assumption that there are two different jumps. With
  mates P,Q, both extremes would have to see **both** P,Q
  above d. A nonmate seeing them both at one is impossible
  by the two flank scans (a unit on either side of a mate
  block cannot give two consecutive unit targets), and the
  only inactive double there is the nontight seam. Thus the
  extra mates on both sides must exist and have the two
  crossing unit distances. For those extra mates T,V one
  has TV≤d by the two-step bound. R §2's displayed height
  calculation gives 4L(1+δ/p)>2d with
  L≤(1−√3/2)d, impossible here. For ordinary marks use the
  same actual support extremes as A §3: a pivot support may
  use either mate. A central single is strict by the two
  radial steps inside the pin disk. No mark was carried
  over from a smaller matching.
* At occupation use the actual two opposed closed cut lists
  once for the strip. Internal pin pairs are subtracted once,
  leaving the reciprocal surcharges of A §3. A reciprocal
  crosses all disjoint longer edges by the d-lens test; in
  particular it cannot split a seam. Its nested placement
  uses just these lists and the bounding diameters. Thus
  simultaneous-step deductions pay the interior reciprocals
  and strict-arm losses stay at the corresponding end, as
  in A §3. For the single saturated strip take half at each
  end. Even if one cut enters both saturation tests, the
  leaf and pivot labels at the two panels differ, so the
  suppressed slots differ. The seam-flank test uses the
  other mate q₀ only through its subunit comparison to a
  cut target (not an outer bounding vertex).
* At vacancy pay d-legs first and use the two readings of
  A §3. A two-single request is excluded at either panel:
  the leaf is clipped by its seam and an opposite single
  seeing U,Q,V within d has a strict central wing by the
  bisector comparison. At a shared marked junction at zero
  unit legs use the table in §2 above: for odd t choose one
  leaf owner for J(t₀,V), one pivot owner for J(n₀,Q);
  for even t take t₀ and Q respectively. At most one such
  mark occurs since it excludes the opposite junction.
  The nonowner pays no mark. Pivot ownership only requires
  some mate as extreme, and at leaf ownership both supports
  have unique mates. A §3's four-charge test uses t₀U<1
  (a two-step bound), J′ at the terminal seam, the facing
  vertices and actual panel positions. The marked-junction
  tie exclusion and all opposite-list bounds there therefore
  have exactly the stated inputs.
* The only potential sender in A §4 is a marked terminal
  leaf single. At two senders, in the parallel case each
  excludes the other's special and they receive distinct
  jump spares; in the opposed case the two senders are
  incompatible by the scan past the other exposed single.
  For a single sender the residual transfer goes to the
  opposite end's n₀-single. When n₀ is a leaf its missing
  flank and the unique-mate test apply. When n₀ is a pivot,
  the other mate is v₂ at that end and the sending single
  sees it within d since its support is only V. Thus the
  extra cone test of A §4 does apply. No transfer back is
  possible. The two panels, though in the same component,
  have disjoint slots and singles. These are the two ends
  of one jump, not two independent jumps, and no regular
  receiver is used.

Only the matching-scale calculation in §1 needed a numerical
matching bound. Where a facing test uses a restriction to a
matching, the two terminal diameters and the two interior
edges there retain precisely the original jump and all its
cuts. Both facing supports of an actual junction remain;
each tested single retains its named unit support. The
ordinary junctions persist as feasible transverse transitions
by positivity; any extension at an unrelated end of an arc
does not remove a tested position. Pin disks still cover the
retained sites. No artificial jump contributes a position,
slot, mark, receipt or spare. Comparisons involving the
second mates and inward windows use the original path,
not the four-edge matching. There is no application of a
rank count to any subset.

## 4. Windows and sum

The remaining payments are R §3 on the linear list of
t−2 windows. The path geometry is identical: at an interior
pivot the two endpoints are the seams on the two sides,
between its mate rays and on different sides of their
bisector. A seam pair is charged only at its own window.
Assign each central single to exactly one half-list, breaking
a bisector tie toward the earlier window. The projection and
short-arc tests of R §3 use the seams and actual ordinary
gaps verified above. Thus only the two indicated half-lists
can contribute a central tie, at most one per window by
strict monotonicity on the lists.

Reserve 3−[diagonal≥d] at each window and count each d
diagonal separately. The only possible excess is both inward
slots and a tie when the diagonal is at least d. A tie
involving a single uses that single. A seam-pair excess at
a unit diagonal is excluded by the reflection in R §3.
At a d-diagonal use R §3's directed payment on the third
vertex in each window, oriented from v₀ to v_t. The next
window's other endpoint projects strictly closer than the
fourth vertex does, since the projected comparison sees the
two supports within one (their path indices differ from the
first by two and four). The strict ray comparison against
the fourth vertex's list includes the actual next polygon
neighbor if at unit distance there, by §2 items 3–4 and the
same two-step bounds. Thus this single cannot also be spent
on a neighboring tie, and a terminal payment meets A §5's
independent before-radial test. Each one-directional request
has a different supporting vertex. The panels are never
identified on closing the ordinary jump; the windows end
as a path. No regular-cycle break, richness or numerical
lower bound on selections is used.

By I §2's summation, here with zero regular components,
the d allowance is

    c−o+a+2i+g+2e + 4 + 3(t−2)−v−χ+χ+s.

Adding (2) gives precisely (1).

## 5. Equality and the endpoint of the scale argument

For every odd t≥11 put H=t+2. Take the odd H three-layer
construction [2089](../top-three-rank-obstruction-2089/theorem.md)
with all middle sites. Delete one outer site and keep two
inner sites whose directions avoid the two diameter
neighbors of the deleted outer direction. As in the
[deletion construction](../top-three-path-forest-obstructions-2100/theorem.md),
the outer second-rank chords have stride three in diameter
order, since −2 inverts (H−1)/2 modulo H. We use 2089's
actual comparisons, not a theorem requiring four paths.

There are n=2H+1=2t+5 sites. The remaining outer graph
is a single t-edge path, and smaller-ring pairs are all below
the third rank, so ℓ=0. Exactly two outer second-rank chords
are lost. Each surviving outer point has two middle partners
at each of ranks two and three; both chosen inner points
have two surviving outer partners at the third rank. Thus

    μ(1)=(H−2)+2(H−1)=3H−4,     μ(d)=2(H−1)+4=2H+2.

Both exceed n and their sum is 2n+t−2. The ratio δ/p is
the middle radius in 2089, strictly below one.

The same construction with H=11 gives t=9, n=23,
multiplicities 9,29,24 at the top three ranks. The normalized
diameter is cos(π/22)/cos(3π/22)=1/(2cos(π/11)−1)>1.084:
for example cos(π/11)≤1−(3.14/11)²/2+(3.14/11)⁴/24<.960.
Also four induced matching edges in a path require at least
eight sites and three intervening omissions. Thus the matching
and the claimed scale control can genuinely fail at t=9,
not the inequality in this example. The proof is analytic.
