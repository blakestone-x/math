# Five connected faces in the unit square: excluding every five-tip tree

Use the [finite embedded network class of the interior-face bound](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md): interior vertices of degree three, bends allowed, distinct tips of degree one on open sides, no other wall contacts, and internal length L counted once. **In this note each of the five labels occupies one connected open face of area 1/5.**

**Theorem.** If the internal graph is a single tree with five tips, then

    L > τ = 20996686/8388608 ≥ 2.503.

Consequently the sharp minimum in this connected-face finite class is

    M = 2 + 2√((1−√3+π/3)/5) = 2.502112930427… ,

attained by the four-spoke wheel. Indeed, the [preceding theorem, §§1, 5–6](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md) supplies the candidate, M<2.503, and the reduction of a strict connected-face improvement to a five-tip tree. The configuration and constant are prior work; see the references there and [OEIS A307237](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307237.seq).

**Scope.** This is a computer-assisted geometric lower bound. Arbitrary curved or backtracking arms are covered, not just straight chords or circular arcs. The proof does not settle disconnected labels. In particular, a strict measurable improvement would still admit finite approximants, but those would have to use disconnected labels, with all off-wall faces of area below 1/10. No preservation of connectedness under approximation is assumed.

## 1. The side profiles

The three trivalent vertices form a path J₀,J₁,J₂ after suppression of bends. The two arms at each end meet consecutive wall tips: the path through those arms cuts the square into two pieces, and the rest of the tree, attached through the third arm, lies on just one side. Number tips 0,…,4 in positive order so their incident vertex indices are

    α = (0,0,1,2,2).

This is possible by choosing which end is first. Every face has one wall interval. Rotate to put tip 0 on the bottom wall; sides in positive order are bottom, right, top, left. For successive tips record the numbers of corners c₀,…,c₄ crossed on the positive wall arcs, including the wraparound. These are nonnegative integers of sum four. Set w₀=0 and wᵢ=∑_{j<i}cⱼ. The side of tip i is wᵢ modulo 4.

There are 70 profiles. Reflection and reversal of the vertex path send c to (c₃,c₂,c₁,c₀,c₄); the 38 reflection classes include 19 with at most two zero entries. In [verify.cpp](verify.cpp), the base-five strings of length five with digit sum four generate **all 70 profiles**, including reflected partners. The reflection count is a check, not a shortcut.

## 2. A signed-area estimate for a single arm

Write ℓ for the length, parametrize with constant speed ℓ on [0,1], and measure signed areas using ½∫(x dy−y dx).

* **Internal edge.** Let d be the endpoint distance and a the signed area of the oriented edge closed by its reverse chord. Use positively oriented coordinates with endpoints (0,0),(d,0). Then a=∫x y' dt=∫(x−mean(x))y' dt. Also ∫y'²≤ℓ²−d² since ∫x'=d, and
  ∫(x−mean(x))²=½∫∫(x(s)−x(t))² ds dt≤ℓ²/12 by Lipschitz continuity.
* **Wall edge**, oriented from the tip toward its vertex. Let d be the perpendicular vertex distance to the wall and h the perpendicular foot. Let a be the signed area of the loop from h along the wall to the actual tip, then along the edge to its vertex and straight back to h. In positively oriented coordinates with origin h and x the inward normal coordinate, a=∫x y' dt on the edge alone: the other two segments contribute zero to ∫x dy. Again ∫y'²≤ℓ²−d², and ∫x²≤ℓ²/3 since |x(t)|≤ℓt.

Thus by Cauchy–Schwarz, with m=12 internally and m=3 at a wall,

    a² ≤ ℓ²(ℓ²−d²)/m ≤ 2ℓ³(ℓ−d)/m.

The loop need not be simple, and no coordinate monotonicity is used. If ℓ≤U then, for **any real** g,

    ℓ ≥ d + g a − g²U³/(2m).                                    (1)

This follows by completing a square; the zero-length case is immediate.

## 3. Where the four area equations enter

Use edge order 0,…,4 for the wall arms pointing inward, followed by edges 5 and 6 pointing from J₀ to J₁ and J₁ to J₂. Write hᵢ for the foot of J_{αᵢ} on its wall. Replace the five wall arms by those perpendicular segments and the two internal edges by chords **only for a signed-area baseline**. The feet can be out of order.

For the first four faces, indexed by the wall interval from tip i to tip i+1, the oriented edge-incidence matrix is

    B = [ −1  1  0  0  0   0  0 ]
        [  0 −1  1  0  0  −1  0 ]
        [  0  0 −1  1  0   0 −1 ]
        [  0  0  0 −1  1   0  0 ] .

Indeed each actual face traverses the boundary positively, follows the next arm inwards, returns along the vertex path and then along the first arm outwards. Write eᵢ=det(hᵢ,J_{αᵢ}) for i<5, and e₅,e₆ for the corresponding determinants of ordered internal endpoints. Let qᵢ be the integral of x dy−y dx along the unwrapped square boundary to hᵢ. Explicitly, with side index s=wᵢ mod 4 and its start corner oₛ,

    qᵢ = 2⌊wᵢ/4⌋ + max(0,s−1) + det(oₛ,hᵢ).

This uses successive corner coordinates (0,0),(1,0),(1,1),(0,1). The baseline areas and residual vector are

    Aᵢ = (qᵢ₊₁−qᵢ + (Be)ᵢ)/2,       rᵢ = 1/5 − Aᵢ = (Ba)ᵢ.     (2)

For the last equality, the wall adjustment from a foot to the actual tip is already included in the wall-loop definition of a. In particular, on the inward arm this contributes the actual-minus-baseline wall integral up to that tip, and on the reversed arm it contributes the negative adjustment. The unwrapped q difference is signed, even if both feet occur on the same wall in reversed order. Formula (2) follows from Green's formula on the actual faces. The fifth equation is redundant.

## 4. Bounding true lengths on each coordinate box

The six unknown coordinates of (J₀,J₁,J₂) lie in [0,1]⁶. Suppose L≤τ. For every box the verifier first takes lower bounds d⁰ₖ for the seven values d: minimum wall distance on a vertex box, and distance between the two vertex boxes for an internal edge, rounded down.

Additional bounds use the unique tree path between tips i<j. Its wall arc contains b=j−i faces and crosses a=wⱼ−wᵢ corners, so the path closes with that arc to bound area b/5. If a>2 use the complementary arc instead, replacing (a,b) by (4−a,5−b). For a=2 the path joins opposite sides, so its length is at least 1. For a=0 or 1 it costs at least

    √((2−a)π b/5).

Indeed reflection of the bounded region across one wall or both adjacent walls, respectively, reduces this to planar isoperimetry. These area bounds apply to the actual curves, not the chord baseline.

The verifier adds bounds only on edge-disjoint paths when constructing mask bounds. It also tests the sum of the five individual face-path bounds against 2τ since every internal edge belongs to two faces. For a mask S with valid bound b(S), put

    z(S) = b(S) + ∑_{k outside S} d⁰ₖ.

Include the empty mask of bound zero. If z(S)>τ the box is impossible. Otherwise for each k outside S,

    ℓₖ ≤ τ − z(S) + d⁰ₖ.

Take the least of these upper bounds for each k as Uₖ. All Uₖ are constant on the box. No lower bound for a path is charged twice on the same edge in z(S).

## 5. A multiaffine certificate

Choose four real multipliers λ, let g=Bᵀλ, and take any internal edge supports u₅,u₆ of norm at most one. Let D be the sum of the five wall distances and the two dot products of these supports with the corresponding oriented endpoint differences. Summing (1) and using (2) gives

    L ≥ D + λ·r − ∑ₖ gₖ² Uₖ³/(2mₖ).                            (3)

For fixed supports, multipliers and upper bounds, the right side is affine in each of the six coordinates separately. In particular each foot is an affine projection onto a coordinate wall; det(hᵢ,J_{αᵢ}) contains no squared coordinate. Internal chord determinants are bilinear. A multiaffine function on a box is a convex combination of its vertex values by repeated linear interpolation. Hence strict excess over τ at all 64 vertices excludes the whole box. Interpolation concerns only the lower-bound expression, not the feasibility of its vertices as embedded networks.

If neither the path nor the vertex tests exclude a box, bisect cyclically through its six coordinates, keeping both closed children. An unsplittable unresolved box aborts the program; there are no accepted cutoffs.

## 6. Integer replay and bounds

All computations in the verifier use integers. Coordinates have denominator Q=4096, supports denominator D₀=2048, lengths denominator R=QD₀ and multipliers denominator H=128. The budget numerator T=⌈2.503R⌉ gives τ=T/R. Path roots use π>3.14159 and round down. The function `root` checks both adjacent squares. Supports are suggested from midpoint chords, then checked against the unit disk. The small integer linear system in `suggest` merely proposes multipliers: the only requirements for (3) are their fixed values on the box and checked support norms.

For clarity, the integer residual in `evaluate` is 10Q²rᵢ. Writing p=Hλ, U'ₖ=RUₖ and D'=RD, the exact integer excess in `dual_cut` is

    120 H² R² (D'−T) + 12 H D₀² R ∑ᵢ pᵢ(10Q²rᵢ)
        − 5 ∑ₖ (12/mₖ) ((Bᵀp)ₖ)² (U'ₖ)³.

This is 120 H² R³ times (right side of (3) minus τ). Every accepted score must be strictly positive.

For range checks: Q=2¹², R=2²³, T<2²⁵, |pᵢ|≤1024, and |10Q²rᵢ|≤27Q². The latter follows since each q is in [0,2] even with side four unwrapped (that side is the next bottom side), and each row uses at most three determinants of magnitude at most one before scaling. The residual dot product is below 2⁴¹ in magnitude. All three scaled score terms are below 2¹⁰⁸ in magnitude, using signed 128-bit products. In the suggestion system each weight is below 2²¹ and the matrix entries below 2²⁴; the right side has magnitude below 2²⁷. Even a sum of 24 products of four such entries fits signed 128 bits. Products before the right-side division fit signed 64 bits. Counters and the smaller coordinate, length and mask calculations fit signed 64 bits. The supplied replay also ran with undefined-behavior sanitization.

From this directory:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```

[Recorded replay](replay.txt): all 70 profiles, 531,766 visited boxes, 25,400 path leaves, 240,518 multiaffine leaves, maximum depth 41. Thus every tree exceeds τ.

## 7. A short separate check for a same-wall cherry

This check is not needed by the all-profile verifier. Suppose exactly one interval contains no corner and its two tips meet the same junction. Its chamber has two-arm perimeter at least √(2π/5) by reflection. Merge it in turn across either arm into the corresponding neighboring chamber. After suppressing the old fork, the resulting trees have four tips, one per side. Of the two adjacent chambers, exactly one is terminal in this reduced tree: for tips 0 and 1 at J₀, J₁ now carries the surviving tip and tip 2, while J₂ still carries tips 3 and 4. Thus one merge enlarges a terminal to area .4 and the other leaves both terminals at .2.

The [four-tip cap inequality](../four-equal-areas-minimum-perimeter-1453/connected.md) applies with a equal to either terminal area, including .4 here. Indeed the small-s argument uses the lower bound √(πa), valid for a terminal corner of either area by reflecting across its two adjacent walls; (√π−C)√.2>√2 sin(π/12), where C=√(1−√3+π/3). The large-s field calculation only uses the area lower bound, not a≤.25. Adding the two merged bounds and restoring the two deleted arms therefore gives

    2L ≥ 2√2 + C(√.4 + 3√.2) + √(2π/5) > 5.05.

This analytic exclusion is independent of the multiaffine search.
