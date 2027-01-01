# Lean: literal Chan–Pak sharp insertion fiber and boundary inverse

Source: [Chan–Pak/Ghodsi parent paper](https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Combinatorics/ChanPakGhodsi-RelativeLinearExtensionRatios-SharpGapAndCorrectedUniformSizeTheorem-20270101/paper.md); immutable Git blob `a46a280a104b60e934fd243e55a2ba6ccbba12e9`, SHA256 `9ad0d981d6dfe7abe35d8343807bb6d704927ecc0274c533c4d50f8a729b632a`.

## Scope

This is an actual finite extension-count formalization, including the core stochastic fiber mechanism in Theorem 1 and the complete counting and order-preservation content of Lemma 3. The result applies to each fiber with fixed internal orders of backbone and incomparable letters. The reduction from an arbitrary normalized cross-relation matrix to its exact lower and upper cap vectors is proved. This package does not separately formalize the full arbitrary-poset partition into all choices of internal orders, the complete equality classifications, or the continued-fraction analytic inputs/size theorem.

### Boundary inversion

`ChanPakInsertion.boundary_count` proves the exact finite equation e(S)=e(R)+e(R−z) for the literal old rank relation and the new marked order. Ground sets are Option α and Option (Option α), all extension counts are genuine subtypes of bijections to Fin n satisfying every strict comparison. The new element is above an ordinal lower block D and below its complement, incomparable to the old marker. The proof uses the actual insertion/deletion equivalence and an exact one-or-two admissible gap calculation. `boundary_poset_trans`, `boundary_poset_irrefl`, and `boundary_width` verify the order construction and the width ≤ max(old width,2) bound. Dividing the integer equality gives 1+1/ρ; no assumption of minimal old marker.

### Sharp stochastic fiber theorem

`ChanPakShuffle.fiber_stochastic_tail` proves the exact binomial stochastic tail inequality by cross multiplication on the actual finite set of order-preserving bijections for the fixed-order fiber.

```lean
theorem fiber_stochastic_tail {M k:ℕ} (hM:0<M) (s:Fin (M+1)) (ell right:Fin k→Fin (M+1))
    (hs:∀i,ell i≤s ∧ s≤right i) (j:ℕ) (hj:j≤k):
    ((M+k-j).choose (k-j):ℚ)*(Fintype.card (Orders (fiberRel ell right) (M+k)):ℚ) ≤
      ((M+k).choose k:ℚ)*∑q:Orders (fiberRel ell right) (M+k),if j≤J s ell right q then (1:ℚ) else 0
```

`ChanPakShuffle.fiber_insertion_bounds` proves the exact lower and upper ratio bounds n/(n−k) and 1+k in integer cross-multiplied form for these fibers (M>0; M=0 is the trivial sole-central-gap case in prose).
`fiberEquiv`, `gapsSymEquiv`, `fiberCompositionEquiv` are genuine bijections. The two chains' positions are explicit functions of ordered gaps, and the inverse is obtained by counting backbone predecessors. The exact number J central letters satisfies `J_actual_gap_count`: adding the marked element has precisely 1+J valid insertion positions. The actual constraints become downward-closed off-center prefix and suffix caps. Growth is an exact weighted bijection on multisets, establishing uniform Pólya marginals and antitone acceptance probabilities; the covariance proof yields the stochastic tails and strict off-center mean when a layer is actually forbidden. Symmetry gives the exact baseline mean, and removing central repetitions gives its binomial tail count. `actual_fiber_equiv` returns the literal normalized cross-relation fiber to the cap model; this is not a mere numeric recurrence.

## Replay

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Supply pinned built Mathlib and Lean paths via MATHLIB_ROOT and LEAN_BIN, then run bash build.sh. 88 source reports and 88 fresh-import reports must match exactly, standard axioms only. No generated oleans are included.
