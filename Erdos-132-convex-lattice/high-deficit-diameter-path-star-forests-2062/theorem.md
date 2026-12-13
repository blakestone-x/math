# High-deficit diameter forests with arbitrary paths and stars

Let $S$ be $n$ distinct planar sites with largest two distinct lengths $D>1$ and one, with unordered multiplicities $\mu$. Suppose the diameter graph has $h\ge4$ nontrivial components, each either a **path of any positive length** or a **star of any positive size**, together with arbitrary isolated sites. There is no restriction on component order. Write $t_j$ for the number of edges in component $j$, and $d$ for the third distinct length in decreasing order (it exists). Set
\[
              p=D^2-1,\qquad\delta=1-d^2 .
\]
An active vertex is a diameter endpoint. A cut is a unit pair with both ends inactive. As below, each cut joins one pair of opposed open gaps between active blocks. Let $\ell$ be the number of connected components of cut edges on their participating sites minus the number of occupied gap pairs. This is nonnegative, and zero in the absence of cuts.

**Theorem.** For $\delta\ge p$ and $\mu(1)>n$,
\[
       \boxed{\ \mu(1)+\mu(d)\le 2n-\ell-
                       2\sum_{j:\,\text{star}}(t_j-3)_+ .\ }     \tag{1}
\]
Here a path of one or two edges may also be called a star; its correction is zero. In particular under the high-deficit hypothesis there are always two distinct lengths occurring on at most $n$ pairs each. This follows from (1) if the unit length is rich, otherwise from the unit length directly, since the diameter of a forest occurs fewer than $n$ times.

The central issue is **overlap**. A path with $t\ge3$ edges has $t-2$ consecutive windows of three edges, usually sharing vertices and slots with neighboring windows. We assign a private degree budget to each selected seam junction, prove that an interior pivot mark uses only unused slots, and handle the equality case in which two windows request the same $d$-target twice. The [local tests](local.md) and [ordinary interface checks](arms.md) are parts of the proof. We do not claim the result for general caterpillars with extra leaves, for cycles, for fewer components, or for lower deficit.

### Inputs and abbreviations

* **Base**, [2000](../high-deficit-pure-matching-cuts-2000/theorem.md); **M**, [2008](../high-deficit-diameter-matching-with-cuts-2008/theorem.md);
* **F1**, [2025](../high-deficit-single-fan-diameter-2025/theorem.md), with [angle guards](../high-deficit-single-fan-diameter-2025/angles.md);
* **A**, [2046](../high-deficit-adjacent-diameter-stars-2046/theorem.md);
* **H1**, [2054](../high-deficit-one-diameter-hinge-2054/theorem.md), including [G](../high-deficit-one-diameter-hinge-2054/geometry.md) and [E](../high-deficit-one-diameter-hinge-2054/equal.md);
* **S**, [2059](../high-deficit-separated-diameter-hinges-2059/theorem.md).

Only the indicated local proofs, not their conclusions for the original graph classes, are used on longer paths. In particular a matching restriction is never used to infer a multiplicity bound on the full set.

## 1. Blocks, levels and supports

First assume every nontrivial component is a path. Active vertices are strictly exposed by diameter disks and disjoint diameter edges cross by strict diagonal sums. Write a component in path order $v_0,\ldots,v_t$. Its evens form one block in the active polygon, its odds the other, in increasing order in both rows after reversing the path if needed. Indeed any outside diameter crosses every edge, so the two parities lie on opposite sides of it. A pair of intervening same-parity vertices two steps apart in the path are consecutive in the polygon: any other vertex in the short chain of mates at their common pivot would need a diameter edge crossing both spokes, impossible there. More explicitly, the mates lie in angular order about the pivot, in an arc of width at most $\pi/3$ at distance $D$. The open chain between them away from the pivot is on the outer side of their chord; a vertex there has no endpoint available for a diameter crossing both spokes, since on the two complementary chains the crossing requirements are opposite. Sharing a spoke endpoint other than the pivot would put the intervening vertex in the same component and hence, by parity, on the opposite side of the chosen outside diameter from the two mates. But the chain of the two mates avoiding the pivot is wholly on their own side. Sharing the pivot is impossible by degree two. Thus the two blocks are consecutive strings; both run the same way by crossing of disjoint path edges. For a one- or two-edge component orient the nontrivial block in increasing order directly.

Retaining one edge per component shows the blocks occur in two repeats of the same cyclic component order, since in a strictly convex diameter matching each mate is opposite in the order. The opposed open gaps between successive components form an **ordinary jump**. At each end the two facing vertices are joined by a diameter, the first or last edge of that path. The $t-1$ gaps within the two blocks are the **seams**: at pivot $v_k$, $1\le k<t$, the seam joins $v_{k-1},v_{k+1}$ in the other row. In particular there are no additional slots between repeated occurrences of a pivot.

On a matching transversal the normal sums of [1926](../diameter-matching-circumradius-barrier-1926/theorem.md) give
\[
 D\cos(\pi/(2h))\le1,\quad D\cos(\pi/h)\le d,\quad
 D<1.084,\quad D/\sqrt2\le d,\quad D^2<1+d^2 .
\]
As in [2043 §1](../high-deficit-separated-diameter-stars-2043/theorem.md), the two-step terms are below one by the [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md) strict scan away from a mate. This proves existence of the original $d$, without a rank-preservation premise. The same scan from the ends of a mate block gives full active side and two-step lengths $\le d$: for a pair in different components take a transversal retaining both vertices, and for a pair on a common row of one component the scan from a mate always has at least the intervening $h-1$ other blocks before reaching that row again. In particular every seam is strictly shorter than $d$.

In the scan at an active vertex, to either side outside its diameter block only the immediate next active vertex can give a unit. The reverse scan shows that between components this requires the two facing endpoints of an ordinary cross leg. Within a path the only candidates are
\[
                    g_i=v_i v_{i+3},\quad 0\le i\le t-3.        \tag{2}
\]
Pair names also denote lengths. For each $i$ call $P=v_i,U=v_{i+1},Q=v_{i+2},V=v_{i+3}$ its window; $g_i=PV$. Define $u,\chi$ as the respective numbers of these diagonals at one and $d$ and $r=u+\chi$.

Let $A_0$ be the full active set, $F$ its complement, $K$ the intersection of closed unit disks at $A_0$, and $C_W$ the arc supported by $W$. A selected position is a site of $F$ on the arc. The junction at pivot $v_k$ is denoted $J_k$ on the seam between its two mates, **not** on the arc supported by the pivot. By [local §1](local.md) these junctions are transverse, strict at every other active center and if selected are not cut sites. Write $\sigma_k=\mathbf1_{J_k\in S}$, $\sigma=\sum\sigma_k$ over all paths and interior pivots. Then $\sigma_k+\sigma_{k+1}\le1$.

Every unit support arc is positive: a vertex neighboring a pivot has the transverse junction; on an isolated edge use the radial step to the mate, and at a two-edge pivot use the step to either leaf, with squared distance to the other leaf $(D-1)^2+|v_0v_2|^2/D<1$. Thus the positive-arc order of 1926 holds with just two tight constraints at a junction. At an interior pivot with further vertices on both sides (indices $2\le k\le t-2$), both neighbors of the pivot in its **own row** cut its arc strictly into the central interval between its two mate rays. For instance in G §1 at center $Q$ the disk at $P$ gives $\theta\ge\theta_0>0$ from $QU$ toward $QV$; the disk at the next vertex after $Q$ gives the reverse strict bound. The bounds really refer to the same short interval since all rays make acute angles to both mates by the unit disks at those mates. At a terminal pivot ($k=1,t-1$) only the wing of the terminal ordinary arm can remain outside the central interval. A fork has both terminal arms. A terminal leaf of a path of at least two edges has the clipped arc of F1.

**Restriction convention.** Use any matching transversal on the active set together with $F$. Counts always refer to the full set before deletion. Each geometric matching comparison requiring a literal unit retains such a unit: for the [1963](../matching-junction-locality-1963/theorem.md) common-support test keep the named support and the two tested sites; for an empty jump's exterior or separation test with a selected junction keep the two facing edges (thus its supports); and for the consecutive-full-jump test of 1926 retain the two full jumps, so all four legs are still units. A selected junction persists as that transition in the restricted intersection by feasibility and positive arcs. The third rank there is $d'\le d$, equal to $d$ whenever any tested $d$-pair survives. Common-support locality applies at threshold $d'$, missing legs are $\le d'$, and the consecutive-full-jump exclusion holds at all radii in $[d',1]$. The other uses of transversals need only the normal sums, diameter scans, radial steps and elementary angular comparisons with the given bounds $D,1,d$. Even if no unit survives, an ordinary radial step is strictly feasible in a matching with all nondiameters at most one by strict convexity. We do not presume survival of a unit in **every** transversal for arbitrary paths.

## 2. Polygon pairs and the exact account

Use $C$ for cut sites, $E$ for other inactive sites with a unit neighbor, $I$ for the remaining sites, $B=C\cup E,\ \mathcal H=A_0\cup C$. Lower-case $c,e,i_0$ denote sizes of $C,E,I$. Every $I$ site sees the entire set within $d$; every $E$ site sees all of $F$ within $d$ and has either one active unit partner (single) or the two at a junction.

Cuts cross every disjoint unit and every diameter by the half-lens test of Base §1. Thus they never enter seams; they join the two open gaps of a single ordinary jump. Use **occupied** when that jump has cuts and **vacant** otherwise; independently use **empty**, **retained**, **full** when zero, at least one, both of its two active cross legs are units, respectively. Occupied implies empty. The opposite cut lists and their unit cells are the staircase of M (3). Its only possible outer unit contacts are from the bounding vertices to the first and last opposite cut sites: any exposed inactive unit edge crosses every disjoint diameter by diagonal sums, then crossing the other cuts restricts its position. In particular a nonfacing endpoint behind a facing vertex would be blocked by that facing diameter. At an empty jump an ordinary junction if selected is exterior and visible, and at a retained one it cannot be a cut site, as detailed in [arms §1](arms.md). Hence at most one opposite junction is selected per jump, and an occupied jump's selected junction is itself a cut site by crossing.

Let $v$ count vacant jumps, $a$ missing outer contacts of occupied jumps, $f_{\rm tot}$ ordinary unit legs, $j$ ordinary junctions in $E$ and $l=\sum(t_j-1)$ the total number of seams. From the staircase count (one less edge than vertices per component) and the contacts just listed,
\[
 \begin{split}
 n&=2h+l+c+e+i_0,\\
 \mu(1)&=c+e+3(h-v)-\ell-a+f_{\rm tot}+j+\sigma+u .           \tag{3}
 \end{split}
\]

Give each active vertex $W$ two directed slots $W\to L$, one toward each immediate neighbor in the polygon $\mathcal H$. A slot can count a pair $LM=d$ if $WM=1$. Ordinary slots point into ordinary jumps. On a component with $t\ge2$ the two **outer** slots are $v_0\to v_2,\ v_t\to v_{t-2}$; all other seam slots are **inward**. In window $P,U,Q,V$ assign $Q\to P$ and $U\to V$ as its inward slots. Consecutive windows do not own the same directed slot; a pivot can own two slots in different windows. For $t=2$ the two outer slots are the whole seam.

### Order and slot rule

All sites of $\mathcal H$ are visible in the sense of Base §2, on enclosing disks of radius at most one: use the seam-junction witness from local §1 for each vertex neighboring a pivot, and the ordinary radial, fork-pivot and cut witnesses otherwise. All polygon sides have length $\le d$ by the active bound and opposed contact rule. At a pin in $E$ the external-side tests of Base §2 use the two facing diameters or cut witnesses on ordinary sides. On a seam the common pivot sees both ends at $D$ and the pin within one, strengthening the coincident-witness test. Thus far targets are in order. The block of targets above $d$ and the immediate-neighbor test of M §2 apply: start the active scans at the facing ends of the mate block; at cut sites use the unit row or column, and at an $E$ pin use its one or two consecutive polygon supports. A $d$-target must be immediately outside the block on its side by the acute scan of 1899. Slot capacity is one. At $W$ the rays to all unit partners lie inside the cone bounded by its two neighbor rays: this follows for an active candidate by polygon order and for inactive ones by the clipping, central or terminal wing intervals in §1. Thus distance to the corresponding neighbor is strictly monotone on these unit directions.

Each $E$-to-$\mathcal H$ pair at $d$ uses one slot on that flank. Among polygon pairs first set aside the $\chi$ diagonal pairs from (2) and the internal pairs across the closed lists of each jump (bounding actives included). Other polygon pairs use two slots **except** that a use of an outer slot counts the pair alone. Here is the full scan check, allowing either path orientation.

* At a cut pin looking beyond its opposite list, one must pass a bounding active as a unit. At a terminal facing diameter scanning out through an ordinary jump, one likewise needs a unit bounding vertex to pass the list. This supplies a slot from that scan.
* Inside a path, scan from $P=v_i$ past $U=v_{i+1}$ in increasing order. If $V=v_{i+3}$ exists it comes next: the $PV=d$ case was already set aside, and only $PV=1$ permits a further target $L$. For $PL=d$, going backward from $L$ must pass $Q=v_{i+2}$ with $QL=1$. Indeed if $L=v_{i+5}$ the mate on that side is $v_{i+4}$. If $L$ is external, the opposite list ends at $Q$ or a still later vertex. In the latter case two intervening vertices would have to be passed, impossible; in the former one must pass $Q$. Thus this pair has **two** slots $V\to L,Q\to P$, which can both be inward slots (of different windows).
* If there is no $V$, the only nonfacing case is $i=t-2$: the pin looks through the penultimate vertex toward the first external site. This first site cannot be its unit partner, since the cut rule or the continued scan from the neighboring facing mate bars it. A $d$ contact requires a unit at $v_t$ in reverse and takes only $v_t\to v_{t-2}$. The pin has no direct unit at the intervening mate, and the next site beyond the first external one is below $d$. This also covers a two-edge fork. Reverse at the initial end. The other endpoint is a cut or a facing vertex in the neighboring component. Even if it has its own additional mate, its reverse scan here **does** pass a unit; it is not a second exceptional scan. These are all the nonfacing starts.
* There is no outer-slot assignment of a diagonal in (2) already counted at $d$: an immediate neighbor of one of its ends toward the other end's mate block is itself a mate, not unit. In the increasing scan past $U$, any $PV=d$ is thus the first step in both directions. The internal ordinary pairs are not assigned to slots; reaching beyond their bounding active is exactly the passing test above.

Use a signed weight $\tau$ of $+1$ on an $E$-active assignment or a one-slot polygon assignment, $-1$ if unused and zero otherwise. Put $z_X=2-\deg_{d,B}(X)$ for $X\in E$, $z=\sum z_X$. These deficits are nonnegative by M (5), the middle test on three $d$-targets at a pin. A middle target cannot have a unit partner within one of both extremes (three common points of distinct circles); every $B$ site has such a partner against two other $B$ sites. The slot-counted pairs and those inside $E$ total
\[
                   2h+l+e+\tfrac12(\textstyle\sum\tau-z).
\]
This is half a unit for each slot used plus the $B$-degrees at $E$ counted by halves, with one extra half for an $E$-active or one-slot polygon pair.

### Marks and budgets

At each pin in $I$ mark all intermediate $d$-targets between its two extremes on the short arc of width at most $\pi/2$. As in M §2 a marked site cannot be tight at a different such pin, a cut site cannot be marked, and the $d$-pairs touching $I$ number at most $2i_0+m_A+m_E+r_0$, with $m_A,m_E$ the numbers of marks in $A_0,E$ and $r_0$ the number of mutually marking edges within $I$. Any such reciprocal crosses every disjoint pair of length at least $d$ by the half-lens test. Its placement and the internal $d$ count M (6) use the facing diameters only, as verified in arms §1. Put $\eta$ for the total missing outer contacts below $d$ and $\beta_*$ for twice the number of simultaneous cut steps carrying a reciprocal. For a vacant jump let $b,f,j_*$ count legs at $d$, at one, and ordinary junctions selected there. Then
\[
 \begin{split}
 \mu(d)\le{}& c-(h-v)+a+2h+l+e+2i_0+\chi+\sum_{\rm vac} b\\
         &+m_A+m_E+r_0-\eta-\beta_*+\tfrac12(\textstyle\sum\tau-z). \tag{4}
 \end{split}
\]
We will bound twice the second line in (4) by
\[
       2(2v-f_{\rm tot}-\sum_{\rm vac} b-j)+2l-2\sigma-2r.      \tag{5}
\]
The first part is the ordinary target: zero for each occupied jump and $2(2-f-b-j_*)$ for each vacancy. The other terms are the seam target.

## 3. Pricing a path and its overlapping windows

The [arm proof](arms.md) pays the ordinary targets, including all reciprocal costs, $E$ marks and active half-marks of one-edge components. It identifies one possible surcharge on a home jump for a terminal inward junction assignment, and verifies the associated additional saving. No $\mathcal C_U$ credits of [local §1](local.md) are used there.

**Selection reserve.** Spend exactly two units from the private pool (L2) for each selected seam junction. This pays $-2\sigma$ in (5) outright, including at a fork or an end. We do **not** additionally request the compressed-junction payments used in the older outer-slot proof. Pool membership of a single is determined by its **support** being a pivot whose own junction was selected. That single's deficit is never charged again.

For each path of $t\ge2$ edges, after selection reserve, the account is:

| Slots | Doubled target including their assigned marks |
|---|---:|
| two outer slots, one per terminal leaf | $1+1$ |
| inward pair of window $i$ | $2-2\mathbf1_{g_i\ge d}$ |

Indeed $2+2(t-2)=2(t-1)$ and the total subtraction in the windows is $2r$. There is no window on a two-edge path.

**Active marks.** At a terminal leaf $P$ a mark forces its outer slot unused by [arms §2](arms.md). Its negative weight and the doubled mark cost exactly $+1$; without a mark the weight is at most $+1$ anyway. A marked pivot has both additional mates and both flanking diagonals equal to one by [local §3](local.md). That test leaves both its slots unused. Attach one doubled mark unit to each, changing their two weights from $-1$ to zero. This occurs only in unit-diagonal windows; no selection payment relies on that same negative weight.

Take a window $P,U,Q,V$ and its two inward slots $Q\to P$ and $U\to V$. If $PV<d$, no further test or debit is needed. In the remaining cases the target is zero. A polygon use has weight zero by §2.

### A. Window with $PV=1$

For the following directions use G §§1–2, with $Q$ at the origin and $QU$ the positive horizontal. The derivation there uses just the four window vertices. In particular the unit-circle positions on $C_Q$ other than $J_U$ (the junction at pivot $U$) have direction **beyond** $QV$ from $QU$, by the strict radial formula. If $V$ has a second mate $R$ later on the path, the disk at $R$ clips $C_Q$ strictly before $QV$. Hence an $E$ assignment to $Q\to P$ here requires $V$ terminal. The junction $J_U$ cannot supply it since $PJ_U=1$.

A single assignment $X$ in $E$ has $QX=1,\ PX=d$. It is not in the selection reserve: if $J_Q$ were selected, the positions on $C_Q$ would be strictly central by (L1). As in H1 §5, $J_Q$ absent implies that every position on $C_U$ has angle $\phi>\alpha$ beyond $UP$, if there are any such positions. Hence no $B$ neighbor of $X$ at $d$ on $C_U$ is possible by (G2) and the strict radial comparison on $UP$. If $P$ has an additional mate $T$ then a neighbor supported at $T$ is excluded by (G4) in the **preceding window in reverse order** $Q,U,P,T$. That test needs only $QX=1,\ XP=d,\ XT\le d,\ PT=D$, the clipped arc of $T$ and the nonadjacency of $T,Q$ as supports. All hold here. The middle test with third target $P$ therefore rules out two $B$ neighbors: a middle $P$ requires both supported by $U$ and a middle $B$ site needs a unit partner farther than one from $P$. Thus $z_X\ge1$; take one.

If the assignment is a junction, it must be $J(Q,R)$ on the ordinary jump beyond $QV$, with $R$ now the first vertex of the next component on the $Q$ row. The extra ordinary saving proved in arms §4 pays its weight, without debiting its degree twice. This is the sole type of home-jump request in this proof. Reflect at the other inward slot. These checks pay all positive weights in a unit-diagonal window.

### B. Window with $PV=d$

There is no inward polygon use by §2. Any assignment at $Q\to P$ is a **central single** $X$ in $E$. Indeed $PX=d$ with $QX=1$ puts its direction strictly between $QU$ and $QV$ by G §2. It is not a cut site (insertion would be in a seam), and cannot be a junction: $J_U$ sees $P$ at one; if the path continues through $R$, the other junction on $C_Q$ is centered at pivot $V$ and sees $P$ strictly closer than $PV=d$ by local §1. If $V$ is terminal the other junction is beyond the facing radial step, not central. Reflect at $U\to V$.

**No selection at $U,Q$.** Charge one unit of $z_X$ at each used slot. To see it is available, the proof of [H1 E §1](../high-deficit-one-diameter-hinge-2054/equal.md) excludes any $B$ neighbor at $d$ on $C_U$ except $J_Q$, here absent. Precisely, (G2) puts it strictly before $UP$; without $J_Q$ all six distances of the four-site test are at most $d$, and the two diameters would fail to cross. If $P$ has the extra mate $T$, its support is excluded by (G4) as in case A. Thus two $B$ neighbors are impossible by the three-target test, giving one unit.

**A selection at $U$ or $Q$.** Assume $J_U$ selected; $J_Q$ is absent. A single on $C_U$ belongs to the selection pool, so do not charge it. If at most one slot is used the sum of weights is already nonpositive. If both are used, take **two** units from $X$ on the other support $C_Q$. They exist by [H1 E §2](../high-deficit-one-diameter-hinge-2054/equal.md), including the reflected-intersection estimate (E2). To specify its applicability: a $B$ neighbor of $X$ at $d$ must be on $C_V$ by the radial step from $Q$ toward $V$ and the selected $J_U$, or share support $Q$, excluded by 1963. The $V$-arc is on the required side of $VQ$ by the constraint at $U$, irrespective of any later vertex. The neighbor sees $U,P$ within $d$ by absence of $J_Q$ and nonadjacency of $P,V$. Reflecting the assignment on $C_U$ gives precisely the test (E2), excluding every such neighbor. Thus $z_X=2$. Reflect when $J_Q$ is selected.

### C. Disjointness at an interior support

Consider $X$ supported at $Q$, with both neighbors $U,V$ of degree two along the path. The possible windows charging it are $P,U,Q,V$ and $U,Q,V,R$. There are just the two inward slots $Q\to P,Q\to R$. A charge in case A is impossible here, since the position would have to be outside the central interval. If one window takes two units in case B, the other cannot take even one. Indeed the two assignments and two $d$-diagonals would give (L3), but a two-unit payment in either direction needs both a selected junction at the **other** support $U$ or $V$ and a used inward position on that support. This contradicts the strict height split (L4). A selected junction at $Q$ itself puts $X$ in a pool, already excluded from every debit.

If both take one unit then both windows have $d$-diagonals and none of $J_U,J_Q,J_V$ is selected. A $B$ neighbor of $X$ at $d$ cannot be supported by $U$ or $V$ by the two exclusions of H1 E §1 just used. Any other $B$ neighbor must be middle among $P,R$ and itself by M (5) using $U,V$ ($UR=VP=d$). It therefore needs a unit partner which is a mate of $P$ or $R$. Any additional such mate is excluded by (G4) for that slot, so $z_X=2$ for the two one-unit charges. This argument makes no strictness assumption on the middle height in (L4).

At a terminal pivot there is one ordinary slot as well as the inward one. The disjointness check with that slot is [arms §5](arms.md). This exhausts all charges since a single has one support and a junction's ordinary deficit belongs to its own jump only.

## 4. Sum and long stars

Thus (5) holds. Substituting it in (4) and adding (3) cancels the jump counts, all selection charges and $u+\chi-r$. The result for path forests is $\mu(1)+\mu(d)\le2n-\ell$.

For a star with $t_j\ge3$ use the local [star pruning in 2043](../high-deficit-separated-diameter-stars-2043/pruning.md). Its leaves are consecutive by the same crossing argument. Deleting all but their two extremes loses no unit pair and at most two $d$-pairs for this star. This uses that neither extreme leaf has any other diameter mate; every outside site except its pivot sees both within one. The strict angular convexity and one-sided circle tests there require no assumption on the other components. The inactive set and cut groups are unchanged. The remaining paths have the same $h$, unit multiplicity above the new order $n'$, and third rank $d'\le d$ satisfying the deficit condition. Any surviving pair at $d$ would make $d'=d$; otherwise there is none. Hence
\[
   \mu(1)+\mu(d)\le 2n'-\ell+2\#\{j:\text{star with }t_j\ge3\}
        =2n-\ell-2\sum_{j:\text{star}}(t_j-3)_+ .
\]
This proves (1). $\square$

For a realized equality-height example, overlapping-junction diagnostics and reproduction see [checks](checks.md). These checks are supplementary, not a finite reduction. No external review, formal verification, historical priority or unrestricted resolution is asserted.
