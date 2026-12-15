# Three large selectors cannot coexist with a cut on a connected retained eight-path

Use units in which the second-greatest original distance is one and write D for the diameter. The diameter graph joins original sites at distance D. Its retained path suppresses only original true leaves strictly intermediate in their diameter fans. A cut is an actual unit pair of original diameter-isolates. A selected pivot is an original internal retained pivot U with an actual original isolate Y unit from both its true retained extreme mates; q=UY is the selecting displacement.

**Geometric theorem.** Suppose the original diameter graph is a forest with exactly one edge-bearing component, its retained path has eight vertices, and there is an actual cut. There cannot be three distinct original retained pivots with actual selectors having q≥1/9. The three values of q need not agree. There is no hypothesis about the order of the point set, its minimum distance, or multiplicities.

**Finite corollary.** At n=25 and 26, an original set with exactly one edge-bearing diameter component, retained order eight, and an actual cut cannot be a failure to have two distinct distances of multiplicity at most n if any actual selector has M=1/q≤9. This includes the endpoint M=9 and arbitrary original hidden leaves of the prescribed kind. It makes no claim about the original no-cut branch or full order-25/26 rarity.

## 1. The actual occupied wrap and three marked turns

Let t₁,…,t₆ be the six positive full retained turns, and T their sum. These are the actual angles between successive alternating oriented diameters, including the full span from one original extreme mate to the other. A retained diameter path in a forest is induced. Its nonedges have length at most one. The actual full angles and crossings use [2265, §§1,3][2265]; any two consecutive span lengths of the path have product at least D(D−1) by the original adjacent Ptolemy inequality of [2870, §1][2870]. Indeed the two outside diameter edges are the crossing diagonals, and the middle diameter edge is multiplied by an original nonedge of length at most one. A span at angle t has length 2D sin(t/2)≤Dt. Thus, for ρ=√(1−1/D), each tⱼ tⱼ₊₁≥ρ².

The single original edge-bearing component has one ordinary wrap in its rolling half-period. A real cut occupies that wrap. Use **only** the local occupied-gap insertion in [3226, §2][3226], before that proof substitutes any bound for its nonminimum-selector branch. Its endpoint swap and the two actual head exchanges give the bound
    T+2γ≤π,       cos γ=(3−D²)/(2D).
No global two-component hypothesis or q>m premise enters this local geometric statement. Thus
    sin(γ/2)=ρ√(D+3)/2≥ρ,        2γ≥4ρ(1+ρ²/6),
using the lower cubic bound for arcsine on [0,1]. The three disjoint adjacent turn pairs contribute at least 6ρ, so π≥10ρ+(2/3)ρ³. At ρ=5/16 the right-hand side is 19325/6144>22/7>π, hence ρ<5/16 and D<256/231. The upper bound π<22/7 can for example be obtained from the positive integral of x⁴(1−x)⁴/(1+x²) over [0,1], which equals 22/7−π.

For an actual marked pivot write t for its true full angle and ℓ=2D sin(t/2)≤1 for the span between its two actual retained extreme mates. Put c₀=√(1−ℓ²/4). Its actual selector is the near unit-circle intersection: the other intersection is at distance √(D²−ℓ²/4)+√(1−ℓ²/4)>1 from the pivot, impossible for a diameter-isolate. Consequently
    D²=1+q²+2q c₀,        D−1≥q c₀.
The latter follows on comparing squares with 1+q c₀. If q≥1/9, then the diameter cap gives
    c₀≤9(D−1)<75/77,       t≥ℓ/D > 6√304/256 > .408.
These are separate pointwise bounds on every marked turn; equality of displacements is not used.

## 2. Uniform radial improvement and exact angular contradiction

Suppose three genuinely distinct pivots meet the threshold. First, every marked pivot has c₀≥√3/2>.866 from ℓ≤1. The near identity and q≥1/9 give D²>1+1/81+2(.866)/9. This implies ρ>.298 by a positive rational square comparison, so the true occupied wrap gives
    T<22/7−4(.298)(1+(.298)²/6)<1.934.
One of the three distinct marked turns must then be strictly below .645. For that particular pivot, D<256/231 and sin(t/2)≤t/2 yield
    c₀²=1−D²sin²(t/2) > 1−[(256/231)(.645/2)]² > .933².
Apply just its q≥1/9 to D−1≥q c₀: now D>1+.933/9, whence ρ>.306. The occupied-wrap bound improves to
    T<22/7−4(.306)(1+(.306)²/6)<1.900.

Fix exactly three of the distinct marked pivot positions. In each of the pairs of positions (1,2),(3,4),(5,6), use L=.408 and a=.306. An unmarked pair of positions costs at least 2a by the adjacent product. A singly marked pair with marked angle t>L costs at least t+a²/t≥L+a²/L, since the latter function is increasing for t≥L>a. A doubly marked pair of positions costs at least 2L. The three marks distribute as (1,1,1) or as a permutation of (2,1,0). In the second case the double and empty pair together cost at least 2L+2a≥2(L+a²/L), since L>a. Thus
    T≥3(L+a²/L)=1.9125>1.900,
contradiction. All rational or positive square comparisons are in [verify.py](verify.py); no interval subdivision or native search is used.

## 3. Original finite corollary

Suppose an original n=25 or 26 failure with a true cut as stated and at least one actual marked displacement q≥1/9. If any actual selector were nonminimum (its displacement strictly above the original minimum m), the actual-cut theorem of [3226][3226] already excludes the failure. Therefore all actual selecting displacements equal m, and because one meets the threshold, every one satisfies q≥1/9. By [3218][3218] a common-minimum failure has at least two distinct selected pivots. The bare exactly-two case is excluded by [3227][3227] and every allowed hidden exactly-two case by [3224][3224]; these original finite cases allow the actual cut. Consequently the hypothetical failure provides three or more distinct marked positions. The geometric theorem contradicts it. This proof measures the original points, not a smaller set obtained by deleting fan leaves.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3224]: https://github.com/blakestone-x/math/blob/03068892afaf28412ccd02e6373e45082fd97bee/Erdos-132-convex-lattice/connected-eight-common-minimum-two-selectors-hidden-3224/theorem.md
[3226]: https://github.com/blakestone-x/math/blob/fd4d3e2229b5661b16af97ae4a07f771adb3bce5/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-cut-3226/theorem.md
[3227]: https://github.com/blakestone-x/math/blob/0ed52cbf38495a0ae9b497f106c1b5cae9969af3/Erdos-132-convex-lattice/connected-eight-two-selectors-bare-3227/theorem.md
