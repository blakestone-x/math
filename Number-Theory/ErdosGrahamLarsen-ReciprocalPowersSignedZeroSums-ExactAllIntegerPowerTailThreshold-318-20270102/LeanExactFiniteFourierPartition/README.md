# Exact finite divisor-product Fourier and signed-partition mechanism

Parents:
* [Erdős–Graham–Larsen, exact all-integer-power tail criterion](https://github.com/blakestone-x/math/tree/1a04fcc6989ab966d8ead5f0da1c10ba35e06664/Number-Theory/ErdosGrahamLarsen-ReciprocalPowersSignedZeroSums-ExactAllIntegerPowerTailThreshold-318-20270102).
* [Sparse primewise families companion](https://github.com/blakestone-x/math/tree/fe6a64f51f84b6f0c608df56de8db543f38712f6/Number-Theory/ErdosSattlerGrahamLarsen-ReciprocalPowersSignedZeroSums-ExactSparsePrimewiseFamilies-318-20270102).

This package verifies the strict necessity theorem for signed zero sums of integer reciprocal powers in unbounded summable allowed sets, unconditionally for all integer tails and powers r≥2, including the equality obstruction. It defines literal Boolean signed zero-sum property and proves equivalence to equal finite subsums of disjoint colors.

It also proves the following complete finite construction stages:
* Literal greedy ordered list selection, selected-sublist and exact residual identities, positivity/strict-gap/bounded-ratio invariant and finite partition recovery from two distinct reservoir solutions.
* Literal separated mixed-product finite reservoir, unique representations from pairwise coprime factors, and exact LCM identity for arbitrary surviving pure factors.
* Exact double count of good one-element completions of subsets, the 99% good-star implication, a common near-multiple for its products, and forbidden-factor normalized distance.
* Actual finite Bernoulli characteristic product expansion and exact Fourier inversion over ZMod m using the standard primitive additive character; exact per-subset probability bound, and two distinct solutions when the Fourier total exceeds the single-subset upper bound.
* Actual reciprocal numerator equality for divisors of m, congruence-to-exact-equality under total weight <1, and exact rational denominator for a greedy residual.
* Final theorem `Erdos318.conditional_signed_partition_fourier`: for finite disjoint reservoir and deletion list satisfying the literal greedy margin, initial gap, divisibility and small-reservoir hypotheses and the displayed Fourier lower bound, the construction yields two nonempty actual finite subsums in opposite colors with exactly equal reciprocal sums. No probability assumption beyond the finite character bound is hidden.

The analytic PNT/Euler estimates and uniform asymptotic frequency-smallness argument producing those finite hypotheses for every infinite signed partition, as well as the asymptotic cutoff correction, remain prose. The finite high-frequency machinery is verified, not the complete infinite sufficiency theorem.

Build with Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN and run bash build.sh for thirteen fresh source modules and 62 reports matched against fresh imports; standard axioms only.
