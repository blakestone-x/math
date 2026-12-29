# Revision verification and reproduction

- Original public manuscript remains accessible in the Git history at commit 4243f52fcc59dd4ead09817bfab38e4817050e20, blob SHA 6f4fc26d6b6ed1fc006c09c8ebb370b23e4c977e.
- Revised LaTeX SHA-256: 4da61682cf10d069124a2e6049116d7c879b6dc04957fbd0ed3f0c9667f8a740.
- Revised 20-page PDF SHA-256: 2cfb00ba22b3df8edf3d9b99b7f636589ce8ec50d6d082ebadae0bbacfb7dfb4.
- One-page cover note PDF SHA-256: 4500dbf4cc735969f944da4bec9d1aade948beffbb12697daeed4da9945f88de.
- Final adversarial referee report SHA-256: c05dd21cb88b4b9bd2c1c70372d9d4233e4251b6e885be97cadfb154cf72e8b1.
- The manuscript and cover note were each compiled twice with pdfLaTeX and inspected visually. No unresolved citations or overfull boxes in the final runs.
- The final independent referee attacked the complete chain and found no unresolved substantive blocker; see [the detailed report](referee-lean-independent.md).
- Numerical: Python 3 with NumPy and SciPy; run `python numerical_checks.py`. The code uses a seeded multistart constrained local optimizer and exact covariance parameterization, not a certified global optimizer. Archived diagnostics are in [numerical_checks.txt](numerical_checks.txt); a separate replay is in [numerical-root-replay.txt](numerical-root-replay.txt). All nine one-mode numerical comparisons match their published closed forms within floating-point error. The two-mode feasible rates agree to roughly 1e-12 nats, while matrix entries and residuals can vary by platform.
- To recompile, from this directory use a normal TeX Live installation (LaTeX, amsmath, amssymb, amsthm, geometry, hyperref): `pdflatex manuscript.tex` twice and `pdflatex cover-note.tex` twice. No generated data or local private file is required.
- See [claim ledger](CLAIM-LEDGER.md) for source line ranges, invoked standard dependencies, and scope limits. Internal mathematical review and numerical checks do not establish external peer acceptance, formal verification, or priority.
