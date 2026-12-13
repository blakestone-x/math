# Paying for minimum chords between sibling diameter leaves

Suppose a finite set of n distinct planar sites has diameter graph a
forest with h≥4 nontrivial components. Normalize the three greatest
distinct distances as D>1>d. Write m for the minimum, μ for unordered
pair multiplicity and

    p=D²−1,   σ=D−1,   δ=1−d²,   s=δ/m,   w=√(D²−1/4)−√3/2.

Assume throughout

    m≤w,      s+m≥√3.                                      (1)

Partition the sites into the diameter endpoints A, the inactive
sites B with a unit partner, and the remaining sites I. Write
a,b,i for their sizes. A unit partner (support) can itself be
inactive. Let J_B count the sites in B with at least two supports.
Let E_A count all minimum pairs touching A (an internal pair counts
once), and e(B) all minimum pairs within B.

At a vertex v let g_v count unordered pairs of diameter **leaves**
with common mate v and mutual distance m. When g_v>0 form a group
of the leaves occurring in those pairs, including also v itself
**only if g_v≥2**. These groups are disjoint: a leaf has just one
mate and any pivot of a group has degree at least two. Let U_free
count the active vertices outside all groups without a minimum
neighbor in B. Define

    R = Σ_v max(g_v−2,0).

**Theorem.** Under (1),

    E_A + e(B) ≤ a+b−J_B−U_free+R.                          (2)

In particular there is no loss if each pivot has at most two
minimum sibling chords. This includes arbitrary mixtures of single
edges, three-vertex paths and four-vertex paths, **without** any
separation in the component order. For that mixture all nonleaf
pivots, even those of the three-vertex paths, and all single-edge
endpoints are outside the groups.

**Further count.** If s+m>√3 strictly, let i₀,i₁,i₂ count the sites
in I with respectively zero, one and at least two d-partners anywhere
in the original set. Let E₂ count minimum pairs from B to the last
class. Then E₂≤i₂, these pairs use distinct multiply supported B
sites, and

    μ(m) ≤ n+4i₀+2i₁ − [U_free + (J_B−E₂)] + R.            (3)

Thus, for example, with at most two minimum sibling chords per
pivot and all sites in I having at least two d-partners, the
minimum is rare (μ(m)≤n). If I is empty, (2) suffices even at
s+m=√3. Neither (1) nor a pin-degree hypothesis is claimed
automatic.

## 1. Active incidences and a three-disk obstruction

Use the local calculations of
[2106 §§1,3](../minimum-distance-rarity-supported-forests-2106/theorem.md).
The matching transversal gives the ranks, D<1.084 and d≥D/√2.
Hence m≤w<.102, w²+√3 w=p, σ/w>√3/2 and

    s≥√3−m>D,       (D−d)/m = σ/m + s/(1+d)>1.

In particular 1−m>m. By the two nonsibling cases of 2106 §1
every minimum pair within A is a sibling pair. Indeed the
no-common-mate test gives separation at least p/D>w, and
a common-mate pair with a nonleaf gives separation >w by the
three-edge path comparison. Neither test presupposes a bound
on separations of other sibling leaves.

For a minimum pair XZ with X active, Z inactive, Z is unit from
every diameter mate O of X since OZ≥D−m>d. Thus Z is in B.
As in 2106 §1 the cosine at X between XZ and XO is

    (p+m²)/(2Dm) ≥ (p+w²)/(2Dw) = √(1−1/(4D²)) > √3/2.

So X has at most one such Z by minimum separation. Moreover
an active vertex of degree ≥3 has none: the three mates would
lie on two distinct circles about X and Z of radii D and one.

We recall the elementary cap argument of
[2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md).
The common unit disks at the three vertices of a unit equilateral
triangle have intersection of diameter at most one. At each vertex
the directions between the two unit vectors from the other vertices
to it are supporting normals; in such a direction the vertex is
extreme and its own disk bounds the opposite projection by one.
Those three closed cones and their negatives cover all directions.

It follows that unit disks at three sites of side lengths 1,1,L
with 1≤L≤D have the same diameter bound on their intersection.
From the vertex common to the two unit sides the angle spans at
least π/3; every disk centered on the intervening short unit arc
also contains the intersection. Indeed the endpoint directions u
satisfy Y·u≥|Y|²/2 for a point Y of the intersection relative to
that vertex; intermediate directions are nonnegative combinations
with coefficient sum at least one. Now choose two directions π/3
apart. The bound holds also for sides D,D,1: insert the equilateral
apex on the unit base on the side of the D,D apex. It lies between
the midpoint and that apex, so its unit disk contains the intersection
by convexity in the center. In either case a diameter from a component
avoiding the three sites is impossible, since both its ends would
belong to this intersection.

## 2. The witness of a leaf is singly supported

Let X be a diameter leaf with mate O, and Z an inactive site with
XZ=m. We have OZ=1. At Z,

    cos ∠OZX = (m²−p)/(2m) ≤ −√3/2.

Suppose Z has a second unit support T. Since X is a leaf,
XT≤1. If XT≤d, the cosine of ∠XZT is at least
(s+m)/2≥√3/2, hence ∠OZT≥2π/3 and OT≥√3>D.
Otherwise XT=1, so ∠XZT=acos(m/2)<π/2. Thus ∠OZT>π/3,
OT>1 and necessarily OT=D. But O,X,T now have sides D,D,1,
impossible by §1 with a diameter in another component. Therefore
O is the sole support of Z.

This is an assertion about **each** inactive witness, not about
different leaves having different witnesses. For example, if
two sibling leaves at mutual distance m share Z, then Z is a
unit step from O on their perpendicular bisector. The altitude
to their base from Z is √3 m/2. Since OZ=1 the two possible altitudes from O are 1±√3 m/2.
The minus choice gives D²<1, while the plus choice requires
p=m²+√3 m, i.e. m=w.
The count below allows the shared witness at equality.

## 3. Singleton paths and the group ledger

We detail the support argument as (1) permits equality. If Z,Z′
in B have separation m, their support sets coincide. Otherwise,
if neither contains the other, choose a support P of Z alone
and T of Z′ alone. Projecting on ZZ′, with Z at zero, gives
coordinates ≥(s+m)/2 and ≤m−(s+m)/2 respectively. Thus PT≥s>D.
For proper containment choose a support P of Z alone and a
common support T, interchanging Z,Z′ if needed. The directions
to P and T from Z make angles respectively ≤π/6 and acos(m/2)
with ZZ′. Hence

    PT² ≥ 2−√3 m/2−√(1−m²/4) ≥ 1−√3 m/2 > d²,

since s≥√3−m>√3/2. Then PT≥1; the 1,1,PT cap of §1 at
Z,P,T contradicts the existence of another diameter avoiding
them. Equal support sets with two members are impossible for
distinct Z,Z′, since the two intersections of unit circles
would have separation ≥√(4−D²)>D.

Thus all edges counted by e(B) lie on the lists of singly
supported B sites, grouped by their unique support O. On each
unit circle the list lies in an angular interval of length at
most π/3: every pair has distance at most one, and lifting
relative to one position first gives a range ≤2π/3, hence
actually ≤π/3. The minimum edges are precisely consecutive
gaps equal to 2 asin(m/2). Consequently each list induces a
disjoint union of paths, including singleton paths. Let C
count all such paths. Then

    e(B)=b−J_B−C.                                           (4)

Let U be the number of active sites with no minimum neighbor
in B. The active incidence count in §1 gives

    E_A = a−U + Σ_v g_v.

For each v with g_v>0, if any participating leaf has an inactive
minimum neighbor, §2 supplies a path in (4) on the singleton
list supported by v. Use **one** such path. If none does, use
one missing active incidence at a participating leaf instead.
For g_v≥2, at least three distinct leaves are present; hence v
itself has no inactive minimum neighbor, giving one further
missing incidence. These payments are disjoint. Pivots cannot
take the same path since the support is unique; a single path
may serve many leaves of one pivot but is charged only once.
Missing active incidences used here belong to distinct groups,
not to U_free. Thus

    Σ_v min(g_v,2) ≤ C + U−U_free,

which proves (2). No multiplicity of a shared witness, including
the double contact when m=w, was converted into a second path.

## 4. Remaining minimum edges under the strict test

Assume s+m>√3. We give the remaining count to specify exactly
which reserves can be combined with (2). It uses the local
inheritance test of 2120 §2 and the hexagon argument of
[2140 §3](../separated-diameter-hinges-rare-distance-2140/theorem.md),
not their global graph hypotheses.

For Z in B and Y in I at distance m, the ray ZY makes angle
strictly less than π/6 with the ray to any fixed unit support
of Z. Thus Z has at most one such neighbor. Every d-partner
of Y is a unit support of Z by 2120 §2, whose local proof uses
only D<5/4, m≤w, s+m>√3 and at least three components. The m
circle about Y and a unit circle about its one d-partner give
at most two possibilities for Z if Y is in class one. In class
two the two support circles give at most one possible Z within
the configuration by their intersection separation. This proves
the assertion on E₂ and bounds class-one mixed edges by 2i₁.

The supported-layer test of 2106 §2 bounds minimum edges within
the last two classes of I by i₁+i₂: the witnesses have radius d
and cover the entire layer, and m<d/5, 2d²≥D² imply
d²+(d−m)²+d(d−m)>D². All minimum edges meeting class zero cost
at most 5i₀. Indeed charge one there, splitting a class-zero
internal edge equally. Six neighbors at m, the angular maximum,
force a regular hexagon. None is active; any B neighbor has
already spent its possible I contact at the center, forcing
both adjacent neighbors into B and hence the whole ring into B.
A unit witness of a B vertex then covers all six. In an all-I
ring, a d-witness of a supported vertex likewise covers all six.
In either case the reverse of its direction from the center is
within π/6 of that vertex's ray (the vertex is farthest). Two
opposite witnessed vertices would force witness separation
at least √3(d−m)>D, using d/D≥1/√2 and m/D<.102. Hence the
all-B ring is impossible, and an all-I ring has at least three
unsupported vertices. A degree-six center therefore pays at
most 9/2; all other centers pay at most five.

Adding (2), 2i₁+E₂, i₁+i₂ and 5i₀ gives (3). In particular
the singleton paths used in (2) consume none of the multiply
supported credits J_B−E₂, and the missing active payments do
not consume any free pivot reserve. This is a minimum-layer
inequality, not a proof that both larger ranks are simultaneously
rich or that all diameter forests have two rare lengths.

The sharpness constructions in [examples.md](examples.md) are
separate from the upper bound. The accompanying finite checks
are supplementary.