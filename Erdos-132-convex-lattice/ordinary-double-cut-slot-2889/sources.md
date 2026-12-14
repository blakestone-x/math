# Inputs and exact replay

Checked 2026-12-14. This is a computer-assisted restriction on a putative failure under the stated hypotheses, not a whole-order result, a claim of priority, external review or formal verification.

## Pinned dependencies

* [2863](https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md): Theorem and §§1–2: actual ten ranks, scales, original block geometry, active minimum constraints and seven-slot bound prior to introducing an ordinary double. SHA-256 `46f98c6cb817485570d60bf24a147c3747fbd5b0cfe7f6c33957320a414e85d5`.
* [1960](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md): §1: coordinatewise ordering of the two oriented lists of original diameter endpoints across an actual cut. SHA-256 `7f6e3aa1c37a6b4c1ce0770f9d4f8f614113ab288f470eecb8ee67d8ce3b0880`.
* [2797](https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md): Support rule for a mixed minimum in an original diameter forest with at least two nontrivial components. SHA-256 `febc7130e42e40af67bd18c262a2d30f6cdd62205c999a2a164d23973c1ed996`.

Here the new block is a noncut isolate with two active unit partners having no common diameter mate. A different cut endpoint is not counted in its place. No bound stronger than seven on the earlier active-plus-selected weight is assumed. The proof of the stricter inequality on this particular side includes both-end contacts, absent contacts and possible loss of one active during the reduction.

## Reproduction

Use Node 20+ with no nonstandard dependencies. From this directory:

```sh
sha256sum -c 2889.sha256
env -u NODE_PATH -u NODE_OPTIONS node verify.js > check.txt
cmp check.txt replay.txt
```

Each row of the replay counts words, nonterminal rank-search calls, profiles passing the five-rank comparisons ("congruent" is not a realizability claim), filtered profiles, and the number of these eliminated by Gram tests, indexed by the number of paired blocks. The last totals deduplicate identical full rank matrices. Analytic matrices are separated by explicitly checking constant chord ranks at equal step differences, the prescribed order and terminal ties. The verifier does not infer their realizability.

A key uses five decimal digits from one through nine and a separate sign bit. Its four possible orderings exchange the baseline endpoints and the two other sites independently. Backtracking removes only keys installed after the recursive entry. The rank matrix cache uses all 81 digits in order, including the fixed zero diagonal.

The minors have homogeneous degree three. Encode eight variables as distinct powers of four and the remaining variable by zero, adding the three codes of a monomial. Each explicit exponent is at most three; subtracting their sum from three gives the implicit exponent. The sorted list fixes the elimination order. The second test exchanges the implicit variable and the one coded for rank four. Determinant coefficients before elimination are ordinary exact integers of magnitude at most 162 (six signed products, each with at most 27 summands). Elimination uses BigInt only, including any common-divisor reductions. No modular rank test or floating-point sign is used. The final two scalar tests are the cleared rational inequalities in §5. Every surviving profile must fit the analytic statement or yield a certified contradiction, or the verifier fails.
