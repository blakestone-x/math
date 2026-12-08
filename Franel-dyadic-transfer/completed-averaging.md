# Compatible-residue completion of the weighted polynomial module

This module constructs genuine 2-adic values and weighted coefficient sequences in Lean, without Mathlib. An element of \(\mathbf Z_2\) is a canonical residue \(0\le a_k<2^k\) at each precision, with \(a_\ell\bmod 2^k=a_k\) for \(k\le\ell\). The integer embedding is dense; addition, subtraction and multiplication are componentwise modular operations. A general Cauchy sequence has a unique limit, obtained by choosing an eventually stable representative at each precision and proving coherence using a common later index.

The type `WSeries h` consists of sequences of these completed coefficients \(a_d\) with residue zero at precision \(h+\lceil d/2\rceil\). It is closed under coefficientwise addition, subtraction and multiplication by a completed scalar; elementary module laws are checked. It admits coefficientwise Cauchy limits with the weighted conditions preserved. This uses residue and coefficientwise precision, not global weighted-supremum density of polynomials.

## Certified operations and continuity

- `truncAt_sameMod`: at precision \(k\), compare the polynomial made from the first \(2k\) canonical integer residues with any higher precision and its larger truncation. They agree modulo \(2^k\) in all coefficients. We use `WeightedAveraging` for the tail bound. A canonical representative automatically inherits the required divisibility: at low precision it equals zero; at high precision its reduction to the required precision vanishes.
- `liftScalar`, `liftPoly`, and `liftFilteredPoly`: any finite polynomial operation with verified preservation of simultaneous coefficient congruences lifts to compatible residues. A finite filtration-preserving proof lifts the weighted condition as well.
- `liftScalar_local` and specialized locality lemmas: an output residue at precision \(k\) depends on only the first \(2k\) input coefficient residues at that precision. This is an explicit continuity statement. Evaluation is at **integer** arguments; translation is by **integers**.
- `evaluate_translation` and `evaluate_numerator`: the lifted translation and unnormalized averaging numerator actually satisfy
  \[
  \operatorname{ev}_t(T_c g)=\operatorname{ev}_{t+c}(g),\qquad
  \operatorname{ev}_t(Ng)=\operatorname{ev}_{2t}(g)+\operatorname{ev}_{2t+1}(g)
  \]
  as equalities in the compatible-residue type. The proof uses the verified finite identities and the fact that these finite maps do not raise degree.
- `polynomial_dense`: for any completed weighted series and any fixed precision, there is a single weighted integer polynomial agreeing modulo \(2^k\) on **every** coefficient. The lifted operations also agree with the original polynomial operations on the polynomial embedding, by `evaluate_ofPolynomial`, `translate_ofPolynomial`, and `numerator_ofPolynomial`.

## Completed normalized averaging

The companion modules [CompletedContraction](CompletedContraction.lean) and [CompletedContractionLevels](CompletedContractionLevels.lean) construct exact division by four on the actual averaging numerator. Their hypothesis is actual evaluation oddness \(g(-1-t)=-g(t)\) at every integer \(t\), not oddness of any truncation.

For every weighted level \(h\), \(4\operatorname{ev}_t(Wg)=\operatorname{ev}_{2t}(g)+\operatorname{ev}_{2t+1}(g)\), and averaging preserves oddness. The completed rank-one theorem identifies the result with a fixed odd linear form modulo the next weighted filtration level. The locality theorem determines the output at precision \(k\) using the first \(2(k+2)\) coefficients at precision \(k+2\). The result does not yet formalize the full dyadic kernel estimates or the all-row exponent-pair valuation, and it does not require a field-of-fractions model for \(\mathbf Q_2\).

## Replay

Place `CompletedAveraging.lean` beside the preceding `WeightedAveraging.lean`. Run stock Lean 4.24.0:

```sh
LEAN_PATH=. lean -j1 -o WeightedAveraging.olean WeightedAveraging.lean
LEAN_PATH=. lean -j1 -o CompletedAveraging.olean CompletedAveraging.lean
LEAN_PATH=. lean -j1 -o CompletedContraction.olean CompletedContraction.lean
LEAN_PATH=. lean -j1 -o CompletedContractionLevels.olean CompletedContractionLevels.lean
python3 -B verify_completed_averaging.py
```

The source reports only `[propext, Classical.choice, Quot.sound]` or a subset for the displayed declarations. The Python diagnostic uses coefficients with odd denominators, their modular inverses, and direct binomial translation. It checks 432 precision cases without reusing Lean's recursion.
