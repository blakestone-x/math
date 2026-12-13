# Low deficit with arbitrary runs of adjacent diameter forks

Let S be n distinct planar points. Assume that apart from isolated
vertices the **entire** diameter graph has h≥4 components, each a
single edge or a path of two edges. Call the latter a fork. There
is no restriction on the component order; in particular all h
components can be forks. Normalize the second-largest length to
one; write D,1,d for the largest three distinct lengths and μ
for multiplicity on unordered pairs. Put p=D²−1 and δ=1−d².

**Theorem.** If 0<δ≤p, then

    μ(1)>n   ⇒   μ(1)+μ(d)≤2n−ℓ.

Here ℓ is the nonnegative cut-component excess specified below.
Consequently D and one of 1,d have multiplicity at most n. We
place no conditions on which unit pairs occur, even between
isolated vertices, or on the number of sites avoiding the two
largest lengths. Larger stars and nonstar components are not
part of this statement.

We extend the local accounts of

* [A: one split](../low-deficit-single-fan-diameter-2064/theorem.md),
  with [G: its geometry](../low-deficit-single-fan-diameter-2064/geometry.md);
* [B: separated forks](../low-deficit-separated-diameter-forks-2076/theorem.md).

The two orientations and the polygon slot exception below
parallel [H: adjacent stars](../high-deficit-adjacent-diameter-stars-2046/theorem.md),
§§1,3. We use no high-deficit sign, midpoint visibility of
arbitrary selected junctions, or assertion about the two
extremes of a marked junction supported by two pivots.

## 1. Which comparisons must be made together?

For no forks use the [diameter matching theorem](../pure-diameter-matchings-four-or-more-2057/theorem.md).
For at least one fork use G §1, which already allows arbitrary
adjacencies. The active sites, i.e. diameter endpoints, form a
strict polygon. Each fork has a block of consecutive leaves and
opposite singleton pivot; an ordinary component (one edge) has
two singleton blocks. Identifying opposite blocks gives the
h-cycle of components. There are z seams, one between the two
siblings of each of the z forks. Each jump on the h-cycle has
two opposed ordinary gaps, using the facing ends of consecutive
blocks. The third length exists and D<1.084, p<.172,
d≥√(1−p)>.909 and D≤√2 d as in G §1 under δ≤p.

Use B §2's notation. A cut is a unit pair between inactive sites.
Cuts cross every diameter and so cannot separate siblings. They
occupy pairs of opposite ordinary gaps. At each occupied jump
count the connected components of its cuts on their endpoints,
minus one; ℓ is the sum of these numbers (zero if no cuts).
The jump is called O if occupied, and if vacant it is F,S or E
according as the two cross legs have two, one or zero units.
The letters o,g,e count O,S,E jumps respectively. Use K for the
common closed unit disks at active sites, C_P for a supporting
arc at P, and J(T,P) for the geometric junction on K of two
successive supports. Call a position selected if it is a site.
An ordinary position means a selected arc position not on a cut;
a single has exactly one active unit support.

At an ordinary component keep its two incident jumps in the
same matching transversal, choosing the facing leaves of its
neighbors if needed. This is possible even if the neighbors are
both forks or if one or both of them have another fork neighbor.
At a fork retain that fork and keep just the **facing** leaf at
each neighboring fork, not the other leaf. Take arbitrary one-edge
choices at the remaining components. The two neighbors are
distinct, including when h=4. The order with these choices is

    … T P Q R … N U V …,    TN=PU=QU=RV=D.

At the fork P–U–Q we shall refer to the jump with gaps TP,NU
as its left jump. The other one reflects. Pair names also denote
lengths. Retaining both facing ends for the two incident jumps
keeps the actual ordinary gaps, both leaf arcs and the whole
pivot arc of this fork: the geometric transitions stay feasible
and unique by positivity and cyclic order of all arcs, G §1.
Its neighboring cut lists and arm lengths are unchanged.
The analogous statement applies at ordinary components. On a
single jump the comparison retaining just one diameter of each
of its components uses the two facing diameters. The incident
arcs may then be extended, but the junctions of that jump
are unchanged and the positions used remain on the correct arcs.

These are certificates for local comparisons, not simultaneous
restrictions of the counted set. In particular we neither
reclassify the sites formerly meeting a deleted leaf nor assume
retention of the literal second or third length in a comparison.
All pins, active and cut inequalities refer to the original
thresholds D,1,d. A position tested as a single keeps its one
named support; a tested ordinary junction keeps its two.
Extra seam junctions are treated explicitly below.

For a left jump meeting another fork write W for that neighbor's
additional leaf. Up to reflection and row exchange there are
just these two orders, lifted through any cyclic seam:

| form | first row | opposite row | facing role at T,N |
|---|---|---|---|
| parallel | W T P Q | N U | leaf, pivot |
| opposed | T P Q | W N U | pivot, leaf |

The legs in both forms are TU,PN. There is no system of leaf
choices required across a whole run. What must be checked is
the common charge on this jump and the two claims, if any,
on an individual site.

## 2. Polygon slots and strip charges

The following argument checks the deficit-free part of H §3
in the present labels. Use the polygon of active and cut
endpoints. The exterior-side comparisons and unit visibility
in A §2 require only the incident cut and active witnesses.
All ordinary sides have the same witnesses as in the facing
comparison; a seam has its common pivot. In a scan from a
pivot use the facing end of its mate block. At a cut use
the corresponding end of its unit block. The acute scan
across an intervening subunit polygon site strictly decreases
the next distance by [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md).
In particular at N the scan from T through P,Q gives
NQ<NP≤1, including when T is the facing end of the two
mates of N. Similarly scan past Q from V. Thus only the
ordinary legs can be active unit pairs. All side and two-step
bounds of G §1 still hold; in particular TQ≤d.

The two directed slots at each active site aim at its immediate
polygon neighbors. A slot from P toward Q counts a pair QL=d
when PL=1. Use A §2's rule: ordinary-to-polygon pairs use one
slot. Among polygon pairs outside strip internals and vacant
legs, passing pairs use the ordinary two-slot rule at a regular
component, except for the seam exception. To verify the latter
when the two forks meet, scan at Q past U toward N. The first
candidate is L, the immediate predecessor of U, either N
or the last cut endpoint before U. It is not unit to Q: for N
by the strict scan above, for a cut by its outer contact rule
(cross both split diameters). Thus no later candidate can
reach d. At L the reverse scan must pass P: when L=N, T
is the facing mate for this direction in both forms, and
a cut contact into P would likewise be needed to pass to Q.
Thus LQ=d requires LP=1 and is charged to P→Q. There is
no second passing slot on the other fork: the neighbor of
L toward U is at diameter from Q, and any active farther past L
in the scan from Q is strictly shorter than QL. In the opposed
form with L=N it is possible in the inventory that PN=1
supplies both QN=d and PW=d. These are distinct, charged to
P→Q and N→W respectively. QW<QN≤d by the same scan. With cut neighbors the only
candidate active neighbors of L are U and N; neither is unit
to Q.

At the ordinary slot pointing from P to the left the facing passing
target L would make its pair with the predecessor of P a
diameter (vacant) or a cut (occupied), not a d-charge. At
the slot from U toward L a passing target on the right
would have to pass both P and Q in the reverse scan from L.
This is impossible, since LQ≤d already and the scan has
entered the subunit interval. The reflected checks give all
the counterpart slots. In particular no slot has been added
because a supporting ray was clipped. These are the only
changes to A §2's scan.

All internal strip counts use just the two bounding diameters
and the cut lists: the ordered staircase, its two end contacts
per side and possible simultaneous-step losses are unaffected
by additional mates **behind** the facing ones. A cut endpoint
cannot be marked as its unit partner is within one of every
site. A reciprocal interior pair crosses all longer edges,
uses one opposed pair of ordinary gaps, and the cut and
vacancy debits are unchanged from A §2. Specifically at an
occupied end a reciprocal requires both arms strictly below
d, and end marks use their own strict arm losses. If both marks
and the reciprocal are present, the suppressed slots and the
wing bound at that end absorb the excess as in A §5. In a
saturated strip (one cut, intact arms and both d-legs) the
allowance for half a unit at each end follows **separately**
by A §5's saturation computation: the two arm targets are
the two actual cut sites; on the P side the target on the
P-circle is the ordinary geometric junction J(T,P) with
both active supports T,P, not an ordinary site for the
ledger. The extra mate is not another support; Q sees
this target within d by the scan. The seam height contradiction
uses only this singleton cut cell, P,Q,U. Even if both ends
use the same cut target, the saved slots are at distinct ends.
Nothing here asserts that opposite junctions cannot both
be selected in a vacancy.

## 3. Ordinary pairs and the local split tests

The junction and single locality of G §1 applies to the whole
polygon, not just a transversal. Its exact consequences at
two adjacent forks are as follows.

* A seam junction can tie among ordinary sites only to a
  position supported by its own pivot. For the ordinary gaps
  TP,NU put X=J(T,P), Z=J(N,U). A tie to X needs support N
  or U; a tie to Z needs support T or P. This uses the
  **facing** supports, not an arbitrary mate of either endpoint.
  In particular a junction of two pivots can have a tie to
  each seam, but these are different pairs, each on its own
  pivot's side.
* For two singles one needs opposite supports of the same
  component or the two ends of a leg. Indeed the two-way
  test of G §1 first restricts them to opposed blocks of
  one component or adjacent components; in the latter case
  each must face the common jump. A nonfacing leaf is incident
  only to its seam and its other jump. Thus in the parallel
  form the only across-jump support pairs are T,U and P,N,
  one leaf and one pivot each; in the opposed form they are
  the two pivots T,U or the two leaves P,N.
* In using a pivot list we need the correct **half**. In
  the P,Q,U frame of G §2 the bisector W₀ and both radial
  steps are unchanged. A P-position except the seam
  junction sees Q,U within d and sees the other pivot
  endpoint J(U,V) strictly within d by G §1: the opposite
  gap QR has neither of its possible supports T,P.
  Thus its ties on C_U are on the left; the separate
  seam rule is G §2. Likewise a T-single, seeing P,Q,U
  within d, is strictly within d of the two radial steps
  and J(U,V), so its ties to U-singles are strictly on
  the left wing, past UP toward UT. This also applies if
  T is a pivot. For the flank at U the target L has
  LU≤d, LP≤1, LQ≤d by §2, exactly the bisector hypotheses.
  Hence the strict half and the angular order relative
  to L in G §2 persist. The same statements hold in the
  frame of the other fork. All seam pairs at a selected
  W₀ use its one separate single credit; no side also
  counts that single.

On the left use the lists on C_P and the left portion of C_U.
The preceding checks give exactly the three slots and common
opposite participant of A §4. The basic two inequalities A (2)
and their sole exception use the four local bounds and the
seam. In particular if a vacant left end requires the
four-charge test G §3 it uses the two facing diameters TN,PU,
the other leaf Q of the current fork, X, the seam junction
and the actual U-position: neither N nor T is required to
have a unique mate. Equivalently retain just this fork and
the facing diameters as in §1. No use is made of whether the
far sibling of the neighboring fork was selected in **another**
comparison. The basic bound 2+m per side, with m counting
only its own ordinary singles, follows as in A §4.

The assignments from A §2 also persist. In particular on
O the two support edges of an ordinary pair across a leg
cross the cut, putting the two positions on the same side
of that cut. They cannot give a d-pair there, by A's
ordinary-pair test. For vacancies the baseline product
comparisons, F obstruction, and forward and reverse S tests
are local to the facing configuration. Clipping preserves
their angle bounds. For a two-single request the crossing
rule would require the charged single to lie on the far
side of the other d-leg. At the fork this would put a
P-single toward T from PU, forbidden by clipping, or a
U-single toward Q from UP, forbidden by the strict wing
test for its T-single partner just proved. Thus between
two forks such a two-single **request** is impossible. This
does not exclude a special already covered by the jump.
One-junction requests go to the end of the participating
single, and common opposite-junction pairs need be assigned
at most once, just as before. A clipped end may therefore
use the same overestimate by all its opposite pairs as in
A §§4–5, with the stated omission at a unit TU with PN<d
and the already-paid special omission of B §3.

## 4. Marks, spare ownership and transfers between two forks

For an inactive pin with no diameter or unit neighbor use A §2's
marks on the intermediate d-neighbors. Each is strictly exposed
by this pin. Each active support of a marked ordinary position
requires one of its own mates as an extreme: otherwise its
distances to both extremes would be unit, making three common
circle points. No pivot itself is marked, since its two leaves
have just their seam junction as a possible common unit partner.
An active leaf mark and a possible pivot receipt are covered
by A §5 even if its incident ordinary jump is now with a fork.
The split geometry uses the original arcs, not replacement
of a central arc by one chosen radial step. A marked single
toward E or O inserts in the facing gap as in A §2 by clipping
or by its pivot wing. Strict arm loss, strict leg shortening
and blocking of the opposite flank all use those actual
bounds, not the identity of another mate. The seam junction
is never marked.

### A common marked junction

As before there is at most one marked junction at E. If the
opposite junction were also selected, the exterior projection
and the d-lens comparison of A §2 would give a distance greater
than d between ordinary sites. The marked site itself is
exterior across the facing opposite gap by insertion into
the active polygon and the two unit edges crossing the
disjoint opposing diameters. This gives the same opposite-slot
suppression as in A §2. A marked single toward that E and an
incoming transfer there are both impossible when the marked
junction is present.

Charge a junction mark touching one fork to that fork as
in B §3. On a jump **between** forks choose one of the
following owners, exactly once:

| support types of marked junction | owner | payment |
|---|---|---|
| pivot and leaf | pivot end | Z rule of B §3 |
| two pivots | either end | Z rule of B §3 |
| two leaves | either end | X rule of B §3 |

In the first two rows label the owner at U. Then the
junction is Z, and exteriority suppresses the T flank
on P-singles. There is no X, and the seam junction is
strictly nearer T than U is. Thus the two left slots
on the leaf list cost at most the number of P-singles,
saving one; the empty list case also pays a simultaneous
leaf mark as in B. This needs **no** specification of
which leaf is the other extreme of the marking pin, even
at two pivots. In the last row the marked site X has
two leaf supports with unique mates N,U. The pin is at d
from N,U,X. If both legs are d the repeated-participant
obstruction B §1 applies literally; for at most one d-leg
the special using the owner's opposite single is already
paid by E, with any one request for two specials sent to
the nonowner. This is exactly B §3. A simultaneous use of
the marked junction at the other end as an ordinary list
member is allowed: the nonowner uses A §§4–5 with no
junction **mark** payable there, counting its own actual
ties and possible seam slot. There are no restrictions
on which ends receive other marks on their other jumps.

### A demand across E

The only split demand is the marked-leaf-single row of
A §5. Work from P toward the neighboring fork. Its single
B₀ satisfies

    PB₀=1,   B₀T=d,   UT<d,

and the marking pin Y satisfies YB₀=YU=d. Both ordinary
junctions X,Z are absent. A reciprocal cannot use this E:
it would separate T and P while having to cross both B₀T
and B₀P by the d-lens argument of A §3.

Two demands on this jump can only use its two facing
leaves. In the opposed form they are P,N. The marking
disks would expose both B₀ in NU and the N-single in TP.
Scanning at B₀ from P to T past the N-single (acute since
TP≤d) gives B₀T<d, as in A §3. In the parallel form they
are P,T. The second demand gives PN<d. The exclusion of
the alternative special in A §3 works in both directions:
from the first demand it leaves only a P,N special,
from the second only a T,U special. Indeed that test
uses the exterior position of the sending single past
NU, the cyclic order on ∂K, and the acute scan through
that visible position. The neighboring fork's extra
leaf changes none of them. Thus there are no d-legs
or specials in the two-demand parallel case, and both
units are available, one for each sender.

For one demand use the first spare on E after paying
its d-legs and specials. Unless PN=d and the P,N
special occurs there is such a spare: the other
special is excluded by the same scan, and UT<d.
Otherwise, following A §5, send one unit to the end
T,N. Write C for the receiving N-single. Then

    B₀C=d,   UC<d,   NB₀≤d,   PN=B₀T=d,    UT<d.             (1)

Indeed B₀ is the extreme P-position toward this jump,
so is the participant of the special. If UC=d, C and
Y would be distinct common d-neighbors of U,B₀, at
mutual separation √(4d²−UB₀²)>1, impossible.
The nearest position in the N-list is C by the product
test. Check both possible recipients explicitly:

* In the opposed form N is a leaf and B₀ is supported
  by a leaf. This is the first receipt row of A §5 at
  the neighboring fork. Its N-list misses the flank U
  by (1) and extremality. A pivot single marked toward
  this jump would shorten PN. A marked N-single would
  have to be C with its pin also tight to T. Such a
  pin and B₀ would be two common d-neighbors of T,C
  at distance greater than one. Thus there is no such
  charge, and the unused flank pays the receipt.
* In the parallel form N is the pivot, T its facing
  leaf and W the nonfacing leaf. This is the second
  receipt row of A §5. C lies on the wing toward P
  from NT by the strict wing test above. It misses
  the flank U by (1), and that wing cannot repeat in
  two opposite ties by A §4. No facing-leaf single
  can be marked there since PN=d. A marked pivot
  single would have to be C. If its pin is tight
  to T the same two-circle obstruction applies.
  If tight to W, use the separate cone test cited
  in A §5 (the second extreme case): B₀C=B₀T=d,
  B₀W≤d since B₀ is an ordinary P-single, B₀N≤1.
  More explicitly, from C the rays to T and W
  are on the same side of CN and each makes angle
  greater than acos(d/2) to CN. The rays to B₀
  and the putative pin are within that half-width
  about CN by their N-distances ≤1. Both see T,W
  within d, so the angular distances to the two
  leaf rays are acute and vary strictly together.
  The pin cannot see W at d and T within d while
  B₀ sees T at d and W within d. Thus the remaining
  pivot-side budget pays the receipt, also if T
  itself is marked, as in A §5.

In either row the sender is genuinely supported at a
leaf and has its unique mate U. All inequalities involving
the other fork are actual contacts or the original
threshold bounds; no nonfacing mate was silently dropped
from a marking test. The two end labels interchange on
reversing the comparison. In particular the recipient
cannot send back along this jump.

## 5. Global sum

Use B §4 unchanged at regular components, orienting marks
on regular–regular jumps consistently around the cycle.
A regular vertex still receives at most one junction mark.
All its needed comparisons retain both neighbors at once,
as in §1. The two-receipt test therefore still applies
when needed. No charge transfers through a regular vertex
to a different jump. On jumps with exactly one fork the
same arguments use the unchanged regular end and the
individual fork side checked above. On jumps with two
forks §4 covers every new mark owner and either direction
of demand. Opposite sides of a fork use disjoint
obligations: separate leaf and seam slots, separate halves
of the pivot singles and separate charges for its two
flanks. A selected midpoint has exactly its dedicated
unit. Each common-jump mark, reciprocal, saturation
or demand has been assigned independently of the order
of processing. Hence runs can close cyclically, even at
h=4 with no regular component.

For completeness, let c count cut endpoints, a the
number of missing cut arms (out of four per O), s the
ordinary singles, j the ordinary junctions other than
seams, ε the selected seam junctions and t the interior
pins. The count and budgets are B §2 and §4:

    n=2h+z+c+s+j+ε+t,
    μ(1)=2h+c+o−ℓ−g−2e−a+s+2j+2ε,
    μ(d)≤ c−o+a + 2t + g+2e + 2(h−z)+4z+s.

The last line counts strip internals, pin allowance,
vacant-jump units, regular components, the two sides of
every fork and the singles. It sums with μ(1) to at most
2n−ℓ as claimed. This argument is analytic, with no new
finite enumeration required.
