# Verification

The proofs are exact mathematical arguments, not empirical algorithm claims. Ganian et al. (ICALP 2024, arXiv:2404.14087, §6) are credited for the ordinary book-thickness skeleton, region and absorption framework; the present argument supplies matching-preserving geometric steps. Pupyrev's problem list (updated July 21, 2026) explicitly asks the feedback-edge and vertex-cover parameterizations. The prior review found no exact dispersable feedback-edge or vertex-cover XP result in focused historical and current indexed searches, the current source, the direct 14,045-entry WRS catalog, or the existing math and science repositories. Priority remains provisional.

Two mathematically independent cold reviewers reconstructed the complete feedback-edge proof and the separate anonymous-page vertex-cover XP algorithm. Both found no mathematical defects. The checks included page palettes, retained edge crossings, threshold absorption, degree and small-page cases, anonymous multiplicities, simultaneous distinct-page choices, and witness reconstruction.

The finite exact diagnostics are supplementary. Run:

```sh
python3 verify.py
python3 verify_vc.py
```

The first checks 15,000 seeded regional sweeps, including potential exterior retained edges on either side; the second compares the anonymous-page DP against exhaustive spine and coloring search for 635 tiny instances. Expected outputs are in checker.log and checker_vc.log. Neither proof depends on testing.

The manuscript was compiled twice and all rendered pages were visually inspected.
