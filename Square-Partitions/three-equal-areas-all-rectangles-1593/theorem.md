# The Y–strip transition for least-perimeter thirds of every rectangle

## Statement

Normalize the shorter side to 1 and write the open rectangle as
`R=(0,1)×(0,H)`, with `H≥1`. A partition is a triple of measurable sets
modulo null sets. Prescribe their areas `Aᵢ>0`, summing to H, and count
internal interfaces once:

    L(E) = ½ Σᵢ P(Eᵢ;R).

There is no connectivity, symmetry, smoothness or equilibrium hypothesis.
Set

    C = π/6 + √3/4,          a₀ = 1−C/2,
    H₀ = 3a₀ = 3−π/4−3√3/8 = 1.565082783764… .

**Equal thirds.** The minimum is

    min{2, 2H/3 + C}.

For H below H₀ the only optimizers are the Y described below; for H above H₀
they are the three parallel strips. At H₀ precisely both kinds minimize.
This classification includes area-preserving relabelings and rectangle
isometries.

**Prescribed areas.** More generally let `m=minᵢ Aᵢ≥1/π`,
`a=min(m,a₀)`, and `M=2a+C`. Then `L≥M`. The complete list of equality
configurations is as follows, admitting only label assignments with the
prescribed areas.

* If `m≥a₀`, use two parallel length-one crosscuts, in any order of the
  strip areas.
* If two of the areas equal `a`, use the following Y or its isometric image.
  Its two terminal corner areas are `a,a`.

Thus the bound is sharp whenever the two smallest areas coincide, and
whenever all three areas are at least a₀. When the list is empty, the bound
is strict; we do **not** identify the minimum for that remaining case.

**Stability.** For any fixed data with a nonempty equality list, let
`d(E)=min_F Σᵢ |Eᵢ △ Fᵢ|`, with F ranging over the list. There exists a
finite constant B, depending on the data, such that

    d(E)² ≤ B (L(E)−M).

The exponent two is best possible; no best constant is claimed. In
particular B is not asserted uniform across a change of minimizing type.
For shorter side b, scale all areas by b² and lengths by b to return from
the normalized formulas. The sum of planar perimeters in the normalized
rectangle is `2(1+H)+2L`.

**Attainment.** For the Y set `h=2a−π/6+√3/4`. Draw the trunk from
`(1/2,0)` to `(1/2,h)`. The left arm is
`v=h+√(1−u²)−√3/2` on `0≤u≤1/2`; reflect it at the midline for the
right arm. Here `h>0` and the maximum ordinate is `2a+1−C<H` since
`H≥3a` and `a>1−C`. The left terminal area is
`h/2+π/12−√3/8=a`, and the length is `h+π/3=M`. The strip length is 2.

The argument extends the repository’s [square calibration](../three-equal-areas-minimum-perimeter-1468/theorem.md),
[unequal-area bound](../three-prescribed-areas-two-equal-smaller-1472/theorem.md) and
[stability argument](../three-equal-areas-sharp-stability-1493/theorem.md).
The main additions are a crossing dichotomy, a lens estimate, a satellite
budget that works up to the transition, and uniform control of the fields
for competitors near length two. See [prior art](prior-art.md) for scope.

## 1. The finite problem and crossings

Work first with a finite embedded polygonal interface graph: degree-three
interior junctions, degree-two bends, distinct degree-one tips in open
walls and no other boundary contacts. Simple closed components are allowed.
Open faces have distinct labels across every edge, but a label may occupy
many faces. The passage to arbitrary partitions is given in §7.

A face *crosses* when it meets two opposite walls in open intervals. Such
a face contains a simple polygonal path between these walls with the path's
interior in the face. A label crosses if one of its faces does. Crossing
paths of different faces cannot join perpendicular pairs of walls, by
separation in a rectangle. For paths joining the same walls, choose disjoint
paths in their respective faces; their endpoints occur in the same order
on both walls. These facts follow by adjoining boundary arcs to a crosscut
and using the Jordan curve theorem.

Write P for relative perimeter. An uncrossed face of area v costs at least
`√(πv)`: it meets at most two adjacent walls, so reflect across those
walls and use planar isoperimetry. With one wall the bound is `√(2πv)`;
with none it is `2√(πv)`. Isolated contacts do not affect lengths.
Perimeters of different faces of one label add, since they do not share an
edge. Thus an uncrossed label of area v also costs at least `√(πv)`.

For any union D of faces, merging across all internal edges, we have

    P(D) ≥ min{1, √(π|D|), √(π|R∖D|)}.                         (1)

Indeed, apply the uncrossed estimate to the components of either color if
it has no crossing path. If both colors cross, they cross in the same
direction, so almost every perpendicular slice meets both and costs at
least one cut. Its integrated count is at most P(D), by projection.
This proves (1), and shows in particular that a crossing face with
complementary area at least `1/π` costs at least one. In the two-color
argument the finite graph has only bends and ordinary tips after merging:
at a trivalent vertex either no edges or two separating edges survive.

If **all three** labels cross, the same projection gives `L≥2W` where
`W≥1` is the distance between the crossed walls. We need a stronger
estimate when **exactly two** labels cross. Let the third label have area v.
Then

    L ≥ W + κ√v,         κ = 2√(π/3−√3/4).                     (2)

To prove this take the two paths across the walls `x=0,W`, rotating axes
if needed. Their middle band is bounded by these paths and the wall
intervals between their tips. Each third-label face is either in this
band or exterior to it. Exterior third-label faces cost at least
`√(π·area)` each, chargeable on distinct interfaces. The middle band
costs at least

    W + Σ_F (P(F)−w(F)),

summing over its third-label faces F, with w(F) the width of the x-projection.
Indeed count their boundaries first. At each generic x not in any of
these projections a cut between the other two labels is required:
a vertical line has a subinterval in the band connecting the paths
(e.g. take consecutive intersection points of different paths). Hence
the uncharged interfaces project onto a set of measure at least
`W−Σ w(F)`. No intervals along the two paths are charged, since they
lie inside their faces.

Here is the needed **lens estimate** for one such F of area b and width w.
It has no contact with the two walls parallel to the x-axis and can meet
at most one of `x=0,W`. Orient and translate the x-coordinate locally
so the projection is `[0,w]` up to endpoints and any free wall is at 0.
Take `λw=√3/2`. For the outer normal n integrate

    1 ≥ λx nₓ + √(1−λ²x²) |nᵧ|

on the charged boundary. The first term integrates to λb by divergence,
also when there is a free wall since x vanishes there. The second integrates
to at least twice the integral of the weight over the projection, by
vertical slices; almost every slice in the projection has at least two
charged endpoints. Thus

    P(F)−w ≥ (√3/2)b/w + (2π/(3√3)−1/2)w ≥ κ√b.

Summing and using `√π>κ` proves (2). No path or interface here was
assumed to be a graph.

## 2. A budget for all satellites

Let `ε=max(0,L−M)≤.001` throughout the near-minimum argument. If all
three labels cross, defer to §5. Exactly two crossings are impossible by
(2) and the guard `1+κ√a>M+.001` below. Thus at most one label crosses.

Put `s=√(πa)`. Charge a baseline of s to each uncrossed label and 1 to
the crossing label if present. At least two baselines are s, and `s≥1`.
The total excess available is at most

    B₀ + 2ε,            B₀ = 2M−1−2s < .45.

A crossing label has a unique crossing face: each such face costs at least
one by (1) and its complement contains the other labels of total area
at least `2a`. Keep this face as its core. The remaining faces, called
satellites, cost at least `√(πd)` if their total area is d.

For each uncrossed label keep a largest face as core. Its area must exceed
`a/2`: otherwise summing `√v≥v/√(a/2)` would make the label cost at
least `√2 s`, excluded by `B₀+2ε<(√2−1)s`. Its total satellite area
d is less than `a/2`, since otherwise the core and satellites together
again cost at least `√2 s`. Its excess over s is at least

    fₐ(d) = √(π(a−d)) + √(πd) − s.

This increasing concave function on `[0,a/2]` vanishes at zero and is
at most `√(πd)`. Put

    D=.05 for a≤.4,        D=.11 for a≥.4

(using either at the common endpoint). Then `D<a/2` and
`fₐ(D)>B₀+2ε`. If the *total* satellite area δ were at least D,
trim individual satellite totals to sum to D. The preceding excess
bounds still hold at the trimmed totals (including for a crossing label).
By concavity, their sum is at least `fₐ(D)`, a contradiction. Hence
`δ<D`.

Group satellites by edge adjacency irrespective of label. Assign each
connected group to a core with largest total shared edge length. At least
one such core is adjacent, by connectedness of the face adjacency graph
(obtain paths by joining generic interior points transversally). The
result consists of three connected chambers. The erased length includes
at least one third of the boundary of the satellite union inside R.
By (1), since `δ<.11` and `H≥1`, the repaired length satisfies

    L′ ≤ L−r,            r = √(πδ)/3.

No edges are added. A merged trivalent vertex disappears, remains
trivalent, or becomes a bend. Each chamber has area at least `a−δ`,
and the total of its and the others' positive area losses is at most δ.

## 3. Repaired topology and the scalar guards

Put `t=√(π(a−δ))`, `p=min(1,t)`. Each repaired chamber costs at least
p; an uncrossed one costs at least t. If all cross, defer to §5. If
exactly two cross, (2) gives `L≥1+κ√(a−δ)+r>M+.001`, impossible.

With at most one crossing chamber, any off-wall chamber would give
`2L′≥2t+2p`. This too is impossible. There is therefore no cycle of
internal interfaces, since it would enclose an off-wall chamber.
Every nonempty tree with k boundary tips contributes k−1 additional
faces by Euler's formula after adjoining the rectangle boundary. These
contributions sum to two. Two simple cuts would each isolate a different
end chamber, at least one of which is uncrossed, again giving `L′≥t+p`.
Therefore the interfaces are a Y, with one interior junction and three
tips. If the tips are not on distinct walls, two consecutive tips enclose
a cornerless wall interval. Its chamber meets just one wall, and at
least one other chamber is uncrossed. This gives
`2L′≥(1+√2)t+p`, also impossible.

Here are all interval checks used through this point and in §4. They are
included to make the displayed strict comparisons independently reproducible.
For `1/π≤a≤.4` take `D=.05`; for `.4≤a≤a₀` take `D=.11`.
For `0≤δ≤D` the following bounds hold:

    .45−B₀ > .01,                  (√2−1)s−B₀ > .09,
    fₐ(D)−B₀ > .005,               D < a/2,
    1+κ√(a−δ)+r−M > .13,           p+t+r−M > .19,
    (1+√2)t+p+2r−2M > .09,        .87−(M−t) > .007.

Each difference (using `a/2−D` for the fourth) is concave on its
indicated rectangle in `(a,δ)`: square roots of nonnegative affine
functions are concave, taking the minimum with a constant preserves
concavity, and `fₐ(D)−B₀` simplifies to
`√(π(a−D))+√(πD)+s+1−2M`. It therefore suffices to check the corners.
See [check.py](check.py) for rational enclosures; no network search is used.

## 4. The Y lower bound in either direction

Choose coordinates so the tips are on the left, right and bottom walls.
Let W be the width in these coordinates, thus 1 or H. Scale both axes
by `1/W` inside this section. The rectangle now has width one, and
the three oriented arms U,V,T run from the left, right and bottom walls
to a junction `(x,y)`, with `x≤1/2` after reflection. Let A,B denote
the **unscaled** areas of the left and right terminal corner chambers.

Write `l_U,l_V,l_T` for scaled lengths. The terminal chambers do not
cross, so `l_U+l_T≥t/W` and `l_V+l_T≥t/W`. Consequently

    (l_U+l_V)/2 ≤ (L′−t)/W ≤ .87,      l_T ≤ L′/W−1 ≤ 1+ε.

The first bound, from the last guard, provides room for the off-center
calibration even at the transition. Set

    d₀=1/2−x,     k=min(2d₀, 1/(2+2ε)),
    α=1+k,        β=1−k,       γ=2k,
    G_μ(z)=∫₀ᶻ √(1−μ²q²) dq    for 0≤μz≤1.

In coordinates `(u,v)`, with `w=1−u` for the right arm, use these
unit tangent fields:

    U in (u,v):     (√(1−α²u²), −αu),
    V in (w,v):     (√(1−β²w²), −βw),
    T in (u,v):     (−γv, √(1−γ²v²)).

They are defined on the *whole* arms: `β≤1`, `γ l_T≤1`, and
`l_U≥2u_max−x, l_V≥1−x` give
`αu_max≤(1+2d₀)(.87−d₀)<.94`.

Let S denote the sum over the arms of the nonnegative integrated errors
`∫(1−tangent·field) ds`. As in the square proof, Green's formula gives

    A/W² = ∫_U v du − ∫_T v du,       B/W² = ∫_V v dw − ∫_T v dw.

By parts the three field integrals are respectively

    G_α(x) + αA/W² − α∫_T u dv,
    G_β(1−x) + βB/W² − β∫_T (1−u) dv,
    G_γ(y) − γxy + γ∫_T u dv.

Since γ=α−β the result is the identity

    L′/W = (αA+βB)/W² + C + Q + J + S,
    Q = G_α(x)+G_β(1−x)−C,       J = G_γ(y)−(1−2kd₀)y.           (3)

To bound Q, put `g(z)=∫₀¹√(1−z²q²)dq`; then
`G_μ(z)=z g(μz)`, `g(1/2)=C`, and g decreases.
If `k` is replaced by `k*=min(2d₀,1/2)` then
`αx,β(1−x)≤1/2`: for `d₀≤1/4` both equal `1/2−2d₀²`;
otherwise `x≤1/4`, `α=3/2` and `β=1/2`. Denote this comparison
value of Q by Q*. Thus `Q*≥0`. Since `|k−k*|≤ε/2` and
`|g′|≤1` up to .501 by differentiation, `|Q−Q*|≤ε/2`.

For J, concavity of `g(√z)` on `[0,1]` gives
`g(u)≥1−(1−π/4)u²`. Therefore, using `k≤2d₀`,

    J ≥ 2kd₀y [1−4(1−π/4)(1+ε)²] ≥ 0.

Write Aᵢ,Aⱼ for the original prescribed areas of the terminal labels.
We have
`αA+βB≥2a+(Aᵢ+Aⱼ−2a)/2−3δ/2`. Combining with (3),

    L−M ≥ (W−1)(C−2a/W) + (Aᵢ+Aⱼ−2a)/(2W)
           + r−3δ/(2W) + W(Q*+J+S) − Wε/2.                  (4)

All terms before the last are nonnegative: if `W=H`, then
`2a/W≤2/3<C`; and
`r−3δ/(2W)≥(√π/3−1.5√.11)√δ>.09√δ`.
In particular `L<M` is impossible, since then ε=0. This proves the
finite lower bound, including all deferred three-crossing cases where
`L≥L′≥2` directly.

## 5. Stability when all labels cross

For fixed data, take ε tending to zero; now `ε=L−M`. Work with either
the original or the repaired network in which all three labels cross,
using `δ=r=0` if no repair was made. Its length is at least `2W`
where W is the span. Thus for sufficiently small ε necessarily
`M=2`, `W=1` and `r≤ε`, so `δ=O(ε²)`.

Use horizontal crossing paths. Almost every vertical slice has at least
two cut points, and if there are exactly two the label order is the
fixed one of these paths. To see the order even for nonmonotone paths,
choose the middle path between the other two. Any vertical interval
joining the outside paths meets it, by separation; the lower and upper
paths similarly separate the respective walls from the middle path.
Equivalently one can pick intersections successively down from the
upper path to the bottom wall and use separation at each step.

Let N(x) count the cuts, and X,Y be total absolute horizontal and vertical
variations along all interfaces of this network. Projection and the
triangle inequality in the plane give

    2≤X=∫N(x)dx,        X²+Y²≤(2+ε)².

Thus exceptional x with more than two cuts have measure at most ε,
and `Y=O(√ε)`. For the length fᵢ(x) of label i on each slice, the
essential oscillation is at most Y: a change between two generic slices
can only occur at ordinates in the vertical projection of an intervening
interface. The mean of fᵢ differs from Aᵢ by at most δ. Consequently on
each good slice the two separating heights differ from their prescribed
strip heights by `O(√ε)`. Bad slices cost at most `2Hε` in integrated
summed symmetric difference. Adding at most `2δ` for undoing repair
proves `d(E)=O(√ε)` in this case.

## 6. Stability in the Y case

Consider a sequence with ε tending to zero in §4. By (4), for all
sufficiently small ε the orientation must have `W=1` and the two
terminal areas before repair must be exactly `Aᵢ=Aⱼ=a`: all other
choices have fixed positive deficits. Also `δ=O(ε²)` and
`Q*+J+S=O(ε)`. For each arm, with unit tangent τ and its field F,

    ∫|τ−F|² ds = 2∫(1−τ·F) ds = O(ε),     ∫|τ−F| ds = O(√ε).      (5)

The last assertion uses bounded length. Only x=0 and x=1/2 can give
`Q*=0`, by strict decrease of g and the product bounds in §4. The
first possibility cannot occur as a limit. Indeed if x tends to 0 then
k tends to 1/2, so the bound on J forces y to 0. The horizontal component
of the left field is uniformly positive by `αu<.94`; (5) implies that
the left arm's length tends to 0. On the trunk its field’s vertical
component is nonnegative. Integrating (5) from any point to the junction
shows that its ordinate is at most `y+O(√ε)`. Hence this whole arm
lies at ordinates tending uniformly to zero; the field’s vertical
component then tends uniformly to 1, and its length tends to 0 as well.
The left terminal area would tend to zero, contradicting `A→a>0`.

We conclude that x tends to 1/2. Eventually `k=k*=2d₀` and
`Q*=g(1/2−2d₀²)−g(1/2)≥d₀²/4` since `−g′(u)≥u/3≥1/8` on
`[3/8,1/2]`. In particular

    x=1/2+O(√ε),      α,β=1+O(√ε),     γ=O(√ε).

By (5) the trunk has absolute horizontal variation `O(√ε)` and vertical
displacement equal to arclength up to `O(√ε)` uniformly along it.
On either side arm use u measured from its own wall and μ=α or β.
The product μu remains uniformly below one: for the right arm use
`w_max≤.87+d₀` as in §4. Along the field the derivatives with
respect to arclength of

    arcsin(μu)/μ,            v−√(1−μ²u²)/μ

are 1 and 0. Their gradients are uniformly bounded here. Thus, with
ρ arclength measured from the wall, (5) and the junction coordinates
give uniformly along the arm

    arcsin(μu)/μ = ρ + O(√ε),
    v = y + √(1−u²) − √3/2 + O(√ε).

In particular both side lengths equal `π/6+O(√ε)`. Using the first
area identity in §4 at W=1, the trunk integral is `O(√ε)`. Integrate
the displayed main term for v on U by its antiderivative even if u
backtracks; the error uses bounded total variation. This gives

    a+O(δ) = A = y/2 + π/12 − √3/8 + O(√ε).

Thus `y=h+O(√ε)`. The three arms with normalized arclength
parametrizations are uniformly `O(√ε)` from those of the stated Y,
including endpoints. Close each chamber curve by its wall interval,
matching corners and interpolating along the respective wall segments.
The paired closed curves are uniformly `O(√ε)` apart. Outside such a
neighborhood of the reference curve, linear interpolation preserves
winding number, hence chamber membership. The neighborhood has area
`O(√ε)`, by covering a fixed rectifiable curve with `O(1/√ε)` disks
of radius `O(√ε)`. Undoing repair adds at most `2δ` to the summed
symmetric difference. This proves the required stability. At zero
deficit the same equalities hold, or one can use the estimates with
arbitrarily small upper bounds on the deficit.

## 7. All measurable partitions and sharpness

We recall the [exact-area density argument](../four-equal-areas-minimum-perimeter-1453/density.md)
to clarify the dependence on the domain and number of labels.
For a finite-perimeter partition use Braides–Conti–Garroni,
[Density of polyhedral partitions](https://arxiv.org/abs/2105.14530),
Theorem 2.1 and Corollaries 2.4–2.5, on the bounded Lipschitz rectangle.
This gives finite polyhedral approximations converging in measure in
each label and in relative interface length. Area errors can be removed
by transfers from surplus to deficit labels inside disjoint small
axis-aligned squares, one reserved around a distinct interior density
point of the original donor for each ordered pair. The transferred
approximating donor mass is continuous in the side length and positive
eventually in each fixed small square. The required masses tend to zero
so the side lengths can tend to zero. Recolor just the donor material:
existing interfaces can only be retained or deleted inside each square,
and added length is bounded by its boundary length.

To enforce the finite graph convention, reserve disjoint clean straight
segments along a spanning tree of the label adjacency graph, connected
by generic paths across edges. Inside arbitrarily small disjoint vertex
neighborhoods away from the reserved segments, resolve high interior
degrees by plane trivalent trees preserving cyclic order of sectors,
and separate wall tips onto open sides in the same order (at a corner
use the two incident open sides). Drop equal-label edges. These
polygonal changes have arbitrarily small area and length cost for each
fixed finite approximant. Restore the resulting tiny area errors along
the reserved straight segments by signed triangular bumps: the required
transfers are the subtree sums of the errors and tend to zero as the
neighborhoods shrink. Choose neighborhoods sufficiently small for each
approximant that all bumps fit, with length changes tending to zero.
The resulting exact-area partitions have the stated finite graph form;
lower semicontinuity supplies convergence of lengths.

Apply the finite bound and stability to this approximating sequence.
For fixed data the near-minimum estimates in §§5–6 are uniform for
small deficit (there are finitely many orientations and label choices).
For larger deficit use `d≤2H`. Distance to a finite family is continuous
under convergence in measure. If the equality list is empty, neither
§5 nor §6 admits any sequence of deficit tending to zero. This proves
the stated lower bound, classification and stability modulo null sets;
infinite perimeter is automatic.

Finally perturb an isolated straight subsegment of length b of a trunk
or strip interface by transverse displacement `η sin(2πu/b)` along it.
For sufficiently small η this preserves areas exactly and changes the
summed symmetric difference by `4b|η|/π`. The length increase is at
most `π²η²/b`. Other distinct members of the finite equality list have
fixed positive distance, so the original member remains nearest.
No smaller exponent than two is possible.
