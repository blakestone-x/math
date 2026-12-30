# Verification

- Independent analytic reconstructions confirmed the factor 8 in the Hlawka lower bound, including arbitrary translated zonoids; exact nonnegative split construction and transport chamber interpolation; sharp alcoved perturbation; and the all-size sup-entry isometry and approximate-tree upper bound.
- Author diagnostic: 6,321 four-site metrics from edge lengths 1–5, 4,212 nontree, 37,926 root support evaluations and 18,963 signed-center checks, no violations.
- Separate independent exact integer diagnostic: all 6^6 edge tuples with lengths 0–5, 6,927 pseudometrics (606 with an off-diagonal zero), 4,212 nontree. Checked perturbed triangle inequalities, nonnegative weights, and 1,023,516 integer support comparisons on three sign partitions using the 9-by-9 rational parameter grid. No violations; maximum ratio of actual error to proposed error exactly one. These finite checks supplement the analytic proof; no standalone checker is claimed here.
- Latest source arXiv:2612.46911v1 was read directly, including Theorem 2 and pseudometric definitions. Godard's qualitative free-space/tree/Hlawka connection and Delucchi–Hoessly split representation are prior. Recent and older literature searches did not locate the exact four-point factor-two quantitative result among inspected works; priority remains provisional.
- No claim of formal verification, external referee acceptance, or exact unrestricted distance for more than four sites.


Retained author checker: `python3 checker.py`. Independently replayed at release; 6,321 metrics, 4,212 non-tree, 37,926 root and 18,963 signed-center checks, all passed. These counts reproduce rather than add to the author record.
