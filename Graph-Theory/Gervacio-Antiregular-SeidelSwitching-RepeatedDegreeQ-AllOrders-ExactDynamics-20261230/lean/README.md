# Fully verified even-order labelled and isomorphism dynamics in Lean

238 actual declarations in six modules in pinned Lean/Mathlib; root independently replayed six proof modules and six standalone importers, 476 standard-or-fewer axiom reports, no admissions or warnings. Run `build.sh` using its pinned LEAN_DEPS and LEAN_BIN.

**Verified exact scope:** Every even order of the original canonical antiregular graph, actual Seidel switching at the repeated-degree subset. The residual signed walk first has exact all-length preperiod, period and half-period flip. The graph-specific module connects these to exact labelled dynamics. Final modules prove exact graph-isomorphism period (including lower bound against arbitrary graph isomorphisms by degree multisets) and exact preperiod (no early iso repeats). The actual even-order theorem gives least preperiod and least period, up to labels and up to arbitrary isomorphisms. **Odd-order graph dynamics remain audited prose.**

[Full](Full.lean) · [Peak](Peak.lean) · [Graph](Graph.lean) · [Iso](Iso.lean) · [IsoLower](IsoLower.lean) · [IsoPre](IsoPre.lean) · [Root pinned clean verification log](iso-verification.txt).

Standalone importers: [Check](Check.lean), [CheckPeak](CheckPeak.lean), [CheckGraph](CheckGraph.lean), [CheckIso](CheckIso.lean), [CheckIsoLower](CheckIsoLower.lean), [CheckIsoPre](CheckIsoPre.lean).
