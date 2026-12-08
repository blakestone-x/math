# Exact weighted odd-block product by completed exponentiation

This batch constructs and identifies the odd-block kernel over the compatible-residue \(\mathbf Z_2\) from the earlier files. For every \(q\ge2\) and every nonnegative centering shift \(c\), Lean constructs a completed weighted series \(C_{q,c}\) in filtration \(q-1\) and proves for every natural endpoint \(n\),
\[
1+\operatorname{ev}_n(C_{q,c})
  =\prod_{i=0}^{n+c-1}\left(1-\frac{2^q}{2i+1}\right)
\quad \text{in }\mathbf Z_2.
\]
Each denominator on the right is an actual verified odd inverse; the product is an actual finite recurrence in compatible residues.

## Checked dependencies and steps

1. `WeightedConvolution.lean` constructs the Cauchy product on completed sequences. Filtration indices add under the product. The residue formula agrees with the integer polynomial product of the finite representatives, and evaluation commutes with multiplication and powers.
2. `WeightedExponential.lean` proves the factorial bound \(v_2(n!)\le n-1\) by splitting even and odd factors. It constructs exact dyadic quotients and the completed weighted exponential. **The q=2 boundary is included:** weighted filtration \(q-1\) alone does not show that the Taylor tails tend to zero. Instead every coefficient of the actual interpolated logarithm is uniformly divisible by \(2^q\). For nonconstant coefficients this follows from their weight; for the constant it follows from the actual scalar logarithm at zero. After division by \(n!\), the degree-\(n\) exponential term is still in weighted filtration \(q-1\) and has uniform coefficient divisibility at least \(2^{n+1}\) for every \(q\ge2\).
3. `ScalarExponential.lean` proves evaluation agrees with the scalar Taylor exponential and proves \(\exp(x+y)=\exp(x)\exp(y)\) on the required small domain. The exact Taylor coefficient identity follows from the factorial recurrence; reduction to any precision justifies the triangular cutoff.
4. `ScalarBlockPower.lean` proves the completed binomial theorem and a factorial-scaled bound on the difference between a coefficient in row \(2^m-1\) and its alternating sign. This identifies the normalized high-power approximation to each scalar logarithm.
5. `ScalarBlockIdentity.lean` proves repeated squaring on \(1+4\mathbf Z_2\) is cancellative with an explicit bit gain. At precision \(m+k\) with \(m\ge2k\), the \(2^m\)-th powers of the actual factor and its exp/log reconstruction both agree with \(1+2^m\log(\text{factor})\). Cancellation proves the exact scalar identity, and exponential addition proves the finite product. Final declarations: `exp_log_factor`, `expLog_block_product`, `weightedBlockCorrection_eval`.

The changing mixed \(U,D\) comparisons and the rational finite-trace-to-residue bridge are **not** established by these files. The exact all-row exponent-pair valuation is not yet a Lean theorem.

## Replay

After compiling the previously checked `UniformSmallRows`, `BinomialBlock`, `WeightedAveraging`, `CompletedAveraging`, `CompletedContraction`, `CompletedContractionLevels`, `WeightedPowerSums`, `ReciprocalSums` and `LogKernel` modules, run with stock Lean 4.24.0:

```sh
export LEAN_PATH=.
for name in WeightedConvolution WeightedExponential ScalarExponential ScalarBlockPower ScalarBlockIdentity; do
  lean -j1 -o "$name.olean" "$name.lean"
done
python3 -B verify_weighted_exponential.py
```

All printed theorems use only standard Lean axioms. The Python diagnostic compares direct rational Taylor logarithms/exponentials with the exact rational product at 330 combinations of rows and precisions. It also checks the q=2 boundary example \(L(t)=4t^2\): along seven powers of two \(n\), the coefficient of \(t^{2n}\) in \(L^n/n!\) gains only one **weighted** filtration step, regardless of \(n\).
