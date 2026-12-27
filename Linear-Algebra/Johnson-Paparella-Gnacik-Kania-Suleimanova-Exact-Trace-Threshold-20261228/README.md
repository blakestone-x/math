# Exact dimension-specific Suleĭmanova trace thresholds

Every even-dimensional normalized list with one positive eigenvalue 1, remaining eigenvalues nonpositive and trace ≥0, is the spectrum of a symmetric doubly stochastic matrix; odd dimensions have sharp universal threshold 1/n. The uniform threshold over all n≥2 is 1/3. This answers Gnacik–Kania (2020) Problem 1, strengthens the even-order part of Johnson–Paparella Problems 6.2 and 6.8, and credits the prior odd rank-one obstruction and Hadamard order cases. Real Fourier pairing and weight-dependent Schur–Horn completion supply the exact balance. Not a fixed eigenbasis theorem or general inverse-eigenvalue characterization. Three independent mathematical/source audits passed; external priority and peer review remain provisional.

[Proof](Proof.md) · [Source editorial](Source-Editorial.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Audit C](Audit-C.md)

**Further odd-order classification:** [sharp balanced-frame inequality and exact two-outlier families at every trace](Odd-Two-Outlier-Classification/README.md). This improves the trace-only result for restricted spectral families and supplies new necessary constraints; individual arbitrary odd spectra remain unclassified. Two cold audited, priority provisional due to unavailable 2025 full text.

**Lean scope:** [52 actual finite-matrix declarations](Actual-Finite-Matrix-Core-Lean/README.md) check majorization, Fourier diagonal estimate, even/odd block matrix operations, rank-one odd obstruction and boundary witnesses. Complete real Schur–Horn and Fourier orthonormality existence remain classical written proof; not a fully formalized inverse-eigenvalue theorem.

**Expanded actual Lean scope:** [112-declaration Fourier/Horn conditional matrix theorem](Actual-Fourier-Horn-Conditional-Lean/README.md) now proves all-size Fourier orthonormality and exact even-order spectral realization conditional on the classical Schur–Horn and weight pairing hypotheses. The previous 52 core is unchanged. Full unconditional theorem remains written proof.
