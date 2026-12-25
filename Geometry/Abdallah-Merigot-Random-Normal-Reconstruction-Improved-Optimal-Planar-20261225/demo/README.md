# Reader demonstration: reconstruct a perimeter-one planar convex body from outer-normal angles

The theorem assumes independent surface-area-uniform normals, known perimeter, and recovery up to translation. This small standard-library example implements the corrected empirical normal measure, angular sort, rotated edge vectors, Steiner centering and uniform disk mixture, and compares polygon support against the explicit periodic Green kernel. It is a synthetic numerical illustration, not hardware validation, a new theorem or a claim of arbitrary noisy scan recovery.

Run `python3 -B demo.py`. The root replay on sizes 1, 2, 8, 32 and 128 had maximum support discrepancy 1.12e−16; the equal-axis square check passed. See the [audited candidate theorem](../README.md).
