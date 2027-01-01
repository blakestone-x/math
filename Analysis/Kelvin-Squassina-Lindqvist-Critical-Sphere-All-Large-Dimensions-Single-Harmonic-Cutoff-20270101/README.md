# Large-dimensional spectral threshold in Lindqvist comparison

For the critical spherical-harmonic spectral coefficient studied by Squassina (arXiv:2612.48758v1), this companion proves the entire sign pattern in all sufficiently large dimensions. There is a unique positive real threshold

ℓ*₍d₎ = ((√3−1)/2)d + 1 + 14√3/15 + O(1/d),

with strictly negative coefficients at positive degrees below it and strictly positive coefficients above it.

The proof covers all low and unboundedly high degrees. It extends Squassina's restricted global comparison to sufficiently large d under his critical-ball inclusion and explicit vanishing-jet hypotheses. It does not solve the full Lindqvist conjecture, remove the inradius obstruction, or give exact arithmetic rounding for every d.

- `paper.tex`: complete analytic proof.
- `paper.pdf`: compiled paper when available.
- `check_symbolic.py`: exact SymPy verification of the constant correction.
- `check_symbolic-output.txt`: reproducible expected output.
- `VERIFICATION.md`: independent verification and scope.

Primary source: https://arxiv.org/html/2612.48758v1. Related planar results: https://cvgmt.sns.it/paper/8410/. The original Riccati expansion, critical-sphere method and Bessel asymptotics are credited to their sources.
