# A long diameter tree and a separate edge at weak minimum gap: both jumps occupied

Let n distinct planar sites have largest three distinct distances
D>1>d. Write μ for multiplicity on unordered pairs, m for the
minimum, and
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad \delta=1-d^2,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Suppose the diameter graph apart from isolates consists of a tree
of graph diameter at least five (in edges) and a separate edge.
A cut is a unit pair of diameter isolates. Assume **each** of
the two opposed gap pairs between components has at least one cut,
as detailed below. Assume $m\ge w$.

**Theorem.** If $\delta\le p$ and $\mu(1)>n$, then $\mu(d)\le n$.
In particular, for any δ under the other stated hypotheses there
are at least two rare distances, where rare means multiplicity ≤n.
Indeed the diameter is rare and for $\delta>p$ use the
[high-deficit forest theorem 2160](../all-high-deficit-diameter-forests-2160/theorem.md)
with its own witness conclusion. The present argument includes
$m=w,\ \delta=p$ and $D+d=2$ when applicable; it does not
cover a vacant pair of gaps.

## 1. Saturation

We recall the original cut count of
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
and the stripped-path and contact geometry in
[2243 §1](../near-third-rank-forest-joint-bound-2243/theorem.md),
using the latter before its third-length estimates. Call diameter
endpoints active. In the ordered fans of diameter mates the
strictly intermediate mates are leaves. Omitting these u leaves
for geometry leaves the long path $P_1,\ldots,P_r$ in path order,
and the separate diameter AV. We have $r\ge6$: the nonleaves
form the interior spine before and after suppression. In cyclic
order the path consists of the increasing odd row and the increasing
even row. Let R and L denote their respective last sites.

The active sites and the c cut participants C are strictly exposed.
Before restoring u, their cyclic order up to reflection is
$$
  P_1,P_3,\ldots,R,\ [X],A,[Z],\
  P_2,P_4,\ldots,L,\ [Y],V,[T].
$$
The four lists of cut sites are in forward order; the jumps pair
X with Y and Z with T, and by assumption all lists are nonempty.
Cuts join only paired lists. Specifically for either jump write
$$
 R_0,\ [G],S_0,\ \ldots,\ L_0,\ [F],M_0,\ \ldots ,
$$
where $(R_0,S_0,L_0,M_0)$ is $(R,A,L,V)$ or $(A,P_2,V,P_1)$.
The first-first and last-last cells are cuts; the unit cells
advance by (1,0), (0,1) or (1,1). With ℓ simultaneous advances
in total there are $c-2-\ell$ cuts. The only unit arms to actives
are
$$
      R_0 F_1,\quad L_0 G_1,\quad S_0 F_{\rm last},\quad
      M_0 G_{\rm last} .
$$
Let f count the missing arms among the eight. The jump legs
$R_0 M_0,S_0 L_0$ are subunit by separation across cuts.
The original active unit count e is at most r−3: just the
successive changes of fan (one candidate per turn, including
candidates at omitted leaves), as in
[2101 §1](../high-deficit-forest-induced-budget-2101/theorem.md).

Here $D<6/5$: take disjoint path edges 12,34 and AV.
At a projective direction gap g the sum of two diameter vectors
oriented at this angle has length $2D\cos(g/2)$, at most two
by exchanging heads when AV occurs and at most D+1 otherwise.
The three gaps sum to π; at $D=6/5$ the half-gaps would sum to
at least $2\arccos(5/6)+\arccos(11/12)>\pi/2$, and these bounds
increase with D. Hence throughout the low-deficit proof
$$
       0<\sigma<.2,\qquad d^2\ge1-p>.56,\qquad D^2<1+d^2.      \tag{1}
$$

An isolate outside C with unit contacts has only active supports,
necessarily retained. Indeed a unit disk containing the extremes
of a fan contains all intermediate mates strictly by short-arc
clipping on the diameter circle. The retained support arcs on
the intersection of active unit disks are positive and in center
order, and doubles are junctions of consecutive arcs by 2243 §1.
For the separate edge either center has a strict witness by
a unit step toward its mate; for the path use the seam witnesses
there. These statements use only the forest and diameter bounds.
A double outside C cannot occupy an ordinary gap since its two
supports would be on opposite sides of a cut. At a seam with
pivot O and extreme mates M,N the span $z=MN$ is strictly below
one: both mates are within one of both ends of AV and on the
same side of AV, with a lens narrower than the unit lens.
Equivalently, a unit seam would force two diameters across
components by exchanging with AV. The only possible junction
is on the pivot side at distance
$$
             \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w
$$
from O, by strict monotonicity in z. Thus no double occurs
outside C.

Write E for the s remaining supported singles and I for the i
unsupported isolates. No deletions enter the count:
$$
  n=r+2+u+c+s+i,\quad
  \mu(1)=e+c+6-\ell-f+s,\quad
  \mu(1)-n=1-[(r-3-e)+u+\ell+f+i].
$$
Richness therefore forces $u=i=\ell=f=0$ and $e=r-3$.
In particular **every** $P_jP_{j+3}$ is unit. Both cut
staircases are connected, not necessarily singleton cuts.

## 2. Two tests along the active path

We call a pair at distance d a contact.

**Five-step chords.** No $P_jP_{j+5}$ is a contact.
To see this orient successive path diameter vectors from odd
to even sites. They turn successively in one sense by strict
convexity and row order, each turn in $(0,\pi/3)$ by the
strict seam bound. For consecutive turns α,β the squared
three-step chord is
$$
 D^2-8D^2\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2)=1.
$$
The subtracted term is strictly increasing in either variable
since $\cos(\alpha+\beta/2)>0$ and symmetrically. The turns
therefore alternate α,β. Put $q=\alpha+\beta$.
Five successive oriented vectors, identified with complex numbers,
have form $D(1,e^{i\alpha},e^{iq},e^{i(q+\alpha)},e^{2iq})$
up to rotation, reflection or interchanging α,β. Their alternating
sum has squared length $1-2p\cos q$ by expansion using the preceding
three-step identity.

If $D+d\ge2$, the middle diameter on the five-edge subpath
does not cross the five-step chord, by the two row orders.
Both crossing exchange diagonals are nondiameters (no extra edge
in the tree); the strict diagonal sum would exceed two, impossible
at length d. If $D+d<2$, we claim $q<\pi/3$. Otherwise take
$\alpha\ge\beta$, so $\alpha\ge\pi/6$. We have
$2D\sin(\alpha/2)\le d<2-D$ by the seam bound. Set
$\alpha_*=2\arcsin((2-D)/(2D))>\alpha$. By the preceding
monotonicity, lowering β to $\pi/3-\alpha$ gives
$$
 p\ge 4\sqrt3D^2\sin(\alpha/2)\sin(\pi/6-\alpha/2).
$$
This last product decreases strictly from $\pi/6$ to $\pi/3$
as a function of α. At $\alpha_*$ its second sine is at least
$1/2-\sin(\alpha_*/2)=\sigma/D$ by subadditivity of sine here.
Thus $p>2\sqrt3(2-D)\sigma>(D+1)\sigma=p$, impossible.
Therefore the chord square is below $1-p\le d^2$.

**Adjacent pivot test.** Suppose S,T are adjacent path pivots
(nonleaves) with other mates M,N respectively. Suppose two
inactive singles supported by S,T are E′,F′. Then $E'F'<d$.
This local test needs no equal turns or cut counts; it uses (1),
the two respective unique supports, and the crossing of SM,TN.

Put $S=(0,0),T=(D,0)$, with M,N above the line by crossing.
Write $E'=(\cos e,\sin e), F'=(D-\cos f,\sin f)$, reusing
e,f locally for signed angles. Put $y=SN=2D\sin(\beta/2)$,
where $\beta=\angle STN$. As $E'N\le d$,
$$
 2y\cos(\beta/2)\sin e\ge
      \delta + y^2(1-\cos e/D)\ge \delta+\sigma y^2/D .
$$
Thus $\sin e\ge\sqrt{\delta\sigma/D}$ and likewise for f.
Since $E'T,F'S\le1$, both angles are in $(0,\omega]$ with
$\omega=\arccos(D/2)$. Expand
$$
 g=\tfrac12(E'F'^2-(1-p))
   =(D-\cos e)(D-\cos f)-\sin e\sin f .
$$
This function is strictly convex separately on $[0,\omega]^2$:
for instance the second derivative in e is
$(D-\cos f)\cos e+\sin e\sin f>0$.

* If $\delta\le\sigma$, the maximum of 2g at the corners is
  $D\sigma=p-\sigma$, attained only with one angle zero and
  the other ω (the diagonal values are $2\sigma^2,D^2-2$).
  Thus $2g<p-\delta$.
* If $\sigma<\delta\le\sigma(3-D)$, both sines exceed $.9\sigma$.
  Use the corners of $[\arcsin(.9\sigma),\omega]^2$. At the
  lower angle, $D-\cos e\le\sigma+.81\sigma^2<1.17\sigma$.
  Thus at the lower diagonal corner $g<(1.17^2-.9^2)\sigma^2
  <\sigma^2$; at the mixed corners $2g<(1.2\cdot1.17-2\cdot
  .9\cdot.8)\sigma<0$. The upper diagonal again gives $2g<0$.
  Hence $2g<2\sigma^2\le p-\delta$.
* If $\delta>\sigma(3-D)$, both sines exceed
  $\sigma\sqrt{(3-D)/D}>1.22\sigma$. They lie strictly between
  the two roots $(D\pm\sqrt{2-D^2})/2$ of the squared comparison
  $t+\sqrt{1-t^2}=D$: the lower root equals
  $p/(D+\sqrt{2-D^2})<1.14\sigma$, while the upper exceeds .97
  and $\sin\omega<.87$. Here the denominator of the rationalized
  lower root decreases with D and exceeds 1.94. Thus
  $\cos e+\sin e>D$ and likewise for f. Hence $g<0\le(p-\delta)/2$.

All cases give the strict assertion.

## 3. Polygon and slots

Let H be the strict polygon of path vertices, A,V and C in
the order of §1. Its sides are subunit by the seam and arm
lists. Every vertex has a unit-disk witness containing the
entire site set and tight at that vertex, by 2243 §1:
for an end of AV use a radial step toward its mate, at a cut
site use a cut partner, and at a seam vertex use the junction
of its seam as the disk center. In particular no selection of
that junction is required.

At every H pin the targets in H at D or one form a consecutive
block. At $P_j$ the active path indices are $j\pm1,j\pm3$
when present, extended at a row end by its arm if the pin
is one of $P_1,P_2,P_{r-1},P_r$. At A,V the opposite end
is flanked by two arms. At cut pins there is the cut interval
extended by the bounding arms where present. At an E pin
the block is its single support.

An H contact must immediately flank such a block; for two
H pins impose this in both directions. We recall the scan of
[2243 §2, Mixed slots](../near-third-rank-forest-joint-bound-2243/theorem.md)
and [2200 §2](../two-diameter-stars-both-jumps-2200/theorem.md).
Only the local proof is used: start at a diameter for an active pin,
at a unit for a cut or E pin. The acute deviation to a contact
holds by (1), and an intervening subunit H site forces strict
decrease by the unit-scale witness test of
[1899](../exposed-targets-pinned-distance-degree-1899/theorem.md).
For an E pin on or outside H the near side endpoints cannot
interfere: both distances to the ends of an H side on whose
closed exterior it lies are strictly less than that side.
The common witness for a seam or a same-partner cut step gives
this directly by subtracting squared heights over the chord;
for an active-to-cut end side use the two opposite witnesses
(the active mate and the facing cut site) in
[1963, (1)](../matching-junction-locality-1963/theorem.md).
They are on the inner side, within one of each other and of
the E site, at least one from their own ends and at most one
from the opposite ends. Consecutive C sites in each list share
a partner since ℓ=0. Thus the far boundary chain carries the
candidate rays in polygon order, or use the inward half-turn
for an on-side pin.

For an active W and an immediate H neighbor N, the slot W→N
counts pairs ZN=d with WZ=1. It has capacity one: each eligible
ray is in the polygon angle at W by the same exterior test or
convex order, and the cosine rule fixes the angle from WN.
Every E-to-H contact uses such a slot.

**No E-to-E contacts.** Let W support a single E′. Each side
from W is either a seam or goes to a cut site. On the unit circle
at W the single lies strictly between two bounds:
for a seam WN take the geometric seam junction at W,N, and
for a side to a cut site N take the actual unit arm endpoint
C′ at W opposite N, so $NC'=1$. Indeed $NE'<1$ in either
case. On the inner side of WN the bounding ray is at
$\arccos(WN/2)$ from WN; here for a seam the correct ray is
on the pivot side and for the arm it is inside the polygon.
The bound from each side therefore limits motion **away**
from that side, on opposite ends of the arc. The two bounds
and the single lie within an angular span less than π:
equivalently unwrap in the polygon angle of width ψ, so the
allowed interval for the single is $(\psi-\arccos(WN_2/2),
\arccos(WN_1/2))$ from the first side, where $N_1,N_2$ are
the two neighbors in order.

For a different single F′ the d-disk about it is strictly
inside the unit radius in size, so if it contains both bounds,
it contains the intervening open unit arc strictly. This is
the short-arc clipping test. An actual arm bound is always
within d of F′. For a geometric bound at a seam of pivot T,
F′ is strictly closer to that bound than to T: in the unit
lens of the seam endpoints its height toward T cannot exceed
the junction height. Thus that bound can fail to be within d
only if $TF'=1$. For a contact E′F′ we therefore need F′
supported by such a pivot T, and symmetrically W must be a
pivot with T as a mate. This contradicts the adjacent pivot
test of §2.

## 4. Accounting for arbitrary occupied lists

For each jump call an H pair internal if it joins its opposite
closed lists $R_0,G,S_0$ and $L_0,F,M_0$. Let τ count the
jumps with both lists singleton and both legs at d. The
internal contacts total at most
$$
                          c-2+\tau .                          \tag{2}
$$
This is the cut-cell argument of 2200 §3 with all arms present.
To see it directly, a staircase with h unit cells has h+1 cut
sites. A nonunit cut-list cell flanking both unit intervals must
complete a turn: starting just beyond the end of a column
interval and just before the start of a row interval forces
the intervening corner and the two adjacent steps by the
one-coordinate advances. For example, if row i ends at j−1
and column j starts at i+1, the cells (i,j−1),(i+1,j−1),(i+1,j)
are all present. Reflect for the reverse order;
flanking both at their starts or both at their ends is impossible
by the monotone order. There are at most $\max(0,h-2)$ turns.
At each end at most one further contact can go from an active
to a cut site: for instance $R_0F_2$ requires $G_1F_2=1$,
whereas $L_0G_2$ requires $G_2F_1=1$, incompatible initial
steps. These extras require $h\ge2$. A leg contact requires
both lists singleton by the two flank tests. Thus the price
is h for $h\ge2$, and at most one plus the indicated exception
for $h=1$. The jumps share only the diameter AV among pairs,
not a contact. This proves (2).

The noninternal H contacts and all E-to-H contacts together
cost at most
$$
                            r+2+s .                            \tag{3}
$$
Here are all the slot assignments.

1. Between path vertices a mutual flank would have to be a
   five-step pair: within the opposite row the high path block
   runs through the indices at distance one or three, and any
   extension beyond a row meets a cut list first. These five-step
   pairs are excluded in §2. Between a path vertex and A or V a
   flank can reach the active end beyond the cut list only by
   passing the single bounding arm on a singleton list, so it
   is a leg, already internal.
2. At a cut vertex an external flank is possible only past
   an active arm, using the slot of that active W toward its
   neighbor beyond the arm block. At the long path end of a
   jump these slots are precisely the inward row directions
   $P_1\to P_3,\ P_2\to P_4,\ P_{r-1}\to P_{r-3},\
   P_r\to P_{r-2}$. Thus each path vertex W has at most one
   such external assignment even if a cut list is singleton.
   Combined with mixed contacts its cost is at most
   $1+s_W$, with $s_W$ its number of singles: if $s_W=0$
   this was just proved, otherwise the two slots suffice.
3. At the bare-edge end of a jump the external flanks give
   exactly the following possible pairs of cut sites:
   $X_{\rm last} T_1,\ Y_{\rm last} Z_1$. For the first,
   passing V uses $V\to T_1$ and passing A uses
   $A\to X_{\rm last}$. For the other, the two slots are
   $A\to Z_1$ and $V\to Y_{\rm last}$. Thus each costs
   two slots and every mixed pair at these supports costs
   one. If the two counts of pairs are a′ and b′, then
   $2a'+b'\le4$ and $b'\le2(s_A+s_V)$, giving
   $a'+b'\le2+s_A+s_V$.

This proves (3). As E has no internal contacts and no other
sites remain, (2) and (3) imply
$$
                  \mu(d)\le c-2+\tau+r+2+s=n-2+\tau\le n.
$$
$\square$

The [supplementary check](verify.py) checks scalar guards,
the five-step identity and short staircases against the full
mutual-flank rule. Run python3 -IB verify.py and compare
[replay.txt](replay.txt). Arbitrary path and staircase lengths
are handled by the proof.
