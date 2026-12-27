# Lean verification of cylinder ETD and total-domatic finite components

This package uses Lean 4.30.0-rc1 and Mathlib at commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. The pinned compiler commit is 714601baf118066cbf3f282361339c6d06665b2a. The build script additionally checks all eight transitive package revisions. It requires the matching prebuilt Mathlib dependency environment; this is a reproducible local build script, not a claim of CI on every platform.

Run:

```sh
LEAN_BIN=/path/to/lean CYLINDER_ETD_DEPS=/path/to/.lake/packages bash build.sh
```

The dependencies directory must contain the pinned mathlib checkout and all named dependency repositories, each with its cached Lean library. The wrapper compiles the three modules in a fresh temporary object directory, then independently imports the final module and checks every reported theorem signature and axioms. It fails immediately on any nonzero command exit.

## Exact checked scope

- **CylinderETD.lean (46 reports):** unconditional all-size all-positive-multiplicity binary-pattern classification. Exact row-sum recurrence and divisibility obstructions; odd periodic constructions; even-size modular sawtooth binary proof and translated disjoint k=2 construction.
- **CylinderETDGraph.lean (18 reports):** actual finite graph correspondence. The graph is Mathlib's path graph Cartesian (box) product with cycle graph transported along the canonical Fin/ZMod equivalence. The theorem `CylinderETD.actualCylinder_ETD_classification` gives the exact complete graph subset-neighborhood cardinality iff for every m≥2,n≥3,k≥1. This is the full first cylinder question, not merely a scalar or numerical check.
- **CylinderDomatic.lean (57 reports):** actual finite coupon-coloring exclusions for the whole height-four width-four and width-eight graphs, via the pure structural missing-color/parity-sector argument (no large transfer graph negative certificate). Actual Mathlib graph three-color coupon assertions for all 16 positive templates, a total of 524 vertices. Ordered shared-first-two-column seam equalities for all compatible families are also checked. Theorems `CylinderDomatic.actual_height4_width4_no_coupon`, `CylinderDomatic.actual_height4_width8_no_coupon` are unconditional. The sixteen template theorems use ordinary kernel decide only, not native_decide. The general all-size total-domatic classification relies additionally on the manuscript's height-two/three structural arguments, gluing lemmas and semigroup coverage; those are not all checked in this exact frozen module.

Total: 121 distinct theorem reports across three modules, with only standard Lean axioms (or subsets). No placeholder proof or custom axiom. The author exact base source compiled with46 reports, graph bridge exact module independently imported root-built base with18, and final domatic exact module imported root-built integrated ETD objects with57. Independent combined three-module replay passed: 242 axiom reports (121 distinct) across fresh modules and importer, zero warnings/errors. [Independent replay receipt](Root-Replay.md).

## Source and provenance

Wehrmann–Koster, *Efficient total domination and related invariants in torus graphs*, Discrete Applied Mathematics 389 (2026), 106–118, DOI 10.1016/j.dam.2026.03.047, Section 6 identifies three cylinder problems. The mathematical manuscripts credit prior odd-height efficient-open-domination constructions and standard coupon-coloring equivalence, among others. This package verifies the stated mathematical scope; it does not certify external novelty or acceptance, solve separate torus problems, or claim the injective-chromatic theorem is in these files.
