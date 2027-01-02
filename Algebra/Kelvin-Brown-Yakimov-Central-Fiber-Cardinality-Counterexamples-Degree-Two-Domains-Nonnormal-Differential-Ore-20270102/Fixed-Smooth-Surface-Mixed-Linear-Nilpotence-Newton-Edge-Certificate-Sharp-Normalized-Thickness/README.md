# Linear nilpotence bounds for mixed surface fiber cones

This standalone companion strengthens the arbitrary-primary-ideal normalization bound on a fixed smooth local surface (commit [409cc986](https://github.com/blakestone-x/math/commit/409cc9867ea5a8d697367f8eea0d88d2d8bca5af)). The normalized complete-ideal result is pinned at [78ac5fd](https://github.com/blakestone-x/math/commit/78ac5fd53afbbf18df9be66eed2418fa712eda46).

- **Arbitrary ideals, every characteristic:** each nilpotent element of the actual joint fiber cone has power zero at exponent (R=sum r_i).
- **Arbitrary ideals, characteristic zero or (p>R):** the whole nilradical has ideal power zero at exponent (R).
- **All monomial ideals, mixed multidegrees, every characteristic:** the whole nilradical has ideal power zero at exponent (R-S+1), where (S) is the sum of the numbers of compact Newton edges. A support-sensitive refinement applies when factors are supported on a subset of the ideals.
- **Sharp at nontrivial normalized thickness:** for every (Nge2) and every (r=Ng), (gge1), the ideal ((x^r,x^{r-1}y^c,y^{rc-g})), (c>g), has actual index (r), normalized index (N), and normalization defect (M=r-1). It is properly noncomplete for (rge3). This explicit numerical witness is a subfamily of the known Herzog–Zhu hypersurface classification, credited in the paper.

The new monomial proof gives constructive endpoint products strictly dividing a selected actual nil subproduct. It is not a statement only about the normalized cone. The elementary Cayley–Hamilton method in the arbitrary-ideal result uses the free residue basis of the normalized cone, not an asserted free normalization module over the original ring.

**Scope:** no all-characteristic full ideal-power (R) bound for arbitrary nonmonomial ideals, sharpness at every mixed vector, or novelty claim on the classical determinant trick or Herzog–Zhu hypersurface family.

## Files

- `paper.pdf`, `paper.tex`: complete standalone manuscript.
- `check.js`, `check.json`: deterministic exact integer diagnostic and expected output. Run `node check.js`.
- `VERIFICATION.md`: audit, source and checker receipts.
- `MANIFEST.sha256`: hashes of the deliverable files.

The proof has passed independent internal mathematical audits. External expert review and absolute originality remain unestablished.
