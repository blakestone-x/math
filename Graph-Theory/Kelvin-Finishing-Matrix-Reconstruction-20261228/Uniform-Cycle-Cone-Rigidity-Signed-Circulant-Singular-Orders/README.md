# Uniform-cycle cone rigidity and signed Jacobian exceptional orders

Every uniform n-cycle (n ≥ 4) is linearly stable under arbitrary nearby feasible stochastic perturbations, including new directed edges: the norm of the finishing-matrix change is bounded below by a positive constant times the transition-matrix change.

Surprisingly, the signed circulant derivative is singular exactly at n = 1 + (r+1)(r+4)/2 for positive even r ≥ 2: orders 10, 21, 36, 55, … . The signed kernel is one-dimensional and reflection-symmetric at those orders, but outside the feasible cone.

- `paper.tex`: crossing-chord derivative, cone stability and exact circulant singular-order proof.
- `crossing-checker.js`: author exact modular crossing coefficient diagnostics.
- `polynomial-checker.py`: independent exact polynomial finite-difference diagnostics.
- `VERIFICATION.md`: independent review and scope.

This is a local lower bound relative to the uniform cycle, not arbitrary pairwise local injectivity. Exact exceptional orders are for the circulant signed derivative only; other noncirculant modes are not classified. No general unweighted graph reconstruction claim.

[Complete PDF proof](manuscript.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md)
