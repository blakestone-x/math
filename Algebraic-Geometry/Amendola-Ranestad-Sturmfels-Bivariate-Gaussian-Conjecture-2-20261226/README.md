# All-degree bivariate Gaussian moment secants have expected dimension

**Scope:** Améndola–Ranestad–Sturmfels Conjecture 2, all degrees and component counts for unrestricted bivariate Gaussian mean and covariance. Classical Ciliberto–Miranda triple-point theorem credited; three exceptional cases have exact nonzero Jacobian minor certificates. Finite-to-one only when there are sufficient moments, not rational or unique identifiability. Two independent internal cold mathematical audits and independent exact certificate replays passed; priority provisional; no full Lean or external peer review.

- [Mathematical manuscript](paper.md)
- [Exact reproducible BigInt certificate](check-exceptions.js)
- [Cold audit 1](audit-1.md)
- [Cold audit 2](audit-2.md)

Run `node check-exceptions.js` for the three exact exception determinants. Frozen manuscript SHA256 `b8f301cdb0f6fa18895fecc6269312cc3b1987fff4977d3b10ec3736fd051649`; exact checker SHA256 `99f6a849cb6edf90bad0511dfa632e343ada27399ef2a0fa608e4f782462ca6a`.

- [Typeset six-page PDF](paper.pdf)

Rebuild with `pdflatex typeset.tex` twice; [driver](typeset.tex), [body](body.tex).

- [Kernel-checked exceptional Jacobian minors](Lean-Exceptional-Gaussian-Jacobians/README.md) (all three finite cases; not the classical general interpolation proof).

- [Trivariate complete dimension classification](Trivariate-Complete-Dimensions/README.md) (separate theorem, all fourteen finite ranks rechecked, known cubic defect credited).
