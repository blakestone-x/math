# Sharp coefficient-fiber threshold three and fixed ordinary dimension fourteen

This is a same-family supplement to the [generator-excess rigidity and dimension-20 construction](https://github.com/blakestone-x/math/commit/d872eff5fbe2f73e8a6da427f54fcf9d01ed9d08).

- **Exact lower threshold, all characteristics:** for PI degree two, coefficient-center fiber length at most two forces the coefficient and actual trace centers to coincide locally. Thus a hidden scalar discrepancy requires length at least three.
- **Sharp upper construction, characteristic two:** adjoining two coefficient-center scalars reduces the intermediate full ordinary dimension to 16. Replacing the full matrix conductor with asymmetric off-diagonal ideals further gives one fixed complete ordinary fiber of dimension **14**, coefficient algebra $K_3=k[b,\lambda]/(b^2,b\lambda,\lambda^2)$ and actual algebra $K_3\ltimes k^h$ of exact length $3+h$ for every $h\ge1$. Its extra scalar socle classes map to zero in the trace-ring fiber.

The coefficient-length threshold is exact in characteristic two. The ordinary-dimension lower and upper bounds are now 6 and 14, respectively; optimal ordinary dimension remains unresolved. The intermediate dimension-16 construction is not a separate independent problem solve and is included only as the proof's central-enlargement step.

- `paper.pdf`: seven-page supplement.
- `paper.tex`: standalone LaTeX source.
- `check.py`, `check.json`: independent exact bounded monomial/matrix-span and complete off-diagonal action diagnostic.
- `VERIFICATION.md`: audit and source receipts.
- `MANIFEST.sha256`: checksums.

Run `python3 check.py` and compare with `check.json`. The finite checks support the general algebraic proof; no external peer review or unconditional priority claim.
