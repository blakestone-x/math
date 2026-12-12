# Weighted interpolation of power sums and odd reciprocal sums

These are machine-checked components of the Wiesner dyadic kernel argument. They build on the [completed averaging model](completed-averaging.md) and use stock Lean 4.24.0.

- [WeightedPowerSums.lean](WeightedPowerSums.lean) proves falling-factorial summation and the constructive power expansion. For every natural degree \(d\) and shift \(c\), it constructs an odd integer \(o\) and an integer polynomial \(p\) with
  \[
  p(n)=o\,2^{d+1}\sum_{i<n+c}i^d
  \]
  at every natural \(n\). Its weighted divisibility gain is \(\max(0,\lfloor(d+1)/4\rfloor-1)\), which tends to infinity. The weight divisibility, growth estimate, and exact translated value are proved in Lean.
- [ReciprocalSums.lean](ReciprocalSums.lean) extends this to compatible 2-adic residues. It constructs a weighted completed series for
  \[
  2\sum_{i<n+c}(2i+1)^{-a}
  \]
  at every natural \(n\), for arbitrary natural exponent \(a\) and shift \(c\). It proves the inverses of odd integers and the arbitrary integer inverse-power expansion, and uses the first \(4(k+1)\) interpolation terms for precision \(k\). The exact evaluation is the theorem named reciprocalSeries_eval.

- [LogKernel.lean](LogKernel.lean) constructs a weighted completed series at level \(q-1\) for every integer \(q\ge2\) and natural centering \(c\). Its exact value at every natural \(n\) is
  \[
  \sum_{i<n+c}\log\!\left(1-\frac{2^q}{2i+1}\right),
  \]
  with each scalar logarithm defined as its verified convergent Taylor sum in the compatible residues. The theorem logSeries_eval proves equality of reductions at every precision. For precision \(k\) the logarithm uses only its first \(k\) terms.

The weighted exponential, product/logarithm identity, changing-kernel comparison, and full all-row valuation are not proved by these modules.

## Replay

From this directory, compile the following files in the displayed order with the command `LEAN_PATH=. lean -j1 -o NAME.olean NAME.lean`:

1. WeightedAveraging
2. UniformSmallRows
3. CompletedAveraging
4. CompletedContraction
5. CompletedContractionLevels
6. WeightedPowerSums
7. ReciprocalSums
8. LogKernel

The theorem axiom reports list only propext, Classical.choice, Quot.sound, or a subset.
