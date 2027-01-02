# Normal centers and multiplicity-free PI fibers: exact Loewy lengths

[Four-page proof (PDF)](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](check_levels.py)

For prime affine PI algebras finite over a normal center, fix a Braun profile with all multiplicities equal to one and $s$ distinct simple classes. Then the exact central-fiber Loewy length spectrum is **{2, 3, …, s}** when $s ≥ 2$, and **{1}** for the Azumaya case $s=1$.

Every possible length is realized by an affine domain with smooth center in every characteristic, preserving all prescribed simple dimensions. The return-corner obstruction supplies the universal upper bound, while an ordered-level matrix order along a split divisor realizes each length. This contrasts with the unbounded spectrum under permission to vary nonnormal centers.

This is a restricted normal-center result; there is no claim about repeated multiplicities, arbitrary higher graded arrays, fixed centers, or external acceptance. Braun's determinant formula and classical order mechanisms are credited.

Run `pdflatex paper.tex` twice and `python check_levels.py` to reproduce the diagnostic. The finite checks supplement the general proof.
