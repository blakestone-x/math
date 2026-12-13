# Three tight contacts force a consecutive triple in a diameter matching

Suppose the two largest distinct lengths of a finite planar
set are D>1 and 1 and the whole diameter graph consists of
f≥4 disjoint edges and any number of isolated vertices.
Write A for the a=2f endpoints, T_i for these in cyclic order,
and U_i=T_(i+f) for their mates. Write d for the third-largest
distinct length, and K_r for the intersection of the closed
disks of radius r at A.

**Local theorem.** Any point Y in K_d is at distance d from
at most three centers. If three, those contacts are consecutive
in A. The mate of the middle one is at distance one from both
the other two.

There is no assumption on which potential active unit edges
are actually present. In particular a point Y need not be a
site of the original set.

The [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md)
gives the active order, existence of d, and d≥D/√2. Active
distances from any fixed endpoint strictly decrease on each
chain from its mate. Unit neighbors of an active endpoint
in A are therefore among the neighbors of its mate. Put
p=D²−1>0. Every side of A has length ≥p: if x,y are
opposite sides, twice the scalar product of suitably oriented
side vectors is twice D² minus the sum of the squared cross
legs, hence ≥2p, and x,y≤1.

Take three or more d-contacts at Y. Their vectors from Y
lie in an arc of span ≤π/2 by D≤√2d: fix one vector,
then all lie within π/2 on either side, and the extreme
vectors are themselves within π/2 of one another. Call the
extremes L,R and take any intermediate contact B.
Let T be the mate of B and set y=BL, z=BR, using pair names
for lengths. The angle LBR is obtuse and

    2yz ≤ y²+z² < LR² ≤ D².                                   (1)

The polygon chain from L to R through B lies in the closed
minor cap cut by LR from the d-disk at Y: the vertices are
in the disk, and the intermediate ones on B's side by strict
convexity. This cap has diameter LR by chord monotonicity
and convex hull. So the chain has at most f steps, since a
longer chain contains a diameter edge but has LR<D. Thus T
is strictly on the other chain and BT lies inside angle LBR.

We have y,z≤d. Indeed neither can be a diameter. If, say,
y=1, the span of L to B is f−1 steps, so that LR=D and
z is a side, ≥p. Then

    cos ∠LBR = (z²−p)/(2z) ≥ −1/2,

and this obtuse triangle has circumradius at most D/√3,
contrary to radius d. The other case is symmetric.

Suppose TL≤d. The ray BY also lies inside angle LBR, by
the minor arc ordering (the rays BL,BR straddle BY).
The two cosine laws give

    cos ∠LBT − cos ∠LBY
        ≥ (D−d)(Dd+d²−y²)/(2Ddy) ≥ (D−d)/(2y).

Consequently γ=∠LBY−∠LBT=∠RBT−∠RBY is positive and
at least (D−d)/(2y) by the 1-Lipschitz property of cosine
in radians. As TR≤1<D, the latter angles at B are acute,
and ∠RBY=acos(z/(2d))≥π/3. Hence

    (√3/2)γ ≤ cos ∠RBY − cos ∠RBT
              ≤ z/(2d) − (D²+z²−1)/(2Dz)
              < (D−d)z/(2Dd).

This would require yz>√3 Dd/2, contradicting (1).
Thus TL=1, and symmetrically TR=1. Therefore L,R are
exactly the immediate neighbors of B. Their short polygon
chain through B has no room for another intermediate
contact, proving the theorem.

# A rare third length whenever every jump retains a unit leg

Continue with the same diameter matching. For each jump
i modulo f the two unordered legs are U_i T_(i+1) and
T_i U_(i+1). Write μ for unordered multiplicity and n
for the number of sites.

**Theorem.** If each jump has at least one leg of length
one, then

    μ(1)>n    implies    μ(d)≤n−1.

Thus two distinct lengths are rare in this class, since the
diameter has multiplicity f. This includes arbitrary numbers
of sites not incident with a diameter and all cyclic patterns
and orientations of the deficient jumps. A jump with both
legs below one is not covered.

## Remaining regime and the ordinary account

We use the [arbitrary-runs proof](../arbitrary-single-leg-gap-runs-1955/theorem.md)
for the inventory and ordinary bounds, and remove its
interior-site hypothesis. Assume μ(1)>n. By the circumradius
barrier and that proof, we need consider only

    δ=1−d²>3p.                                               (2)

A jump is full for two unit legs, deficient for one. In
particular no two full jumps are consecutive by the same
barrier. Write e for the number of deficient jumps.
The intersection K=K_1 has positive closed arcs C_T in
active order, with junctions J(T,Q) between successive
centers. Its diameter is less than one. If j junctions
are sites, s sites are on open arcs (singles) and t are
interior sites of K, then

    n=a+j+s+t,    μ(1)=a−e+2j+s,    j≥t+e+1.                   (3)

The interior sites lie in K_d and have no d-neighbor in K.
All selected pairs in K have length at most d. All of this
uses one retained leg per jump, not survival at radius d.

For clarity here is the precise account from the arbitrary-runs
proof. A vertex of the f-cycle consists of the mates T,U,
with neighbors written P,T,Q and P',U,V in active order.
Use the local names

    X₁=J(P,T),   X₀=J(T,Q),   Z₁=J(P',U),   Z₀=J(U,V).

An arc is populated if it contains a site, including either
endpoint. A center is good if its mate has unit legs to both
its neighbors, bad otherwise. An exterior vertex meets one
deficient jump. A shared vertex meets two, and is split if
each center is bad once, doubled if one is twice bad.

The ordinary budget 2+S at a vertex with S singles on its
two arcs covers the following d-pairs:

* active next chords P'Q,VP and flanks from C_T to P,Q and
  from C_U to P',V;
* adjacent junction pairs X₁Z₀ or X₀Z₁;
* when T is once bad, say UQ<1, a T-single with Z₁;
  also its reflected and mate versions;
* at a split vertex a pair of opposite-arc singles.

With one arc empty, ordinary cost is at most two. A single
excludes both active next chords. With a bad single, the
cost is at most 1+S. These local bounds require no control
of multiple contacts at interior sites.

An opposite junction pair at a full jump would require
δ<p/√3 if at d, by the
[full receipt calculation](../separated-missing-cross-legs-1939/theorem.md);
there are no such receipts by (2). Orient any deficient
jump locally with TV=1 and UQ<1, exchanging mates or
reversing cyclic order as necessary. This jump has two
further possible charges:

1. UQ itself if UQ=d.
2. At most one special d-pair. Forward means a T-single
   or X₀ paired with a V-single or Z₀. Reverse means a
   U-single paired with a Q-single.

The arbitrary-runs inventory and two-baseline monotonicity
give precisely this list, including uniqueness across both
readings. In particular on a forward pair, each participant
has the **least** angle from TV or VT among all sites on
its respective closed arc. The only remaining charges
are interior-to-active contacts.

Give each deficient jump one extra unit. A demand is a
jump needing both charges, so UQ=d and a special pair
occurs. We must pay each demand and each interior contact
beyond 2t out of unused ordinary budgets.

## Losses are confined to the good center

Call a middle contact of a triple at an interior site Y
a loss. By the local theorem this accounts for all contacts
beyond 2t and only a good center can be lost. There is at
most one such center per vertex, since every vertex meets
a deficiency. In particular split vertices suffer no loss.

For completeness, a lost center B is used at only one Y
and C_B is empty, by the angular comparison of the
[alternating proof](../alternating-missing-cross-legs-1942/theorem.md).
Indeed put Y at the origin with contacts L,B,R as in
the local theorem. For W≠Y, if WB≥max(WL,WR), then
W·B≤min(W·L,W·R). So −W points between the two internal
bisectors of consecutive contact rays: B must be among
its nearest directions. This follows also by intersecting
the two linear half-planes. Since the total span is at
most π/2, W·L,W·R are strictly negative and WL,WR>d.
This forbids WB=d at another point W of K_d. For a site
W on C_B it would force WL=WR=1, impossible since K has
no triple junction.

Write T,U with U lost. At an exterior vertex the local
labels may be chosen with UP=TP'=TV=1, UQ<1. The
alternating proof's “One lost center saves one ordinary
charge” gives ordinary cost ≤1+S here. To identify the
precise hypotheses of that bound: the extremes at Y
are P',V by our local theorem; PV≤d by active order,
UP'=y is a side, PP'=D, PU=1. Thus (3)–(5) there apply
with B=U, W=P, L=P', R=V, giving δy<4dp. The left
jump is full, so the argument there gives UX₁≤y/√3
and excludes X₁Q=d at a selected X₁ by
∠PUT>.80p versus ∠PUQ<.72p. There is no use of any
next jump beyond these two. If a single is present the
one-empty-arc bound already suffices; otherwise P'Q<UQ,
and VP=d forces C_T empty except possibly X₁, so at
most one of VP and X₀P remains. This pays the loss.

At a doubled vertex, UP,UQ≤d since U is good and T twice
bad. Both next chords are below d by active order.
The radial unit step from T toward U is strictly within
d of both P,Q by strict convexity along TU. Thus a
T-single cannot tie both flanks: distance to P increases
strictly and to Q decreases strictly with tilt toward Q.
Also X₀P,X₁Q<d by the same comparison, since X₀ is
tilted toward P and X₁ toward Q. With C_U empty, ordinary
cost is at most S. This pays the loss and still leaves
one unit unused.

## Forward demands require a doubled vertex

In coordinates T=(0,0), V=(1,0) put U,Q above TV;
the four active vertices in convex order are T,Q,U,V.
A forward demand has X on C_T (a single or X₀) and
Z on C_V (a single or Z₀), with

    XZ=UQ=d,   TX=VZ=1,   TU=VQ=D.

Call X outward for this jump if its angle from TV is
strictly greater than that of TU; define outward for Z from
VT and VQ. All these angles are taken into the indicated
upper half-plane. Arc angles belong to (0,π/3) by the
unit-baseline argument, and the two mate directions are
also in this interval since UV,TQ≤d and D>1.

If X=X₀, then Z must be outward. In fact XQ=1 and the
unit radial step W from V toward Q satisfies

    1−XW² = [p−(D−1)VX²]/D < p.

Consequently XW>d; any Z at angle no greater than that
of VQ would have XZ≥XW by strict decrease in the second
angle on the product (0,π/3)². This is impossible. If
Z=Z₀, the same argument makes X outward. Neither endpoint
is outward by the junction tilts of the ordinary account.

Otherwise both participants are singles. If neither is
outward, both are strictly on the TV side of the line UQ.
Indeed the radial arc from the point V to the unit step
from T toward U cannot meet this line. Its segment UQ
and continuation past Q are seen from T beyond TU by
active order (equivalently, they lie on the Q side of
the ray TU's line). The continuation from U away from Q
is outside T's unit disk since TU=D and TQ<D. The
reflected argument at V works for Z.

But all six distances on X,Z,U,Q are then at most d:
XQ,ZU are subunit by single support, and XU,ZQ likewise.
Thus XZ and UQ are disjoint diameters of four distinct
points. Every endpoint is strictly exposed by its diameter
disk, and the two diameters must cross, contrary to the
same-side property. Hence every forward demand has an
outward participant, necessarily a single.

At the T end such a single X is tilted toward Q relative
to TU. If UP=1, the radial unit step W' from T toward U
has

    1−PW'² = [p−(D−1)TP²]/D < p.

Then XP>PW'>d by tilt monotonicity, impossible for a
single. Thus UP<1, making this a doubled vertex with
twice-bad T. The same holds at the other end by
reflection. Moreover an outward X has the least angle
from TV among selected sites on C_T. Hence **all** sites
of C_T are strictly tilted toward Q. The other incident
jump at this doubled vertex uses the same twice-bad
center T for its forward reading, but outward there
requires the opposite tilt. The vertex therefore cannot
supply an outward participant for both demands.

Assign each forward demand to any outward end. The assignments
are distinct and use one spare there: without a loss a bad
single gives the spare, and with a loss the doubled-vertex
bound already reserved a second one.

## Reverse demands and the sum

A reverse demand uses singles on C_U and C_Q for TV=1,
UQ<1. By the arbitrary-runs proof both are bad, since a
good single cannot have a d-neighbor in K. They are not
bad at this jump, so both end vertices are split. Each
therefore has a spare because of its bad single, with
no loss and no forward assignment. Orient the entire
f-cycle in one direction and assign each reverse demand
to its initial vertex. These assignments use distinct
spares, also across the cyclic seam.

All ordinary budgets, the one extra unit per deficient
jump and the 2t interior allowance now give

    μ(d) ≤ a+s+e+2t ≤ n−1

by (3). No alternation or separation assumption has been
used.
