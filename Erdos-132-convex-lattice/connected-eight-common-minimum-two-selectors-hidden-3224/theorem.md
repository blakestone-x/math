# Two common-minimum selectors with an omitted leaf on a retained eight-path

Let S be a planar set of n=25 or 26 distinct original sites, with the greatest and second-greatest distinct distances normalized to D>1 and one. A distance is rare if it occurs on at most n unordered pairs. Suppose the original diameter graph is one tree apart from isolates, and its extreme-mate retained path has eight vertices. Retention suppresses only strictly intermediate true leaves in original diameter fans. Suppose it suppresses at least one leaf, exactly two retained internal pivots have actual selectors, and one actual selecting displacement equals the original minimum m. A selector is an original diameter-isolate unit from the two actual extreme mates of its pivot.

**Theorem.** The original set has two distinct rare distances.

**Corollary.** Combined with the bare result [3227][3227], the theorem excludes the entire connected retained-eight failure branch with exactly two actual selectors and some selected displacement equal to the minimum, at orders 25 and 26. Other selector counts and other path orders are not claimed here.

## 1. Saturated original unit marks

Suppose a failure. By [3220][3220] there is no unit pair of original diameter-isolates (cut), exactly one original pin (diameter-isolate with no original unit partner), and at most one omitted true leaf. There is therefore exactly one original omission. By [3218][3218], all selecting displacements equal m and exactly twelve original distances occur. Its original scale transfer and [3217][3217] give m>1/10. The actual selected-eight geometric scale of [3103, §1][3103] gives D<1.143 and m<2/13.

Write e for the number of original active-active unit pairs and J for the number of original isolates with two actual active unit supports. The original no-cut count of [2946, §1][2946] gives μ(1)=e+(n−10)+J, with e≤7 and J≤2+2=4. The unit is rich, so e+J≥11. Hence e=7 and J=4. Thus both original active wraps and all five original unlike-step switches are unit, and both ordinary double-support isolates are actual original sites. An original switch affected by the omitted leaf is not replaced by a literal retained three-step chord.

## 2. Original diameter cells and support roles

Use the original rolling half-period of [1964, §§1–3][1964] and [2265, §§1–2][2265], before any separate minimum restriction. We use the cell notation and the comparable marking mechanism of [1960, §§1–2][1960], not its cut-case hypotheses. Start just after the sole ordinary simultaneous step. Let A₀,…,A_a and B₀,…,B_b be its two active rows in their lifted convex order. An oriented diameter cell (i,j) is the actual edge A_i B_j. Each successive in-block step advances one coordinate by one. There are eight original diameters and seven single steps. The strict intermediate true leaf contributes exactly one repeated advance in a fan; all other successive steps differ. Name the first advancing coordinate 0; reversal of the seven steps sends a repeated index K (the later symbol in the repeat, indexed from zero) to 7−K. Thus it suffices to use K=1,2,3, with the words 0010101, 0110101 and 0100101. The eight diameter cells E₀,…,E₇ are the cumulative advances from (0,0).

When consecutive steps from E_i to E_(i+2) differ, their fourth rectangle corner is the original switch mark: the old A and new B index if A advances first, the new A and old B index otherwise. The three displayed diameter cells form a path on four actual sites, so the fourth edge is not itself a diameter by acyclicity. All five such corners are unit by §1. The two other marked unit pairs are A₀A_a and B₀B_b. At the ordinary jump the last arrow A_a→B_b faces the reversed first B₀→A₀. The actual ordinary support pairs are therefore {A_a,B₀} and {B_b,A₀}, not the same-row wraps. In the unit-disk boundary description of [2265, §2][2265], each retained active center has a positive arc, the arcs occur in retained convex center order, and no triple unit support occurs. The omitted true leaf disk is strict throughout the retained active disk intersection. Thus a selector uses the first and last actual diameter mates of a retained internal pivot in the row order; both ordinary supports above are the correct original ones.

For each K, use the longest alternating suffix from E_K to E₇. Its first local vertex belongs to the coordinate advanced at the first suffix step, as this starts the corresponding actual path. The resulting core and the deterministic circle placements of the other original active vertices are:

| K | Original hidden true leaf (parent) | Core from its first endpoint | Remaining placements (circle centers and radii) |
|---|---|---|---|
| 1 | A₁ (B₀) | A₁ B₀ A₂ B₁ A₃ B₂ A₄ B₃ | A₀: A₄ at 1, B₀ at D |
| 2 | B₁ (A₁) | B₁ A₁ B₂ A₂ B₃ A₃ B₄ | A₀: A₃ at 1, B₁ at 1; then B₀: A₀ and A₁ at D |
| 3 | A₂ (B₁) | A₂ B₁ A₃ B₂ A₄ B₃ | A₀: A₄ at 1, B₁ at 1; then B₀: A₀ at D, A₂ at 1; then A₁: B₀ and B₁ at D |

These lists are obtained by the literal cumulative cell rule and marked corner rule, independently of distance ranks. Every placement uses two already known original sites connected to the new one by a literal required edge. Both circle-intersection signs are covered. The seven unit marks and eight diameter edges, rather than a smaller retained graph, are used in the interval tests.

## 3. Rotating cores and exact parameter boxes

The unit three-step chord formula of [2265, §3][2265] is strictly decreasing in either of its two positive turns below π/3. Along the entire alternating suffix its switches are unit, so its true core turns alternate between two angles α and β. Put x=(α+β)/2. The rotation through 2x advances each core row by one row site. Translate its center to the origin and put the first core site on the positive real ray. The two radii are positive and constant along their respective parity rows. The first odd local vertex lies on the bisector line at angle x by equidistance from its two even local mates. Its positive choice would put the two disjoint original core diameters Q₀Q₁ and Q₂Q₃ in disjoint sectors [0,x] and [2x,3x], neither containing the origin. This is impossible because actual disjoint diameters cross properly. In all cases x<π/4 as shown below. Thus the core coordinates are

    Q_k = R exp(ikx) for k even,     Q_k = −r exp(ikx) for k odd,

where R,r>0. Accordingly

    D²=R²+r²+2Rr cos x,      1=R²+r²+2Rr cos3x.

The latter is a genuine unit three-step chord in the original core.

For K=1, its six alternating turns spend 6x<π, since the original ordinary gap is strictly positive. The odd core row B₀,…,B₃ has original unit wrap, so r=1/(2 sin3x). Put y=R/r. The unit-switch equation gives (y+cos3x)²=3sin²3x. Since x<π/6 and y>0, the positive root y=√3 sin3x−cos3x is required, and positivity gives x>π/18. Hence cos x∈(.866,.985). Indeed cos(π/6)=√3/2>.866, and the increasing cosine triple-angle cubic at .985 exceeds √3/2, as is seen by squaring the two positive numbers. The verifier recomputes y from this formula in K=1.

For K=2 and K=3, the first four core turns cost 4x<π. The three real consecutive diameter edges of an adjacent core turn pair give the ordinary Ptolemy bound αβ≥ρ², with ρ²=1−1/D, as in [3103, §1][3103]. This uses only original diameters and the nondiameter chord joining the outside endpoints of a core three-edge path. Hence x≥ρ>.28, because a genuine selected q=m>.1 has m<2(D−1)/√3. Thus cos x∈(.707,.962), from cos(π/4)=√2/2 and the quartic upper bound for cos(.28). Now put y=r/R. The genuine unit chord gives

    R=1/√(1+y²+2y cos3x).

Both core rows contain two-step chords 2R sin x and 2r sin x. They are positive original nondiameters, hence in (1/10,1]. Their ratio y lies in (.1,10), and 1/R²≥4sin²x>1/4 since x>.28. This establishes the stated root box and the verifier's lower denominator enclosure.

## 4. Exact original-site interval cover

The [checker](verify.py) implements the cell table, chooses both circle signs for each of the K residual original active points, and tests the actual original diameter/non-diameter/marked-unit edges. A circle construction uses two different genuine original active centers whose squared separation exceeds 1/100, since m>.1. The grid lower clip at 1/100 on any such center-separation interval cannot lose an actual point. For each K the checker chooses every unordered pair of the six internal selecting positions. At such a position U let T be the midpoint of the two extreme original mates and d their quarter-span squared. The true near unit intersection is T+(U−T)√(1−d)/√(D²−d), with displacement √(D²−d)−√(1−d). The far sign fails the at-most-unit distance to U. This reconstructs both actual selector points; their outward displacement intervals must intersect at the common m∈(1/10,2/13). Both unit intersections are tried for each of the two genuine ordinary support pairs.

The measured sites on a true board are the nine original actives, two actual selected isolates and two original ordinary junctions, all distinct. They are bounded by the original diameter and minimum, all pairs involving an isolate are at most unit, and no actual original distance lies strictly between one and D. They cannot determine thirteen distinct lengths by §1. The verifier uses interval necessity only: a rank exclusion requires at least thirteen pairwise disjoint squared-distance intervals of actual measured pairs. Interval rounding is outward on the 2^−44 grid; any nonpositive enclosing denominator is kept for refinement, and a negative upper radicand rejects only impossible geometry. Both children contain the shared split point. The starting boxes enclose the actual parameters established above, and actual sites and sign options have not been removed before these tests.

All finite trees close. K=1 closes 203 visited boxes (maximum depth 9); K=2 closes 407,867 (depth 26); K=3 closes 1,604,451 (depth 31). Per-board displacement, geometry and rank rejection diagnostics are given in [replay.txt](replay.txt). Some early box and sign exclusions are not part of these three counters.

For exact replay use Bash and a Python 3 standard library installation. The emitted checkpoint lines are progress only. Compare all three deterministic final closure lines, and require that none of the full streams contains an opened leaf:

```sh
set -euo pipefail
for k in 1 2 3; do
  python3 -IB verify.py "$k" >"run-$k.log"
  if grep -q '^OPEN ' "run-$k.log"; then exit 1; fi
  tail -n 1 "run-$k.log"
done | cmp - replay.txt
```

The two larger runs can take considerably longer than K=1. Literal public proof pins are in [antecedents.tsv](antecedents.tsv). The earlier large-displacement chart is not replayed here.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3217]: https://github.com/blakestone-x/math/blob/26de0e0c99d5efac3f312da0c8b2c735f133b784/Erdos-132-convex-lattice/local-selected-eight-100-108-3217/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3220]: https://github.com/blakestone-x/math/blob/9f5776ae28e5958ea1cfb1b77ecad9bb90661a41/Erdos-132-convex-lattice/connected-eight-common-minimum-one-pin-two-selectors-3220/theorem.md
[3227]: https://github.com/blakestone-x/math/blob/0ed52cbf38495a0ae9b497f106c1b5cae9969af3/Erdos-132-convex-lattice/connected-eight-two-selectors-bare-3227/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
