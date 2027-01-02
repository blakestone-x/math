# Connected triple reconstruction: actual component and overlap structure

Source: https://github.com/blakestone-x/math/blob/579dadefb2fe14d86a86cba40f480255eb029313/Graph-Theory/BastideCookEricksonGroenland-Qi-ConnectedTripleReconstruction-CompleteIndependentModuleFactorization-ExactCounting-20270102/proof.md

Literal Mathlib simple graph model, with distinct-vertex connected triples defined by the majority of the three adjacency bits. The 49 declarations prove alternating incident changes, degree at most two, no triangle in the symmetric difference, every difference component is a module, and every nontrivial difference component is admissible (matching, complement of matching, or four-vertex path). The direct wedge proof avoids a separate finite graph path/cycle structure theorem. The package proves the union of overlapping noncontained admissible modules is admissible, including the obstruction to overlapping P4 modules.

Theorem names: component_module, component_classification, changed_in_admissible, overlapping_admissible_union. Maximal-block gluing and exact counting are separate companion work. This is not a complexity-class formalization.

Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh. Clean separate-module compilation and fresh-import axiom reports must match; no placeholders or nonstandard axioms accepted.
