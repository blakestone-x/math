# Weiss finite nearest-neighbor distances obstruction

Source Christian Weiss, Some connections between discrepancy, finite gap properties, and pair correlations, Monatshefte Math. 199 (2022), DOI 10.1007/s00605-022-01742-w, question following Proposition 1.8. Scope and historical credits in parent manuscript. No first packing argument or first specialized Kronecker obstruction claimed.

Actual Lean model: arbitrary MetricSpace X, indexed arrays Fin N→X (not assumed injective), nearest neighbor chosen as exact minimum over univ.erase i, positive scale, ordered pairs i≠j with scaled distance≤t, actual normalized pair count F_N and actual number K_N of distinct nearest-neighbor values including zero.

Checked main theorems:
- WeissPacking.quantitative_cover_obstruction: if a finite family of M balls covers the indexed points at radius r, 2M≤N and a·2r≤R for scale a≥0, any uniform error upper bound E over [0,R+1] from a target continuous on that interval and zero at zero satisfies E≥1/(4K_N). Actual finite separation injection, fiber pigeonhole, pair atom and continuity half-jump inequality.
- WeissPacking.quantitative_growth_obstruction: literal covering-growth hypothesis for all 0<r≤1, at most C·r^{-D} balls, C,D>0. A fixed positive R and sufficiently large N yield the preceding quantitative bound at actual scale N^{1/D}. No compactness assumed beyond the stronger explicit finite covering property.
- WeissPacking.uniform_from_pointwise: nonnegative monotone functions converging pointwise at every positive radius to a continuous-on-nonnegative target zero at zero converge uniformly on bounded nonnegative intervals, via local upper/lower brackets and compact finite subcover.
- WeissPacking.nearest_types_right_limit: for every triangular indexed array of size n+2, every target continuous on (0,∞) and with right limit zero at zero, positive-radius pointwise convergence of the pair correlation normalized counts at actual scale (n+2)^{1/D} forces Tendsto K_N atTop atTop. The extension to zero is constructed within the proof.

These are the full indexed-array quantitative and qualitative metric claims. Specialized torus covering, PPC conventions, and the variant discarding repeated locations before computing nearest-neighbor distances remain prose.

## Reproduction
Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, standard pinned dependencies only. Source WeissPacking.lean 21828B SHA256 6298f82adfe6813dbfe43449ba1f62d915458d323cf935ede02ad429cfc95530. Check.lean 965B SHA256 4b1547ce162311e773ad545e5f35c2b0e5ba5e0b38fc416ee254203264d64abe.
Fresh portable named-module build and separate importer on 2026-12-30 passed 22 declarations and 44 matching reports. Only standard propext/Classical.choice/Quot.sound or subsets, no warnings/errors/admissions. No public CI claim.
