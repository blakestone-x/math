# Verification and source record

Date: 2027-01-02. Exact frozen proof note (19,048 bytes) independently reconstructed and passed by both the root reviewer and Entropic lane. Neither external review nor machine formalization is claimed.

## Mathematical checks
- Root independently passed the cyclic Azumaya splitting construction including characteristics dividing n, scalar-incidence intersection yielding C=F+I, finite-field primitive scalar characteristic coefficients and stabilizer recovery, CRT, square-zero radical and the Wedderburn–Malcev splitting.
- Entropic independent cold FULL PASS on the exact updated 19,048-byte note: characteristic-free Amitsur coefficient-law necessity; complete finite étale splitting of all geometric labels; distinctness, positivity, coverage and connectedness; explicit cyclic degree-n domain; exact coefficient ring B, trace ring BA and trace center B; tangent radical bimodule; seminormality. No edits required to the mathematical proof.
- The manuscript explicitly retains finite base F, rational ordinary central point, all geometric row labels, and arbitrary finite trace residue fields. It does not claim arbitrary full radical-array classification. Integer root multiplicities rather than traces modulo characteristic detect the Galois rows.
- The field pinch construction gives trace closure exactly BA and ordinary center normalization B. All finite-field examples are within proved scope, not counterexamples to a claim that explicitly assumes algebraically closed base.

## Primary and duplicate gates
A. Braun, [An additivity principle for p.i. rings](https://doi.org/10.1016/0021-8693(85)90020-1), J. Algebra 96 (1985), 433–441, Section 1 trace closure via Amitsur, Proposition 4 positive additive law, Proposition 5 cardinality under trace closure, Theorem 8 extension to all fields via a transcendental variable. The final historical remark is not quoted or claimed resolved: direct article OCR at this location is corrupt and publisher PDF retrieval was blocked. Brown–Yakimov, [arXiv:1702.04305v4](https://arxiv.org/abs/1702.04305v4), Theorem 3.1(a), published Adv. Math. 340 (2018), 1219–1255, has a prior correction in the parent package; this is not a new challenge to Braun's theorem. Classical Amitsur (1980) sum identity, Chenevier arXiv:0809.0415v2, Procesi arXiv:2011.04909v1, and Caruso–Le Borgne's finite-field skew Laurent Azumaya result (Section 2.1 of *A new faster algorithm for factoring skew polynomials over finite fields*) are credited.

The exact relevant canonical Algebra tree at a6424f5b83af748dd2fbb44d8eff1489b6969ed9 contained 3818 paths. The existing infinite-base predecessors expressly exclude finite F:
- Arithmetic-F-Rational-Multitrace-Profile-Domain-Realization.
- Split-Multitrace-Arbitrary-Residue-Excess-Exact-Scalar-Span-Classification.
- Nonsplit-Multitrace-Arbitrary-Residue-Excess-Weighted-Norm-Descent-Jet-Classification, including its mixed-row corollary allowing every coefficient-generated row.

The latter already covers arbitrary perfect infinite residue fields (E/K purely inseparable implies E=K), so this construction is restricted to the new finite-field gap. All perfect residue fields are covered together by the indicated semisimple profile results; no novelty claim is made for the infinite perfect case or classical norm classification.

Rolling 90-day plus older searches for finite-field PI trace multiplicity realization, Braun finite-field additivity, and cyclic Azumaya skew Laurent finite fields returned classical additivity, specialization, and Azumaya machinery but no matching exact equivariant finite-field characterization and converse. Priority remains provisional.

## Build
Eight-page manuscript compiled twice using pdfTeX/LaTeX with no final warnings or overfull boxes; all pages rendered and inspected. SHA256SUMS verifies source, PDF and documentation.
