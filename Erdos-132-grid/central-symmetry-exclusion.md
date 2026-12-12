# Central symmetry and the diameter circle in Erdős–Pach #132

**Theorem (computer-assisted).** Every centrally symmetric planar set of size at least 17 and with at most eight distinct positive distances has at most three diameter pairs. In particular, it is not a 17-point counterexample to #132: the prior diameter-core exclusion requires vertex-cover number at least four for its diameter graph. The conclusion only excludes centrally symmetric counterexamples; it does not classify the remaining noncentrally symmetric high-hull cases.

## 1. Exact obstruction for the last inner-point family

The finite and progression results used below reduce one case to this lemma:

**Lemma.** On the unit circle take a full square and two antipodal pairs, normalized as

    {1,i,−1,−i} ∪ {±z} ∪ {±η/z},   η∈{1,i},

where z=exp(iψ), 0<ψ<π/4, and z⁴ has order at least five (or infinite order). If the resulting eight-point core has its eight old squared values, there is no additional noncentral point strictly inside the unit disk in an eight-distance set.

To see the palette, set Z=z² and use the seven old scaled squares other than diameter 4Z:

    D = {2Z} ∪ {2Z±(z³+z), 2Z±i(z³−z),
                 2Z±(η⁻¹ z⁴+η)}.

Indeed the first two pairs are between endpoint antipodal pairs and the square, and the third pair is between the two endpoint pairs. The square has lengths squared 2 and 4. The order condition keeps distinct the five quotient directions 0,±1,±2 after quotienting the square subgroup; the core here uses all eight old squared values. For a point of norm strictly below one, the diameter square 4 is unavailable to any of the eight unit anchors. Every radius to an anchor must thus be one of the seven scaled squares in D, since the core already uses eight values.

Given signed orderings of the two old squared labels to ±1 and ±i, denote their pair sums by S,T (using scaled squares), and the signed pair differences by X,Y. With q=x+iy these enforce

    x = X/(4Z),   y = Y/(4Z),   S=T,   X²+Y² = 8ZS − 16Z².

The last equation expresses |q|² = S/(2Z)−1. We may choose the unordered label pairs with repetition and then use the four sign assignments for X,Y. The field scan works in ℚ(i)[z] and excludes q=0 and |q|=1. For each choice, take the gcd of the two equal-sum/norm equations and remove powers of z and the factors that either force unit norm or force the order of z⁴ to be less than five. If the latter order is <5, the order of z is at most sixteen and is exactly screened by the corresponding cyclotomic polynomials. The program verifies there is no remaining identity with a nonzero nonunit q. For a retained nonconstant factor test all four signed coordinate possibilities against the four endpoint radii. In detail, with q=P/(4Z), q̄=R/(4Z), P=±X±iY, R=±X∓iY, and scaled endpoint coordinates p_Z,p̄_Z, matching a scaled square d requires

    8ZS − 4(P p̄_Z + R p_Z) − 16Z d = 0.

Every condition is tested by divisibility in the irreducible factor field. Neither endpoint phase leaves any factor. This proves the lemma. A separate longer calculation by actual pair-bisector axes also verifies the same exclusion, but the square-pin proof needs no Sturms, real root approximations, or geometric case splits along axes.

## 2. Why four diameter pairs are impossible under central symmetry

Translate the symmetry center to zero and normalize the greatest norm of a point of S to one. Then the diameter is two, since every point is accompanied by its antipode. Every diameter pair consists of antipodal endpoints on the bounding unit circle (by equality in the triangle inequality). If there are at least five such pairs then there are at least ten concyclic points, and the already proved [nine-concyclic theorem](nine-concyclic.md) would make S a regular 17-gon, not centrally symmetric. It remains to exclude exactly four diameter pairs.

Their eight endpoints form the angular set A on the unit circle. Put D₀=A−A, H=Stab(D₀), d=|H|, and c=|A+H|/d. Because A is stable under the half turn, d is even. Kneser gives cd≥8 and (2c−1)d≤|D₀|≤17. Thus either c=1, (c,d)=(2,4), or (c,d)=(4,2).

- For c=1, the [regular single-coset classification](eight-periodic-single-coset.md) says only the regular17 could reach size17.
- For (c,d)=(2,4), both occupied cosets are full. They make two squares, excluded by the [rotated-square case](eight-circle-three-more-branches.md).
- For (c,d)=(4,2), all four cosets are full. Quotient by the order-two subgroup, yielding an angular set B of size four. Its difference set is aperiodic (H was the full stabilizer), and has size seven or eight. If seven, the symmetric critical-pair lemma gives either a four-term angular AP (the [antipodal quotient AP proof](eight-antipodal-quotient-ap.md)) or the antipode-free half of a regular8 quotient. In the latter case the lift lies in a regular16 with seven squared chords, missing step four, already covered by the [one-missing-chord theorem](eight-circle-three-more-branches.md).
- If the quotient has eight differences, use the [critical-plus-one angular reduction](eight-angular-plus-one-structure.md) for B of size four. The finite branches lift into the regular20 and regular24 palettes excluded there. The continuous branch, after quotienting the quotient again by its half-turn subgroup, is a three-term AP with full middle coset and two singleton endpoints. Lifting back from both quotients gives one full square and one antipodal pair per endpoint. Rotate the square to {1,i,−1,−i}. Lift the positive step to z=exp(iψ) with 0<ψ<π/4 (using orientation reversal and a square rotation); the other antipodal endpoint pair is then ±η/z, with η=1 or i modulo changing the signs. The quotient step z⁴ has order at least five. All the remaining S lie strictly inside the bounding circle because these are exactly its four diameter pairs. By the square-pin lemma the only possible further point is the center, contradicting |S|≥17.

Hence any centrally symmetric S of size at least seventeen has at most three diameter pairs. Since the centrally symmetric diameter graph is a matching, its vertex-cover number equals its diameter-pair count, giving the announced #132 consequence by the prior cover exclusion.

## Reproduction

Run `python verify_eight_square_two_pairs_pins.py` with SymPy 1.14. It enumerates 784 unordered-pair choices (with sign checks) per endpoint phase. Before checking the endpoint radii, the degrees of the remaining candidate gcds have counts {2:4,4:4,6:4,8:6} and {2:4,4:4,8:10}; no factor survives afterward. This is the only new numerical step beyond the earlier exact circular classifications.
