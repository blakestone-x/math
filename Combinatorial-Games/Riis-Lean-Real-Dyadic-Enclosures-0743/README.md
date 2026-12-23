# Real dyadic logarithm enclosure and exact integer-lattice bridge

**Actual author Lean 4.19.0 kernel PASS, scope limited to the real enclosure and generic lattice bounds below.** This extends the earlier standalone integer arithmetic packet: the numerical outward-rounded series endpoints are now connected to actual real logarithms. It does not yet establish every normalized CF/direct stage, the practical residual-gap contraction, or the full Riis Question 2 result in Lean. Independent cold source/math/scope audit passed, including the exact source and transcript hashes and the byte-identical numerical dependency. Independent Lean compiler replay and official clean-checkout CI remain outstanding.

## Exact named theorems

- `RiisDyadicSeries.seriesAcc_sound`: generic finite dyadic accumulator encloses the current power and finite real series sum, with ordinary integer floor/ceiling arithmetic.
- `RiisDyadicSeries.negLogInterval_sound`, `atanhInterval_sound`, and `quotient_bounds`: rigorous real enclosure of the logarithmic series including analytic tails and division by a positive interval.
- `RiisDyadicLogBounds.logBeta_bounds` and `logTwo_bounds`: the exact checked 768-bit dyadic endpoints enclose actual `Real.log (16/15)` and `Real.log 2`.
- `RiisDyadicLogBounds.periodInterval_sound`: for every natural zero count `z` and positive natural one count `o`, the precise numerical `periodInterval z o` endpoints enclose the actual normalized logarithm `-log(1-15^z/16^(z+o))/log(16/15)` in real arithmetic.
- `RiisLogLatticeSeparation.circular_lower`, `rounded_inhomogeneous_gap`, `rational_homogeneous_gap`: exact real transfer bounds from integer circular residue distances, outward rounding errors, and rational approximations with coprime denominators. The specific CF/direct stage hypotheses and subsequent actual-word residual implications remain to be formally assembled.

The final whole source compiler output records only `[propext, Classical.choice, Quot.sound]` for these named theorems. No `sorry`, `admit`, `native_decide`, or custom axiom appears in accepted source. The accompanying exact numerical dependency is byte-identical to the earlier verified standalone packet.

## Reproduction

Use official Lean 4.19.0 commit `6caaee842e94`, Mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b` and the included exact manifest. `bash build.sh` in a fresh writable checkout verifies source hashes, retrieves the pinned Mathlib cache, and compiles both exact source modules using ordinary Lean. The local author machine transcript is `riis-dyadic-real-assembly-0734.log`. A fresh clean-checkout official run is not claimed here. The proof imports a limited analytic/logarithmic Mathlib graph and ordinary tactics; no external Matveev library is needed for this enclosure theorem.

[Independent real-theorem scope audit](AUDIT.md).
