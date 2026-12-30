# Graded dilation transfer and orientation-corrected interior reciprocity

Companion to Luca Moci, [Graded characters of Dahmen–Micchelli spaces and equivariant arithmetic Tutte polynomials](https://arxiv.org/abs/2612.46090v1), especially Equation (3.2), Theorem 5.9 and Remark 5.7(2).

## Results
- Exact all-integer dilation formula for the complete graded Dahmen–Micchelli character, including non-coprime dilations, in terms of the fixed-torus multiplication fibers and the annihilator of coinvariant n-torsion.
- For dilations coprime to the finite group order, an exact graded tensor-product isomorphism with a lattice residue permutation representation.
- An exact **orientation-corrected interior lattice-point permutation specialization** for arbitrary finite spanning lists, repetitions, finite symmetries and all real invariant lattice cosets. The correction is the normal determinant character of each flat, not an overall determinant twist. Exact virtual discrepancy from the uncorrected specialization is given, with a rank-one example where the latter is not effective.
- A closed fixed-point count polynomial on coprime dilation progressions, and corresponding representation form.

This addresses the missing interior counterpart highlighted in Moci Remark 5.7(2), by giving the corrected specialization. It does not purport to turn the uncorrected virtual character into an interior permutation representation or provide a graded interior-space interpretation at y≠1.

## Files
- `manuscript.tex`: standalone analytic proof with references.
- `checker.py`: exact rank-one/rank-two diagnostic of graded scaling and interior formula, Python 3 with SymPy.
- `independent_rank_one_checker.py`: independent exact rank-one exponential-polynomial diagnostic, standard-library Python.
- `VERIFICATION.md`: analytic reviews, actual diagnostic results, prior-art boundaries.

Compile the manuscript with `pdflatex manuscript.tex` twice. Run each checker with Python 3. No experimental result is used to infer the general theorem.
