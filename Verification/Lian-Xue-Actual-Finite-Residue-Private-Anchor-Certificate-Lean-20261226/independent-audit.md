# Independent exact Lean direct replay and semantic scope: Lian–Xue finite certificate

PASS source [internal source reference omitted] exact 7649B SHA256 c016e95d2cbef6af2e101697ca0cbd74d8b50464d1c5e81e4093a6941a10a60b, independently verified by shell sha256sum on source fed to Lean stdin. Actual Lean 4.30.0-rc1 x86_64-linux commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib Git HEAD a090f46da78e9af11fee348cd7ee47bf8dd219d2; actual dependency package build lib paths via LEAN_PATH. Independent direct elaboration EXIT0. All 11 source #print axioms reports:

- triples_complete: propext, Quot.sound
- residueWitnesses_map: none
- residueWitnesses_degree: none
- all_residues_covered: propext, Quot.sound
- anchorsCheck_pass: none
- anchor_semantics: propext, Quot.sound
- rowChecks_pass: propext, Quot.sound
- row_semantics: propext, Quot.sound
- row_corners_are_anchors: propext, Quot.sound
- witness_rows_exact: none
- witness_simplex_det: none

No sorry/custom axiom; native_decide not used. Exact standalone checker note 853B inspected (same prefix Lean-Check-20261226.lean; import module LianXueCertificate, #check and #print all above). Root fresh object not staged at this independent direct checkpoint; no standalone importer claim yet.

Semantic scope: source finite certificate verifies actual residue map modulo198 weights106,147,169 for each residue <198 with nonnegative degree≤11. Every thirteen (q,k,m2) anchor has degree k≤11, m2>11, m2≤14, integer q coordinate differences in {0,1}, degree(q)−degree(k)≥14−m2. All competitors nonnegative Nat triples with same residue and t≠k have degree≥m2, and equality attained. The global quantifier follows checked complete enumeration of degree≤14 plus trivial >14 branch, so not merely test for finite subset. Every barycentric row has anchored corners, positive coefficients summing denominator, exact coordinates 100*k+1, nonzero affine determinant and residue k=9. Witness rows exact list and determinant198 fully machine-checked. Compare main geometric manuscript exact 9946B SHA6e208334; these are the needed exact finite arithmetic premises. Covering via fractional parts, private limit points, compact minimal subbody, relative interior/full lattice index and higher-dimensional nonaffine lift remain independently audited prose, not Lean claims.
