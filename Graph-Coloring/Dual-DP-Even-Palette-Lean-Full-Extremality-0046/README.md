# Machine-checked full even-palette dual-DP extremality (Mudrock–Sharbel Question 4)

**Full extremality is now formalized in Lean 4**, not merely the analytic proof's core. The theorem `DualDP.even_palette_extremal` compares the actual finite proper-coloring count of an arbitrary concrete full matching cover against the concrete opposite-label (all-negative) cover of the same complete graph and even palette. It proves the universal upper bound and explicit attainment, hence resolves the maximum-equality question in this model. Full covers are represented by distinct vertex and palette labels and bijective palette matchings (finite palette permutations extend by identity outside the palette). The separately expressed Stirling-number closed formula, extremal-cover rigidity and odd-palette results are not claimed formally verified here.

The standalone source subsumes prior core formalizations and is verified with the pinned official Lean 4.19.0 toolchain; only Std is imported. No placeholders or user-supplied axioms. Both an independent auditor and a second independent compile checked the exact source. The final theorem uses only the standard axioms propext, Classical.choice and Quot.sound.

Build: `lean DualDP-EvenPalette-Full-Extremality-Formal-0046.lean`. The corresponding human-readable [complete all-even theorem](../Dual-DP-Complete-All-Even-Palettes-0025/README.md) gives the proof and formula; external peer review and historical priority review remain outstanding.

- [Lean source](DualDP-EvenPalette-Full-Extremality-Formal-0046.lean)
- [Pinned toolchain](lean-toolchain)
- [Independent compiler output and axiom report](lean-verification.txt)
- [Independent formal-scope audit](dual-dp-even-palette-full-extremality-formal-independent-replay-0046.md)

**Subsequent verified advance:** [the concrete palette-local bridge and closed Stirling-number expression are now also machine checked](../Dual-DP-Even-Palette-Lean-Closed-Formula-0054/README.md). This older source remains the prior standalone extremality proof.
