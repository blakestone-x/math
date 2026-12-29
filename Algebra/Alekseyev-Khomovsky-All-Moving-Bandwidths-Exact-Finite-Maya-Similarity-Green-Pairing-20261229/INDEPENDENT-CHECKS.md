# Independent exact diagnostic replays

The proofs are all-width mathematical arguments; these independent finite tests check orientation, source state indexing, local determinants and full matrix identities, not a substitute for the proof.

- `python3 check.py`: author-side NumPy integer finite-field diagnostic; 22 cases over F2 and F101, maximum state dimension 126.
- `python3 independent-moving.py`: independently constructed literal V inverse, complementary minors, K/S/H/A and source Laplace Q. Tested Python 3.12.16, NumPy 2.3.5, SymPy 1.14.0. Passed 24 fixtures over F2/F101. SHA256 e13cfbca5cfd1e5ce1ee6cf3f7734cca067a7a175d8b11268f8412e1b0dc89b1.
- `python3 independent-symmetric.py`: exact rational moving symplectic and primitive wedge checks for widths 1, 2, 3 (same environment). SHA256 69b2440e977b9805428b58c4002aac6b841fa4e865ca11a76fd44fe1d1e66dc0. This checks the separate symmetric companion.
- `python3 independent-audit.py moving`: 36 exact modular fixtures, 34,844 full equality entries. `python3 independent-audit.py symmetric`: 24 fixtures and 32,040 equivariance entries. No args runs both. Python 3.8+ standard library only. SHA256 5ee24a5f42faf2c24445d2f4ade42ffa48a6d5329c9f1109d36154e5527a48fa.

All runs exited zero. Reproduced mathematical proof and tests are internal checks, not external peer review or full Lean verification.
