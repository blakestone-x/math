# Forks and hinges on the same diameter cycle of components

Let the entire diameter graph of n distinct planar sites have h≥4
nontrivial components, consisting of f paths on three vertices
(forks), z paths on four vertices (hinges), and h−f−z single edges
(regular components). Arbitrary isolated sites are allowed. The
cycle here is the order of components, **not** a cycle of diameter
edges. All orders and all cuts are allowed.

Normalize the three largest distinct distances as D>1>d, put
p=D²−1, δ=1−d² and write μ for multiplicities of unordered pairs.
Use ℓ for the cut-component excess in §1.

**Theorem.** If δ≤p and μ(1)>n, then

    μ(1)+μ(d) ≤ 2n+z−ℓ−k,                                  (1)

where k counts hinges satisfying at least one of the saving tests
of [L §5](../adjacent-diameter-hinge-account-2146/theorem.md),
at most once per hinge. In particular k can be replaced by zero.
No fork is counted in z or k.

This is an accounting statement, not an unconditional claim of
minimum rarity. We use:

* [L: the hinge account](../adjacent-diameter-hinge-account-2146/theorem.md);
* [B: the adjacent-fork account](../low-deficit-adjacent-diameter-forks-2083/theorem.md);
* [A: one fork](../low-deficit-single-fan-diameter-2064/theorem.md)
  and [G: its geometry](../low-deficit-single-fan-diameter-2064/geometry.md).

For z=0 use B or, in the absence of forks, [2057](../pure-diameter-matchings-four-or-more-2057/theorem.md).
For f=0 use L. We treat f,z≥1, isolating all changes to those
local proofs.

## 1. Actual geometry and incidences

The active sites are the diameter endpoints. The order on the
strict active polygon consists of opposite blocks, one pair per
component. A fork p₀–u₀–q₀ has a block of leaves p₀,q₀ and its
opposed pivot u₀. A hinge P–U–Q–V has blocks P,Q and U,V.
As in L §1 and B §1 any other component has its two blocks on
the two intervening chains by crossing all three or both diameters.
A transversal of one diameter per component gives the matching
order. Hence opposite blocks are h positions apart. We call each
pair of opposed gaps between different components an ordinary
jump. Within-block gaps are seams. All h jumps have two facing
diameters; their four endpoints determine the two legs across the
jump.

For a comparison at just one component keep the whole component
and one facing diameter in each neighbor. The choices are
independent even at h=4. Use G §1 at a fork, L §1 at a hinge
and the matching transversal at a regular component. The
bounds on active sides and two-step chords are ≤d, by the
matching for sites of different components and the strict
scan for sites on one row. We have D<1.084, p<.172, D≤√2 d
and d>.909. In these local restrictions d always bounds the
original subunit lengths; we never need it to be attained in a
restriction. The existence of the third length in the original
set follows from the matching transversal.

All active unit-disk arcs in their common intersection K are
positive and ordered. Indeed at a hinge L §1 uses only the four
active sites of that hinge and the unit bounds to unrelated
sites. At a fork the seam formula of G §1 has the even simpler
comparison: any other component is within one of the two leaves
and of their pivot. At a regular component use the radial step.
Thus all the unit-scale witnesses, strict seam junctions, and
ordinary junction locality of L §2 and B §3 hold together.
The only active unit possibilities are jump legs and hinge
diagonals PV. In particular the two leaves of a fork are strictly
closer than d, by the same scan as at a hinge.

Use the polygon of actives and cut endpoints, a cut being a unit
pair of inactive sites. Each cut crosses all diameters, so it lies
on an ordinary jump. Let o be the number of occupied jumps O, c
the number of cut endpoints, a the number of missing outer unit
arms among four per O, and ℓ the sum over O of the component
count of its cuts on their own endpoints minus one. Vacancies
with two, one or no unit legs are F,S,E, with g,e counting S,E.
The other inactive sites are the s singles (one unit support),
j ordinary junctions, ε seam junctions and i pins (no unit).
All these supports are active since cuts were removed from these
four classes. There are no ordinary junctions on O. With u and χ
counting hinges with PV=1,d respectively, the strip count of
L §1 gives

    n    = 2h+f+2z+c+s+j+ε+i,
    μ(1) = 2h+c+o−ℓ−g−2e−a+s+2j+2ε+u.                     (2)

## 2. Interior and boundary of the panels

Each hinge has L §2's two outer panels and its own inner lists.
Each fork has B §3's two panels. Its bisector position W₀ has
a separate single allowance if selected. G §2 applies here:
the only possible ordinary tie there is to its own seam, and
W₀ has no d-flank or mark. Indeed other lists not on its own
pivot see the pivot within d and the two leaves within d except
possibly one at unity, unless the site is the seam itself.
For a polygon flank at the pivot use the facing mate: the flank
target sees this mate within one and the other within d by the
scan or cut crossing. Thus the strict bisector comparison has
the same hypotheses also for a target belonging to a hinge.
These partitions still use every single allowance exactly once.

For the new boundaries spell the hinge on the right-hand side
of its own frame, and reverse the rows as in L §2. Thus
p₀=V, u₀=Q, q₀=U, with the extra leaf P joined to q₀.
The two rows across a neighboring **fork** are exactly

| form | first row | other row | neighboring fork |
|---|---|---|---|
| parallel | w t p₀ q₀ | n₀ u₀ P | t–n₀–w |
| opposed | t p₀ q₀ | w n₀ u₀ P | n₀–t–w |

The facing neighbor is t,n₀, with legs tu₀,p₀n₀.
These are L §2's rows with the far leaf l absent, not with
a new gap inserted next to a facing support. Reversing the
description instead, they are B §1's rows with the extra
leaf on precisely the hinge side. Only the other boundary
of the neighbor differs. For comparisons involving both sides
of the same fork its own whole arc picture is obtained by
retaining that fork and one facing diameter at each neighbor.
In particular neither pivot half borrows the other half's
positions or the W₀ credit.

The polygon scan of L §2 applies unchanged. In its words a
fork has one single step between simultaneous steps, a hinge
two unlike single steps. There are still no two identical
successive single steps or four successive single steps in a
component. Thus besides internal pairs, diagonals and the
regular two-slot rule, only the leaf XZ and inward XYZ passing
uses there (or reflected ones) remain. The latter must belong
to a hinge and is paid only inward. At the fork the leaf use
is B §2's one-slot exception and there is no inward passage.
An ordinary-to-polygon contact uses one directed slot, with
the flank order just checked. No target can pass beyond the
first subunit.

The exposed arc lists of both panels use only their designated
halves and the facing ends. On the hinge side the far leaf P
clips the pivot u₀ below its bisector; it does not clip its
outer half. On the fork side the other mate w has no second
mate itself, so at that end the original G §2 bisector and
radial steps apply literally. For two singles across a leg,
a tie involving a pivot still needs its corresponding outer wing by the strict radial
test of L §2 or B §3: an opposite single sees both mates and
the pivot within d, and the remote seam endpoint at the hinge
or remote ordinary endpoint at the fork strictly within d by
locality. This rules out two-single requests to either panel.
Junctions require support at the facing opposite gap; a seam
requires its own pivot. A shared junction can occur on both
panels for different ties, never as an extra single credit.

## 3. Single ownership at a mixed jump

Strip internals, pin charging, reciprocals and the vacancy
specials are those of L §3. They use the actual facing bounds
and cut lists. In particular a saturated strip still charges
half at each end, with the test against the seam using the
facing leaf, its other-side mate at the pivot, and the actual
cut targets. Extra mates behind those facing bounds are not
used. The fork pivot is unmarked by A §2 (both its leaves
would require common unit witnesses at the two extremes);
the hinge pivots are unmarked by L §3. No seam junction is
tight at a pin. A leaf has exactly one mate at either end
of the mixed jump.

In the table of §2 write X=J(t,p₀) and Z=J(n₀,u₀).
At E the following is the complete ownership table for
a marked ordinary junction and for the only possible
excess demands:

| form | X marked | Z marked | possible leaf senders |
|---|---|---|---|
| parallel | either end | either end | p₀ and t |
| opposed | fork at t | hinge at u₀ | p₀ and n₀ |

At a mark with a pivot support choose a pivot end, using
the Z payment of L §3 or B §4, which only needs exterior
suppression and never a specified mate at the other pivot.
For two leaf supports both mates are unique, giving exactly
the two extremes required by the X payment. If two specials
compete for one request with a marked junction, request on
the nonowner. It pays no mark and still uses its ordinary
list. The two mark columns are alternatives, not simultaneous
uses, since any such mark excludes the opposed junction.

For an E demand the sender is a marked leaf single paying
both a flank and the seam slot. In the opposed form the
two-sender possibility is excluded by the acute scan past
the other exposed single. In the parallel form two senders
force both legs below d and exclude both specials, so receive
one jump spare each. Neither form allows a demand with a
reciprocal or a marked junction. For a residual single-demand
transfer in either direction the opposite leaf (opposed)
or pivot (parallel) is the receiver. In the first case the
unused flank pays and a competing mark fails the two-circle
test of B §4. In the second, the receiver is beyond its
facing mate, misses its flank and cannot repeat in two ties.
The cone test of L §4 needs that the marked sending single
sees the other mate of the receiving pivot within d. That
mate is w at the fork or q₀ at the hinge: the required
bound holds because the sender has only its named support,
regardless of q₀ having an extra mate P. Thus no extreme
identity is assumed for a pivot mark. The receipt fits even
if the receiving side's own leaf is marked. These are exactly
the two directions in L §4 and B §4.

All regular components retain their two incident comparisons
simultaneously as in L §§1,3–4. Direct regular-to-regular
junction marks forward and assign each regular-to-nonregular
mark to the nonregular end. This is consistent with the table
above; a mixed jump has no regular end. All payments use the
actual positions and marks, not a multiplicity applied to a
smaller set.

## 4. Savings and sum

At a hinge the tests of L §5 still apply. The center is
unchanged. At the outer panel all inputs to its saving
calculation have just been checked, including the possibility
of a mark paid on the other side. Specifically in the spelling
of L §5, a tested before-radial single C is strict at pins
and cannot be a receiving single. Its strict comparisons are
against its own V-list and against N if VN=1. Here N can be a
cut endpoint or a facing endpoint of a fork; PY≤d at those
targets by the scan or cut order, and the order VP,VQ,VJ′,VY
is the same as at a hinge neighbor. These statements use the
actual facing edge and its polygon rays, not the next leaf
beyond it. Hence a side can pay its center overrun or save
one unspent unit as in L §5. The fork center neither provides
nor needs any of this saving.

The strip, pin and vacancy allowances sum to c−o+a+2i+g+2e.
Regular components, fork panels and hinge panels get respectively
2(h−f−z), 4f and 4z before singles. Hinge centers get 3z−u−χ
before singles, with χ separate diagonals. The single units
total s including the separate fork bisectors. Thus

    μ(d) ≤ c−o+a+2i+g+2e+2(h−f−z)+4f+4z+3z−u−χ+s+χ−k
         = 2n+z−ℓ−μ(1)−k,

by (2). This proves (1), including the numerical seam δ=p.
No higher-valence star or longer path is included. The proof
is analytic.
