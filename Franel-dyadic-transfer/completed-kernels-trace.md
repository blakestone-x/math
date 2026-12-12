# Completed trace bridge and normalized dyadic kernels

This set of Lean modules continues the [exact weighted odd-block product](weighted-odd-block-product.md). It formalizes both the finite transfer over compatible 2-adic residues and the actual normalized \(L\) and \(G\) kernels.

1. CenteredKernels constructs an actual weighted series for the centered odd affine inverse and evaluates the \(D-1\) and \(U-1\) kernels. CompletedRing supplies ring operations on the compatible residues and weighted convolution distributivity.
2. OddRationalBridge identifies the odd-denominator rational expressions, including actual \(D,U\), with their compatible residues. CompletedTrace proves the transferred finite alternating trace for arbitrary completed test functions, the ordinary finite transfer, equality of the ordinary trace with the natural Franel sum, and exact normalization under its displayed pointwise identity.
3. WeightedPowerDifference proves filter bounds for powers separated by a dyadic multiple. WeightedSubstitution proves completed dilation, reflection, and odd projection with the one-level divisibility loss.
4. NormalizedLKernel constructs the normalized \(L\) kernel for \(q\ge4\) as the completed averaging operator plus an odd correction in level \(h+q-4\), and proves the corresponding exponent-difference bound. Its separate finite trace identity holds at \(q\ge2\) when the pointwise normalization hypothesis is supplied.
5. OrdinaryKernelEstimate proves the mixed first-order raw ordinary-kernel expansion. NormalizedGKernel constructs the normalized ordinary \(G\) kernel for all \(q\ge2\), with leading term \(r/(1+2t)\) and odd weighted correction in level \(q-2\). It proves the analogous exponent-difference decomposition and the normalized identity for the finite Franel sum.

These are the actual completed kernels, not just finite row checks. RankOneCalibration proves the exact line fixed point and the odd center slope of the reciprocal test series, with an odd remainder one level higher. The all-row valuation proof still requires the functional induction and its arbitrary-series base case. An independent Python diagnostic checks 408 exact evaluation-level identities and divisibility cases.

## Replay

Following the [odd-block product replay](weighted-odd-block-product.md), compile in order with stock Lean 4.24.0 and `LEAN_PATH=.`:

1. CenteredKernels
2. CompletedRing
3. OddRationalBridge
4. CompletedTrace
5. WeightedPowerDifference
6. WeightedSubstitution
7. NormalizedLKernel
8. OrdinaryKernelEstimate
9. NormalizedGKernel
10. RankOneCalibration

The optional exact diagnostic is `python3 -B verify_centered_kernels.py`.

Each printed theorem uses only standard Lean axioms.