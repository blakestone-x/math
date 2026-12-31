# Exact index periods of Dickson polynomial functions of every kind

The full main mathematical result is formalized for every finite field of prime characteristic p, with arbitrary field-valued interpolation parameter κ and nonzero α.

* `Dickson.source_exact_period` states that a nonnegative integer t is a global period of the actual degree-index recurrence if and only if the exact period divides t.
* `Dickson.source_least_period` establishes positivity, attainment and minimality.
* `Dickson.source_exact_period_positive_index` treats positive starting indices exactly.
* `Dickson.source_poly_period` states the literal polynomial remainder equality modulo X^q−X, with the evaluation and remainder-function equivalence formally proved.
* `Dickson.source_zero_global` treats α=0 and the exact q−1 divisibility criterion for positive indices.
* `Dickson.source_wang_counterexample` is the specific ZMod 3 counterexample to period four of the nonsquare second-kind case.

The exact period is 6 for (q,α,κ)=(3,1,2), 30 for (5,1,2), and otherwise p^ε π with ε=1 precisely when κ≠0 and α is square, and π=(q²−1)/2 precisely when q is odd and α is square (q²−1 otherwise). In code q odd is expressed as 2 dividing q−1.

## Proof architecture

* `Local`: literal recurrence, positive-index equivalence, distinct characteristic-root coefficient formula and exact local period, repeated-root formula including characteristic two, and zero parameter.
* `Coset`: exact cyclic adjacency, closure and period preservation after fewer than half deletions, including wraparound.
* `Finite`: actual degree-two finite extension root construction via AdjoinRoot in the irreducible case; Frobenius fixed points and root-sum characterization.
* `Global`: complete global period characterization in terms of the actual active roots in that extension and the characteristic factor.
* `ActiveCoset`: inactive-root square relation and count at most two (one in characteristic two), hence preservation of the root powers.
* `Cyclic`, `Large`, `ExactLarge`: actual cyclic generator, split and norm cosets, gcd subgroup order arithmetic, square-exponent equivalence and the exact prime-to-characteristic factor.
* `GlobalLarge`: applies that construction in the actual quadratic finite extension, derives characteristic coprimality and the regular exact period.
* `Small`: exact finite ZMod 2, 3, 5 recurrence state-pair certificates, checked using ordinary kernel `decide`. The bounded certificate suffices for every integer period because periodic reduction and minimality are proved. The field of order four is handled by the general proof.
* `Final`: transfers the small prime field cases to every finite field of that order and combines them with the general case.
* `Polynomial`: actual polynomial recurrence, evaluation and polynomial remainder equality, proving the main statement in the same representation as the manuscript.

The earlier first-kind, α=1 and established second-kind results are credited in the parent paper. The formalization is of the mathematical theorem, not the separate empirical diagnostic over 19 field sizes.

## Reproduce

Use Mathlib at a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built imports and Lean 4.30.0-rc1.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks source hashes, compiles all modules into a fresh temporary directory, imports them once more in a separate process, compares source/fresh-import axiom reports, and accepts only standard Lean axioms. No local binary oleans are included.
