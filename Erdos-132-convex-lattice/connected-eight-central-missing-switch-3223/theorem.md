# The central missing switch on a bare common-minimum eight-path

Let a planar set of n=25 or 26 distinct original sites have largest and second-largest realized distances D>1 and one. A realized distance is rare if it occurs on at most n unordered pairs. Suppose the original diameter graph consists of a bare path P₀,…,P₇ and isolates. A selector is an original diameter-isolate at unit distance from the two diameter mates of its own internal path pivot. Suppose exactly two distinct pivots are actually selected, and at least one of their actual displacements equals the original minimum m.

**Theorem.** If the four literal three-step chords P_j P_(j+3) with j∈{0,1,3,4} are unit and P₂P₅ is not unit, the set has two distinct rare distances. This is only the central missing-switch roster; the theorem does not cover an interior switch adjacent to the central one, omitted leaves, or the unrestricted class of retained eight-paths.

## 1. Original roster and the two wrap equalities

Suppose a failure. The public [3218][3218] transfer gives exactly twelve original ranks, q=m at each actual selector, and the common mate span. Its local bands and [3217][3217] applied to the actual selected P8 give m>1/10. The geometric part of [3103, §1][3103] gives m<2/13 and D<1.143. By [3220][3220] there is exactly one original pin and no cut. In the original [2946, §1][2946] unit formula μ(1)=e+(n−9)+J we have e active unit marks and J actual double-supported isolates, so e+J≥10 with J≤4.

The ordinary gap calculation of [2265, §§1–2][2265] applies before its separate minimum hypothesis. The active hull order is (P₀,P₂,P₄,P₆,P₁,P₃,P₅,P₇), up to reflection. At the original half-period wrap the last oriented diameter P₆→P₇ faces the reversed first P₁→P₀. The active same-row closing legs are P₀P₆ and P₁P₇, while the ordinary support pairs are {P₆,P₁} and {P₇,P₀} by the positive unit-disk arcs in active center order. A bare path's only available active unit marks are the literal three-step switches and those two wraps. Thus e≤6 here and equality e=6, J=4 is forced. Both wraps are unit and both ordinary junctions are actual original sites.

## 2. The wrap symmetry forces a palindrome

Take unit complex directions E_j=(−1)^j(P_(j+1)−P_j)/D for j=0,…,6, oriented after a possible reflection so the six full turns are positive in one rotational sense. Put E₀=1. Their total is less than π by the positive ordinary wrap. The squared three-step chord for adjacent turns α,β is

    D²−8D² sin(α/2) sin(β/2) cos((α+β)/2).

This is strictly decreasing in either turn in their actual interval (0,π/3), as in [2265, §3][2265]. The two unit switches on each side of the missing center therefore make the turn sequence A,B,A,C,H,C. Put l=2A+B, r=2C+H, and T=l+r<π.

Let Q=−E₁+E₂−E₃+E₄−E₅. The two equal unit wrap vectors divided by D are Q+E₀ and Q+E₆. Hence Q is perpendicular to E₀−E₆ and lies on the real line of direction T/2. Rotate all expressions by −T/2. The angles at E₁,E₂,E₃,E₄,E₅ in that frame are respectively

    −(B+r)/2,  (B−r)/2,  (l−r)/2,  (l−H)/2,  (l+H)/2.

The imaginary part of Q vanishes. Summing the resulting sine differences gives

    2 sin(B/2) cos(r/2) − 2 cos(l/2) sin(H/2) − sin((l−r)/2) = 0.

Because cos(l/2) and cos(r/2) are positive, divide by their product to obtain F(A,B)=F(C,H), where

    F(A,B) = [2 sin(B/2)−sin(A+B/2)]/cos(A+B/2).

The unit three-step formulas also give G(A,B)=G(C,H), where

    G(A,B) = sin(A/2) sin(B/2) cos((A+B)/2).

On the physical square (0,π/3)², G strictly increases in each variable. With a=A/2, b=B/2, the partial derivatives of F in a and b are

    2[2sin b sin(2a+b)−1]/cos²(2a+b) < 0,
    [2 cos(2a)−1]/cos²(2a+b) > 0.

Indeed 2a+b<π/2, sin b<1/2 and 2a<π/3. If one first variable were greater, equality of G would make its second variable smaller, contradicting equality of F. Hence A=C and B=H, so the turn sequence is A,B,A,A,B,A.

## 3. One scalar parameter and the actual selector pair

Let L=A+B/2, u=sin L and v=sin(B/2). Now rotate by −2L, the direction of E₃. The resulting direction angles are

    −2L,  −(A+B),  −A,  0,  A,  A+B,  2L.

Thus Q in that frame is real and equals 2cos A−2cos(A+B)−1=4uv−1. The common square of an original wrap divided by D² is 1+Q²+2Q cos(2L), and that of a marked switch is 1−4v(u−v) by the three-step formula. Equality therefore gives

    Q²+2Q(1−2u²)+4v(u−v) = (4u²−1)(4v²−4uv+1) = 0.

The second factor is (2v−u)²+1−u²>0 because 0<L<π/2. Thus L=π/6, and the normalized original diameter satisfies

    D² = 1/(1−2v+4v²).

Neither a cut nor an equal-turn assumption was used to create the wrap symmetry; both original unit wraps were obtained in §1.

The actual selected pivots must be P₂ and P₅, namely the two B turns, with B>A. Indeed by [3220, §1][3220] an unselected pivot with turn at least the common selected turn has no mixed minimum. If an A turn were selected, at least two of the four A pivots would be unselected and blocked. If a B turn is selected but B≤A, at least two A pivots are blocked as well. Two blocked pivots already contradict failure in this bare one-pin case: there are no active-active minima by [2787 A][2787], at most six mixed minima by [2809][2809], at most n−9 supported hull minimum sides and at most three pin-supported minima by [2249, §2][2249], using D+2m<√3. Their sum is at most n. Thus the actual selector pair is exactly the two B positions. Since A+B/2=π/6 and B>A>0, we have sin(π/18)<v<1/2.

## 4. Exact finite check

The [checker](verify.py) covers the closed parameter interval [173/1000,1/2]. For the lower endpoint, sin(π/18) lies in (0,1/2) and solves 3v−4v³=1/2; the left side is increasing on that interval and is below 1/2 at 173/1000. The exact turn coordinates are

    cos A = (√3·√(1−v²)+v)/2,     sin A = (√(1−v²)−√3 v)/2,
    cos B = 1−2v²,               sin B = 2v√(1−v²).

Place P₀=0 and P₁=D on the real axis. Recover the remaining edge vectors by multiplying each preceding oriented actual path edge by minus the complex rotation of its full turn. This generates the entire path in the earlier phase convention E₀=1. For selected j let U=P_j, T be the midpoint of its two actual mates L,R, and s=||R−L||²/4. The original near selector is T+(U−T)√(1−s)/√(D²−s), and its displacement is √(D²−s)−√(1−s). The two outward displacement intervals must meet at the common m in (1/10,2/13). Both actual ordinary junction support pairs and both signs of each unit-circle intersection are examined. The actual twelve measured sites are the eight actives, two actual selectors and two actual ordinary double-support isolates.

Every interval is on the dyadic grid of mesh 2^−44. Arithmetic rounds outward; square roots use the integer floor and an extra upper unit. A positive true denominator with nonpositive interval lower endpoint keeps the current board for refinement, not rejection. Both closed children are included at each split. A board may be excluded if a distance interval conflicts with the minimum, diameter, or the unit upper bound for nondiameters and pairs involving an isolate. It is also excluded if at least thirteen measured squared-distance intervals are strictly disjoint (greedily selected by increasing right endpoint), because each contains a genuine measured pair distance and the original set has exactly twelve ranks. Only necessary conditions are used; retained boards need not correspond to valid geometries.

All four signs close in 291 interval nodes through depth 11. The diagnostic per-board rejection counts for displacement/scale incompatibility, geometry and distinct ranks are 42, 181 and 25. Early whole-box impossibility checks need not be included in them. Run `python3 -IB verify.py | cmp - replay.txt`; immutable public input hashes are in [antecedents.tsv](antecedents.tsv).

[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
