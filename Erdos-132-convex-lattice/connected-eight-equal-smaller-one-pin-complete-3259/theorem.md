# The terminal-and-middle no-cut equal-smaller roster on a bare four-selector eight-path

Let an original planar set have n=25 or 26 sites and greatest and second-greatest distinct distances D>1 and one. A rare distance occurs on at most n original unordered pairs. Suppose the original diameter graph consists of a single bare eight-vertex path P₀,…,P₇ apart from isolates. Exactly four internal pivots have an actual selector (an original isolate unit from both diameter mates), and at least one selecting displacement equals the original minimum m. Suppose exactly one original isolate is a pin (it has no unit partner), there is no actual unit pair of isolates (a cut), and the two unselected full turns are equal and smaller than all four selected turns. If their indices are (1,4) up to reversal, the set has two rare distances.

The exact checker below treats this roster only. The [separate one-pin join](one-pin-join.md) partitions the other positions by public antecedents. Nothing here excludes two pins, hidden original leaves, or unequal unselected turns.

## 1. Forced original unit contacts

Assume a failure. The original common-minimum transfer of [3218][3218] gives exactly twelve original lengths and all actual selected displacements equal to m. The four true selected full turns agree, since a displacement is strictly increasing in its mate span; write θ for this turn and p<θ for the unselected turn. The scale transfer with [3217][3217] yields m>1/10. In particular, the actual selected span is ℓ=2D sin(θ/2)<1, and the near-selector identity gives D−1≥mc₀ for c₀=√(1−D²sin²(θ/2)). By [3103 §1][3103], D<1.143 and m<2/13, θp≥ρ² for ρ=√(1−1/D), and 4θ+2p+2ψ≤π with ψ=2asin(ρ/√2). The original positivity and half-period apply; no ordinary wrap is assumed to be unit in this budget.

The no-cut ledger [2946 §1][2946] gives e+J≥10, where e is the original active unit count and J≤6 the original double-supported isolate count (four actual internal selectors and at most two ordinary doubles). Thus e≥4. At most two original active marks can be same-row wraps, so some actual three-step switch is unit. The [2265 §3][2265] switch chord satisfies
    F(a,b)²=D²[1−8sin(a/2)sin(b/2)cos((a+b)/2)].
The only actual switch turn pairs here are θ,p and θ,θ, and since F(θ,p)>F(θ,θ) both occur below or at one with all three θ,p switches necessarily unit and no θ,θ unit. It follows that at least one actual wrap is unit.

Let A=P₀P₆ and B=P₁P₇ denote the two actual wrap lengths. Orient the diameter vectors as E_j/D=(−1)^j exp(iφ_j), where φ₀=0 and the advances φ_j−φ_{j−1} are the positive actual full turns [2265 §§1–3][2265]. Their half-period centered at T/2=2θ+p, T=φ₆, gives the identity
    (A²−B²)/D² = −4sin(T/2) Σ_{j=1}^5 (−1)^j sin(φ_j−T/2).
Indeed the difference of the two normalized wrap vectors is 1−exp(iT), and the imaginary part of their centered sum is twice the displayed sine sum. This is the intermediate wrap identity of [3252][3252], specialized to equal smaller turns (not that work's distinct-smaller theorem). Here the centered phases on j=1,…,5 are −2θ,−θ,0,p,p+θ. Hence the sum is sin(2θ)−sin θ+sin p−sin(p+θ)<0, since x↦sin(x+θ)−sin x strictly decreases on [p,θ] (the two angles are below π). Therefore A>B, and only A is marked. With e=4, the original ledger forces J=6: both original ordinary doubles are actual, with support pairs {P₀,P₇} and {P₆,P₁} in the [3254 §§3–4][3254] rolling description. These pairs are distinct active nondiameter pairs; their span is in (1/10,1]. Both actual ordinary double sites and all four actual selectors are measured in the checker.

## 2. Monotone implicit unit-wrap scalar

The no-cut scale proof in [3257 §1][3257] uses the turn multiset 4θ+2p, a marked θ,p switch, and the ordinary-wrap allowance, so the bounds .295<ρ<θ<.49 hold also in the present (1,4) position. For clarity, θp≥ρ², ρ>.28 and 2ψ≥2√2ρ first give θ<.588. Hence c₀>.941, ρ>.293 and the increasing lower budget 4θ+2(.293)²/θ+2(1.414)(.293)>22/7 at θ=.5 rules out θ≥.5. Now c₀>.958 and ρ>.295; the same budget with .295 at θ=.49 excludes θ≥.49. In particular the actual half-angle sine s=sin(θ/2) is in [.146,.245].

Set a=exp(iθ), v=θ+p, u=exp(iv), k=2cosθ−1, and L=1−a. The literal normalized vector of A is
    Q=1+exp(ip)(−1+a−a²)+exp(2ip+2iθ)(1−a)=1−k u+L u².
Since both A and F(θ,p) are originally unit, their squares divided by D² are equal. The switch square divided by D² is 2−k+2 Re(conj(L)u), from the sine product above; |L|²=1−k. Expanding |Q|² and subtracting gives
    g(θ,p)=k²−2[r cos v−b sin v]+2[(1−cosθ)cos(2v)+sinθ sin(2v)],
    r=1−2(1−cosθ)²,    b=2(1−cosθ)sinθ.
A true board satisfies g=0. The scale D is subsequently determined by the actual marked θ,p switch:
    D² = [1−8sin(θ/2)sin(p/2)cos((θ+p)/2)]^(−1).
Therefore the positive denominator for a true board exceeds 3/4 because D<1.143.

At each fixed θ, g strictly increases with p not only in the physical range p<θ but throughout the trial interval t=sin(p/2) in [0,.245] and s in [.146,.245]. In this rectangle θ<.496, p<.496, v<.992, sin θ>.288, r>.969, b≥0 and cos v>0. The first derivative contribution is 2(r sin v+b cos v)>2·.969·sin v. The second is 4[−(1−cosθ)sin(2v)+sinθ cos(2v)]. For v≤π/4 it exceeds −.493; for v≥π/4 it exceeds −.493−4·.496·.41, since cos(1.984)>−.41. In the first range use sin v>.288, and in the second use sin v≥1/√2>.707: both sums are strictly positive. The bounds follow from the first terms of the alternating Taylor expansions (in particular the degree-six cosine lower polynomial at 1.984 is >−.41). The strict margins include the dyadic endpoints used for the rational rectangle. Since t is strictly increasing with p, there is at most one physical t for each s.

## 3. Exact scalar closure

Use closed outward-rounded dyadic intervals in s. On each such box, two short sign bisections in t bound any physical solution of g=0 from below and above. A candidate t can update the retained lower bound only when the entire interval g(s,t) is negative, and the retained upper bound only on an entirely positive interval. Auxiliary brackets used to find such candidates need not themselves have certified signs, so the code retains only the certified endpoints. The two extreme initial signs can also rule out every root in the trial interval. Finally t<s is imposed as a necessary physical bound. All trigonometric expressions in g are calculated by half-angle square roots and products in s and t; no floating-point transcendental operation is used.

Reconstruct the actual P₀=0, P₁=D on the real axis and the six original alternating turn advances. At each of the four actual selecting pivots P with selected mate midpoint C, the actual near selector is P+m(C−P)/(D cos(θ/2)), with
    m = D cos(θ/2)−√(1−D²sin²(θ/2)).
For each of the two actual ordinary sites use both intersections of the unit circles on its original support pair, with the center gap squared clipped below at 1/100 (the actual gap exceeds m>1/10). The four boards are the independent sign choices for these two actual ordinary sites. The measured distances are those among the original eight actives, four selectors and two original ordinary sites only. No pin or other isolate location is assumed. Every distance lies above the true m, original nondiameters are at most one, and no distance exceeds D. A box having thirteen pairwise disjoint outward intervals for squared actual distances cannot have exactly twelve original distance values. The rank test greedily takes disjoint intervals in increasing order of their upper endpoints. Entirely impossible geometry is discarded. Uncertain positive denominators retain the board; the source uses an explicit OPEN outcome if a cap is met while a board is live.

The exact run [verify.py](verify.py) reports
    CLOSED 4 273 10 [41, 55, 118]
with four actual sign boards, 273 visited boxes, maximum depth 10, and counts of parameter guards, geometry and distinct-rank rejects. See [replay.txt](replay.txt) and [antecedents.tsv](antecedents.tsv). This closes the specified one-pin (1,4), no-cut case.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3252]: https://github.com/blakestone-x/math/blob/5b96fa2c96ec215804581f992f302561e0d6a336/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-distinct-smaller-wrap-3252/theorem.md
[3254]: https://github.com/blakestone-x/math/blob/b8dedb801c138266db8ca879c3730b1686696161/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-equal-smaller-three-cases-3254/theorem.md
[3257]: https://github.com/blakestone-x/math/blob/5292e8d024d5f5942ce62f17a9b1ce2285a277ff/Erdos-132-convex-lattice/connected-eight-equal-smaller-shared-hull-debit-3257/theorem.md
