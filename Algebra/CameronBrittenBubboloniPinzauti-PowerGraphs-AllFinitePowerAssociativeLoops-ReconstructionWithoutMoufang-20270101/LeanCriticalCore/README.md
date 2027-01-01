# Lean: H92 exact critical-class incidence and orientation machinery

This package formalizes the unique-universal-vertex proof in the Cameron–Britten–Bubboloni–Pinzauti finite cyclic power systems manuscript, Sections 4–5. It works with an actual finite vertex type and finite cyclic subsets C_x. The structure `CyclicIncidence` lists the exact incidence arithmetic used: common identity and self membership, local membership iff inclusion, divisor-order realization, uniqueness at each divisor inside a cyclic subset, and Euler-totient generator counts. These are the elementary finite cyclic group consequences in the manuscript; no cross-subobject multiplication is assumed. Derivation from arbitrary power-associative loop multiplication is prose, not part of these modules.

- `middle_comparable_primepowers` proves the core incomparable-divisor argument.
- `compound_shape`, `compound_signature` prove the consecutive prime-power levels of a compound class, exact cardinality p^b−p^(a−1), and its double neighborhood equal to the largest cyclic subset of order p^b.
- `plain_signature_critical` proves the arithmetic ambiguity for plain classes occurs only with s=0 and exact double-neighborhood D∪{e}.
- `twinclass_monotone` proves class-size monotonicity for comparable distinct classes, with equality only for plain classes of odd and doubled order.
- `critical_plain_iff_neighbor`, `graph_compound_iff` prove the corrected graph-only critical-class recognition rule.
- `orientation_unequal_sizes`, `singleton_generator_iff_involution`, `orientation_equal_sizes` prove generator-class edge orientation using unequal sizes or the involution test for equal sizes greater than one.

The complete arbitrary-loop reconstruction isomorphism, arbitrary graph splitting procedure, multiple-universal-vertex tree reconstruction, and computational complexity are not claimed as formally verified here. The finite incidence structure and all critical recognition/orientation theorems are literal.

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Supply `MATHLIB_ROOT` and `LEAN_BIN`; run `bash build.sh` for seven-module fresh compilation and 77 matching fresh import reports.

Immutable parent: https://github.com/blakestone-x/math/tree/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Algebra/CameronBrittenBubboloniPinzauti-PowerGraphs-AllFinitePowerAssociativeLoops-ReconstructionWithoutMoufang-20270101
