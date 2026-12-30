# Verification

**Status:** Complete proof of the final floor-three band; three independent nonauthor analytic PASS reviews, including a separate unified cycle-boundary reconstruction completed before reading the author's full proof. The corollary combines the separately dual-reviewed sparse, even-floor, odd-floor-at-least-five papers. No external peer-review or proof-assistant certification is claimed.

The reviews checked exact singleton and adjacent-low-pair counts, nonoverlap of all counted outcomes, all parity constructions, low-high cut bound, small orders, and strict comparison of leading coefficients for every nonalmost-regular type. All earlier degree bands have separate proofs and verification records.

## Executed exact finite diagnostics

- Author's independent Node checker: 193 target graphs for n=4 through 28, 16,428 single-shock checks (zero fatal), 797,682 two-shock checks (26,916 fatal), all matching exact coefficients and degree/cross bounds.
- Independent flagship V8 checker constructed and tested those same 193 targets by literal edge removal and connectivity. Same results; overlapping counts are not added.
- Separate independent V8 enumeration of all simple labelled edge masks for n=4 through 7: 2,131,008 masks, 859,565 floor-three masks, 103,428 connected minimum-degree-at-least-three graphs. Exact comparisons all passed. Among nonalmost-regular competitors with minimum degree at least three, the minimizing almost-regular vs nonregular fatal-pair counts were: (n,m)=(6,10): 51 vs 60; (6,11): 35 vs 44; (7,12): 54 vs 63; (7,13): 38 vs 45. No violations. The constructed target need not itself attain the minimum among almost-regular graphs, consistent with the theorem.

These finite diagnostics do not substitute for the analytical proof. Supplementary files contain the author target checker, independent target checker/output, and independent all-small-graphs checker/output.

## Primary source and prior

Romero arXiv:2612.20479v1, Section 4 exact independent adjacent-pair-shock probability polynomial, Section 5 almost-regularity conjecture. Source Theorems 8 and 11 already settle paths, cycles and theta graphs at corank at most two. The separate cycle-power results explicitly credit Vasilev's prior stronger edge-isoperimetric theorem. Classical independent-edge reliability and graph constructions are not claimed as new. Recent ninety-day and older literature, registry and canonical archive checks for this source did not locate the same adjacent-shock conjecture resolution in checked material; this is provisional rather than absolute priority certification.

The full conclusion is necessity of almost regularity, conditional on uniform optimum existence. No universal existence, all-probability dominance, or classification among almost-regular graphs is claimed.