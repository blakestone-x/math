# Actual regular-polygon reflection comparison certificates in Lean

Source: Horváth–Lángi, On the volume of the convex hull of two convex bodies, arXiv:1302.6164v3 §4 Problem1 p9 and Theorem5(2) pp6–7. The frozen all-three-clauses companion derives exact ratios for odd regular polygons and even centrally symmetric regular polygons, using section geometry, unit chord determinants, and support functions. This independent Lean module formalizes the actual trigonometric and determinant core, not the full convex geometry or vertex truncation argument. The source-specific propositions retain their genuine quantities; the definitions of ratios are explicit analytic expressions from the manuscript, not general convex hull area functions. Their geometric identification and the parent translative competitor comparison remain in prose.

* `unit_chord_determinant` proves the exact signed chord determinant for unit circle points at t and t+h is sin h. `polygon_chord_sum` proves the actual finite sum over j consecutive chords equals j sin h (all natural j and real h).
* `odd_point_gap_formula` gives the exact difference between the source's odd regular point reflection and translation expressions: (2 sin(h/2)−e(1−cos h))/(m cos h), h=π/m. `odd_point_strict` proves this is positive for every real m≥3 and e=±1, stronger than the needed odd integer parameter restrictions on these analytic expressions.
* `nonagon_point_strict` proves the actual m9 point-reflection expression exceeds 7/3, the regular hexagon competitor value. The exact algebraic reduction to 1−6x+11x³>0 with x=sin(π/18) and rational bound x≤7/40 is checked. No assumption of this polynomial inequality.
* `pentagon_ear_exact` proves 2+4(1−cos(2π/5))/5=3−1/√5 and `pentagon_ear_exceeds_printed` proves strict excess over the exact Theorem5(2) printed value 2+4sin(π/5)/5, using real trigonometry. This verifies the arithmetic inconsistency between the regular-pentagon ear computation and displayed value; it does not establish a corrected minimum across all pentagons.
* `half_offset_support_max` proves the actual support product cos d cos(q−d)≤cos²(q/2) for every real d,q, with equality at d=q/2 by `half_offset_support_attained`.
* `sin_cubic_lower`, `cos_quartic_upper`, `sin_quintic_upper` are derived by derivative monotonicity, starting from Mathlib's quadratic cosine lower bound, globally for nonnegative arguments. `full_support_lower` and `half_support_upper` give the exact source coefficients 1/6 and 25/56. `line_support_strict` establishes normalized strict comparison for all real m≥12. The two normalization identities and `actual_line_ratio_comparison` give the raw source line-reflection expressions
  1+8 cos²(π/(2(m−2)))/((m−2) sin(2π/(m−2))) < 1+8/(m sin(2π/m))
  for every real m≥12, hence in particular the required integer family m divisible by4. It does not assert the geometric formulas for the wrong parity; these expressions are identified geometrically only for the indicated families in the manuscript.

## Clean reproduction

Place three files as RegularReflection.lean, Check.lean, build.sh. Set LEAN_BIN to Lean 4.30.0-rc1 compiler commit 714601baf118066cbf3f282361339c6d06665b2a, REFLECTION_DEPS to package directory containing exact Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and eight pinned supporting packages with compiled libraries. Run bash build.sh. It checks all pins, creates fresh temporary object directory, independently compiles the source and imports the separate object from Check. Author EXIT0, 20 distinct theorems/40 reports, all report only propext, Classical.choice, Quot.sound. No warnings/errors/admissions/custom axioms/native-decide. This is a pinned author-local verification, not a public CI claim. Independent director replay of exact proof source and standalone importer in a fresh directory passed 20+20 standard-only axiom reports; no warnings or errors.

Exact SHA256:
* RegularReflection.lean, 13797 bytes: ae06ee2e0dd42a7001fc3d39205a88605d1fb5b606fa5d4786dffc74e761dab4
* Check.lean, 2002 bytes: 821a260e44c4645c396f39ee5cbf2cc0eed956a395a390fccc1124fe78a71f9b
* build.sh, 1646 bytes: 60fe7017f616a482583565dd953e3dcf84229875a94035e60dc9ebd892aec383
* Combined author log: 3869a5d9d39442aded874327194d3d9bc98c4e592920e3da75a8e8eb0654c418

Independent director logs SHA256: proof fa9b147d4824765ebc1ef0207dcf6e8eee0f4afd8c567b55a2db1b69af672e98; importer 8ff413c01a42442fa9fdb8f330d5c1f165537acf1d22509ab43e5308d18450ec.
