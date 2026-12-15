# All no-cut multipin equal-smaller cases on a bare four-selector eight-path

Let an original planar set have n=25 or 26 distinct sites, with greatest and second-greatest distinct distances D>1 and one. A rare distance occurs on at most n original unordered pairs. Suppose the original diameter graph consists of a single bare eight-vertex path P₀,…,P₇ apart from isolates. Exactly four original internal pivots have actual selectors (original isolates unit from both diameter mates), and at least one selecting displacement equals the original minimum m. Suppose the two unselected full turns are equal and strictly smaller than the four selected full turns.

**Theorem.** If there is no cut (no actual unit pair of original isolates) and at least two pins (original isolates without a unit partner), the set has two rare distances.

The [separate scope join](scope-join.md) combines this with the one-pin work. This theorem does not rule out actual-cut two-pin cases, other turn comparisons, or hidden leaves.

## 1. The sole original no-cut multipin configuration

In a hypothetical failure, [3218][3218] transfers the minimum selecting displacement to all four actual selectors and supplies exactly twelve original realized distance values. The four true selected full turns agree; call them θ, and write p<θ for the two equal unselected full turns. The scale transfer with [3217][3217] gives m>1/10, and [3103 §1][3103] gives D<1.143, m<2/13, adjacent-turn product θp≥ρ² for ρ=√(1−1/D), and 4θ+2p+2ψ≤π for ψ=2asin(ρ/√2). The no-cut angular bound of [3257 §1][3257], using only this true turn multiset and selected-span identity D−1≥m√(1−D²sin²(θ/2)), gives .295<ρ<θ<.49. It does not use any unit-wrap occupancy.

Write i for the number of pins, e for the active unit count, and J for the number of actual double-supported isolates. The original no-cut [2946 §1][2946] ledger is e+J≥9+i, with J≤6 because there are four actual internal selectors and at most two actual ordinary doubles. Hence i≥2 forces e≥5. By [3251 theorem items 2–3][3251], adjacency of the two exceptional pivots and the two-terminal pair (1,6) are already impossible, without a restriction on pins or cuts. Up to reversal the remaining pairs are (1,3),(1,4),(1,5),(2,4),(2,5).

Each actual three-step switch has turn pair θ,p or θ,θ. Its squared chord is D²[1−8sin(a/2)sin(b/2)cos((a+b)/2)] [2265 §3][2265], and F(θ,p)>F(θ,θ). At most two genuine active same-row wraps may be unit, so e≥5 forces a marked switch. Consequently every θ,p switch is marked and every θ,θ switch is strictly subunit. There are three marked switches for each terminal-containing pair, and four for each interior pair.

To count actual wraps, put A=P₀P₆ and B=P₁P₇, and choose the normalized oriented diameter edges (−1)^j exp(iφ_j), φ₀=0, with positive actual turns advancing φ_j [2265 §§1–3][2265]. For total T=4θ+2p, the intermediate [3252][3252] wrap identity is
    (A²−B²)/D² = −4 sin(T/2) H,
    H = Σ_{j=1}^5 (−1)^j sin(φ_j−T/2).
This identity follows by taking the real scalar product of the difference and the sum of the two wrap vectors; their normalized difference is 1−exp(iT). Specialized to the actual equal exception turns it yields:

| Exceptional pair | Actual H | Sign |
|---|---|---|
| (1,3) | (2cosθ−1)(sinθ−sin p) | positive |
| (1,4) | sin2θ−sinθ+sin p−sin(p+θ) | negative |
| (1,5) | sin2θ−sin(p+θ) | positive |
| (2,4) | sin p−sinθ | negative |
| (2,5) | zero by palindromic turns | zero |

For (1,4) the displayed expression is f(θ)−f(p) with f(x)=sin(x+θ)−sin x strictly decreasing on [p,θ]; all other strict signs use 0<p<θ<.49. These are evaluations of the original identity, not uses of the distinct-smaller theorem of 3252.

Each terminal-containing pair has unequal wraps and therefore at most one true unit wrap, giving e≤4, impossible. For (2,5) the wraps are equal, and zero unit wraps likewise give e=4; both real unit wraps are independently excluded by [3254 theorem item 3][3254], which does not restrict the number of pins in that row. Hence only (2,4) remains. Its A is strictly longer, is the sole possible unit wrap, and is unit because e≥5. Thus e=5 and the original ledger forces precisely i=2 and J=6. In particular, both genuine ordinary doubles, with support pairs {P₀,P₇} and {P₆,P₁}, are actual in the [3254 §§3–4][3254] original rolling description. No optional ordinary site is measured.

## 2. A one-variable implicit representation

Put a=exp(iθ), v=θ+p, u=exp(iv), and s=sin(θ/2). For actual word θ,p,θ,p,θ,θ the normalized alternating vector of A uses the first six actual phases 0, θ, v, v+θ, 2v, 2v+θ. Its sum is (1−a)(1+u+u²), hence A²/D²=4s²(1+2cos v)². The marked switch F(θ,p) is also originally unit, so equality of those two squared chords divided by D² gives
    g(s,v) = 4s²[(1+2cos v)²−1]+4s sin(v−asin s)−1 = 0.
This follows from sin(p/2)cos(v/2)=[sin(v−θ/2)−sin(θ/2)]/2 in the switch formula.

Parameterize the outer variable by h=sin(v/2) in the closed trial domain [.146,.471], which contains all actual values because .295<θ<v<.98. The inner variable s lies in [.146,.245]. On these full trial rectangles the angle of h has .293<v<.992, and for fixed v
    ∂g/∂s = 8s[(1+2cos v)²−1]+4sin(v−asin s)−4s cos(v−asin s)/√(1−s²) > 0.
Indeed cos v>.54, v>asin s, and 8[(1+2cos v)²−1]>26.6 whereas 4/√(1−s²)<4.13. These bounds follow from the elementary Taylor sine and cosine bounds at the stated rational endpoints; the strict margins include the outward dyadic endpoints. Thus for each fixed h there is at most one physical s. The entire residual is algebraic in h,s: set cos v=1−2h², sin v=2h√(1−h²), and sin(v−asin s)=sin v√(1−s²)−s cos v.

For such a root recover t=sin(p/2)=h√(1−s²)−s√(1−h²), with cos(p/2)=√(1−h²)√(1−s²)+hs. The actual marked switch fixes
    D²=[1−8st√(1−h²)]^(−1).
The physical denominator is >3/4 since D<1.143. The marked-displacement scale and near selector give m=D√(1−s²)−√(1−D²s²). Once the original sign of each ordinary circle intersection is chosen, this describes the fourteen measured true sites.

## 3. Exact closure of those four sign boards

The checker [verify.py](verify.py) uses closed outward dyadic boxes in h. For each such box, two short bisections bound the strictly monotone root s. A trial point only updates a retained lower bound when the whole interval residual is negative, and only updates the retained upper bound when it is positive. The auxiliary endpoints used to look for sharper bounds need no fixed sign; the final interval takes only the certified retained endpoints (or the original range). Necessary t bounds 0<t<s and the strict original m,D range are safe clipping tests. The square root is rounded outward by integer square root; a possible unusable lower denominator retains the unresolved board and a strictly impossible geometry can reject it.

The path uses P₀=0 and its first diameter vector D on the real axis, then the six original alternating turns. The four genuine selected pivots are 1,3,5,6; at a pivot P with true mate midpoint C the actual near selector is P+[m/(D√(1−s²))](C−P). Both true ordinary double sites are verified by enumerating the two unit-circle signs on each actual center pair, independently. Each center pair is an original nondiameter with separation >1/10 (at least the actual minimum) and at most one, so the squared-center denominator is safely clipped below by 1/100. The actual measured sites are the eight actives and six genuine doubles only, in each of four sign possibilities. Neither pin is used as a measured coordinate.

Every measured pair has separation at least m, and at most one unless it is an original diameter edge; all measured distances are at most D. If thirteen measured squared-distance intervals are pairwise disjoint, they cannot be filled by exactly twelve distinct original distance values. The implementation's greedy interval packing sorts by earliest upper endpoint and checks this disjoint-rank condition. Boxes are bisected on both closed halves so no physical endpoint is lost. An explicit OPEN result is used if a surviving box hits the small node or depth cap, not a purported proof.

The following is the exact scalar output (sign boards, visited nodes, maximum depth, and counts of parameter guard, geometry, and rank discards):
    CLOSED 4 137 10 [34, 25, 54]
See [replay.txt](replay.txt) and [antecedents.tsv](antecedents.tsv). This proves the sole remaining original no-cut multipin case and hence the theorem.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3251]: https://github.com/blakestone-x/math/blob/a52a5ba14720b489b0c50749363a44c1908a71a5/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-three-smaller-rosters-3251/theorem.md
[3252]: https://github.com/blakestone-x/math/blob/5b96fa2c96ec215804581f992f302561e0d6a336/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-distinct-smaller-wrap-3252/theorem.md
[3254]: https://github.com/blakestone-x/math/blob/b8dedb801c138266db8ca879c3730b1686696161/Erdos-132-convex-lattice/connected-eight-bare-four-selectors-equal-smaller-three-cases-3254/theorem.md
[3257]: https://github.com/blakestone-x/math/blob/5292e8d024d5f5942ce62f17a9b1ce2285a277ff/Erdos-132-convex-lattice/connected-eight-equal-smaller-shared-hull-debit-3257/theorem.md
