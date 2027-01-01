# Lean: exact Soukup–Bergamo sign-imbalance identity

This package formalizes the complete mathematical construction and signed finite sum in Theorem 1 of the immutable [parent paper](https://github.com/blakestone-x/math/blob/6e9c268e1840e18693b8fdfcb13ca6e660c2e266/Theoretical-Computer-Science/Soukup-Bergamo-SignImbalance-Conjecture52-HeightThreeExactZeroComplexity-20270101/paper.md), Git blob `a4bf1c0c831f45ee2c6264da6b815bb54483739e`, SHA256 `67b3874ff6678461dad2ff386f327b75471c2aa58d24eab47aebffa03a61dd1e`.

## Main theorem and scope

`SoukupDiamond.full_signed_identity` proves the literal finite permutation sum, for every finite poset Q and maximal p₀,p₁, with a natural labelling of the exact doubled core plus diamond. The locally finite order instance is conventional for finite orders. Distinctness of p₀,p₁ is not required for the identity. The two counts are genuine cardinalities of subtypes of bijections Fin → Option Q respecting the exact leaf-attached strict order, not recurrence proxies.

```lean
theorem full_signed_identity (p₀ p₁:Q) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    ∃σ₀:Fin ((Fintype.card Q+1)+1)≃Block Q,
      orderValid p₀ p₁ (assemble false σ₀) ∧
      (∑π∈validSet (labelRel p₀ p₁ σ₀),signInt π)=
       (Fintype.card (LeafOrders p₁ (Fintype.card Q+1)):ℤ)-
       (Fintype.card (LeafOrders p₀ (Fintype.card Q+1)):ℤ)
```

- Matching and Quotient: literal relation (3)–(5), transitive and irreflexive, exact height three and the two matching functions, inherited contracted strict orders.
- Cancel: actual finite permutation sign-reversing involution on first incomparable adjacent domino.
- Blocks, Assemble, Recover, Sign and Bijection: actual survivor bijection to two families of quotient linear extensions; fixed block parity and opposite signs, including recovery of the quotient ordering from the original extension.
- Sum and Leaf: signed sum over all labelled linear extensions, removal of the global bottom by a genuine cardinality-preserving equivalence, and exact e(Q₁)−e(Q₀).
- Natural: natural reference from order extension, comparability graph connectedness, actual realizability of exactly the two domino matchings, equality and strict positivity transfer. `tableau_exact` gives an iff for actual adjacent-pair presentations. `sign_balance_iff` gives zero and positive signed imbalance equivalences.

The absolute imbalance formula follows immediately by absolute value of the signed identity. The classical graph connectedness equivalence with cover-graph connectedness and polynomial-time topological sorting are not separately formalized. Counting-complexity classes, Bergamo's leaf-coincidence theorem and complexity separation are not Lean claims.

## Replay

Lean 4.30.0-rc1, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. With the pinned built Mathlib checkout and Lean binary, set MATHLIB_ROOT and LEAN_BIN and run `bash build.sh`. All 80 theorem reports are checked both during actual module compilation and after importing the freshly built modules. The report comparison rejects warnings, errors, nonstandard axioms, and any mismatch. This package contains source, not generated oleans.
