# Random congruent spherical cap coverings are asymptotically optimal in every growth regime

**Internally independently audited research manuscript.** December 29, 2026.

If the dimension and number of congruent caps both tend to infinity and their total normalized spherical area tends to λ, the largest achievable covered fraction tends to 1−exp(−λ), with no restrictions on the cap centers or rate of growth. At total area one, this gives the sharp 63.2% limiting coverage.

This proves the limiting clause of Hoehner–Kur's 2020 geometric balls-and-bins conjecture and answers the symmetry and growth questions explicitly remaining in their August 2026 revision. It also provides the conjectured fixed-angle geometric profile in Mergen's current sphere-covering work. The distinct monotonicity clause remains open; unequal spherical cap scales and finite-dimensional exact optimization are not asserted. The proof uses the established centered Gaussian functional inequality and credits Mulgund's tilting and Mergen's perturbation ideas.

- [Compiled PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)
- [Verification and prior-art receipt](verification.md)
- Build: standard TeX Live, `pdflatex manuscript.tex` twice.
- Supplementary reproducible exact arithmetic: `python3 verify.py`. These checks do not replace the analytic proof.
- No external peer review, formalization, or first-priority claim. The coding-theoretic consequence is not independently established in this manuscript.
