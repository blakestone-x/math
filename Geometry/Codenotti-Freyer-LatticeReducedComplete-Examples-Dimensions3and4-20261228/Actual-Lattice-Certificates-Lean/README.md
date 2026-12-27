# Codenotti–Freyer Question 5.3: actual octahedron and D4 lattice certificates

Source J. London Math. Soc. 110 (2024), e12982, DOI 10.1112/jlms.12982, §5.3 Question 5.3. This is the exact arithmetic and real-geometric certificate kernel of the independently audited octahedron and 24-cell examples. The classical lattices and the source criteria for reduced and complete lattice bodies are prior and remain prose; the Lean package does not claim a standalone formalization of those general geometric equivalences or their final polarity transfer.

## Exact files

| File | Bytes | SHA-256 |
|---|---:|---|
| LatticeReducedComplete.lean | 31639 | 47324c3b6d4154f57d6a9bd24dca3905708fafc2d4f2176c5563f80854bf668e |
| Check.lean | 5510 | 90b535b945724ebf917eb1079a178b2209516d74c12ecdcc812ee1516fa1147e |
| build.sh | 1645 | 26b84518e0cf692adca02854d352b746b70478662141c00de49d80e506ceb562 |

Fresh author separate-object and standalone-importer run EXIT0, 98 reports, 49 distinct declarations: 44 standard propext/Classical.choice/Quot.sound; 3 propext/Quot.sound; 2 propext alone. No warnings, errors, admissions, or custom axioms. Author log SHA-256 7cfd994a68629411d2a432e3e1b2ba68bac1390c3fe99c955a775f2704e0b03b. Local pinned-dependency replay, not CI.

## Checked mathematics

### 3D octahedron

Actual maps `Bx,By,Bz` and `Dx,Dy,Dz` are the matrix and cofactor matrix from the manuscript. Their exact inverse identities are checked by ring arithmetic. `B_small_coeff` and `D_small_coeff` prove every candidate lattice coefficient attaining norm at most six or ten respectively belongs to the integer cube [-1,1]^3. The exhaustive 27 cases are then checked by the kernel using interval case analysis and norm_num, no external solver or oracle. `primal_minimum` and `dual_minimum` prove the exact all-integer minima (6 and 10) with attaining nonzero vectors. `all_orthants` constructs a shortest actual primal vector in every signed orthant; `dual_x_witness`, `dual_y_witness`, `dual_z_witness` prove the shortest numerator vectors have a strictly dominant specified signed coordinate. `dual_dot` proves B^T D=−38 I via actual coefficient scalar products. `Dual3` is literal real duality (every actual primal integer-coefficient lattice vector pairs to an integer); `dual3_iff` proves its exact representation by −D/38 integer coefficients, and `dual3_real_lower` proves the dual infinity-norm lower bound 10/38 globally. `crosspolytope_support_unique` checks real unique exposure by strictly dominant positive first coordinate; the symmetric permutations/sign changes of the remaining directions and the general source facet/vertex criteria remain prose. This is not just a bounded lattice search.

### 4D 24-cell

`DFour.D4` is exactly the even coordinate-sum integer lattice on Fin 4, `gaugeLE` the six absolute pair-sum gauge inequalities. `primal_lower` proves that every nonzero lattice member has some pair absolute sum≥2, using the one-nonzero-coordinate parity case. `signedPair_d4` and `signedPair_gauge` prove all ±e_i±e_j attain gauge two. `Dual` is literal real duality against every even-sum integer vector. `dual_iff_doubled_parity` proves iff the doubled vector has integer entries of common parity, equivalent to the union of integer and all-half-integer cosets. The necessity comes from testing 2e_i and e_i−e_j; sufficiency is exact division-with-remainder and parity of the primal coordinate sum.

`Cell` is the real absolute pair-sum polytope. The actual coordinate and half-sign vectors belong to the cell and to the dual lattice. `dual_support_lower` proves every nonzero real dual has some point in the actual cell where its linear functional is at least one (globally, both integer and half-integer cases). `coord_support_unique` and `half_support_unique` prove the exact upper bound one and the unique maximizer for all signed coordinate and half-sign dual directions. `Extreme` is defined by the actual real nontrivial-convex-combination property. `extreme_halfbox` proves any extreme in the half-cube must have all coordinates of absolute value 1/2, by explicit two-sided perturbation. `extreme_outside_halfbox` proves any extreme with a coordinate of absolute value >1/2 must be a signed coordinate vertex, by the explicit convex combination from the manuscript and the case of absolute value exactly one. `exposed_extreme` proves unique linear exposure implies the actual extreme property. `extreme_classification` proves iff the point is one of the eight signed coordinate or sixteen half-sign vectors. `every_extreme_shortest_exposed` proves every extreme has a shortest dual exposure witness of support value exactly one.

`facet_point_certificate` proves for every signed pair i≠j and ±1 signs the corresponding actual integer lattice vector has gauge≤2, its half is in the actual cell, the corresponding signed pair constraint attains equality, and all different unordered pair inequalities have strict slack. The signs of the same pair and the interpretation as all actual geometric facets, and the general source completeness criterion, remain in the prose proof.

These checked statements are the exact global lattice minima, dual lattices, signed witnesses, full real 24-cell extreme-point classification, and exposure mathematics. No claim of a new lattice packing, of examples d≥5, or of formalized general lattice reducedness/completeness criteria.

## Reproduce

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Wrapper verifies every transitive package pin. Use matching prebuilt dependency olean cache, mathlib itself as a child of the Lake packages directory. With the three source files together, run `LEAN_BIN=/path/to/lean LATTICE_DEPS=/path/to/pinned/.lake/packages bash build.sh`. A new object directory and separately checked importer are created. No native_decide, sorry, admit, or custom axioms.

Independent root fresh replay EXIT0: 98 reports, 49 distinct, 44 standard full, 3 propext/Quot.sound, 2 propext only; no warnings or admissions. Root log SHA-256 bd38cadd793141422566cf5936dcfcde5eed57935d4d847de59e12c2a30ca7e4. This is independent local verification, not public CI.

Independent fresh replay also exited 0, all exact frozen source hashes and pinned prebuilt dependencies verified. 98 reports for 49 distinct declarations: 44 standard propext/Classical.choice/Quot.sound, 3 propext/Quot.sound, 2 propext only. No warnings, errors, admissions or nonstandard axioms. Independent log SHA-256 bd38cadd793141422566cf5936dcfcde5eed57935d4d847de59e12c2a30ca7e4.
