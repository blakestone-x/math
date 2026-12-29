# Random congruent spherical cap coverings are asymptotically optimal in every growth regime

**Internally independently audited research manuscript.** December 29, 2026.

If the dimension and number of congruent caps both tend to infinity and their total normalized spherical area tends to λ, the largest achievable covered fraction tends to 1−exp(−λ), with no restrictions on the cap centers or rate of growth. At total area one, this gives the sharp 63.2% limiting coverage.

This proves the limiting clause of Hoehner–Kur's 2020 geometric balls-and-bins conjecture and answers the symmetry and growth questions explicitly remaining in their August 2026 revision. It also provides the conjectured fixed-angle geometric profile in Mergen's current sphere-covering work. The distinct monotonicity clause remains open; unequal spherical cap scales and finite-dimensional exact optimization are not asserted. The proof uses the established centered Gaussian functional inequality and credits Mulgund's tilting and Mergen's perturbation ideas.

**Attribution clarification (29 Dec 2026):** the Gaussian cutoff lemma is independently derived using earlier centered Gaussian Brascamp–Lieb tools, and is also a direct consequence of [Courtade, Corollary 2, posted 17 Dec 2026](https://arxiv.org/html/2612.29273v1). We credit that prior implication rather than claim novelty for the Gaussian lemma itself. The all-scale spherical covering limit and uniform tangent-perturbation argument are unaffected.

- [Compiled PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)
- [Verification and prior-art receipt](verification.md)
- Build: standard TeX Live, `pdflatex manuscript.tex` twice.
- Supplementary reproducible exact arithmetic: `python3 verify.py`. These checks do not replace the analytic proof.
- No external peer review, formalization, or first-priority claim. The coding-theoretic consequence is not independently established in this manuscript.
