# Weighted centered averaging: Lean proof on polynomials

For an integer polynomial \(g(t)=\sum_d a_dt^d\), write \(g\in C_h\) if
\[
2^{h+\lceil d/2\rceil}\mid a_d \quad\text{for every }d.
\]
Write \(C_h^-\) when additionally \(g(-1-t)=-g(t)\). These definitions use actual coefficients and actual reflection, not abstract assumptions on an operator. The source works with finite coefficient lists at arbitrary degrees.

## Checked results

- `average_eval` proves that the normalized polynomial is exactly \(Wg(t)=(g(2t)+g(2t+1))/4\) on every \(g\in C_0^-\).
- `average_filtered_rank_one` proves for every filtration level \(h\ge0\) and every \(g\in C_h^-\) that
\[
 Wg\in C_h^-,\qquad 2^h\mid \lambda(g),\qquad
 Wg-\lambda(g)(1+2t)\in C_{h+1}.
\]
Thus averaging contracts by one filtration step after passing to the quotient by the fixed linear section.
- `slope_formula` identifies the integer \(\lambda(g)=(g'(0)+g'(1))/4\) using the first coefficient and an evaluated formal derivative; `average_fixes_line` checks \(W(a(1+2t))=a(1+2t)\) for every integer \(a\).
- `odd_projection_loss` proves that the exact odd projection \((g(t)-g(-1-t))/2\) takes \(C_{h+1}\) to \(C_h^-\). `oddNumerator_filtered` proves the corresponding denominator-free statement without requiring an input step.

The proof obtains triangular coefficient bounds for integer translations by recursion, rather than assuming formulas for infinitely many substitution coefficients. The unnormalized numerator's first coefficient is \(8\lambda\), and all its coefficients at \(d\ge2\) have at least \(\lceil d/2\rceil+3\) powers of two. The constant is \(4\lambda\) modulo 8 because the numerator is odd and its value at \(-1\) differs from its constant minus its linear coefficient by a multiple of 16. Factoring out \(2^h\) gives the stated all-level result.

## Explicit route to the complete module

`truncPoly_cauchy` applies to *any* integer coefficient sequence with the above weighted divisibility, not just a polynomial. For prefixes of lengths \(N\ge n\), the translated coefficients, unnormalized averaging coefficients and values at each fixed integer input are congruent modulo \(2^{h+\lceil n/2\rceil}\). This is the finite-prefix estimate needed to define their coefficientwise 2-adic limits. It does not assume that truncations converge in the full weighted supremum norm: they need not, because the sequence of weighted coefficients may stay exactly on the allowed divisibility boundary. It also does not assume that truncating an odd series preserves oddness. In a full completion the oddness equation is used after passage to the convergent values at \(0,-1\) and at reflected arguments; the high-coefficient bounds apply to the numerators before that step. To finish the complete module one must construct or import compatible 2-adic residues, lift these operations and closed divisibility conditions, and verify the remaining product/logarithm estimates for the real finite-row kernels. None of that analytic completion or the all-row exponent-pair theorem is claimed here.

## Replay

```sh
lean -j1 -o WeightedAveraging.olean WeightedAveraging.lean
python3 -B verify_weighted_averaging.py
```

This uses only stock Lean 4.24.0. The six printed declarations depend only on standard Lean axioms `[propext, Classical.choice, Quot.sound]` or a subset. The Python diagnostic independently expands affine substitutions by the binomial theorem and checks 84 weighted odd averages, 84 odd projections and 246 truncation comparisons. Those checks are not used by Lean.
