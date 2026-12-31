# Verification

Two independent nonauthor analytic audits passed the all-modulus and restricted-column theorem, prime-power formula, projective incidence application, and boundary cases.

- Nasernejad–Toledo arXiv:2612.01060v1 Theorem 1.1 and Lemma 2.1 supply the binary rounding precedent. Montaño–Núñez-Betancourt arXiv:1809.02308v2 Theorem 4.5(2)⇒(3) explicitly accepts any single integer modulus >1 and arbitrary coefficient field (IMRN 2021, DOI10.1093/imrn/rnz138).
- All-modulus induction handles the residue-one list length, proper zero-sum sublist by augmented final coordinate, and exact coordinatewise ceiling splitting.
- Olson's 1969 prime-power Davenport formula (DOI10.1016/0022-314X(69)90021-3) is classical; the manuscript provides the augmentation-ideal argument for completeness.
- Smith's exact projective incidence p-rank formula (1969, DOI10.1016/S0021-9800(69)80046-3) and prior MacWilliams–Mann projective ranks are credited, not claimed new. The finite-test application uses the augmented binary ranks and the auxiliary prime ranks.

Run `python check.py` (requires NumPy) to reproduce 12 exact integer-modular elimination fixtures: p=3,d=1–5; p=5,d=1–4; p=7,d=1–3, comparing to [check-output.txt](check-output.txt). Each fixture tests binary rank, auxiliary prime rank, and prints resulting finite-test thresholds. An independent V8 reconstruction of the same 12 fixtures also passed (947,529 incidence entries); these are overlapping cases, not an additive total. The finite tests support but do not replace the analytic proof.

Compiled twice with pdfLaTeX; four pages visually inspected. No external peer review, acceptance, formalization, universal optimality or algorithmic complexity claim.

Integration root: source statements independently checked, manuscript compiled twice without warnings and all rendered pages inspected. Exact author 12-fixture checker rerun, zero exit code, output matches published output exactly.
