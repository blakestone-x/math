# A uniform strip regime for arbitrarily many prescribed areas in a rectangle

## The theorem

Let `R=(0,1)×(0,H)`. Prescribe n≥2 areas Aᵢ summing to H, with

    Aᵢ ≥ 63/100     for every i.

Minimize `L(E)=½ Σᵢ P(Eᵢ;R)` over measurable partitions of R with those
areas, modulo null sets. No connectivity, equilibrium or shape assumption
is imposed. Then

* **The minimum is n−1.** The only optimizers are strips separated by
  n−1 straight unit crosscuts, in any order of the prescribed areas.
* **Uniform stability.** Let ε=L−(n−1) and let d be the minimum of
  `Σᵢ |Eᵢ △ Sᵢ|` over these labeled strip partitions. For
  `0≤ε<1/10000`,

      d ≤ 4√(2(n−1)ε+ε²) + 4nε²/π.                              (1)

  Both orders `√(nε)` and `nε²` are needed for a bound uniform in n.
  For fixed data the resulting quadratic stability exponent is sharp,
  with constants not asserted optimal.
* **Range.** For equal areas the sufficient aspect ratio is
  `H≥.63n`. No coefficient smaller than `1/√3` works for all n,
  even restricting competitors to connected chambers. We do **not**
  determine the optimal coefficient.

For shorter side w, the area hypothesis is `Aᵢ≥.63w²`; divide lengths
by w and areas, including d, by w² in the formulas. Internal interfaces
are counted once. The minimum of the sum of the planar perimeters is
`2(1+H)+2(n−1)` in the normalized coordinates.

**Why below 2/π matters.** In the infinite strip, count free perimeter
excluding the long walls `x=0,1` but including the two rectangle ends.
A chamber spanning the width costs at least 2 by projection. One not
spanning costs at least `√(2π·area)` by reflection and planar
isoperimetry, component by component. Summing thus gives the immediate
sufficient condition `Aᵢ≥2/π≈.63662`. Below that threshold individual
half-disks can cost less than 2, and the argument breaks down. We pool
the costs across each *pair* of incident faces. A short scalar certificate
then gives a strict charge gap for every label not spanning the width.

## 1. Finite networks and the accounting convention

First use a finite embedded polygonal partition, allowing closed
components, bends, interior triple junctions, and distinct simple tips
on the open walls. The labels on opposite sides of every interface
differ, but a label may have many faces. All areas are exact. Section 6
passes to arbitrary partitions.

A face *spans* if it is incident to a positive-length interval of
both walls `x=0,1`. Such a face contains a simple polygonal crossing path
joining the two walls, except for the path's endpoints which lie on the
walls. A label spans if any of its faces spans. In this proof P⁺ counts
a face or label boundary **including** the two ends `y=0,H`, but not
the walls `x=0,1`. Thus

    Σᵢ P⁺(Eᵢ) = 2L+2.

Faces of one label share no edge. Let u be the number of labels which
do not span. We prove in the finite class that

    2L+2 ≥ 2n + u/5000.                                        (2)

Only the finite version uses this topological classification.

For each boundary element of a face let `ν=(νₓ,νᵧ)` be its outward unit
normal. We assign a density, called a charge, to that element. A charge
can be negative. The sum of incident charges at an internal edge will
be at most 2, and the charge on an end at most 1; walls are omitted.
Thus the sum of integrated charges over all faces is at most `2L+2`.

## 2. A paired charge

Let q be piecewise linear on `[0,1/2]` through the following points,
with **both coordinates in thousandths**, and extend it by
`q(1−x)=−q(x)`:

    (0,0), (245,120), (275,70), (300,40), (325,16), (350,0), (500,0).

In particular `|q|≤.12`. For a face of a nonspanning label which meets
one wall, measure x locally from that wall and use the corresponding
local outward normal. The face's projection has endpoints 0 and b with
`0<b≤1`. Define

    λ(b) = (1+min(0,q(b)))/b,
    D_λ(x) = min{√(1−(λx−q(x))²),  √(4−λ²x²)−1},    0≤x≤b.

Here `λ=λ(b)`. The function λ(b) is nonincreasing, with λ(1)=1.
Indeed it is 1/b through `.65`, and afterwards each linear part
has derivative of λ with numerator `bq′(b)−1−q(b)<0` since
`q′≤120/245` wherever it is defined and `q≥−.12`.
Thus `0≤λx≤1` and `0≤λx−q(x)≤1`: use `q(x)≤x` for the first
side of the latter inequality and `λ(b)≤λ(x)` for the second.
In particular D is well defined and takes values in `[0,1]`.

Use the following three rules:

1. Every face of a **spanning label**, even a satellite, receives
   `|νᵧ|`.
2. A face of a **nonspanning label** incident to one wall receives

       λx νₓ + D_λ(x)|νᵧ|,                                      (3)

   in the local coordinates just specified.
3. A face of a **nonspanning label** incident to neither wall receives
   the constant .88.

Here is the check across interfaces. For rule 2 the first square root
in D gives

    λx νₓ + D_λ(x)|νᵧ| ≤ 1 + q(x)νₓ.

This last product has the same expression in **global coordinates**
on either side of the strip, since changing from the right-wall
coordinate reverses both q and the horizontal normal. Thus two rule-2
charges on opposite sides of the same edge sum to at most 2. The
second square root gives

    λx νₓ + (D_λ(x)+1)|νᵧ| ≤ 2,

so a rule-2 charge opposite a rule-1 charge is also admissible. A rule-2
charge is at most 1.12, handling rule 3. The other pairings are immediate.
At an end of R the horizontal normal component is zero, so the charge
is at most 1. No contact angle was assumed.

## 3. The charge earned by each label

A spanning label earns at least 2: almost every vertical line intersects
it in positive length, with at least two endpoints when the ends of R
are counted. Projecting boundaries to the x-axis integrates the endpoint
counts, exactly the rule-1 integral.

Let `A=.63`, `K=2+1/5000`. We show that every face of a nonspanning
label, of area v, earns at least

    K min(1,v/A).                                               (4)

For rule 3 this follows from planar isoperimetry:
`.88·2√(πA)>K`, and `√(v/A)≥min(1,v/A)`. For rule 2 integrate (3).
The first term gives `λv` by divergence: the only omitted wall is at
local x=0, where the horizontal field vanishes. The second term integrates
to at least `2∫₀ᵇ D_λ(x) dx`. Indeed the connected open face projects
onto the full open interval and almost every vertical slice there has at
least two counted endpoints. By §4,

    λ(b)A + 2∫₀ᵇ D_{λ(b)}(x) dx ≥ K.                            (5)

Since the integral is nonnegative and `λ>0`, the affine lower bound
at area v implies (4) for both `v≤A` and `v≥A`. The sum of the
truncated fractions in (4) over a label is at least one by its total
prescribed area. This proves (2), in particular the finite lower bound.

## 4. One-dimensional certificate for (5)

The following is the entire computer-assisted step. For `b≤.3`,
`λ(b)A≥2.1`. Split the remainder into 700 intervals
`[t/1000,(t+1)/1000]`, `300≤t≤999`. For b in one interval put l=t/1000.
Discard the nonnegative integral beyond l. On `[0,l]` the resulting
expression

    λA + 2∫₀ˡ D_λ(x) dx

is concave in λ between the two endpoint values of λ(b): each square-root
expression is concave there and their minimum is concave. All radicands
are admissible by §2. Hence the smaller endpoint value is a lower bound.
At either endpoint, D is concave in x on each grid subinterval of
length 1/1000 since q is affine there. Its trapezoidal sum is thus a
**lower** bound on the integral.

[check.py](check.py) evaluates the resulting 1,400 lower sums with integer
arithmetic. In detail, the grid stores q(j/1000) as the exact ratio
`q[j]/(1000·K_grid)`, where `K_grid` is a common multiple of the knot
spacings in thousandths. With λ evaluated at b/1000, both λx and
λx−q(x) then have integer numerator and denominator `1000·b·K_grid`.
For a square root with radicand `R/d²` the code takes
`isqrt(R·10^16)//d` in units of 10⁻⁸, rounding downward.
The subtraction by one in the second field is exact. Endpoints have
weight one, internal grid values weight two, and division by 1000
rounds down again for **twice** the integral. The area term rounds down
separately. The resulting smallest lower bound is

    200026087/100000000 > K,

on the interval `[.638,.639]` with λ at the right endpoint.
Run `python3 check.py` (Python 3.9 or newer); compare
[replay.txt](replay.txt). No floating-point approximations, topology
enumeration or assumptions about monotonicity of interfaces enter the
certificate.

## 5. Two scales in the stability estimate

Suppose `ε<1/10000`. By (2) every label spans. Keep one spanning face
per label as its core. Each core has `P⁺≥2` by projection. The sum of
P⁺ over the other faces (satellites) is therefore at most `2ε`, so no
satellite spans. By reflection across its one possible free wall and
planar isoperimetry, each satellite costs at least `√(2π·area)`.
Thus their total area δ satisfies

    δ ≤ 2ε²/π.                                                  (6)

Group satellites by edge adjacency without regard to labels. Give
each connected group to an adjacent core; one exists since the entire
face adjacency graph is connected, as seen by paths crossing edges
transversally and avoiding vertices. This adds no length and yields
one connected chamber per label. Each contains a spanning path.
The sum of label symmetric differences in this repair is at most 2δ,
and for any subcollection of labels the union's area changes by at
most δ.

Order the spanning paths from bottom to top, numbering the chambers
accordingly. Simple disjoint crossing paths have the same order on
both walls, and each separates the paths above from those below,
by the Jordan curve theorem. Thus only consecutive chambers can share
an edge: otherwise a path inside those two chambers crossing that edge
could join their spanning paths while avoiding an intermediate one.
The bottom and top walls are incident only to the first and last
chambers respectively, by the same separation argument.

Let X,Y be the sums over all repaired interfaces of absolute horizontal
and vertical variations. The integrated number of vertical slice cuts
is X, and every generic vertical slice meets all n chambers. Thus

    n−1 ≤ X,           X²+Y² ≤ (n−1+ε)²,

the latter by the triangle inequality applied to the pairs of absolute
variations. In particular some generic vertical slice has exactly
n−1 cuts since `ε<1`. Its labels are ordered from 1 through n by
adjacency and the wall labels. Write hⱼ for its j-th separating height.

Let Uⱼ be the union of the first j repaired chambers and Yⱼ the total
vertical variation of its interior boundary, for `1≤j<n`. These
boundaries partition the interfaces up to vertices, so `Σⱼ Yⱼ=Y`.
We have

    |Uⱼ △ ((0,1)×(0,hⱼ))| ≤ Yⱼ.

Indeed, at every generic ordinate outside the vertical projection of
that boundary, the whole horizontal slice has the membership seen on
the chosen vertical line. The measure of the exceptional ordinates
is at most Yⱼ. If `Hⱼ=Σ_{i≤j} Aᵢ` in this order, then
`|hⱼ−Hⱼ|≤Yⱼ+δ` by (6) and the repair observation. The summed distance
of all prefixes to the prescribed strip prefixes is at most
`2Y+(n−1)δ`. Each label is the difference of two consecutive nested
prefixes, so summing the label distances costs at most twice this
amount. Undo the repair at cost at most 2δ:

    d ≤ 4Y+2nδ ≤ 4√(2(n−1)ε+ε²) + 4nε²/π.

The estimate is independent of H. In particular long chambers do not
require an error bound proportional to their lengths.

## 6. Density, equality and examples

For partitions of finite perimeter, use the
[exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md).
For clarity, its only external approximation input is Braides, Conti
and Garroni, [Density of polyhedral partitions](https://arxiv.org/abs/2105.14530),
Thm. 2.1 and Cors. 2.4–2.5. It applies to **any finite** label set on a
bounded Lipschitz rectangle. Polyhedral approximants converge in measure
and in relative interface length. Transfer area errors from surplus to
deficit labels in disjoint shrinking squares at original donor density
points, using continuity of approximating donor mass in square side
length; recolor only donor material, so added length is bounded by the
square boundaries. Resolve high vertices by small trivalent polygonal
trees respecting the sector order, separate tips onto open walls, and
omit edges with equal labels. Reserve clean interface segments along a
spanning tree of the label adjacency graph before these resolutions;
the final arbitrarily small volume errors are corrected by signed
triangular bumps of the subtree area transfers there. For each fixed
approximant choose the resolutions small enough that the bumps fit and
all added lengths tend to zero. Lower semicontinuity then gives length
convergence as well as convergence in measure with **exact areas**.
No approximation constants need to be uniform in n.

Thus the lower bound passes to all finite-perimeter partitions.
For `ε<1/10000` the approximants eventually satisfy the same strict
condition, and d is continuous in measure as a minimum over a finite
family, so (1) passes as well. Infinite perimeter is immediate. The
straight strips attain n−1, and zero deficit in (1) forces precisely
those partitions modulo null sets. For planar perimeters, extending
the labels by zero adds exactly the rectangle boundary length in the
sum: the triangle inequality on boundary derivative measures gives
the lower bound since the indicators sum to the rectangle indicator;
lower semicontinuity along the finite approximations gives the reverse.

Here are two examples with equal unit areas. The prescribed strip
decomposition has n unit-height slots; each label in the stated order
overlaps its own slot in more than half its area for the small parameters
below, so no permutation improves the distance.

* Move every interface `y=j`, `1≤j<n`, by
  `τ sin(2πx)` vertically. Areas are unchanged,
  `d=4(n−1)|τ|/π`, and
  `ε≤π²(n−1)τ²` by the graph length formula. This forces the
  square-root order, in particular the quadratic exponent for fixed n.
* Move every cut up by v and give a quarter-disk of area v at the
  bottom left to the last label. All areas are again exact. Now
  `ε=√(πv)` and `d=2nv=2nε²/π`. Taking ε small and
  `nε³` large shows that a bound solely of order `√(nε)` cannot
  hold uniformly. Disconnected labels here are intentional.

For fixed data, the trivial bound `d≤2H` covers larger deficits with
a data-dependent constant in `d²≤Bε`.

## 7. A necessary lower limit on a universal coefficient

Here is an explicit finite **connected** staircase competitor. Fix
`0<a<1/√3` and a positive integer N, and write
`d₀=(1−a/√3)/2`. In the part `0≤y≤Na` of a width-one strip draw
the piecewise linear graph x=f(y) joining
`(d₀,ka)` for even k and `(1−d₀,ka)` for odd k in alternating order,
`0≤k≤N`. From each internal graph vertex draw a horizontal segment
of length d₀ to its nearer wall. Add a full-width cap of height a/2
at each end. At each end of the graph draw the same length-d₀ segment
to its nearer wall, joining the cap to the larger-width adjacent
half-cell. Equivalently the two caps occupy
`−a/2<y<0` and `Na<y<Na+a/2`, before a final translation.

Each side has area a/2 on every step since the average x-coordinate
is 1/2. A nonterminal cell occupies two successive half-cells on the
same side. Each terminal one-step cell receives one cap and is
connected through the uncut part of the cap boundary. Thus this gives
`n=N+1` connected cells of area a in a 1-by-na rectangle.
There are N slanted edges of length `2a/√3` and N+1 wall segments
of length d₀. The cut length is

    N(1/2+√3 a/2) + d₀.

It beats `n−1=N` for all sufficiently large N; explicitly the condition
is `a<√3(N−1)/(3N−1)`. Taking N large also ensures `na≥1`.
Hence the universal sufficient coefficient, if optimized, lies between
`1/√3` and .63. This construction compares lengths, not stability or
stationarity of a physical foam.

See [prior art and limitations](prior-art.md).
