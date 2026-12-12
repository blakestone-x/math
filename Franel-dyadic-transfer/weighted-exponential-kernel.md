# Weighted convolution and exponential of the dyadic logarithm

These Lean modules build on the [weighted log kernel](weighted-log-kernel.md). They use compatible residues, not a field of fractions.

1. [WeightedConvolution.lean](WeightedConvolution.lean) defines multiplication of weighted series by finite convolution of coefficients. The product of a level \(h\) series and a level \(k\) series belongs to level \(h+k\). Evaluation at each integer respects multiplication, and the weighted natural powers evaluate to the corresponding scalar powers.
2. [WeightedExponential.lean](WeightedExponential.lean) constructs the exponential of the actual completed logarithm. For \(n>0\) it factors \(n!=2^e o\), with \(e<n\) and \(o\) odd. The logarithm at parameter \(q\ge2\) has weighted level \(q-1\) and in addition every coefficient is divisible by \(2^q\); the constant term uses the exact logarithm evaluation at zero. Division by the factorial thus preserves level \(q-1\) in the nonconstant exponential tail, and the uniform valuations tend to infinity even at \(q=2\). Each completed term has the exact normalized evaluation after multiplying by its factorial. The completed exponential is the constant 1 plus the convergent tail, and precision \(k\) uses only its first \(k\) nonconstant terms.

3. [ScalarExponential.lean](ScalarExponential.lean) identifies completed weighted evaluation with the scalar Taylor series, proves the exact coefficient Cauchy product, and proves exp(x+y) = exp(x) exp(y) on completed inputs divisible by 2^q, q ≥ 2, using a triangular precision cutoff.

The identification of this exponential with the finite odd block product is not established by these modules. The mixed dyadic kernel estimate and the final all-row arithmetic theorem remain unformalized here.

## Replay

Compile the files from the [log kernel replay](weighted-log-kernel.md) first, then WeightedConvolution.lean, WeightedExponential.lean, and ScalarExponential.lean in that order, using stock Lean 4.24.0 and the same LEAN_PATH setting. The printed theorem dependencies are only the standard Lean axioms propext, Classical.choice and Quot.sound, or a subset.
