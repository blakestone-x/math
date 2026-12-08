# Wiesner binary Franel exponent-pair law: complete Lean proof

The stock Lean public endpoint is `WiesnerAllRowExponentPair.exponent_pair_order` (also `exponent_pair_exists`). For every (q\ge2) and odd natural (s<r), if (2^e\mid r-s) but (2^{e+1}\nmid r-s), the exact order of `WiesnerSmallRows.franel q r - WiesnerSmallRows.franel q s` is (3q-3+e). The Franel number is the natural sum of the actual recursively constructed Pascal row, not a new series or unconnected power sum. The hypothesis `ExactTwoOrder (r-s) e` is the conventional valuation input, not an unproved functional premise. The exact-modulus theorem is first obtained for (q\ge6) and the independently verified uniform small rows are used for (q=2,3,4,5). All exported endpoint axioms are only `propext`, `Classical.choice`, and `Quot.sound`.

This proves the exponent-pair difference law for the Pascal row indexed by 2^q−1 (length 2^q). It does not claim the corresponding result on non-dyadic row lengths, a historical priority claim, or a Lean proof of the original equality/tie residual (v_2(F_q(2^m+1))=2^q+1) at (m=2^q-3q+2).

## Fresh replay

Use Lean 4.24.0, commit `797c613eb9b6d4ec95db23e3e00af9ac6657f24b`. Save each staged file with the unprefixed name below. Cwd is a directory containing those source files; no Mathlib dependencies.

```sh
export LEAN_PATH=.
for m in \
  UniformSmallRows BinomialBlock WeightedAveraging CompletedAveraging \
  CompletedContraction CompletedContractionLevels WeightedPowerSums \
  ReciprocalSums LogKernel WeightedConvolution WeightedExponential \
  ScalarExponential ScalarBlockPower ScalarBlockIdentity \
  CenteredKernels CompletedRing OddRationalBridge CompletedTrace \
  WeightedPowerDifference WeightedSubstitution NormalizedLKernel \
  OrdinaryKernelEstimate NormalizedGKernel RankOneCalibration \
  CompletedPairPropagation ConditionalFranelOrder TraceBaseMoments \
  ExactTraceBase AllRowExponentPair
do
  lean -j1 -o "$m.olean" "$m.lean" || exit 1
done
```

The first 14 files are the prior dependencies in reviews through 25. The next 10 files are described in the completed kernels and trace replay note. The final five:

- `CompletedPairPropagation.lean` imports RankOneCalibration. It propagates exact vanishing of each alternating trace and each mixed normalized difference from q=4, including the unit median on the line and its reciprocal. The two single-row base predicates are logically explicit at this intermediate stage.
- `ConditionalFranelOrder.lean` imports CompletedPairPropagation. It transfers the alternating moments to the exact canonical midpoint residue of the natural Franel difference for every q≥6.
- `TraceBaseMoments.lean` imports ConditionalFranelOrder. It proves the finite signed moments using stock kernel reduction and proves the universal completed lift via coefficient-residue divisibility and finite-sum interchange. At the needed precision the lift covers all weighted inputs, not only odd test functions. The 16-entry trace is the actual q=4 row, and the finite check contains all low degrees, not just selected ones.
- `ExactTraceBase.lean` imports TraceBaseMoments. It supplies both base predicates, for all odd exponents and all weighted test inputs satisfying the stated assumptions. The existing four-term shifted jet has a rigorously controlled remainder divisible by 8192; its exact linear coefficient is the odd part of the exponent gap. On the linear test the first moment is 256 mod 512 and the three higher moments vanish.
- `AllRowExponentPair.lean` imports ExactTraceBase. It supplies both premises, converts the dyadic residue midpoint to exact order of the natural subtraction, and checks small rows with the actual same Pascal recurrence.

Companion verification `verify_centered_kernels.py` checks 408 exact rational equalities and evaluation congruences. It is not part of the Lean trust chain.

Optional independent check: run `python verify_all_row_exponent_pair.py`. This rechecks 260 exact midpoint residues for row parameters q=2 through 11. It is not needed by the Lean proof.
