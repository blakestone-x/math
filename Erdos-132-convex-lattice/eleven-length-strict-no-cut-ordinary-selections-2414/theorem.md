# A forced first low label on strict no-cut forests

Let $n\ge23$ distinct planar sites realize **exactly eleven**
distances. Normalize the two largest to $D>1$ and one. Write
$p=D^2-1$ and let $m$ denote the minimum distance. Suppose:

* the diameter graph is a forest with $h\ge4$ nontrivial components;
* no two diameter-graph isolates are a unit apart (no cuts);
* $m<w=\sqrt{D^2-1/4}-\sqrt3/2$;
* there is **no selected shared seam**: no isolate is at unit
  distance to two distinct diameter mates of one vertex.

**Theorem.** Two distinct distances each occur on at most $n$
unordered pairs.

The last hypothesis is explicit, not deduced here. The local tests
concern positive jumps. The proof passes from them to arbitrary
cyclic arrangements of these components, including consecutive
single edges. This is not an assertion for arbitrary palettes,
forests with selected shared seams, or occupied cuts.

## 1. Rank and site inputs

All-star forests (including single edges) already satisfy the
conclusion by [2086](../diameter-star-forests-all-deficits-2086/theorem.md).
Take a nonstar component and suppose fewer than two distances
are rare. The diameter is rare by acyclicity, so every other
distance is rich. Write these in increasing order as
$\lambda_1=m<\cdots<\lambda_9=d<\lambda_{10}=1$,
calling the first nine low. By
[2199](../only-low-deficit-diameter-forests-2199/theorem.md)
$d^2>1-p$. By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
consecutive ratios are at most two, with the first squared ratio
at most $2+\sqrt3$. In particular $m\ge1/512$, and the **eight**
successive steps between the nine actual low labels give
$$
          (1-p)/4^8 < d^2/4^8 \le m^2 < w^2.                   \tag{1}
$$
This pins the first rank from both sides, in contrast to a lower
bound of $w^2$ on a different class of configurations.

Use the original rolling diameter list and the geometric inputs
of [2391 §§1–2](../eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md)
(main `8fdfa46983bea58546503026f8b27712b4ebd19a`).
We use **not its weak-minimum conclusion**, but its geometric
labels and placement formulas with the following checks. The
component order, active unit possibilities and double supports
come from [1867](../second-distance-occupancy-defect-1867/theorem.md),
[1964](../diameter-matching-support-budget-1964/theorem.md)
and [2255](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
Blocks of original diameter edges have one endpoint advancing
at a time. At a jump $(W,R)\to(N,S)$ between blocks, both
advance; $WN,RS$ are low and $WS,NR$ the only possible active
unit marks there. Nonadjacent blocks have only low cross pairs.
A shared-mate chord is low because its endpoints are on the same
side of another component's diameter, so a length at least one
would force two cross-component diagonals summing to more than
two. These facts do not need $m\ge w$.

The ordinary jumps each consume at least $2\arccos(1/D)$
of the half-turn by exchanging heads. Hence
$p\le\tan^2(\pi/8)<.172$. In particular $D/\sqrt2<1$,
so all active unit disks have common interior. Each isolate has
at most two unit supports. A double support selects a side of the
retained active polygon (only strictly intermediate mates in
fans suppressed), at most once per side. Besides the ordinary
sides these sides are shared-mate chords. Instead of excluding
the latter selections by separation as in 2391, here we exclude
them **by hypothesis**. Thus the diagram rules there are
unchanged. Isolates selecting different sides are distinct;
each has low distances to all other sites except the two named
supports by the no-cut hypothesis and the support bound.

## 2. Local exclusions in the strict range

Use $F_j,A_j,B_j$ for jumps with $0,1,2$ missing crossed marks
respectively, and $j$ selected ordinary sides. We prove the
following local restrictions under the inputs of §1.

1. $F_2$ cannot meet a multi-edge block. Across a single edge
   it requires $B_0$ at the next jump.
2. $A_2$ requires $B_0$ across a single edge.
3. $F_1$ across a single edge excludes $F_j,A_1,B_2$ at the
   next jump.

Here "across" may be in either direction. The diagrams in
[2391 §§2–4](../eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md)
give precisely the following tests, now with (1).

| Case | Tested configuration | primary anchors | further sites |
|---|---|---:|---:|
| 0 | $F_2$ and an inward edge in a multi-edge block |7|16|
| 1 | $F_2$ across a single edge from a mark or selection |7|16|
| 2,3 | $A_2$ with such a neighbor, both end choices |7|16|
| 4 | $F_1$ opposite a fully marked jump |7|16|
| 5,6 | $F_1$ opposite $A_1$, same new active used by its mark and selection |7|16|
| 7,8 | as above, different new actives |8|15|
| 9 | $F_1$ opposite $B_2$ |7|14 plus both missing active centers|

For case 0 the inward edge is the actual adjacent original edge,
even if it uses an intermediate leaf. For cases 1–9 the two
blocks on either side of the central single edge are different
and nonadjacent since $h\ge4$; hence their mutual active
distances are low. In cases 1–3 a jump other than $B_0$ supplies
the unit contact to the central edge by a marked new active or
an actual selected isolate. In cases 2–9 the central endpoints
admit no extra diameter contact. An unmeasured fourth component
supplies two distinct auxiliary sites at mutual distance $D$,
low to the central endpoints and measured isolates and at most
one to all anchors; in case 9 these are outside the two extra
centers too. These are exactly the roles needed by the circle
and spatial tests in 2391 §5. Extra supports on unused positions
are not prescribed. The continuous order comparisons used for
the two orientations of $A_2$ are the geometric ones from
[2359](../ten-label-double-selection-order-and-shared-palette-2359/gradient.md),
not an assumption on rank counts or on $m$.

For clarity the angular costs multiplied by $D$ use the same
$G=(9818/3125)D>\pi D$ and variables as 2391:
$$
\begin{array}{c|l}
 0&x+y+6\sqrt p+z+m\\
 1,9&x+y+6\sqrt p+2m\\
 2,3&\sqrt{x^2+y^2+2p}+6\sqrt p+2m\\
 4,5,6&x+y+z+v+4\sqrt p+2m\\
 7,8&x+y+\sqrt{z^2+v^2+2p}+4\sqrt p+2m\\
 9\ \text{(each extra center)}&a'+6\sqrt p+2m .
\end{array}
$$
Each cost is at most $G$: for two ordinary sides $x,y$ use
the difference of the directed diameters to obtain
$\sqrt{x^2+y^2+2p}$, equal to $x+y$ on a full jump.
Ptolemy gives $xy\ge p$, so other jumps pay $2\sqrt p$ each;
in 5,6 replace one missing side by the corresponding Ptolemy
lower bound, making the preceding jump cost at least $z+v$.
In the last line $a'$ is just one actual side. At least two
single advances exist in a nonstar, each paying at least $m$;
in case 0 the actual inward chord $z$ pays instead of one of
these. In all lines use a **lower** estimate for $m$ from
(1), never $w$.

## 3. Verifier changes and conclusion

The [checker](verify.cpp) uses the same primary boxes,
orientations, low contacts, circle, spatial and shared-bin
rules, arithmetic and depth limits as 2391 §§5–6. Here are all
changes to the rank and pruning inputs. Work throughout with
*squared* slots in units $2^{-34}$. For each primary box
enclose $D^2$ as before and set

* $\eta=\max(1/262144,\lfloor(2-\sup D^2)/65536\rfloor)$,
  where the floor means downward rounding on that grid;
* $U$ equal to the outward **upper** endpoint for
  $(\sqrt{D^2-1/4}-\sqrt3/2)^2$.
  
Both are valid by (1); the old lower estimate involving $w^2$
is removed. We reject if $U<1/262144$. The forward
multi-interval test, including for auxiliary and extra-center
slots, now uses $\min(b,U)$ instead of $b$ for its very first
stab when the current interval is $[a,b]$. Subsequent stabs
obey the old rule, taking at most $3.7321$ times the previous
stab at the second step or four thereafter, and at most $b$.
To justify the cap, the first interval requires some actual
rank at most $b$, and the first actual rank is separately at
most $U$. The capped value may fall short of $a$; continue
appending, charging any such bridging ranks. By induction when a
further stab is required, the previous one or two upper
bounds fall below what is required for that interval, so an
actual solution must use a later rank still at most $b$. The
ratio bound also applies. This argument allows shared endpoints
and shared demands. A strict input in (1) may be relaxed to a
closed bound by the verifier.

At the population test reject $\eta>U$; insert $[\eta,U]$
as an extra single-demand primary slot and rerun the sorted
interval test before collecting disjoint intervals. The slot
is always occupied by the same actual $\lambda_1^2$ even if
that pair is not among the anchors. It need not be disjoint
from any other demand. The forward component of the rank
enclosure uses the same first cap; the backwards pass is
unchanged. Thus lower bounds from disjoint slots, rank
intersection, and the final merged spatial cover still use
only true lower bounds on the minimum. The new augmented list
has at most 20 slots, so even adjoining all eight spatial
contacts fits the 36-slot buffer. Neither adding the interval
nor increasing a lower bound changes any site-incidence test.

Run

```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```

The [replay](replay.txt) has zero open boxes in all ten modes.
This proves the three local restrictions above, not an
assumption that a positive jump always occurs.

To pass to the full configuration, let $\beta$ count multi-edge
components and let $a$ count all diameter endpoints. A block
of $e$ edges has at most $\max(0,e-2)$ internal unit marks
(one per change of advancing row). With $b_J$ missing marks at
jump $J$, at most $a-\beta-\sum b_J$ active unit pairs occur.
By no cuts at most $n-a+\sum j_J$ other unit pairs occur.
Richness forces
$$
                        \sum_J(j_J-b_J)\ge\beta+1.
$$
Partition the jumps into $\beta$ segments between successive
multi-edge blocks, taking the whole circuit if $\beta=1$.
In each segment assign each positive jump other than the last
position to its immediate successor across a single edge.
By the local rules $F_2$ and $A_2$ require $B_0$ there;
$F_1$ can only face a negative score (use also rule 2 in
reverse). The receivers are distinct and cannot be donors;
their deficits pay all assigned scores. The last position
cannot be $F_2$ by rule 1 and contributes at most one. This
includes a segment with no intervening single edges, which
contains exactly one jump. The resulting upper bound $\beta$
contradicts richness.
