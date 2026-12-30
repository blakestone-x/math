# A correction to finite completion of full linear pencils

Specific counterexamples to Theorem A, Proposition 3.2, Theorem 3.3, Proposition 3.5 and Proposition 3.6 of Jurij Volčič, *Hilbert's 17th problem in free skew fields* (Forum of Mathematics, Sigma 9:e61, 2021). The corrected completion criterion requires the prescribed columns, and separately rows where applicable, to have full rank in each irreducible diagonal pencil of a fixed decomposition.

The irreducible completion lemma and two-sided gluing construction are credited to the source. Fox's 2026 Example 2.11 is credited for the shift mechanism. This note does not claim that the main rational Positivstellensatz is false.

Compile manuscript.tex twice with pdflatex. The independent proofs and scope are analytic.


## Targeted repair in the main proof
[Theorem 5.2 local domain-extension repair](Theorem52-Local-Extension-Repair/README.md): the exact free-skew-field data satisfy the corrected blockwise condition. This verifies only the extension step and small monic-positivity perturbation, not the complete positivity theorem or other downstream uses.


## Rational kernel factorization
[Local rational-matrix factorization and repair of the scalar cancellation proof](Rational-Matrix-Local-Kernel-Factorization/README.md). The scalar proposition is prior; this proof avoids the false unrestricted completion assertion and extends to rectangular rational matrices pointwise.
