# Actual Lean verification: Cox–Duffy oriented chromatic gadget and open-interval root

Exact source `/agent_notes/Cox-Duffy-Two-Parameter-Oriented-Coloring-Count-Sixteen-Vertex-Root-Lean419-20261225.lean` 21077 bytes SHA256 ceade0b59bb2c054c22265f2467d60e0bcb864de1c33134006f900d5acf4f3d3.
Mathematical manuscript /agent_notes/Cox-Duffy-Oriented-Chromatic-Polynomial-Complex-and-Real-Root-Density-Full-Section3-Resolution-Review-20261225.tex.

## Full checked scope
- Actual finite vertex type with four named vertices plus Fin m U and Fin n W; actual inductively defined six arc classes, exact two-condition oriented coloring definition. `valid_iff` proves precisely the independent palette constraints, both directions, all 36 pairs of arc classes including every pair of attached arcs. `coloringEquiv` gives an actual bijection between valid k-colorings and explicit nested finite palettes, with inverse checked. `actual_coloring_count` proves exactly k(k−1)(k−2)[(k−2)^(m+n)+(k−3)(k−1)^m(k−3)^n] for all natural m,n,k (natural subtraction, even small k). `gadgetPolynomial`, `gadget_eval`, `value_matches` show the real polynomial identity on every k≥4.
- `universal_source_count` proves general exact source-addition formula on any finite directed relation and color count k+1, via genuine bijection: new color chosen, old colors relabeled through palette omitting it, and no reverse restrictions. `four_source_count`, `sixteen_vertices`, `rank_four` use actual four nested source additions to the 12-vertex m=8,n=0 family, establish exactly sixteen vertices, strictly increasing rank on arcs (hence acyclic), exact counting formula. `sixteen_actual_polynomial_root` verifies the actual real polynomial agrees with every color count k+4 for k≥4, and has a real root strictly in (1,11/10) and below 32/27. Exact rational sign comparisons for (x+1)^8−(x+2)x^8 at 39/10 and 4, genuine continuity/IVT, and root shift are all checked. Thus the first named Cox–Duffy open-interval question is fully formally resolved by the explicit finite graph witness.
- Complex algebraic pieces: `opposite_log_moduli_left/right` prove precisely opposite signs of real logarithms of the two quotient norms on the two open half planes for every nonreal z, including denominators; `derivative_nonzero` proves expression (6) nonzero for all real t and nonreal z via imaginary and real parts. No holomorphic branch existence, derivative linkage, complex Rouché/rounding convergence, tree decompositions, or full actual real-root density is formalized here. Do not claim whole complex/real density theorem formal. The manuscript's analytic density arguments remain independently mathematical only.
- The polynomial equals actual counts on infinitely many integer colors, so the real polynomial is the oriented chromatic polynomial by uniqueness; the generic uniqueness lemma is not separately formalized. The concrete root claim is an actual graph and actual polynomial counting statement rather than a free polynomial hypothesis. No priority or peer review claim.

## Reproduce
Official Lean4.19.0 release commit 6caaee842e94, pinned Mathlib git c44e0c8ee63ca166450922a373c7409c5d26b00b. Actual local OLEAN build and independent re-import exit0, 12 #check 7 #print axioms each standard only [propext, Classical.choice, Quot.sound], no placeholders or new axioms. The 36 finite reversal cases use Lean Grind tactic with its experimental warning explicitly turned off locally; all tactic output is kernel checked. No errors/warnings in final build. This is local pinned replay, not public CI.
Use lean-toolchain leanprover/lean4:v4.19.0, lakefile:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.Analysis.MeanInequalities Mathlib.Analysis.Calculus.MeanValue Mathlib.Analysis.SpecialFunctions.Log.Deriv`. Save source as CoxDuffyOrientedColoring.lean; run `lake env lean -o CoxDuffyOrientedColoring.olean CoxDuffyOrientedColoring.lean`. Import separately with project directory in LEAN_PATH:
```lean
import CoxDuffyOrientedColoring
#check CoxDuffy.actual_coloring_count
#check CoxDuffy.universal_source_count
#check CoxDuffy.sixteen_actual_polynomial_root
#check CoxDuffy.sixteen_vertices
#check CoxDuffy.rank_four
#print axioms CoxDuffy.actual_coloring_count
#print axioms CoxDuffy.universal_source_count
#print axioms CoxDuffy.sixteen_actual_polynomial_root
#print axioms CoxDuffy.rank_four
#print axioms CoxDuffy.opposite_log_moduli_left
#print axioms CoxDuffy.opposite_log_moduli_right
#print axioms CoxDuffy.derivative_nonzero
```


Independent root fresh object compile and isolated import official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0. Root checked actual graph count and polynomial root statements:

```
'CoxDuffy.sixteen_actual_polynomial_root' depends on axioms: [propext, Classical.choice, Quot.sound]
'CoxDuffy.four_source_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'CoxDuffy.rank_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'CoxDuffy.derivative_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]

```
