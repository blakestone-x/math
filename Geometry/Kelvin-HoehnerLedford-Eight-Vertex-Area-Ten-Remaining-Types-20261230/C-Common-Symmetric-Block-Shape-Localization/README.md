# Common-symmetric-block shape localization

For the remaining labeled triangulation (C) of the eight-vertex maximal-area problem, consider two four-vertex modules with common symmetric shape parameters (x,y), but with arbitrary proper relative rotation. The theorem proves that any origin-interior convex realization in this five-dimensional family having surface area at least (8.12223) must obey


**0.24 < x < 0.47, 0.57 < y < 0.98, x ≤ y.**


The reduction couples the exact scores of the two inner-pair edges and upper-bounds all eight cross-edge scores using their known inner-triangle endpoints. The complete directed interval proof exhausts four two-dimensional shape bands, independent of the relative rotation.

- [Full proof](paper.pdf) ([TeX](paper.tex))
- [Exact rectangle checker](checker.js)
- [Exact bare edge-cap checker](bare.js)
- [Verification and pinned dependencies](VERIFICATION.md)

Run:
```sh
node bare.js
for k in 0 1 2 3; do node checker.js "$k"; done
```

**Scope:** this is a shape localization for the common-symmetric-block subfamily, not a proof of the common-family optimum or of the unrestricted eight-vertex problem. The interval certificate passed two independent internal analytic and computational checks. External expert review remains pending.
