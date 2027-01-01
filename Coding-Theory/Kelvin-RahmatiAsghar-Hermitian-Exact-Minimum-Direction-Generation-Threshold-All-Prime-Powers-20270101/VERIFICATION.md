# Verification and reproduction

**Analytic review:** Two independent nonauthor mathematical reviews and the coordinating root independently checked the complete generation threshold and exact direction-count constructions. The strict composite block elimination was independently reconstructed by a second worker; the boundary enlargement was independently checked by that worker and a separate referee. Reviewed scopes: trace-zero fixed-class quotient, Lucas proper-shadow coefficient bounds, canonical bivariate evaluation, norm-circle character selection, both negative witnesses, lower-bound interpolation, strict p-shadow/Vandermonde block peeling, boundary exceptional joint coefficient, and tensor-space intersection for the two-direction rank.

**Exact direct diagnostics:** All supplied programs use exact finite-field arithmetic, not floating-point rank.

- Original all-direction checker: seven finite fields \(s=2,3,4,5,7,8,9\); all 38 degree parameters including \(d=0\). Obtained 29 exact positive ranks from nonvertical directions (21,182 local check rows processed) and 9 exact all-directions negative witness tests (42,077 rows), total 63,259 rows.
- Geometric-direction author checker: same fields, 29 positive parameters including elementary \(d=0\) and prior \(s=2,d=1\), 25,578 direct check rows; every selected collection reached rank \(s^3-\binom{d+2}{2}\).
- Separate geometric-direction checker from the strict-proof author: 21 strict and composite-boundary cases in \(s=3,4,5,7,8,9\), 17,801 rows, full ranks.
- Coordinating root independently implemented a separate C++ exact finite-field checker with different field polynomials and replayed 25 all-direction and 25 two-direction rank parameters, plus all 16 positive \(s>2\) optimal geometric-slope collections in \(s=3,4,5,8,9\); all passed.

The raw JavaScript and terminal JSON for the first three checks and the separate C++ replay are supplied as supplementary diagnostics; the analytic proof controls all prime powers and degrees.

**Prior and scope:** Source Rahmati-Asghar Question 3.8, Corollary 3.2, Proposition 3.6, and line-local definitions were read directly. Ballico–Ravagnani's minimum-support classification, López et al.'s Hermitian lifting and good monomials, Matthews–Morrison–Murphy's curve lifting, and the existing exact \(d=1\) canonical contribution are credited. Recent and historical primary-source screening found no exact preceding complete direction-count classification of the stated form; external priority is not established. No Lean certification or peer-reviewed acceptance is claimed. The independently requested optimum column weight remains open.

