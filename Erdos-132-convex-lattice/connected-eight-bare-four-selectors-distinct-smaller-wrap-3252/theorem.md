# An exact wrap obstruction for distinct smaller turns

Let an original planar set of n=25 or 26 distinct sites have greatest and second-greatest distinct distances D>1 and one. A length is rare if it occurs on at most n original pairs. Suppose its original diameter graph is a single bare eight-vertex path P₀,…,P₇ apart from isolates. Four internal pivots are actually selected, meaning each has an original diameter-isolate unit from both diameter mates. Suppose some actual selected displacement equals the original minimum m. In any failure to have two rare lengths the four selected full turns have a common value x by [3218][3218].

**Theorem.** Such a failure cannot have two distinct unselected turns both strictly below x.

**Separate corollary.** Such a failure cannot have one unselected turn below and one above x when their indices are precisely {2,5}. The theorem and this corollary include both original cut statuses. They do not exclude equal smaller turns, other mixed comparison positions, original omitted leaves, or all bare four-selector cases.

## 1. Original marks force both wraps and a nonterminal minimum turn

By [3218][3218] all actual selecting displacements equal m in a failure, and at least one original pin (diameter-isolate with no unit partner) is present. By [3217][3217] and the original scale transfer in 3218, m>1/10. The geometric part of [3103, §1][3103] gives true full turns in (0,π/3) with summed turn plus the original ordinary wrap allowance 2ψ at most π, where ψ=acos(1/D). Put ρ=√(1−1/D). The true selector relation m<2(D−1)/√3 gives ρ>.28, hence 2ψ≥2√2ρ>2.828·.28. Since the four selected turns equal x, this gives x<.588<π/5. Write i for the number of pins.

The original no-cut count of [2946, §1][2946] is μ(1)=e+(n−8−i)+J, where e counts actual active unit marks and J≤b+2=6 double-supported isolates. Thus e≥9+i−J≥4. There are at most two actual ordinary active marks (the same-row wraps P₀P₆ and P₁P₇); all other candidate active marks are the literal three-step switches by [2265, §§1–2][2265]. With an original cut (unit pair of isolates), the single ordinary jump is occupied, so active unit marks are all among the original five literal switches by [1960, §2][1960]. Its active mark formula is e=5−k_A, with k_A≤k the number of unused active marks. The original [2946, §1][2946] ledger gives g+i+k≤j_E≤4 with g≥1 cut components, so e≥1+g+i≥3.

An actual switch at adjacent full turns a,b has chord F(a,b), strictly decreasing in both variables on (0,π/3) by [2265, §3][2265]. Every literal switch chord is a true nondiameter and at most unit. Thus only a greatest switch chord can mark. If the two smaller actual unselected turns are adjacent, their mutual switch strictly exceeds all other switch chords and only it could mark. This is insufficient in either cut status. If they are nonadjacent, the switches touching the smaller of the two have length strictly greater than every other switch, so at most two marks are possible, or just one if the smaller is terminal. Hence a cut is impossible, and in the no-cut ledger e≥4 requires that the smaller be interior, both its switches mark, and both actual wraps are unit. In particular, the two exceptional positions cannot be the two terminals.

## 2. Exact wrap identity

Use the increasing unit complex diameter directions E_j=(−1)^j(P_(j+1)−P_j)/D, j=0,…,6, after reflection if needed. Put E₀=1 and let T∈(0,π) be the sum of the six true turns, so E₆=exp(iT). Define Q=−E₁+E₂−E₃+E₄−E₅. The two same-row wrap vectors divided by D are E₀+Q and E₆+Q. Equal wrap length therefore gives Q perpendicular to E₀−E₆, or

    H := Im(Q exp(−iT/2)) = 0.

For the ordered exceptional indices write their actual turns as x+2d and x+2e. Under the theorem hypothesis d,e<0; put h=−d−e∈(0,x) and b=d−e, with |b|≤h. The centered direction angles of E_j are (j−3)x with a contribution +d if the first exception has been passed and −d otherwise, and likewise for e. The sum H is thus an exact signed sine sum. Up to reversal the nonadjacent non-terminal-pair possibilities and their forms of H are:

| Exceptional indices | H |
|---|---|
| (1,3) | 2sin(x/2)cos(3x/2−b)−(2cos x−1)sin(x−h) |
| (1,4) | (2cos x−1)sin(x−b)−2sin(x/2)cos(3x/2−h) |
| (1,5) | 4sin(x/2)cos x cos(x/2−b)−sin(2x−h) |
| (2,4) | sin(x−h)−2sin(x/2)cos(x/2−b) |
| (2,5) | (2cos x−1)sin b |

These formulas follow by sine addition and difference from the five centered angles at E₁,…,E₅; the companion checker verifies the identities symbolically. Here terminal-pair refers only to the pair {1,6}, already excluded by the mark count; rows with a single terminal position are present.

## 3. Strict obstruction in all five cases

For (1,3), lower-bound the first cosine by cos(3x/2+h), using |b|≤h and 3x/2+h<5x/2<π/2. The identity 2sin(x/2)cos(3x/2)=(2cos x−1)sin x and sine addition then give

    H ≥ 2sin(x/2) sin h · cos(5x/2)/sin x > 0.

For (1,5) lower-bound its first cosine by cos(x/2+h). Using 4sin(x/2)cos x cos(x/2)=sin2x gives

    H ≥ sin h · cos(5x/2)/cos(x/2) > 0.

For (2,4), use the same cosine lower bound in the subtracted term and the identity 2sin(x/2)cos(x/2)=sin x, giving

    H ≤ −sin h · (2cos x−1) < 0.

All cosine lower bounds remain valid if an argument is negative, by evenness and its absolute-value upper bound. The strict signs follow from 0<h<x<π/5.

For (1,4), the smaller turn must be at the interior index 4, since it cannot be terminal. Thus d>e and b>0. In the first term 0<x−b<x<π/2, so its sine strictly decreases relative to b=h=0. In the subtracted term 0<3x/2−h<3x/2<π/2, so its cosine strictly increases relative to that baseline. Their values cancel at b=h=0, using the same identity as in (1,3), so H<0. Finally for (2,5), the distinct turns give b≠0 and |b|<π/2. Since 2cos x−1>0, H≠0 here as well. This contradicts the necessary equality of the true wraps in every case.

## 4. Separate mixed corollary at (2,5)

Suppose instead that the two unselected positions are exactly {2,5} and their turns are p<x<q. They are nonadjacent and both internal. The two true switches touching p each have one neighbor turn x, and have length F(p,x), greater than every F(x,x) or F(q,x). Hence those are the only possible marks, so cuts are impossible and the same no-cut ledger requires both genuine wraps to be unit. The (2,5) identity in §2 uses only the centered angle algebra and remains valid when d and e have opposite signs. Now b=(p−q)/2 or (q−p)/2, nonzero and with absolute value less than π/2. Thus H≠0, again a contradiction. No claim about other mixed positions follows from this identity.

## Reproduction

Run `node verify.js | cmp - replay.txt` to check the five exact sine-sum rows as finite formal identities, the index-pair enumeration and the rational scale comparison used above. The proof is analytical and does not rerun the public high-scale native cover. Literal public dependency pins are in [antecedents.tsv](antecedents.tsv).

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
