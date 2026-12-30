# Quad-torus Legendre rank: rational base and symbolic band identities

This is a Lean verification of the exact 3×4 rational-coordinate base and actual selected rank minor, and symbolic perspective and midpoint determinants, used in the answer to Steinitz–Fontené item 19(1), *Forgotten open questions II* (Hexagon 2612.08091v1, pp. 39–40). It does not formalize the entire all-orders embedded-realization proof.

## Actual rational 3×4 base and rank

The definitions `directionU`, `directionV`, `vertex` reproduce the paper's source-specific three directions and exact four-ring formulas, as functions of a parameter δ over any field. Literal vertices are numbered 4i+j and the face formula has the cyclic order (i,j), (i+1,j), (i+1,j+1), (i,j+1); the homogeneous matrix has last coordinate 1 for all four rows.

* `det3_eq`, `det4_eq` prove the explicit polynomial determinant formulas equal Mathlib determinants.
* `planar_base`: for **all twelve** faces at exact δ=1/10 over ℚ, the homogeneous 4×4 determinant is zero. Uses kernel evaluation `decide +kernel`, not native compilation.
* `cofactor_det`, `det_coordinate_bump`: actual cofactor equals the deleted-row/deleted-column signed minor and is the exact linear coefficient in a single-coordinate perturbation of the corresponding homogeneous row. The latter is a generic arbitrary commutative-ring determinant theorem, not a numeric derivative check.
* `jacEntry` assigns to every actual face and every one of 36 vertex-coordinate columns the cofactor of the correct vertex row (or zero if absent). `selected` is the source's exact list [0,1,2,3,4,5,6,7,12,13,15,18].
* `rationalTable_exact` compares all 144 entries of this literal selected minor to an independently computed rational table. `rationalInverse_exact` proves all 144 entries of the product of the exact table and a rational inverse certificate equal identity. This verification is over ℚ itself, not merely the paper's mod-1009 computation. Both comparisons use kernel `decide +kernel`.
* `baseMinor_det_nonzero` deduces the actual selected rational determinant is nonzero from determinant multiplicativity. `baseRows_independent` proves linear independence over ℚ of the twelve full 36-coordinate cofactor rows by restricting to the selected columns. The source's Jacobian relation to single-coordinate derivatives is supported by the exact perturbation identity above.

This is a direct exact rank certificate for the rational base, not an assertion of embedding at δ=1/10. Small-δ nonzero rational function argument and geometric openness remain prose.

## Symbolic perspective planarity for all admissible parameters

* `perspective_det` and `perspective_det_reverse`: any two points moved along rays through one common center give an exactly coplanar quadrilateral in either cyclic orientation (actual 4×4 homogeneous row determinant).
* `admissible` gives the source-specific nonzero-denominator conditions, and `admissibleAtBase` checks them for all directions at δ=1/10.
* `perspectiveAB`, `perspectiveCB`, `perspectiveAD`, `perspectiveCD` prove the four source coordinate formulas satisfy the exact affine perspective relations about their stated centers, over an arbitrary field of characteristic zero with those explicit denominator conditions. `affineD` verifies the reusable scalar algebra of the D-ring formula, including the new skew line.
* `iOf_idx`, `jOf_idx`, `idx_of`, `homogeneous_faceH` connect cyclic vertex arithmetic to actual ordered homogeneous face matrix. `allParameterFace` and `allParameterPlanarity` prove every face determinant zero for **all** parameters satisfying the denominator predicate, including every wraparound face.

## Band insertion

* `upper_split_det`, `lower_split_det`: actual midpoint row insertion in arbitrary ordered homogeneous four-row data over a field of characteristic zero produces each new determinant exactly one quarter of the old determinant, irrespective of initial coplanarity. No hidden convexity assumption.

The geometric nonoverlap/convexity/distinct-plane argument, Jacobian rank-preserving insertion using normal independence, implicit-function theorem seam restoration, and all-orders inductive embedded-realization theorem remain the audited mathematical prose proof. They are not formally verified by this module.

## Verification

27 actual theorem declarations compile cleanly with pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; all standard axioms or fewer. No `sorry`, `admit`, `native_decide`, or project-specific axiom. Author compiled exact source via stdin. The included independent importer and portable build script perform a separate fresh-module verification.
