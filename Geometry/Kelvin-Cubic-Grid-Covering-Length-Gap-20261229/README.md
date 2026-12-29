# A Euclidean length gap for 23-link cubic-grid covering chains

Every 23-link real polygonal covering chain through the 4³ integer grid has length at least 62+√2. The general endpoint-slack theorem requires (n−1)r−(n^d−1)≥2(n−2)^(d−1)+d−3 for unit Hamiltonian orders in n^d grids, n≥4,d≥3. A first-visit and dominant-axis argument applies even to arbitrary off-grid bends. The prior construction's upper 46+14√2+9√3+4√6 remains, and the exact length optimum is unresolved.

- [PDF](manuscript.pdf), [proof](manuscript.md), [standalone LaTeX](manuscript.tex).
- `node verify-axis-dfs.js`: 1,456,502 exact states, all four start symmetry orbits exhausted, no ≤23-run path, cap not reached. [Output](axis-output.json).
- `node verify-relaxation.js`: exact min-plus shell DP, minimum deficit 8 for abstract 6–23 runs. [Output](relaxation-output.txt).
- `node verify-source-local.js` and `python verify-source-fraction.py`: exact local constraints and independent prior construction verification. [First output](local-output.txt), [Fraction output](source-fraction-output.txt).
- Two cold proof audits and separate audit of strengthened corner-shell slack; classical nested-cube method explicitly credited. PDF via ReportLab/Matplotlib, standalone TeX not compiled. SHA-256 f1ebe7d2f1ceee860e4de91723bcafddbbc7be861549dcf37f46cca4134b7c38.

No optimum, general asymptotic improvement, external acceptance or settled priority claimed.
