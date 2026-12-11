# No ten cocircular sites in a nineteen-point Erdős–Pach counterexample

**Theorem.** A nineteen-point Erdős–Pach counterexample with exactly nine positive distances has at most nine points on any one circle. The exact proof reduces every arrangement of ten cocircular sites to the finite list of saturations below. By batch 1016, an arbitrary nineteen-point counterexample necessarily has exactly nine distances, so the circle cap holds for every such counterexample.

## Stabilizer census

Normalize the circle and let A be the ten chosen angular parameters in the additive circle group. Squared chord length identifies precisely ± angular differences. Consequently S=A−A has at most 19 elements (and at most 18 if the antipode is present). Write H for the translation stabilizer of S, h=|H|; it is finite and cyclic. If A meets k cosets of H, Kneser's sumset inequality gives

    10 ≤ kh,       (2k−1)h ≤ |S| ≤ 19.

The complete positive-integer possibilities for h are 1, 2, 5, 6, and 10 through 19. For h=2 the inequalities force five cosets, all full. This is five antipodal pairs, with exactly the stabilizer of order two. For h=5 the two cosets are full pentagons. For h=6 there are two hexagon cosets with two vacancies. For h≥10 there is exactly one coset, a regular h-grid.

For h=1, Kneser gives |A−A|=19. The following application of Kemperman's theorem classifies the remaining possibilities without assuming that A lies in a semicircle.

## Aperiodic critical difference sets on the circle

For finite B of at least two sites, suppose B−B is aperiodic and has size 2|B|−1. Apply [Kemperman's structure theorem as stated by Vsevolod Lev, Theorem C and types I–IV](https://arxiv.org/pdf/math/0508179), to (B,−B). Here the small-sumset inequality holds with equality and the second hypothesis holds by aperiodicity. The theorem supplies a nonzero subgroup F and elementary residual pair, each residual subset in a single F-coset, with complements unions of full F-cosets. The sum of the residual cosets has a unique representation in the quotient.

Neither B nor −B is periodic under F: otherwise B−B would be. Therefore the residual subsets must be proper parts of their cosets, and are the unique partial cosets of B and −B. This also holds for infinite F because B is finite. The residual cosets are negatives of each other. Their sum is zero in the quotient, and every occupied quotient coset q gives a representation q+(−q)=0. Uniqueness forces only one occupied coset, so the entire pair (B,−B) is elementary.

Type I cannot occur by size. Type III would give a coset of a nontrivial finite group as B−B, contradicting aperiodicity. Type II is a circular arithmetic progression of step order at least 2|B|−1; equality in this order is excluded by aperiodicity since the difference set would be the entire generated group. Type IV places B in a coset of the subgroup of order 2|B| and makes B−B that subgroup minus one element. Since B−B contains zero and is symmetric, the omitted element is its unique nonzero involution. Thus B chooses one site from each antipodal pair in a regular grid of that order. This is an elementary consequence of Kemperman's classification, not a new general critical-pair theorem.

For |B|=10, the two aperiodic types are an angular progression of step order at least 20 (or infinite), and a ten-site transversal of regular order 20 with difference set missing the antipode. Overlap of these two types is allowed.

## Saturation checklist

| Case | Exact proof | Consequence |
|---|---|---|
| h=2 | [Five antipodal pairs](../n19-nine-five-antipodal-1022/theorem.md), using the same critical-pair reduction in the order-two quotient | At most 11 total sites |
| h=5 | [Two regular pentagon cosets](../n19-nine-two-pentagons-1021/theorem.md) | At most 16 total sites |
| h=6 | [Ten of two regular hexagons](../n19-nine-twohex10-1019/theorem.md) in the open phase, or the regular endpoint below | Not a nineteen-point counterexample |
| h=10 | [Regular decagon](../n19-nine-regular10-1020/theorem.md) | At most 15 total sites |
| h=11 | [Ten vertices of a regular 11-gon](../n19-nine-grid11-1022/theorem.md) | At most 12 total sites |
| h=12 | [Ten vertices of a regular 12-gon](../n19-nine-grid12-1022/theorem.md) | At most 17 total sites |
| h=13,…,19 | [Ten vertices of a regular grid](../n19-nine-grid13-19-1021/theorem.md) | All sites on the grid or its center; only two 19-site outcomes, neither a counterexample |
| h=1, progression | [Full-angle AP10 symbolic saturation](../n19-nine-ap10-1022/theorem.md) | At most 11 total sites |
| h=1, transversal | [Regular-20 transversal exact saturation](../n19-nine-r20-transversal-1022/theorem.md) | No additional sites |

Every possible stabilizer and aperiodic case is excluded. The inference is about *counterexamples* in the exactly-nine-distance branch, not all nineteen-point sets with at most nine distances. For instance the regular 19-gon contains nineteen cocircular sites and is not a counterexample.
