# Full characteristic-free linear nilradical bound on a smooth surface

**Closes the small-characteristic gap** in [the preceding linear result](https://github.com/blakestone-x/math/commit/e2d775d1e8c71f1ade9e28a1b49000a46a4ae98b).

For every finite family of nonzero primary ideals supported at the closed point of the fixed smooth local surface, put `R = Σ ord(I_i)`. In every characteristic, including `p ≤ R`, the **full nilradical ideal** of their actual mixed fiber cone satisfies `Nil(F)^R = 0`. This is not merely an individual-element power statement. The earlier `NM` estimate remains available, giving the combined bound `min(R,NM)`. The stronger monomial `R-S+1` estimate also remains valid; no analogous edge estimate is asserted for arbitrary nonmonomial inputs.

The structural ingredient is a rooted exceptional-cycle computation sequence on a common smooth resolution. It identifies normalized mixed cone layers with free section modules on reduced exceptional projective lines over the same polynomial parameter ring. This gives a common strict triangular residue basis for every nilpotent multiplication matrix, over the polynomial ring itself. A mixed-row determinant contracts the product into the actual cone without factorial inversion or denominator clearing.

The previously established sharp family at `r = Ng`, `N ≥ 2`, remains sharp also in small characteristic; its hypersurface presentation is the known Herzog–Zhu class. No universal sharpness claim for every mixed defect vector.

## Files

- `paper.pdf`, `paper.tex`: standalone complete proof.
- `check.js`, `check.json`: exact bounded integer and modular diagnostics. Run `node check.js`.
- `VERIFICATION.md`: audit, prior and diagnostic record.
- `MANIFEST.sha256`: immutable deliverable checksums.

Independently internally audited; external review and absolute priority remain provisional.
