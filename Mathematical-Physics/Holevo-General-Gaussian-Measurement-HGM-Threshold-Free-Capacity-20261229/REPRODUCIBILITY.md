# Revision verification and reproduction

## Current priority-corrected revision

- Current manuscript TeX SHA-256: 39602199c4e4a19bbe9c959754a9bb26058a66948ec0d82f2f2079e15f304da9.
- Current 23-page PDF SHA-256: e27fd058d348eee2df6342d2ff1d706f3d752220fb979993dbcfb596ccb6b3a4.
- Current cover TeX SHA-256: 2c35743d59f1f1d7ce773248655dae9aa61110c135673c656524e7ed95ee942a.
- Current one-page cover PDF SHA-256: 6fe62dd8e9561ed9052f201bcf27703d317e93c23d25a9d3d96b1bb5cafb37d7.
- Three clean compilation runs for each, retaining the historical stochastic proof and numeric checks. The additional Section 9.1 coherent-encoding reduction credits Gao–Adesso Eq. (69); the historical referee report is not claimed as audit of the added priority section.

## Historical hardening revision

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

