# Full unconditional orthoscheme Dehn-invariant classification

This is the final end-to-end assembly of the [Liu–Hui orthoscheme manuscript](https://github.com/blakestone-x/math/blob/ce64aa2eaa84e385bd34f45185ff89cb86ac28d4/Geometry/LiuHui-OrthoschemeScissorsCongruence-FullRealClassification-RankTwoAnalyticCriticalRootObstruction-20270101/paper.md). The literal theorem has only the three positive-real-length premises:

```lean
theorem full_orthoscheme_classification
    {a b c:ℝ} (ha:0<a) (hb:0<b) (hc:0<c) :
    dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0 ↔ a=b ∧ b=c
```

Here `dehnTensor` is the actual tensor in ℝ tensor-product over ℚ with ℝ/(πℚ), defined in LeanDehnTensorAndIntegerReduction/Tensor.lean. There is no rational-angle theorem assumption, normalized-place assumption, KKPR interface or import, or additional theorem-by-assumption.

The final files integrate all proof mechanisms: rank-two Laurent/critical obstruction and Kronecker; literal tensor and rational scaling reduction; the full primitive integer rank-one arithmetic at odd and binary places; unconditional existence of normalized complex valuations by a cardinal-isomorphism argument; diagonal-angle rationality by an integral Laurent phase; edge-angle rationality including actual geometry, conjugate embeddings and numberfield integrality; and equal-step zero-Dehn converse.

**New shorter rational-angle argument.** The previous manuscript used the published KKPR classification for the rational-angle case. Here it is unnecessary. If the doubled acute phases x,y,z are roots of unity, a normalized 2-adic place gives
`2+csum z=(2-csum x)(2-csum y)/4`.
The nonzero left side has nonnegative valuation; each factor on the right has valuation exactly twice that of 1 minus its phase. The primitive cyclotomic valuation formula bounds each such valuation by 1/2, because the phase has order greater than two. Thus both bounds are attained. The two edge phases have order four and their angles are exactly π/4. This independently proves equality of the lengths without needing the prior classification theorem.

The eight new source modules comprise 23 declaration reports. Nine exact previous source packages contribute 251 reports, for 274 in the unconditional dependency chain. The previously published KKPR table/interface companion (26 reports) remains independent historical evidence, not a dependency. The full build uses Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, checks the exact source manifests, rebuilds the nine dependency packages and compares all 23 new source reports to independent fresh-import reports.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the nine source packages in adjacent directories.

**Scope:** unconditional classification of the literal Dehn invariant. The separately cited classical Sydler scissors-congruence theorem is not itself formalized, and there is no asserted new formal model of geometric dissections.
